version 17
set more off
* replace：修改已有变量
sysuse auto, clear
generate double rep78new = rep78
summarize rep78
replace rep78new = r(mean) if missing(rep78new)
list make rep78 rep78new if missing(rep78), noobs
summarize rep78 rep78new
