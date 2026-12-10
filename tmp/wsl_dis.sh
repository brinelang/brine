for e in "$@"; do echo "== $e"; objdump -d --no-show-raw-insn /tmp/$e | awk -v fn="<$FN>:" '$2==fn{f=1} f&&/^$/{exit} f' | cut -f2- | head -${N:-80}; done
