{ lib, stdenv, cmake, ninja, qt6 }:

stdenv.mkDerivation {
  pname = "hf-shell";
  version = "0.1.0";
  src = ./.;
  nativeBuildInputs = [ cmake ninja qt6.wrapQtAppsHook ];
  buildInputs = [ qt6.qtbase qt6.qtdeclarative ];
  cmakeGenerator = "Ninja";
  meta = {
    description = "Initial Qt/QML desktop shell for HogarOS";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
  };
}
