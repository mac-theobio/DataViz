library(readr)
library(dplyr)
library(shellpipes)
rpcall("smoke.Rout smoke.R data/fev.csv")

smoke <- csvRead() %>% rename(smoking=smoke)

rdsSave(smoke)
