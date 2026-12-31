# package.nix for "pil-git-scripts"
# based on following templates:
# - pkgs/by-name/sc/scli/package.nix
# - pkgs/by-name/wa/waagent/package.nix
{
  lib,
  stdenv,
  fetchFromGitHub,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "pil-git-scripts";
  version = "0.99.2";

  src = fetchFromGitHub {
    owner = "hpaluch-pil";
    repo = "pil-git-scripts";
    rev = "5f264ed4c5abd9ebfea59ed2f00cba3f0b58555e";
    hash = "sha256-R8VKE5jzw19On+3hbbmLKhcXB0R9wavlG27Ws6lTa0w=";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall

    patchShebangs scripts/*.sh
    mkdir -p $out/bin
    cp scripts/*.sh $out/bin

    runHook postInstall
  '';

  meta = {
    homepage = "https://github.com/hpaluch-pil/pil-git-scripts";
    description = "Set of Git scripts that I use at work";
    license = lib.licenses.mit;
    platforms = lib.platforms.unix;
  };
})
