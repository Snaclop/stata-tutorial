version 17
set more off
* generate：创建变量与 expression 表达式
sysuse auto, clear
generate double price_sq = price^2
generate byte repair_ok = cond(missing(rep78), ., rep78 >= 3)
generate byte selected = inlist(rep78, 1, 5) if !missing(rep78)
generate byte legal_mpg = inrange(mpg, 12, 41)
generate double mpg_clipped = clip(mpg, 18, 30)
list make rep78 repair_ok selected in 1/5, noobs
list make mpg legal_mpg mpg_clipped in 1/5, noobs
list make rep78 repair_ok if missing(rep78), noobs
