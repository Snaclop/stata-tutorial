version 17
set more off
* tostring：数值转为字符串
sysuse auto, clear
tostring price, generate(price_text)
describe price price_text
list make price price_text in 1/5, noobs
destring price_text, generate(price_back)
count if price != price_back
