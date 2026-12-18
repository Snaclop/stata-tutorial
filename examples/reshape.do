version 17
set more off
* reshape：长表与宽表互换
sysuse auto, clear
keep make price mpg
rename (price mpg) (valueprice valuempg)
list in 1/3, noobs
reshape long value, i(make) j(measure) string
list make measure value in 1/6, noobs
reshape wide value, i(make) j(measure) string
rename (valueprice valuempg) (price mpg)
list make price mpg in 1/3, noobs
count
