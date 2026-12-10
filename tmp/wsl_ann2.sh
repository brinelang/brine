cd ~/blw
perf annotate -i /tmp/pn.data --stdio -s main__main 2>/dev/null | grep -E "^\s+[0-9.]+ :\s+(4f[0-9a-f]{2}|50[0-9a-f]{2}|51[0-9a-f]{2}|52[0-9a-f]{2}|53[0-9a-f]{2}):" 
