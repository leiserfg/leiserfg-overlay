{
  lib,
  rustPlatform,
  makeWrapper,
  version,
  src,
  zword,
  libGL,
  libglvnd,
  libxkbcommon,
  wayland,
  fontconfig,
  libx11,
  libxcursor,
  libxi,
  libxrandr,
}:
rustPlatform.buildRustPackage {
  pname = "zword-gui";
  inherit version src;

  cargoRoot = "gui";
  cargoHash = "sha256-hFq+e/hAckBTs5i6C2BqcHKOGFnJIYxxIjg5chU00C8=";
  cargoBuildFlags = [
    "--manifest-path=gui/Cargo.toml"
    "--target-dir=target"
    "--bin"
    "zword-gui"
  ];
  # The process-lifecycle tests and host-absolute-path test need privileges or
  # filesystem layout that the Nix sandbox does not provide.
  cargoTestFlags = [
    "--manifest-path=gui/Cargo.toml"
    "--target-dir=target"
    "--lib"
    "--"
    "--skip"
    "mcp::client::tests::a_process_stops_with_the_default_grace"
    "--skip"
    "mcp::client::tests::a_stop_kills_a_server_that_stays"
    "--skip"
    "mcp::client::tests::a_stop_lets_the_server_exit_by_itself"
    "--skip"
    "mcp::client::tests::background_stop_returns_now_and_reaps_later"
    "--skip"
    "mcp::client::tests::reaping_an_ended_server_makes_it_not_alive"
    "--skip"
    "views::settings::tests::command_line_paths_show_with_the_override_note"
  ];

  nativeBuildInputs = [makeWrapper];

  postInstall = ''
    wrapProgram $out/bin/zword-gui \
      --prefix PATH : ${lib.makeBinPath [zword]} \
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
      libGL
      libglvnd
      libxkbcommon
      wayland
      fontconfig
      libx11
      libxcursor
      libxi
      libxrandr
    ]}
  '';

  meta = {
    description = "Desktop client for zword-mcp";
    homepage = "https://github.com/sai2fast/zword";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [drupol];
    mainProgram = "zword-gui";
    platforms = lib.platforms.linux;
  };
}
