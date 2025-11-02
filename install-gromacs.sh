sbatch << 'EOF'
#!/bin/bash -x
#SBATCH --job-name=Gromacs-Install
#SBATCH --nodes=1
#SBATCH --time=01:00:00
#SBATCH --partition=gpu

location=$(pwd)
gromacs_version="gromacs-2025.3-sycl"

cd $gromacs_version
mkdir -p bin
sh ./build-adaptivecpp.sh
sh ./build-gromacs.sh
sh ./generate-gromacs-modulefile.sh

set +x
echo ""
echo "To add the newly build gromacs to 'modules avail' run"
echo ""
echo "'module use --append $location/$gromacs_version/modulefiles/'"
echo ""
echo "or add it to your ~/.bashrc to always have it available."
EOF
