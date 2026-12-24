#!/usr/bin/bash
# SPDX-FileCopyrightText: 2026 Utaka Mantani
# SPDX-License-Identifier: BSD-3-Clause

ng () {
    echo ${1} 行目のテスト失敗
    res=1
}

res=0

### NORMAL INPUT ###
out=$(echo "大腿骨" | ./bones_translator)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "femur" ] || ng "$LINENO"

out=$(echo "中手骨" | ./bones_translator)
[ "${out}" = 0 ] || ng "$LINENO"
[ "${out}" = "metacarpal" ] || ng "$LINENO"

out=$(printf "大腿骨\n大腿骨\n" | ./bones_translator --count)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "femur 2" ] || ng "$LINENO"

### STRANGE INPUT ###
out=$(printf '' | ./bones_translator)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(printf '' | ./bones_translator --count)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo "大腿骨" | ./bones_translator --unknown)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

[ "${res}" = 0 ] && echo OK
exit $res
