import { invoke } from '@tauri-apps/api/core'
import { notifyError } from './notify'

/** Hide one of the app's windows (by Tauri label). */
export const hideWindow = (label) => invoke('hide_window', { label })

/** Show or clear the capture icon in the tray while a screenshot is taken. */
export const setCaptureActive = (active) => invoke('set_capture_active', { active }).catch(() => {})

/** Bring the main window back, reporting if that fails. */
export async function restoreMainWindow() {
  try {
    await invoke('show_main_window')
  } catch (err) {
    notifyError("Couldn't bring back the main window", err, 'Click the app in your taskbar or use the Show/Hide shortcut.')
  }
}
