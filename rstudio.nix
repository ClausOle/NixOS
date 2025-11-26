{ config, pkgs, ... }:
let
  rPackages = pkgs.rPackages;
in
{
  environment.systemPackages = with pkgs; [
    (rstudioWrapper.override {
      packages = with rPackages; [
        ggplot2
        tidyverse
        data_table
        dplyr
        fixest
        ineq
        stringr
        rebus
        lubridate
        timetk
        countrycode
        terra
        sf
        exactextractr
        jsonlite
        microbenchmark
        Deriv
        profvis
        workflows
        glmnet
        tidymodels
        ranger
        xgboost
        janitor
        csmaps
        fastDummies
        rpart
        rpart_plot
	osmdata #kart data for Oslo 
	ggmap #kart fra google
      	curl #for søking 
	here # for finding the directory
	csmaps #kart over Norge
      ];
    })
  
  ];
}

