###############################################
## Installation Instructions for GRN session ##
###############################################

#Note that this only runs in R 4.2.4 and Rtools 4.2



#:::::::::::::::::: EXERCISE 1 :::::::::::::::::::::::

install.packages("dplyr")
install.packages("BiocManager")
install.packages("pak")


BiocManager::install(version = "3.16", update = TRUE, ask = FALSE)
BiocManager::install("org.Dr.eg.db")
BiocManager::install("GenomicRanges")
BiocManager::install("IRanges")
BiocManager::install("GenomeInfoDb")

 pak::pkg_install(c("bioc::rGREAT"))

#:::::::::::::::::: EXERCISE 2 :::::::::::::::::::::::


## 1) arrow with support for compressed zstd files
Sys.setenv(ARROW_WITH_ZSTD="ON")
install.packages("arrow", type="source") # takes A LOT OF TIME
######

    Sys.setenv(
    NOT_CRAN = "true",
    LIBARROW_BINARY = "true",
    LIBARROW_BUILD = "false",
    ARROW_R_DEV = "true"
    )

    install.packages(
    "arrow",
    repos = "https://cloud.r-project.org"
    )


## 2) Installation of all SCENIC dependencies
install.packages("remotes")
remotes::install_version("feather", version = "0.3.5", repos = "https://cloud.r-project.org")

# GENIE3, AUCell, RcisTarget from GitHub

pak::pkg_install(c(
  "bioc::AUCell",
  "bioc::RcisTarget",
  "bioc::GENIE3"))

# Install minimal required packages

install.packages("doRNG")
install.packages("doParallel")
install.packages("pheatmap")
install.packages("igraph")
install.packages("ggraph")
install.packages("readr")
install.packages("ggplot2")

#:::::::: LOAD EVERYTHING ::::::::::
library(GenomicRanges)
library(IRanges)
library(rGREAT)
library(GenomeInfoDb)
library(ggplot2)

library(doRNG)
library(doParallel)
library(AUCell);      packageVersion("AUCell")
library(GENIE3);      packageVersion("GENIE3")
library(RcisTarget); packageVersion("RcisTarget")
library(pheatmap)
library(dplyr)
library(data.table)
library(readr)


