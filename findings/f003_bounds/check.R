out <- "findings/f003_bounds/results"
dir.create(out,recursive=TRUE,showWarnings=FALSE)
x <- read.csv("reproduction/published/sathe-clustering.csv")
# Between-group sum of squares for an omitted village of 20 and all
# remaining respondents is at most the total sum of squares.
n <- 20*x$villages_per_group
x$gap <- x$female-x$male
x$radius <- (pmax(x$sd_f,x$sd_m)+.005)*sqrt((n-1)*20/(n*(n-20)))
x$low <- x$gap-.01-x$radius
x$high <- x$gap+.01+x$radius
# Construct the extremal two-level sample and check its SD directly.
for (i in seq_len(nrow(x))) {
  y <- c(rep(-x$radius[i]*(n[i]-20)/20,20),rep(x$radius[i],n[i]-20))
  stopifnot(abs(mean(y))<1e-9,abs(sd(y)-max(x$sd_f[i],x$sd_m[i])-.005)<1e-9)
}
write.csv(x,file.path(out,"bounds.csv"),row.names=FALSE)
