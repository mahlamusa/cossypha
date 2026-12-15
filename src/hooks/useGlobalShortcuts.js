import { useEffect } from 'react'
import { invoke } from '@tauri-apps/api/core'
import { register, unregisterAll } from '@tauri-apps/plugin-global-shortcut'
import { useSettingsStore } from '../store/settingsStore'
import { useAppStore } from '../store/appStore'
import { notify } from '../utils/notify'
import { rawErrorMessage } from '../utils/errors'
import {
  startRecordingFlow, stopRecording, cancelCountdown, togglePause, takePrintScreenshot, takeScreenshot,
  toggleWebcam, toggleMicMute, toggleMainWindow,
} from '../utils/captureActions'

export const SHORTCUT_ACTIONS = {
  startStop: () => {
    const { isRecording, countdownActive } = useAppStore.getState()
    if (isRecording) return stopRecording()
    if (countdownActive) return cancelCountdown()
    return startRecordingFlow()
  },
  pauseResume: togglePause,
  screenshot: takeScreenshot,
  toggleWebcam,
  muteMic: toggleMicMute,
  showHide: toggleMainWindow,
}

/** Register the configured global shortcuts; re-register whenever they change. */
export function useGlobalShortcuts() {
  // Serialised so reloading identical settings doesn't re-register everything
  const shortcutsKey = useSettingsStore((s) => JSON.stringify(s.settings.shortcuts))
  const suspended = useAppStore((s) => s.capturingShortcut)

  useEffect(() => {
    let cancelled = false

    const apply = async () => {
      try {
        await unregisterAll()
      } catch (err) {
        console.error('Could not clear global shortcuts:', err)
      }
      if (suspended) return
      const shortcuts = JSON.parse(shortcutsKey)
      // The desktop then grabs Print itself and runs the same Print capture
      const desktopOwnsPrint = shortcuts.screenshot === 'PrintScreen'
        && await invoke('desktop_print_binding').catch(() => false)
      const failures = []
      for (const [id, action] of Object.entries(SHORTCUT_ACTIONS)) {
        const combo = shortcuts[id]
        if (!combo || cancelled) continue
        const printKey = id === 'screenshot' && combo === 'PrintScreen'
        if (printKey && desktopOwnsPrint) continue
        // Only the Print key itself gets the Print Screen behaviour; any other
        // screenshot combo, like the tray item, works like the button.
        const run = printKey ? takePrintScreenshot : action
        try {
          await register(combo, (event) => {
            if (event?.state && event.state !== 'Pressed') return
            run()
          })
        } catch (err) {
          failures.push(`${combo}: ${rawErrorMessage(err)}`)
        }
      }
      if (failures.length > 0 && !cancelled) {
        notify(
          'error',
          `${failures.length} keyboard shortcut${failures.length > 1 ? 's' : ''} could not be registered`,
          failures.join('\n'),
          'Another application may already use these keys, or you are in a Wayland session (global shortcuts need X11). Choose different keys in Settings → Shortcuts.'
        )
      }
    }

    apply()
    return () => { cancelled = true }
  }, [shortcutsKey, suspended])

  useEffect(() => () => { unregisterAll().catch(() => {}) }, [])
}
