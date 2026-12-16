//! Carries a user's settings over from the app's old identifier.
//!
//! The app was renamed from Linux Capture to Cossypha, which changed the
//! identifier and with it the config folder (settings.json) and the WebView's
//! data folder (localStorage). This copies each old folder to its new path once,
//! before any window opens: WebKitGTK opens its localStorage database when the
//! webview starts. The old folders are kept so a downgrade still works.

use std::ffi::OsString;
use std::fs;
use std::io;
use std::path::{Path, PathBuf};

const OLD_ID: &str = "com.linux-capture.app";
const NEW_ID: &str = "app.cossypha.desktop";
/// Top-level WebKit caches: large, and rebuilt on demand, so not copied.
const SKIP: [&str; 2] = ["WebKitCache", "CacheStorage"];

/// Copies the old config and data folders to the new identifier's paths.
/// Errors are logged and never stop startup.
pub fn run() {
    let home = std::env::var_os("HOME").map(PathBuf::from);
    let bases = [
        xdg_base(std::env::var_os("XDG_CONFIG_HOME"), home.as_deref(), ".config"),
        xdg_base(std::env::var_os("XDG_DATA_HOME"), home.as_deref(), ".local/share"),
    ];
    for base in bases.into_iter().flatten() {
        let (old, new) = (base.join(OLD_ID), base.join(NEW_ID));
        if let Err(e) = migrate_dir(&old, &new) {
            eprintln!(
                "Couldn't copy {} to {}: {e}. The old folder is kept; quit the app, delete the new one and start again to retry.",
                old.display(),
                new.display()
            );
        }
    }
}

/// An XDG base directory: the variable's value when it is an absolute path
/// (the spec says to ignore relative ones), otherwise `$HOME/<fallback>`.
fn xdg_base(value: Option<OsString>, home: Option<&Path>, fallback: &str) -> Option<PathBuf> {
    match value.map(PathBuf::from) {
        Some(dir) if dir.is_absolute() => Some(dir),
        _ => home.map(|h| h.join(fallback)),
    }
}

/// Copies `old` to `new` when `old` is a folder and `new` doesn't exist.
/// Returns whether it copied. The copy goes to a temp folder of this process
/// and is renamed into place, so a failed copy leaves no half-filled `new`
/// behind, and of two copies running at once only the first is kept.
fn migrate_dir(old: &Path, new: &Path) -> io::Result<bool> {
    if fs::symlink_metadata(new).is_ok() || !old.is_dir() {
        return Ok(false);
    }
    let mut partial = new.as_os_str().to_owned();
    partial.push(format!(".migrating-{}", std::process::id()));
    let partial = PathBuf::from(partial);
    let _ = fs::remove_dir_all(&partial);
    let result = copy_dir(old, &partial, &SKIP).and_then(|()| fs::rename(&partial, new));
    let _ = fs::remove_dir_all(&partial);
    match result {
        Ok(()) => Ok(true),
        // Another launch finished first
        Err(_) if new.is_dir() => Ok(false),
        Err(e) => Err(e),
    }
}

