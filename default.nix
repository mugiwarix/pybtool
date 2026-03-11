{ pkgs ? import <nixpkgs> {} }:

pkgs.python3Packages.buildPythonPackage {
  pname = "pybtool";
  version = "0.0.1";
  pyproject = true;
  src = ./.;

  build-system = with pkgs.python3Packages; [
    setuptools
    wheel
  ];

  propagatedBuildInputs = with pkgs.python3Packages; [
    scapy
    cryptography
  ];

  pythonRemoveDeps = [ "asyncio" ];

  pythonImportsCheck = [ "pybtool" ];

  meta = with pkgs.lib; {
    description = "TODO";
    license = licenses.mit;
  };
}
