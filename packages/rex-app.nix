{ lib, stdenvNoCC, fetchurl, undmg }:

stdenvNoCC.mkDerivation {
  pname = "rex-app";
  version = "stable";

  src = fetchurl {
    url = "https://blob.superlogical.com/download/rex-app/stable/latest.dmg";
    hash = "sha256-bDkZ7sG1zKglqY/LvMSTadlmOuCRzz7IHbShTUCkbb0=";
  };

  nativeBuildInputs = [ undmg ];
  sourceRoot = ".";

  dontStrip = true;
  dontFixup = true;

  installPhase = ''
    runHook preInstall

    app="$(find . -type d -name Rex.app -prune -print -quit)"
    test -n "$app"
    mkdir -p "$out/Applications"
    cp -R "$app" "$out/Applications/Rex.app"

    runHook postInstall
  '';

  meta = {
    description = "Rex terminal application";
    homepage = "https://www.superlogical.com/rex";
    license = lib.licenses.unfree;
    platforms = [ "aarch64-darwin" ];
  };
}
