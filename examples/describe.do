version 17
set more off
* describe：查看数据与变量属性
sysuse auto, clear
describe
describe make price mpg, fullnames
describe, short
