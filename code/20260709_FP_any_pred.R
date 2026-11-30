# Code for custom forest plots of adjusted rate ratios comparing levels of steroid exposure
# Stephanie Lax

#if (!require("forestplot")){ install.packages("meta")} # needed for any meta-analyses
library(forestplot)
#if (!require("tidyverse")){ install.packages("tidyverse")} # needed for general data management
library(tidyverse)

# Code to import from single MS Excel sheet
example_data <- read.csv("20260702_Combined_dose_outcomes.csv")
# also 20260702_Combined_period_outcomes.csv

example_data1 <- example_data %>%
  filter(ARR != "-") %>%
  mutate(ARR2 = ARR) %>%
  separate_wider_delim(ARR2, " ", names = c("RR", "Lower", "Upper")) %>% 
  mutate(RR=as.numeric(RR),
         Lower=as.numeric(str_remove_all(Lower, "\\(|\\,")),
         Upper=as.numeric(str_remove_all(Upper, "\\)")))

new_row <- example_data[27,] %>%
  mutate(ARR="-",
         RR=NA,
         Lower=NA,
         Upper=NA)
  
insert_after <- 26

example_data2 <- bind_rows(
  slice(example_data1, 1:insert_after),
  new_row,
  slice(example_data1, (insert_after + 1):n())
)

data <- example_data2 %>%
  mutate(Category_num = case_when(
    Category == "General" ~ 1,
    Category == "Infections" ~ 2,
    Category == "CVD" ~ 3,
    Category == "Bone complications" ~ 4,
    Category == "Eye complications" ~ 5
  ),
  Summary = FALSE,
  Order = if_else(Strength == "High", 2, 3),
  Outcome_num = as.numeric(as.factor(Outcome)) + 2,
  Outcome = if_else(Strength == "High", Outcome, NA)) 

data_groups <- data %>%
  group_by(Category) %>%
  mutate(Outcome = Category,
         Outcome_num = 1,
         Strength = if_else(Category == "General", "Dose", NA),
         Events.E = NA,
         Total.E = NA,
         Events.U = NA,
         Total.U = NA,
         ARR = if_else(Category == "General", "ARR (95% CI)", NA),
         RR = NA,
         Lower = NA,
         Upper = NA,
         Summary = TRUE,
         Order = 1) %>%
  distinct(.keep_all = TRUE)

data_gaps <- data %>%
  group_by(Category) %>%
  mutate(Outcome = NA,
         Outcome_num = 0, 
         Strength = NA,
         Events.E = NA,
         Total.E = NA,
         Events.U = NA,
         Total.U = NA,
         ARR = NA,
         RR = NA,
         Lower = NA,
         Upper = NA,
         Summary = FALSE,
         Order = 0) %>%
  distinct(.keep_all = TRUE) %>%
  ungroup() %>%
  mutate(Category = NA)

data <- rbind(data, data_groups, data_gaps) %>%
  arrange(Category_num, Outcome_num, Order, RR) %>%
  mutate(Outcome_num = NA,
         Category_num = NA, 
         Order = NA)

data_to_plot <- 
  structure(list(
    mean  = data$RR, 
    lower = data$Lower,
    upper = data$Upper),
    .Names = c("ARR", "Lower", "Upper"), 
    row.names = c(NA, -46L), # increase if adding more lines/if you get the following error In omit | x :
    #longer object length is not a multiple of shorter object length
    class = "data.frame")

text <-cbind(
  c(data$Outcome), # position 1
  c(data$Strength), 
  c(data$ARR)) # position 4 if FP is subsequently position 3

forestplot(text, 
           data_to_plot,
           graph.pos = 3,
           is.summary=data$Summary,
           hrzl_lines = list(
             "3" = gpar(col = "grey95", lwd = 1),
             "5" = gpar(col = "grey95", lwd = 1),
             "7" = gpar(col = "grey95", lwd = 1),
             "9" = gpar(col = "grey95", lwd = 1),
             "11" = gpar(col = "grey95", lwd = 1),
             "13" = gpar(col = "grey95", lwd = 1),
             "15" = gpar(col = "grey95", lwd = 1),
             "17" = gpar(col = "grey95", lwd = 1),
             "19" = gpar(col = "grey95", lwd = 1),
             "21" = gpar(col = "grey95", lwd = 1),
             "23" = gpar(col = "grey95", lwd = 1),
             "25" = gpar(col = "grey95", lwd = 1),
             "27" = gpar(col = "grey95", lwd = 1),
             "29" = gpar(col = "grey95", lwd = 1),
             "31" = gpar(col = "grey95", lwd = 1),
             "33" = gpar(col = "grey95", lwd = 1),
             "35" = gpar(col = "grey95", lwd = 1),
             "37" = gpar(col = "grey95", lwd = 1),
             "39" = gpar(col = "grey95", lwd = 1),
             "41" = gpar(col = "grey95", lwd = 1),
             "43" = gpar(col = "grey95", lwd = 1),
             "45" = gpar(col = "grey95", lwd = 1)
           ),
           xlog=TRUE,
          # title = "Outcomes suggestive of steroid toxicity in people exposed to steroids versus no exposure",
           xlab = "Increasing association with prednisolone \U2192",
           new_page = TRUE)

sessionInfo() # 4.5.1
