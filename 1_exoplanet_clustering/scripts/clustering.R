
# Importing processed data

ea = read.csv("/Users/sinaiuribe/Documents/5PROJEKTE/stats-modelling/1_exoplanet_clustering/data/processed/processed_nasa_exoplanet_archive.csv")

# EDA: Pairs plot logaritmising columns

ea[,3:5] <- log(ea[,3:5])

pairs(ea[,3:5], na.omit=TRUE)

# We see a slight positive correlation between the planets with a bigger radius,
# which seem to have a bigger mass in average. There is also, but less strongly,
# a soft positive correlation between the orbiting period and the mass.

# EDA: Boxplot

boxplot(ea[,3:5], na.omit=TRUE)

q3 <- quantile(ea$pl_orbper, probs = 0.75, na.rm = TRUE)
q1 <- quantile(ea$pl_orbper, probs = 0.25, na.rm = TRUE)
iqa <- (q3-q1) * 1.5
l1 <- length(ea$pl_orbper[ea$pl_orbper >= iqa])
l2 <- length(ea$pl_orbper)
ratiol <- (l1/l2)*100
ratiol

# About 33 % of planets have a larger planet orbit time, than the iqa.

ea_pl_orb_clean <- na.omit(ea$pl_orbper)
ea_pl_rade_clean <- na.omit(ea$pl_rade)

hc <- hclust(dist(c(ea_pl_orb_clean, ea_pl_rade_clean)), method="ward.D")
dend <- as.dendrogram(hc)
plot(dend)

#str(dend) Do not run it!
