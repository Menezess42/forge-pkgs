{ pkgs }:

pkgs.python313Packages.buildPythonPackage {
  pname = "python-bcb";
  version = "0.3.4";
  src = pkgs.fetchFromGitHub {
    owner = "wilsonfreitas";
    repo = "python-bcb";
    rev = "739445ed7daf1b58181ee601520abff1556bbde4";
    sha256 = "sha256-eIjdpSUibl1Lr5nDToHEXPe+t5/5p3aTFjDuiGH3O08=";
  };
  format = "pyproject";
  nativeBuildInputs = with pkgs.python313Packages; [ poetry-core ];
  propagatedBuildInputs = with pkgs.python313Packages; [
    httpx lxml pandas typing-extensions
  ];
  doCheck = false;
  pythonImportsCheck = [ "bcb" ];
}
