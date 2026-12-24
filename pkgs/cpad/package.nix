{ version
, src
, lib
, stdenv
, cjson
, libevdev
, pkg-config
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "cpad";
  inherit version src;

  strictDeps = true;

  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
    cjson
    libevdev
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    install -m755 out/cpad $out/bin/cpad

    runHook postInstall
  '';

  meta = with lib; {
    description = "A C based client for a DIY macropad";
    homepage = "https://github.com/PassiveLemon/cpad";
    changelog = "https://github.com/PassiveLemon/cpad/releases/tag/${finalAttrs.version}";
    license = licenses.gpl3;
    maintainers = with maintainers; [ passivelemon ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "cpad";
  };
})

