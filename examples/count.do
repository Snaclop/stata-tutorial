version 17
set more off
* count：统计观测数量
sysuse auto, clear
count
count if missing(rep78)
count if foreign == 1
