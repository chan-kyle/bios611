FROM rocker/verse:4.4.3

RUN install2.r --error --skipinstalled randomForest

WORKDIR /home/rstudio/project
