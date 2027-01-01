{
  lib,
  rustPlatform,
  version,
  src,
  versionCheckHook,
  nix-update-script,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "zword";
  inherit version src;
  __structuredAttrs = true;

  cargoHash = "sha256-k+db2Hfhop+Lo/6zfBo2kHyFaYZ2XPkx38lO1fUCZlY=";

  cargoBuildFlags = [
    "--bin"
    "zword"
    "--bin"
    "zword-mcp"
  ];

  # Full test suite compiles a 5896-test lib harness + 114 integration
  # test binaries, and path-trust tests fail in the Nix Linux sandbox
  # where `/` is owned by overflowuid (65534).
  cargoTestFlags = [
    "--test"
    "cli"
    "--test"
    "cli_entry"
  ];

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "The reverse engineering engine built for AI agents. Decompile whole binaries in seconds; every answer is backed by the original bytes";
    homepage = "https://github.com/sai2fast/zword";
    changelog = "https://github.com/sai2fast/zword/blob/v${finalAttrs.version}/CHANGELOG.md";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ drupol ];
    mainProgram = "zword";
  };
})
