cd ~/bl
./brine test tests/integration.br 2>&1 | grep -E "FAILED|panic|test result|kernels"
