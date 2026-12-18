version 17
set more off
* codebook：检查变量取值
sysuse auto, clear
codebook make price rep78 foreign
codebook price mpg rep78, compact
