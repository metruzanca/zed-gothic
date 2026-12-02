use zed_extension_api as zed;

struct GothicExtension;

impl zed::Extension for GothicExtension {
    fn new() -> Self {
        Self
    }

    fn language_server_command(
        &mut self,
        _language_server_id: &zed::LanguageServerId,
        worktree: &zed::Worktree,
    ) -> zed::Result<zed::Command> {
        if let Some(path) = worktree.which("gothic") {
            return Ok(zed::Command {
                command: path,
                args: vec!["lsp".to_string()],
                env: Default::default(),
            });
        }
        Err(
            "gothic was not found in PATH. Install it with `go install github.com/metruzanca/gothic/cmd/gothic@latest`."
                .to_string(),
        )
    }
}

zed::register_extension!(GothicExtension);