fn copy_dir(from: &Path, to: &Path, skip: &[&str]) -> io::Result<()> {
    fs::create_dir_all(to)?;
    for entry in fs::read_dir(from)? {
        let entry = entry?;
        if skip.iter().any(|name| entry.file_name() == *name) {
            continue;
        }
        let (src, dst) = (entry.path(), to.join(entry.file_name()));
        let kind = entry.file_type()?;
        if kind.is_dir() {
            copy_dir(&src, &dst, &[])?;
        } else if kind.is_symlink() {
            std::os::unix::fs::symlink(fs::read_link(&src)?, &dst)?;
        } else if kind.is_file() {
            fs::copy(&src, &dst)?;
        }
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    /// A fresh, empty folder under the system temp dir, removed on drop.
    struct TempDir(PathBuf);

    impl TempDir {
        fn new(name: &str) -> Self {
            let dir = std::env::temp_dir().join(format!("cossypha-migrate-{name}-{}", std::process::id()));
            let _ = fs::remove_dir_all(&dir);
            fs::create_dir_all(&dir).unwrap();
            TempDir(dir)
        }
    }

    impl Drop for TempDir {
        fn drop(&mut self) {
            let _ = fs::remove_dir_all(&self.0);
        }
    }

    #[test]
    fn copies_when_only_old_exists_and_keeps_old() {
        let tmp = TempDir::new("copy");
        let (old, new) = (tmp.0.join(OLD_ID), tmp.0.join(NEW_ID));
        fs::create_dir_all(old.join("localstorage/nested")).unwrap();
        fs::write(old.join("settings.json"), "{\"a\":1}").unwrap();
        fs::write(old.join("localstorage/nested/db.sqlite"), "data").unwrap();

        assert!(migrate_dir(&old, &new).unwrap());
        assert_eq!(fs::read_to_string(new.join("settings.json")).unwrap(), "{\"a\":1}");
        assert_eq!(fs::read_to_string(new.join("localstorage/nested/db.sqlite")).unwrap(), "data");
        assert!(old.join("settings.json").exists(), "old folder must be kept");
        assert_eq!(fs::read_dir(&tmp.0).unwrap().count(), 2, "no temp folder left behind");
    }

    #[test]
    fn does_nothing_when_new_exists() {
        let tmp = TempDir::new("new-exists");
        let (old, new) = (tmp.0.join(OLD_ID), tmp.0.join(NEW_ID));
        fs::create_dir_all(&old).unwrap();
        fs::write(old.join("settings.json"), "old").unwrap();
        fs::create_dir_all(&new).unwrap();
        fs::write(new.join("settings.json"), "new").unwrap();

        assert!(!migrate_dir(&old, &new).unwrap());
        assert_eq!(fs::read_to_string(new.join("settings.json")).unwrap(), "new");
        assert_eq!(fs::read_to_string(old.join("settings.json")).unwrap(), "old");
    }

    #[test]
    fn does_nothing_when_neither_exists() {
        let tmp = TempDir::new("neither");
        let (old, new) = (tmp.0.join(OLD_ID), tmp.0.join(NEW_ID));

        assert!(!migrate_dir(&old, &new).unwrap());
        assert!(!new.exists());
        assert!(!old.exists());
    }

    #[test]
    fn skips_webkit_caches() {
        let tmp = TempDir::new("caches");
        let (old, new) = (tmp.0.join(OLD_ID), tmp.0.join(NEW_ID));
        fs::create_dir_all(old.join("WebKitCache/Version 16")).unwrap();
        fs::create_dir_all(old.join("CacheStorage")).unwrap();
        fs::create_dir_all(old.join("storage/CacheStorage")).unwrap();
        fs::write(old.join("storage/CacheStorage/site"), "data").unwrap();

        assert!(migrate_dir(&old, &new).unwrap());
        assert!(new.join("storage/CacheStorage/site").exists(), "only top-level caches are skipped");
        assert!(!new.join("WebKitCache").exists());
        assert!(!new.join("CacheStorage").exists());
    }

    #[test]
    fn xdg_base_uses_absolute_value_or_falls_back_to_home() {
        let home = Path::new("/home/u");
        assert_eq!(xdg_base(Some("/xdg/cfg".into()), Some(home), ".config"), Some(PathBuf::from("/xdg/cfg")));
        assert_eq!(xdg_base(None, Some(home), ".config"), Some(PathBuf::from("/home/u/.config")));
        assert_eq!(xdg_base(Some("".into()), Some(home), ".local/share"), Some(PathBuf::from("/home/u/.local/share")));
        assert_eq!(xdg_base(Some("relative".into()), Some(home), ".config"), Some(PathBuf::from("/home/u/.config")));
        assert_eq!(xdg_base(None, None, ".config"), None);
    }
}
