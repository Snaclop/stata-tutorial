version 17
set more off
* list：查看观测内容
sysuse auto, clear
list make price mpg in 1/5, noobs
list make rep78 if missing(rep78), noobs
