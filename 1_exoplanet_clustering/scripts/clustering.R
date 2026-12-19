
# Importing processed data

ea = read.csv("/Users/sinaiuribe/Documents/5PROJEKTE/stats-modelling/1_exoplanet_clustering/data/processed/processed_nasa_exoplanet_archive.csv")

# EDA: Pairs plot logaritmising columns

View(ea)
ea[,3:5] <- log(ea[,3:8])

pairs(ea[,3:8], na.omit=TRUE)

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

# Cleaning pl_orbper, pl_rade data and clustering using HC methods and k-means

d <- ea[!is.na(ea$pl_orbper) & !is.na(ea$pl_rade),]

x <- cbind(logP = d$pl_orbper,
           logR = d$pl_rade)
x <- scale(x)

par(mfrow = c(1,4))

for (i in c("ward.D2", "complete", "single")){
  hc1 <- hclust(dist(x), method=i)
  dend1 <- as.dendrogram(hc1)
  #plot(hc1, hang=-1, main="")
  #rect.hclust(hc1, k=4, border=2:5)
  d$cluster <- cutree(hc1, k=4)
  plot(d$pl_orbper, d$pl_rade, log="xy", col = d$cluster + 1, pch=19, cex=0.5,
       main = i, xlab = "Umlaufzeit [Tage]",
       ylab = "Radius [Erdradien]")
  abline(h = c(1.25, 2, 6), lty = 2)
}

set.seed(1)
cl <- kmeans(x, 4)
d$cluster_km <- cl$cluster

plot(d$pl_orbper, d$pl_rade, log="xy", col = d$cluster_km, pch=19, cex=0.5,
     main = "K-means", xlab = "Umlaufzeit [Tage]",
     ylab = "Radius [Erdradien]")
require(cluster)

par(mfrow = c(1,1))
si <- silhouette(d$cluster_km, dist(x))
plot(si)
View(d)

# Cluster 4 shows a high silhouette level of 0.62, which might indicate that the
# differences inbetween this group are not so big and that they are similar. 
# After checking 5 of them in the internet I confirm they belong to the type of
# exoplanets: Gas giant. (BD-14 3065 b, CoRoT-13 b, HAT-P-17 b, HATS-22 b,
# K2-107 b)

# Cluster 1 has level of 0.41, which is not a too accurate cluster, after
# checking 5 random taken exoplanets (K2-136 c, HD 15906 c, EPIC 206317286 c, 
# CoRoT-24 c, AU Mic b), I see that they are in between neptune-like planets and
# super earths.

# The clustering could be done with more variables, maybe then there is a better
# quality of clustering. I will try it with pl_mass also:

d <- ea[!is.na(ea$pl_orbper) & !is.na(ea$pl_rade) & !is.na(ea$pl_masse),]

x <- cbind(logP = d$pl_orbper,
           logR = d$pl_rade,
           logM = d$pl_masse)
x <- scale(x)

set.seed(1)
cl <- kmeans(x, 4)
d$cluster_km <- cl$cluster

plot(d$pl_orbper, d$pl_rade, log="xy", col = d$cluster_km, pch=19, cex=0.5,
     main = "K-means", xlab = "Umlaufzeit [Tage]",
     ylab = "Radius [Erdradien]")

par(mfrow = c(1,1))
si <- silhouette(d$cluster_km, dist(x))
plot(si)

# Quality goes down.

#str(dend) Do not run it!
