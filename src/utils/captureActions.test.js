import { describe, it, expect, vi, beforeEach } from 'vitest'

vi.mock('@tauri-apps/api/core', () => ({ invoke: vi.fn() }))
vi.mock('@tauri-apps/api/event', () => ({ emit: vi.fn() }))
vi.mock('@tauri-apps/api/path', () => ({ homeDir: vi.fn() }))
vi.mock('@tauri-apps/api/window', () => ({ getCurrentWindow: vi.fn() }))
vi.mock('@tauri-apps/plugin-dialog', () => ({ ask: vi.fn(), open: vi.fn(), save: vi.fn() }))
vi.mock('./fs', () => ({ buildOutputPath: vi.fn(), currentSettings: vi.fn() }))
vi.mock('./notify', () => ({
  notifyError: vi.fn(), notifyInfo: vi.fn(), notifySuccess: vi.fn(), notifyWarning: vi.fn(), warnAboutError: vi.fn(),
}))
vi.mock('./windows', () => ({ hideWindow: vi.fn(), restoreMainWindow: vi.fn(), setCaptureActive: vi.fn(), regionSelectorClosed: vi.fn() }))

const { invoke } = await import('@tauri-apps/api/core')
const { buildOutputPath, currentSettings } = await import('./fs')
const { notifyError } = await import('./notify')
const { useAppStore } = await import('../store/appStore')
const { setCaptureActive } = await import('./windows')
const { takePrintScreenshot, takeScreenshot } = await import('./captureActions')

const SCREEN = { id: 'HDMI-1', name: 'HDMI-1', x: 1920, y: 0, width: 1280, height: 1024 }
const WINDOW = { id: 42, name: 'Editor', x: 0, y: 0, width: 800, height: 600 }

function settings(printFollowsMode = false) {
  return {
    storage: { savePath: '~/Pictures', diskWarningMB: 0 },
    recording: { showCursor: 'Always', printFollowsMode },
  }
}

/** The capture command the action ran, ignoring disk/editor calls. */
const captureCall = () => invoke.mock.calls.map(([cmd]) => cmd)
  .find((cmd) => cmd.startsWith('take_screenshot') || cmd === 'show_region_selector')

beforeEach(() => {
  vi.clearAllMocks()
  vi.useFakeTimers({ toFake: ['setTimeout'] })
  invoke.mockResolvedValue({ availableBytes: 1e12 })
  buildOutputPath.mockResolvedValue('/tmp/shot.png')
  useAppStore.setState({ captureMode: 'window', selectedWindow: null, selectedScreen: null })
})

async function run(action) {
  const done = action()
  await vi.runAllTimersAsync()
  await done
}

describe('takePrintScreenshot', () => {
  it('takes a full-screen shot when the mode has nothing selected', async () => {
    currentSettings.mockResolvedValue(settings())
    await run(takePrintScreenshot)
    expect(captureCall()).toBe('take_screenshot')
    expect(notifyError).not.toHaveBeenCalled()
  })

  it('takes a full-screen shot in region mode instead of opening the selector', async () => {
    currentSettings.mockResolvedValue(settings())
    useAppStore.setState({ captureMode: 'region' })
    await run(takePrintScreenshot)
    expect(captureCall()).toBe('take_screenshot')
  })

  it('captures the selected screen when there is one', async () => {
    currentSettings.mockResolvedValue(settings())
    useAppStore.setState({ captureMode: 'screen', selectedScreen: SCREEN })
    await run(takePrintScreenshot)
    expect(invoke).toHaveBeenCalledWith('take_screenshot_region', expect.objectContaining({ x: 1920, width: 1280 }))
  })

  it('captures the selected window when there is one', async () => {
    currentSettings.mockResolvedValue(settings())
    invoke.mockImplementation(async (cmd) => {
      if (cmd === 'take_screenshot_window') return ['/tmp/shot.png', true]
      if (cmd === 'get_open_windows') return [{ id: 42 }]
      return { availableBytes: 1e12 }
    })
    useAppStore.setState({ captureMode: 'window', selectedWindow: WINDOW })
    await run(takePrintScreenshot)
    expect(invoke).toHaveBeenCalledWith('take_screenshot_window', expect.objectContaining({ windowId: 42 }))
  })

  it('falls back to full screen when the selected window has closed', async () => {
    currentSettings.mockResolvedValue(settings())
    invoke.mockImplementation(async (cmd) => (cmd === 'get_open_windows' ? [{ id: 7 }] : { availableBytes: 1e12 }))
    useAppStore.setState({ captureMode: 'window', selectedWindow: WINDOW })
    await run(takePrintScreenshot)
    expect(captureCall()).toBe('take_screenshot')
    expect(notifyError).not.toHaveBeenCalled()
  })

  it('still tries the selected window when the window list cannot be read', async () => {
    currentSettings.mockResolvedValue(settings())
    invoke.mockImplementation(async (cmd) => {
      if (cmd === 'get_open_windows') throw new Error('X error')
      if (cmd === 'take_screenshot_window') return ['/tmp/shot.png', true]
      return { availableBytes: 1e12 }
    })
    useAppStore.setState({ captureMode: 'window', selectedWindow: WINDOW })
    await run(takePrintScreenshot)
    expect(captureCall()).toBe('take_screenshot_window')
    expect(notifyError).not.toHaveBeenCalled()
  })

  it('follows the capture mode when the setting is on', async () => {
    currentSettings.mockResolvedValue(settings(true))
    useAppStore.setState({ captureMode: 'region' })
    await run(takePrintScreenshot)
    expect(captureCall()).toBe('show_region_selector')
  })
})

describe('takeScreenshot (button)', () => {
  it('still asks for a selection in window mode', async () => {
    currentSettings.mockResolvedValue(settings())
    await run(takeScreenshot)
    expect(captureCall()).toBeUndefined()
    expect(notifyError).toHaveBeenCalled()
  })
})

describe('tray capture state', () => {
  it('is shown while a screenshot is taken and cleared after', async () => {
    currentSettings.mockResolvedValue(settings())
    await run(takePrintScreenshot)
    expect(setCaptureActive.mock.calls).toEqual([[true], [false]])
  })

  it('is cleared once the region selector is open, which the backend tracks', async () => {
    currentSettings.mockResolvedValue(settings())
    useAppStore.setState({ captureMode: 'region' })
    await run(takeScreenshot)
    expect(captureCall()).toBe('show_region_selector')
    expect(setCaptureActive.mock.calls).toEqual([[true], [false]])
  })

  it('is cleared when the screenshot fails', async () => {
    currentSettings.mockRejectedValue(new Error('no settings'))
    await run(takeScreenshot)
    expect(setCaptureActive.mock.calls).toEqual([[true], [false]])
  })
})
