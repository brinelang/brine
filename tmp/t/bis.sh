# usage: bis.sh mod rem -> prints wrong count
cd /c/Users/konar/code/brine
BRINE_SSA=1 IFCSEL=$1:$2 tmp/t/bis.exe build compiler/dev_native.br -o tmp/t/dn_$1_$2.exe 2>tmp/t/ifc_$1_$2.txt >/dev/null
tmp/t/dn_$1_$2.exe -q 2>&1 | grep "lines checked"
