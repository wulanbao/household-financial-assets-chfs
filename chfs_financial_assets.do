use "data/chfs2019_master_202112.dta"
merge 1:1 hhid pline using "data/chfs2019_ind_202112.dta"

* Data Cleaning Step
* 1. Construct Variables
gen age=2019-a2005
drop if age<18
gen city = (rural == 0)
gen educ_level=(a2012>6)
gen basicon=equipment_con+food_con+clothing_con
gen pct_basicon=basicon/total_consump

* 2. Drop missing
drop if fina_asset == . | hhwage_inc == . | age == . | pct_basicon == .

* 3. Summary statistics
sum fina_asset age hhwage_inc pct_basicon educ_level city

gen ln_hhwage_inc = ln(hhwage_inc + 1)
gen ln_fina_asset = ln(fina_asset + 1)
histogram ln_hhwage_inc, normal title("Log Household Wage Income")
histogram ln_fina_asset, normal title("Log Financial Assets")

save "data/chfs2019_merged.dta", replace

* Running Regressions
* 1. Baseline OLS
reg fina_asset hhwage_inc age pct_basicon
* Multicollinearity test
estat vif
* Ramsey RESET test
estat ovtest

* 2. log-transformed model
reg ln_fina_asset ln_hhwage_inc age pct_basicon
estat vif
estat ovtest

* 3. quadratic terms
gen ln_hhwage_inc_sq = ln_hhwage_inc^2
gen age_sq = age^2

reg ln_fina_asset ln_hhwage_inc ln_hhwage_inc_sq age age_sq pct_basicon
estat vif
estat ovtest
test ln_hhwage_inc_sq age_sq

* 4. qubic terms
gen ln_hhwage_inc_cu = ln_hhwage_inc^3 
gen age_cu = age^3

regress ln_fina_asset ln_hhwage_inc ln_hhwage_inc_sq ln_hhwage_inc_cu age age_sq age_cu pct_basicon 
estat vif
estat ovtest 
test ln_hhwage_inc_cu age_cu

* 5. Add dummies
reg ln_fina_asset ln_hhwage_inc ln_hhwage_inc_sq age age_sq pct_basicon city educ_level
estat vif
estat ovtest

* 6. Interaction terms
gen educ_lninc = educ_level * ln_hhwage_inc
gen educ_age = educ_level * age
gen educ_agesq = educ_level * age_sq
gen educ_basicon = educ_level * pct_basicon

reg ln_fina_asset ln_hhwage_inc ln_hhwage_inc_sq age age_sq pct_basicon city educ_level educ_lninc educ_age educ_agesq educ_basicon

* joint significance of interactions
test educ_lninc educ_age educ_agesq educ_basicon

* 7.final selected model
reg ln_fina_asset ln_hhwage_inc ln_hhwage_inc_sq age age_sq pct_basicon city educ_level educ_lninc
estat vif
estat ovtest

* 8. Heteroskedasticity
estat hettest
estat imtest, white

* 9. robust standard errors
reg ln_fina_asset ln_hhwage_inc ln_hhwage_inc_sq age age_sq pct_basicon city educ_level educ_lninc, robust
