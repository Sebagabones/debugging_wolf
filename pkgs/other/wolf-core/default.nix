{
  stdenv,
  fetchFromGitHub,
  cmake,
  ceres-solver,
  eigen_3_4_0,
  spdlog,
  yaml-cpp,
  yaml-schema-cpp,
  boost,
}:

stdenv.mkDerivation {
  pname = "wolf-core";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "Sebagabones";
    repo = "wolf";
    rev = "56f3d32b733a67529b06844cb0e5c86d141b2c5f";
    hash = "sha256-Qliyu+NvMfeMVqWHnHpc2sA+dF6LivffwjhbhX4SbGE=";
  };

  hardeningDisable = [ "all" ];

  # -DCMAKE_CXX_FLAGS="-O2 -march=x86-64-v3 -mtune=icelake-client  -funroll-loops -fprefetch-loop-arrays"
  preConfigure = ''
    cmakeFlagsArray+=(-DCMAKE_CXX_FLAGS="-O2 -mtune=icelake-client"  -DBUILD_TESTS=OFF )
  '';
  nativeBuildInputs = [
    cmake
    spdlog
    boost
  ];
  propagatedBuildInputs = [
    ceres-solver
    spdlog
    yaml-cpp
    yaml-schema-cpp
  ];
}
