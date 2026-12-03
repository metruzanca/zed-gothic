use zed::settings::LspSettings;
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
        if let Some(binary) = LspSettings::for_worktree("gothic", worktree)
            .ok()
            .and_then(|settings| settings.binary)
        {
            if let Some(path) = binary.path {
                return Ok(zed::Command {
                    command: path,
                    args: binary.arguments.unwrap_or_else(|| vec!["lsp".to_string()]),
                    env: binary.env.map(|env| env.into_iter().collect()).unwrap_or_default(),
                });
            }
        }

        if let Some(path) = worktree.which("gothic") {
            return Ok(zed::Command {
                command: path,
                args: vec!["lsp".to_string()],
                env: Default::default(),
            });
        }
        Err(
            "gothic was not found in PATH. Install it with `go install github.com/metruzanca/gothic/cmd/gothic@latest`, or set `lsp.gothic.binary.path` in Zed settings."
                .to_string(),
        )
    }
}

zed::register_extension!(GothicExtension);
