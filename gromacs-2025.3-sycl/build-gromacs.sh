name=gromacs-sycl-rocm631
adaptivecpp=adaptivecpp-rocm631
location="$(pwd)"

module purge
module load mpi/openmpi/5.0.5-rocm ucx/1.17.0

git clone --branch v2025.3 https://github.com/gromacs/gromacs $name

cd $location/$name 
mkdir -p build_withoutmpi && cd build_withoutmpi
/home/compeng/schroeter/cmake/cmake-4.2.0-rc1-linux-x86_64/bin/cmake .. \
	-DCMAKE_C_COMPILER=${ROCM_PATH}/llvm/bin/clang \
	-DCMAKE_CXX_COMPILER=${ROCM_PATH}/llvm/bin/clang++ \
        -DGMX_GPU=SYCL \
	-DGMX_SYCL=ACPP \
	-DACPP_TARGETS='hip:gfx90a' \
	-Dadaptivecpp_DIR=/home/compeng/schroeter/bin/$adaptivecpp/lib/cmake/AdaptiveCpp/ \
	-Dhipsycl_DIR=/home/compeng/schroeter/bin/$adaptivecpp/lib/cmake/hipSYCL/ \
	-DCMAKE_INSTALL_PREFIX=$location/bin/$name
make -j
make install

cd $location/$name
mkdir -p build_withmpi && cd build_withmpi
/home/compeng/schroeter/cmake/cmake-4.2.0-rc1-linux-x86_64/bin/cmake .. \
        -DCMAKE_C_COMPILER=${ROCM_PATH}/llvm/bin/clang \
        -DCMAKE_CXX_COMPILER=${ROCM_PATH}/llvm/bin/clang++ \
        -DGMX_GPU=SYCL \
        -DGMX_SYCL=ACPP \
        -DACPP_TARGETS='hip:gfx90a' \
	-Dadaptivecpp_DIR=/home/compeng/schroeter/bin/$adaptivecpp/lib/cmake/AdaptiveCpp/ \
	-Dhipsycl_DIR=/home/compeng/schroeter/bin/$adaptivecpp/lib/cmake/hipSYCL/ \
	-DCMAKE_INSTALL_PREFIX=$location/bin/$name \
	-DGMX_MPI=on 
make -j
make install
