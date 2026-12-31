# package.nix for "clockres" tool (builds with cmake)
# this file is based on template nixpkgs/pkgs/by-name/si/sipp/package.nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "clockres";
  version = "0.2.0";

  src = fetchFromGitHub {
    owner = "hpaluch-pil";
    repo = "clockres";
    rev = "0c98ac187c78c454e12fae2412fa52433f1b9d23";
    hash = "sha256-ZpUCD+3Ylv44QMCa2rgPQMeMzwKEGoVQ1B8FtFmEw/8=";
  };

  cmakeFlags = [
    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
  ];

  nativeBuildInputs = [
    cmake
  ];

  meta = {
    homepage = "https://github.com/hpaluch-pil/clockres";
    description = "Tool to print OS clock resolution for clock_gettime(2) call";
    mainProgram = "clockres";
    license = lib.licenses.mit;
    platforms = lib.platforms.unix;
  };
})
