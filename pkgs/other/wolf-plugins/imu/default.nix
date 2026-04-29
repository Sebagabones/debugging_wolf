{
  stdenv,
  fetchFromGitLab,
  eigen_3_4_0,
  wolf-core,
  cmake,
}:

stdenv.mkDerivation {
  pname = "imu";
  version = "0.1.0";
  src = fetchFromGitLab {
    domain = "gitlab.iri.upc.edu";
    owner = "mobile_robotics/wolf_projects/wolf_lib/plugins";
    repo = "imu";
    rev = "4c22c9c4ce385034b7ef90f292b388908d75bf26";
    hash = "sha256-O46NNDMilOd6Co+gi51ID3IDul4sFl+CR0py9yr78AA=";
  };

  hardeningDisable = [ "all" ];

  preConfigure = ''
    cmakeFlagsArray+=( -DCMAKE_CXX_FLAGS="-O2 -mtune=icelake-client" -DBUILD_TESTS=OFF)
  '';
  nativeBuildInputs = [
    cmake
    wolf-core
    eigen_3_4_0

  ];

}
