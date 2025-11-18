#################################################################################################
############################## Analysis of Results  #############################################
#################################################################################################

library(tidyverse)

#Passed arguments
args = commandArgs(trailingOnly = T)

s = 1
rho.val = as.numeric(args[1])
rho.val = 0.5
cens.val = as.numeric(args[2])
cens.val = 40
n.val = as.numeric(args[3])
n.val = 250
sims = 1000

path = "C:/Users/Daniela PC/Downloads/results-all"
results_all = vector("list", sims)

for(sim.val in 1:sims){
  name = paste0("rho_",rho.val,"_cens_",cens.val,"_n_",n.val,"_sim_",sim.val,".RData")
  load(paste0(path,"/",name)) 
  results_all[[sim.val]] <- results}

#save.name = paste0("/home/dangulo/dabrowska-variance/results/s",s,"_corr_",rho.val,"_cens_",cens.val,"_n_",n.val,".RData")
save.name = paste0("C:/Users/Daniela PC/Downloads/s",s,"_corr_",rho.val,"_cens_",cens.val,"_n_",n.val,".RData")
save(results_all, file = save.name)

