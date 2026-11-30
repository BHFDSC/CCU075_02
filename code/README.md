Analysis and curation code related to the analysis conducted for this project.

Code from the previous project (CCU075_01), on which much of the cohort curation is based, are located at https://github.com/BHFDSC/CCU075_01/code.

# Databricks notebooks

01_archive_date_assessment - lists the archive dates of datasets

02_load_datasets – loads datasets archived on a specific date

03_add_most_recent_death – updates the mortality data to the TAK cohort

04_a_extract_LSOA11_hes_apc_pandemic – extracts LSOA11 from HES APC for the TAK cohort at the closest date prior to 11th March 2020

04_b_extract_LSOA11_hes_op_pandemic – extracts LSOA11 from HES OP for the TAK cohort at the closest date prior to 11th March 2020

04_c_union_LSOA_apc_op – combines LSOAs from HES APC and OP for the TAK cohort

05_is_in_gdppr? – determines who in the TAK cohort has records in GDPPR

06_tretspef_410_HESOP – determines who in the TAK cohort has had more than one rheumatology outpatient appointment

07_preprocess_PMEDS – preprocesses primary care medications by applying basic quality controls

08_pmeds_test – extracts prednisolone prescriptions

D01-create-table-directory

D02-data_checks

D03-events_outcomes_and_baseline

D04-measurement-values

D05-CCU075_HbA1c

hds_functions

parameters

project_config

# R scripts

## Cohort creation

20251110_SJL_Updated_TAK_cohort.Rmd (CONSORT)

20260123_SJL_TAK_cohort_ in_GDPPR.Rmd

20260123_SJL_Updated_TAK_cohort.Rmd

20260211_SJL_TAK_cohort_dates.Rmd

## Denominator data

20260318_SJL_TAK_denominators.Rmd

20260331_SJL_GDPPR_denominators.Rmd

20260610_SJL_TAK_New_cases_denominators.Rmd

20260625_BMI_denominators.Rmd

## Prescription data

20260211_SJL_TAK_cohort_with_prescriptions.Rmd – exploring, cleaning and reshaping of prednisolone prescription data

20260211_SJL_TAK_cohort_prescriptions.Rmd – generating changes from treated to untreated

20260212_ SJL_TAK_prescriptions_by_demographics – analysis of steroid exposure by demographics

20260616_SJL_TAK_prescriptions_by_demographics_extra.Rmd – breaks down exposure by year since diagnosis

20260910_SJL_Withdrawals.Rmd – months of follow up, exposure, and high PED

20260924_SJL_Withdrawals.Rmd – analysis of steroid withdrawals (>= 6m with overlap not permitted between time periods)

20260924_SJL_Withdrawals_comparison.Rmd – gets counts before and after 2 years post-diagnosis for statistical testing

20260921_Exposure_postSDE.Rmd – computes crude rates of high prednisolone exposure and rate ratios from rounded counts

20260915_Prescriptions_by_demographics_postSDE_v2 – computes crude rates of prednisolone withdrawal and rate ratios from rounded counts

20260911_SJL_TAK_exposure_SA

## Outcome data

### Deaths

20260316_SJL_TAK_mortality.Rmd

20260324_SJL_TAK_mortality_by_period.Rmd

20260422_Deaths_postSDE.Rmd

20260911_SJL_TAK_mortality_SA 

20260914_Deaths_postSDE_SA.Rmd

### Hospital admissions

20260914_SJL_TAK_Hospitalisations.Rmd

20260918_All_hospitalisations_postSDE.Rmd

### GP consultations

20260914_SJL_TAK_GP_visits

20260918_GP_visits_postSDE

### Infections

20260401_SJL_TAK_Infections.Rmd (Antibiotics)

20260916_SJL_TAK_Infections.Rmd (Hospitalisations due to infection)

20260409_Infections_postSDE.Rmd

20260917_Infections_postSDE.Rmd

### CVD

#### Hospitalisations

20260324_SJL_TAK_CVD_Hospitalisations.Rmd (generates number of cases experiencing events of each phenotype)

20260916_SJL_TAK_CVD_Hospitalisations.Rmd (analysis of rates of hospitalisations)

20260911_SJL_TAK_CVD_Hospitalisations_SA.Rmd (sensitivity analysis restricting to high confidence TAK cases)

20260917_CVD_hospitalisations_postSDE

#### Cases

20260610_SJL_TAK_CVD_events.Rmd

20260611_CVD_cases_postSDE.Rmd (prevalent)

20260611_CVD_cases_new_postSDE.Rmd (incident)

### Osteoporosis/fractures

#### Hospitalisations

20260409_SJL_TAK_Bone_Hospitalisations.Rmd (generates number of cases)

20260916_SJL_TAK_Bone_Hospitalisations. Rmd (analysis of rates of hospitalisations)

20260918_Bone_hospitalisations_postSDE.Rmd

#### Cases

20260610_SJL_Osteo_events.Rmd

20260611_osteo_cases_postSDE.Rmd (prevalent)

20260611_osteo_cases_new_postSDE.Rmd (incident)

### Eye complications

#### Hospitalisations

20260610_SJL_TAK_Eye_Hospitalisations.Rmd

20260611_Eye_events_postSDE.Rmd

#### Cases

20260610_Glaucoma_cases.Rmd

20260616_Glaucoma_cases_postSDE.Rmd (prevalent)

20260611_Glaucoma_cases_new_postSDE.Rmd (incident)

### Increasing BMI

20260624_BMI.Rmd

20260625_BMI_analyses.Rmd

20260630_increasing_BMI_postSDE.Rmd

### Worsening hypertension

20260626_BP.Rmd

20260626_BP_analyses.Rmd

20260630_worsening_hypertension_postSDE.Rmd

### Worsening glucose tolerance

20260623_HbA1c.Rmd

20260623_HbA1c_analyses.Rmd

20260630_worsening_glucose_tolerance_postSDE.Rmd

### Worsening lipid metabolism

20260629_LDL.Rmd

20260629_LDL_analyses.Rmd

20260630_worsening_cholesterol_postSDE.Rmd

## Summaries

20260903_All_outcomes.Rmd

20260904_All_outcomes_by_period.Rmd

20260709_FP_any_pred.R

20260709_FP_any_period.R
