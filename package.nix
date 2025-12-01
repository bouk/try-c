{ stdenv
, gcc
, gnumake
, lib
}:

stdenv.mkDerivation {
  pname = "try";
  version = builtins.replaceStrings ["\n"] [""] (builtins.readFile ./VERSION);

  src = ./.;

  nativeBuildInputs = [
    gcc
    gnumake
  ];

  buildPhase = ''
    make
  '';

  installPhase = ''
    mkdir -p $out/bin
    cp dist/try $out/bin/
  '';

  meta = with lib; {
    description = "Fresh directories for every vibe - C implementation";
    homepage = "https://github.com/tobi/try-c";
    license = licenses.mit;
    maintainers = [ ];
    platforms = platforms.unix;
  };
}
