#!/bin/bash
location=$(pwd)

mkdir -p modulefiles
mkdir -p modulefiles/gromacs

cat > $location/modulefiles/gromacs/2025.3-gpu << EOF
#%Module1.0
##
## GROMACS modulefile
##
proc ModulesHelp { } {
    puts stderr "Loads GROMACS 2025.3 - molecular dynamics package"
    puts stderr ""
    puts stderr "GROMACS is a versatile package for molecular dynamics simulations"
    puts stderr "Website: http://www.gromacs.org"
}

module-whatis "GROMACS 2025.3 - Molecular dynamics simulation package"

# Define installation root
set root $location/bin/gromacs-sycl-rocm631
set version 2025.3

# Prerequisites - GROMACS typically needs these
conflict gromacs
prereq mpi/openmpi/5.0.5-rocm
prereq ucx/1.17.0

# Path modifications
prepend-path PATH \$root/bin
prepend-path LD_LIBRARY_PATH \$root/lib64
prepend-path LIBRARY_PATH \$root/lib64
prepend-path CPATH \$root/include
prepend-path PKG_CONFIG_PATH \$root/lib64/pkgconfig
prepend-path CMAKE_PREFIX_PATH \$root
prepend-path MANPATH \$root/share/man

# GROMACS-specific environment variables
setenv GROMACS_DIR \$root
setenv GMXBIN \$root/bin
setenv GMXLDLIB \$root/lib64
setenv GMXMAN \$root/share/man
setenv GMXDATA \$root/share/gromacs

# Display message when loading
if { [module-info mode load] } {
    puts stderr "GROMACS \$version loaded"
    puts stderr "Use 'gmx_mpi' command to run GROMACS tools"
    puts stderr "Example: gmx_mpi mdrun -h"
}
EOF

