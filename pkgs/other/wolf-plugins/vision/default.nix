{
  stdenv,
  fetchFromGitLab,
  eigen_3_4_0,
  opencv4,
  wolf-core,
  cmake,
}:
stdenv.mkDerivation {
  pname = "vision";
  version = "0.1.0";
  src = fetchFromGitLab {
    domain = "gitlab.iri.upc.edu";
    owner = "mobile_robotics/wolf_projects/wolf_lib/plugins";
    repo = "vision";
    rev = "57fb177aaa6608e9e75dc768bd0678404d4541fc";
    hash = "sha256-owAHi19eXX6TN7T3rt6YWb2R1L/EtSSYqpSYWSTzBKo=";
  };

  hardeningDisable = [ "all" ];

  preConfigure = ''
    cmakeFlagsArray+=( -DCMAKE_CXX_FLAGS="-O2 -mtune=icelake-client" -DBUILD_TESTS=OFF)
  '';
  nativeBuildInputs = [
    cmake
  ];
  buildInputs = [
    wolf-core
    eigen_3_4_0
    opencv4
  ];

}
