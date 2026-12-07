#![cfg_attr(test, allow(clippy::panic, clippy::todo, clippy::unimplemented))]

/// Returns the application title used by the M00 skeleton.
pub fn app_title() -> &'static str {
    "Zinorexa"
}

/// Starts the Tauri application runtime.
#[cfg_attr(mobile, tauri::mobile_entry_point)]
pub fn run() {
    let builder = tauri::Builder::default();
    if let Err(error) = builder.run(tauri::generate_context!()) {
        eprintln!("error while running Zinorexa: {error}");
        std::process::exit(1);
    }
}

#[cfg(test)]
mod tests {
    use super::app_title;

    #[test]
    fn app_title_is_zinorexa() {
        let suffix = app_title()
            .strip_prefix("Zino")
            .expect("title should start with Zino");
        assert_eq!(suffix, "rexa");
    }
}
