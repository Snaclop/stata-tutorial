version 17
set more off
* duplicates 与 isid：检查重复与唯一标识
use "auto-duplicates.dta", clear
duplicates report
capture noisily isid make
duplicates examples make
duplicates list make
duplicates tag make price foreign, generate(duplicate_count)
list, noobs
duplicates drop
isid make
count
