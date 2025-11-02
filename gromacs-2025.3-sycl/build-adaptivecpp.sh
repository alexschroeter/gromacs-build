name=adaptivecpp-rocm631
location=$(pwd)

git clone https://github.com/AdaptiveCpp/AdaptiveCpp $name
cd $name
git checkout v25.02.0

module purge
module load mpi/openmpi/5.0.5-rocm ucx/1.17.0

mkdir build
cd build
cmake .. -DCMAKE_C_COMPILER=${ROCM_PATH}/llvm/bin/clang \
         -DCMAKE_CXX_COMPILER=${ROCM_PATH}/llvm/bin/clang++ \
         -DLLVM_DIR=${ROCM_PATH}/llvm/lib/cmake/llvm/ \
         -DACPP_COMPILER_FEATURE_PROFILE=minimal \
	 -DDEFAULT_TARGETS="hip:gfx90a" \
	 -DCMAKE_INSTALL_PREFIX="$location/bin/$name/"

make -j
make install

