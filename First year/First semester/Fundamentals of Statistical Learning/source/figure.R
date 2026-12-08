# Illustrative figures for the FSL remedy notes on the expected value.
# Run from the project directory: Rscript figure.R
dir.create("images", showWarnings = FALSE)
blue <- "#246387"
orange <- "#B2562C"
ink <- "#343B42"
grid_col <- "#E0E3E5"

# A weightless rod with weights p(x_j): it balances at E(X).
draw_rod <- function(x, p, xlim, main) {
  m <- sum(x * p)
  plot(NA, xlim = xlim, ylim = c(-.12, max(p) * 1.18), axes = FALSE,
       xlab = "", ylab = "", main = main, cex.main = 1)
  segments(xlim[1], 0, xlim[2], 0, col = ink, lwd = 2.2)
  segments(x, 0, x, p, col = blue, lwd = 5, lend = 1)
  text(x, p, labels = format(p), pos = 3, cex = .8, col = blue)
  axis(1, at = x, pos = -.12, col = NA, col.ticks = NA, cex.axis = .8, line = -1)
  polygon(m + c(-.18, .18, 0) * diff(xlim) / 10, c(-.11, -.11, 0),
          col = orange, border = orange)
  text(m, -.11, bquote(E(X) == .(m)), pos = 4, cex = .8, col = orange, offset = .9)
}

pdf("assets/rod-discrete.pdf", width = 8, height = 2.1,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 2), mar = c(1.6, .8, 1.6, .8), cex = .85)
draw_rod(1:5, c(.10, .15, .25, .30, .20), c(.5, 5.5), "Five weights")
draw_rod(c(0, 10), c(.9, .1), c(-.5, 10.5), "The lottery")
dev.off()

# A continuous rod: the density is the mass per unit length.
# Gamma(2, 1): peak (mode) at 1, centre of mass (mean) at 2.
pdf("assets/rod-continuous.pdf", width = 4.6, height = 2.2,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.6, 3.4, .6, .6), mgp = c(1.6, .45, 0), las = 1, cex = .8)
xx <- seq(0, 9, length.out = 601)
yy <- dgamma(xx, shape = 2, rate = 1)
plot(xx, yy, type = "n", xlab = "x", ylab = "", ylim = c(-.05, .42), yaxs = "i")
grid(col = grid_col)
mtext("Density", side = 2, line = 2.3, las = 0, cex = .8)
polygon(c(xx, rev(xx)), c(yy, rep(0, length(xx))),
        col = adjustcolor(blue, .18), border = NA)
lines(xx, yy, col = blue, lwd = 1.8)
segments(1, 0, 1, dgamma(1, 2, 1), col = ink, lty = 3)
text(1, dgamma(1, 2, 1), "peak", pos = 3, cex = .85, col = ink)
polygon(2 + c(-.18, .18, 0), c(-.045, -.045, 0), col = orange, border = orange)
text(2, -.03, "E(X) = 2", pos = 4, cex = .85, col = orange)
dev.off()

# Cauchy against the standard Normal: same bell shape, very different tails.
pdf("assets/cauchy-normal.pdf", width = 8, height = 2.1,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 2), mar = c(2.6, 4.6, 1.6, .6),
    mgp = c(1.65, .45, 0), las = 1, cex = .78)
xx <- seq(-5, 5, length.out = 601)
plot(xx, dnorm(xx), type = "n", xlab = "x", ylab = "", ylim = c(0, .42),
     yaxs = "i", main = "Densities", cex.main = 1)
grid(col = grid_col)
mtext("Density", side = 2, line = 3.2, las = 0, cex = .75)
lines(xx, dcauchy(xx), col = orange, lwd = 1.8)
lines(xx, dnorm(xx), col = blue, lwd = 1.8, lty = 2)
legend("topright", bty = "n", cex = .85, legend = c("Cauchy", "Normal"),
       col = c(orange, blue), lwd = 1.8, lty = c(1, 2))
xx <- seq(0, 10, length.out = 401)
plot(xx, dcauchy(xx), type = "n", log = "y", ylim = c(1e-23, 1),
     xlab = "x", ylab = "", main = "Tails (log scale)", cex.main = 1, yaxt = "n")
axis(2, at = 10^c(-20, -10, 0), labels = expression(10^-20, 10^-10, 1))
grid(col = grid_col)
mtext("Density", side = 2, line = 3.2, las = 0, cex = .75)
lines(xx, dcauchy(xx), col = orange, lwd = 1.8)
lines(xx, dnorm(xx), col = blue, lwd = 1.8, lty = 2)
dev.off()

# Lack of robustness: move 0.05 of probability from x = 1 to x = 50.
draw_far <- function(x, p, file, main) {
  m <- sum(x * p)
  pdf(file, width = 3.9, height = 2, family = "Helvetica", useDingbats = FALSE)
  par(mar = c(1.6, .8, 1.6, .8), cex = .85)
  xlim <- c(-1, 53)
  plot(NA, xlim = xlim, ylim = c(-.12, .36), axes = FALSE,
       xlab = "", ylab = "", main = main, cex.main = 1)
  segments(xlim[1], 0, xlim[2], 0, col = ink, lwd = 2.2)
  segments(x, 0, x, p, col = blue, lwd = 3, lend = 1)
  axis(1, at = c(1, 5, 50), pos = -.12, col = NA, col.ticks = NA,
       cex.axis = .8, line = -1)
  polygon(m + c(-.9, .9, 0), c(-.11, -.11, 0), col = orange, border = orange)
  text(m, -.08, bquote(E(X) == .(sprintf("%.2f", m))), pos = 4,
       cex = .8, col = orange, offset = .9)
  dev.off()
}
draw_far(1:5, c(.10, .15, .25, .30, .20), "assets/far-before.pdf", "Before")
draw_far(c(1:5, 50), c(.05, .15, .25, .30, .20, .05), "assets/far-after.pdf",
         "After moving 0.05 to x = 50")

# The lottery rod resting on a support at c: level if balanced, tilted if not.
draw_tilt <- function(c, angle, file, main) {
  pdf(file, width = 3.9, height = 1.55, family = "Helvetica", useDingbats = FALSE)
  par(mar = c(0, .8, 1.6, .8), cex = .85)
  x <- c(0, 10); p <- c(.9, .1)
  plot(NA, xlim = c(-1, 11), ylim = c(-1.6, 3.2), axes = FALSE, asp = 1,
       xlab = "", ylab = "", main = main, cex.main = 1)
  rot <- function(px, py) cbind(c + (px - c) * cos(angle) + py * sin(angle),
                                -(px - c) * sin(angle) + py * cos(angle))
  ends <- rot(c(-.5, 10.5), c(0, 0))
  lines(ends, col = ink, lwd = 2.2)
  base <- rot(x, c(0, 0))
  top <- base + cbind(0, p * 3)
  segments(base[, 1], base[, 2], top[, 1], top[, 2], col = blue, lwd = 5, lend = 1)
  text(top[, 1], top[, 2], format(p), pos = 3, cex = .8, col = blue)
  polygon(c + c(-.35, .35, 0), c(-.6, -.6, 0), col = orange, border = orange)
  text(c, -.6, paste("c =", c), pos = 1, cex = .8, col = orange)
  dev.off()
}
draw_tilt(1, 0, "assets/rod-balanced.pdf", "Support at c = 1")
draw_tilt(.5, .12, "assets/rod-tilted.pdf", "Support at c = 0.5")

# The tangent on (-pi/2, pi/2) and its inverse, the arctangent:
# vertical asymptotes at +-pi/2 become horizontal ones.
pdf("assets/tan-arctan.pdf", width = 8, height = 2.4,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 2), mar = c(2.6, 3.4, 1.6, .8),
    mgp = c(1.6, .45, 0), las = 1, cex = .78)
h <- pi / 2
xx <- seq(-h + .03, h - .03, length.out = 501)
plot(xx, tan(xx), type = "n", xlim = c(-1.9, 1.9), ylim = c(-8, 8),
     xlab = "x", ylab = "", xaxt = "n", main = "tan(x)",
     cex.main = 1)
axis(1, at = c(-h, 0, h), labels = expression(-pi/2, 0, pi/2))
grid(col = grid_col)
abline(v = c(-h, h), col = orange, lty = 2, lwd = 1.4)
lines(xx, tan(xx), col = blue, lwd = 1.8)
xx <- seq(-8, 8, length.out = 501)
plot(xx, atan(xx), type = "n", ylim = c(-1.9, 1.9), xlab = "x", ylab = "",
     yaxt = "n", main = "arctan(x)", cex.main = 1)
axis(2, at = c(-h, 0, h), labels = expression(-pi/2, 0, pi/2))
grid(col = grid_col)
abline(h = c(-h, h), col = orange, lty = 2, lwd = 1.4)
lines(xx, atan(xx), col = blue, lwd = 1.8)
dev.off()

# Integrand of the expected value, x f(x): Cauchy against the standard Normal.
pdf("assets/cauchy-integrand.pdf", width = 4.6, height = 2.4,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.6, 3.6, .6, .6), mgp = c(1.6, .45, 0), las = 1, cex = .8)
xx <- seq(-10, 10, length.out = 801)
plot(xx, xx * dnorm(xx), type = "n", ylim = c(-.26, .26),
     xlab = "x", ylab = "")
grid(col = grid_col)
abline(h = 0, col = ink, lwd = .8)
mtext("x f(x)", side = 2, line = 2.6, las = 0, cex = .8)
lines(xx, xx * dcauchy(xx), col = orange, lwd = 1.8)
lines(xx, xx * dnorm(xx), col = blue, lwd = 1.8, lty = 2)
legend("topleft", bty = "n", cex = .85, legend = c("Cauchy", "Normal"),
       col = c(orange, blue), lwd = 1.8, lty = c(1, 2))
dev.off()

# A convex function: the chord between two points lies above the graph.
pdf("assets/convex-chord.pdf", width = 4.8, height = 2.9,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.2, 7, .6, .6), mgp = c(1.4, .45, 0), las = 1, cex = .8)
r <- function(x) .25 * (x - 1.5)^2 + .5
x1 <- .1; x2 <- 4.2; t <- .5
xm <- t * x1 + (1 - t) * x2
ym <- t * r(x1) + (1 - t) * r(x2)
xx <- seq(.05, 4.6, length.out = 401)
plot(xx, r(xx), type = "n", xlim = c(0, 4.7), ylim = c(0, 2.9),
     axes = FALSE, xlab = "", ylab = "", xaxs = "i", yaxs = "i")
box(bty = "l", col = ink)
segments(c(x1, xm, x2), 0, c(x1, xm, x2), c(r(x1), ym, r(x2)),
         col = grid_col, lty = 2)
segments(0, c(r(xm), ym), xm, c(r(xm), ym), col = grid_col, lty = 2)
segments(0, c(r(x1), r(x2)), c(x1, x2), c(r(x1), r(x2)), col = grid_col, lty = 2)
lines(xx, r(xx), col = blue, lwd = 1.8)
lines(c(x1, x2), r(c(x1, x2)), col = orange, lwd = 1.6)
points(c(x1, x2, xm, xm), c(r(x1), r(x2), r(xm), ym), pch = 19, cex = .6,
       col = c(ink, ink, blue, orange))
axis(1, at = c(x1, xm, x2), labels = expression(x[1], t*x[1] + (1-t)*x[2], x[2]),
     tick = FALSE, cex.axis = .85)
axis(2, at = c(r(xm), r(x1), ym, r(x2)), tick = FALSE, cex.axis = .8,
     labels = expression(r(t*x[1] + (1-t)*x[2]), r(x[1]),
                         t*r(x[1]) + (1-t)*r(x[2]), r(x[2])))
text(4.45, r(4.45), "r(x)", pos = 2, col = blue, cex = .9)
dev.off()

# The standard Normal: density and CDF.
purple <- "#7A5195"
green <- "#2E8B3E"
pdf("assets/normal-pdf-cdf.pdf", width = 8, height = 2.3,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 2), mar = c(2.6, 3.2, 1.6, .6),
    mgp = c(1.65, .45, 0), las = 1, cex = .78)
xx <- seq(-3.5, 3.5, length.out = 601)
plot(xx, dnorm(xx), type = "n", xlab = "x", ylab = "", ylim = c(0, .46),
     yaxs = "i", main = expression(f[X](x)), cex.main = 1)
grid(col = grid_col)
lines(xx, dnorm(xx), col = blue, lwd = 1.8)
segments(0, 0, 0, dnorm(0), col = ink, lty = 3)
text(0, dnorm(0), expression(f[X](0) %~~% 0.3989), pos = 3, cex = .85, col = ink)
plot(xx, pnorm(xx), type = "n", xlab = "x", ylab = "", ylim = c(0, 1.05),
     yaxs = "i", main = expression(F[X](x)), cex.main = 1)
grid(col = grid_col)
lines(xx, pnorm(xx), col = blue, lwd = 1.8)
segments(-3.5, .5, 0, .5, col = ink, lty = 3)
segments(0, 0, 0, .5, col = ink, lty = 3)
text(0, .5, expression(F[X](0) == 0.5), pos = 4, cex = .85, col = ink)
dev.off()

# Four Normals: the mean moves the bell, the variance stretches it.
pdf("assets/normal-family.pdf", width = 8, height = 2.5,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 2), mar = c(2.6, 3.2, 1.6, .6),
    mgp = c(1.65, .45, 0), las = 1, cex = .78)
pars <- list(c(0, .2), c(0, 1), c(0, 5), c(-2, .5))
cols <- c(blue, orange, green, purple)
labs <- c(expression(mu == 0 ~ "," ~ sigma^2 == 0.2),
          expression(mu == 0 ~ "," ~ sigma^2 == 1),
          expression(mu == 0 ~ "," ~ sigma^2 == 5),
          expression(mu == -2 ~ "," ~ sigma^2 == 0.5))
xx <- seq(-5, 5, length.out = 801)
plot(xx, xx, type = "n", xlab = "x", ylab = "", ylim = c(0, .95),
     yaxs = "i", main = expression(f[X](x)), cex.main = 1)
grid(col = grid_col)
for (k in 1:4) lines(xx, dnorm(xx, pars[[k]][1], sqrt(pars[[k]][2])),
                     col = cols[k], lwd = 1.8)
legend("topright", legend = labs, col = cols, lwd = 1.8, bty = "n", cex = .8)
plot(xx, xx, type = "n", xlab = "x", ylab = "", ylim = c(0, 1.05),
     yaxs = "i", main = expression(F[X](x)), cex.main = 1)
grid(col = grid_col)
for (k in 1:4) lines(xx, pnorm(xx, pars[[k]][1], sqrt(pars[[k]][2])),
                     col = cols[k], lwd = 1.8)
dev.off()

# Quantiles of the standard Normal: 97.5% below 1.96, 2.5% below -1.96,
# 95% in between.
draw_area <- function(a, b, label, main) {
  xx <- seq(-3.5, 3.5, length.out = 601)
  plot(xx, dnorm(xx), type = "n", xlab = "", ylab = "", ylim = c(0, .45),
       yaxs = "i", axes = FALSE, main = main, cex.main = 1)
  axis(1, at = c(-1.96, 0, 1.96), labels = c("-1.96", "0", "1.96"),
       cex.axis = .85)
  sx <- xx[xx >= a & xx <= b]
  polygon(c(sx, rev(sx)), c(dnorm(sx), rep(0, length(sx))),
          col = adjustcolor(orange, .35), border = NA)
  lines(xx, dnorm(xx), col = blue, lwd = 1.8)
  text(mean(c(max(a, -3.5), min(b, 3.5))), .12, label, cex = .9, col = ink)
}
pdf("assets/normal-quantiles.pdf", width = 8, height = 2,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 3), mar = c(2.2, .6, 1.6, .6), mgp = c(1.4, .45, 0), cex = .78)
draw_area(-Inf, 1.96, "97.5%", expression(P(Z <= 1.96)))
draw_area(-Inf, -1.96, "", expression(P(Z <= -1.96)))
text(-2.6, .06, "2.5%", cex = .9, col = ink)
draw_area(-1.96, 1.96, "95%", expression(P(-1.96 <= Z ~ "" <= 1.96)))
dev.off()

# Light tails: the log-density of the standard Normal is a parabola.
pdf("assets/normal-log-density.pdf", width = 4.6, height = 2.3,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.6, 3.4, .6, .6), mgp = c(1.65, .45, 0), las = 1, cex = .78)
xx <- seq(-5, 5, length.out = 601)
plot(xx, dnorm(xx, log = TRUE), type = "n", xlab = "x", ylab = "")
grid(col = grid_col)
mtext(expression(log ~ f[X](x)), side = 2, line = 2.2, las = 0, cex = .78)
lines(xx, dnorm(xx, log = TRUE), col = blue, lwd = 1.8)
dev.off()

# Standardization: N(170, 10^2) becomes N(0, 1); x = 190 becomes z = 2,
# and the area on its left stays the same.
draw_std <- function(mu, s, x0, main, xlab, lab) {
  xx <- seq(mu - 4 * s, mu + 4 * s, length.out = 601)
  yy <- dnorm(xx, mu, s)
  plot(xx, yy, type = "n", xlab = xlab, ylab = "", yaxs = "i",
       ylim = c(0, max(yy) * 1.25), main = main, cex.main = 1)
  grid(col = grid_col)
  sx <- xx[xx <= x0]
  polygon(c(sx, rev(sx)), c(dnorm(sx, mu, s), rep(0, length(sx))),
          col = adjustcolor(orange, .3), border = NA)
  lines(xx, yy, col = blue, lwd = 1.8)
  segments(x0, 0, x0, dnorm(x0, mu, s), col = orange, lwd = 1.5)
  text(x0, dnorm(x0, mu, s), lab, pos = 4, cex = .85, col = orange)
  segments(mu, 0, mu, dnorm(mu, mu, s), col = ink, lty = 3)
}
pdf("assets/normal-standardization.pdf", width = 8, height = 2.3,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 2), mar = c(2.6, 3.4, 1.6, .6),
    mgp = c(1.65, .45, 0), las = 1, cex = .78)
draw_std(170, 10, 190, expression(X %~% N(170, 10^2)), "x", "x = 190")
draw_std(0, 1, 2, expression(Z == (X - 170) / 10 %~% N(0, 1)), "z", "z = 2")
dev.off()

# Learning: 50 made-up heights and two Normal candidates.
set.seed(7)
heights <- round(rnorm(50, 172, 7))
draw_heights <- function(main, mu = NULL, s = NULL, col = blue) {
  br <- seq(130, 205, by = 5)
  hist(heights, breaks = br, freq = FALSE, main = main, cex.main = 1,
       xlab = "height (cm)", ylab = "", xlim = c(130, 205), ylim = c(0, .085),
       col = adjustcolor(ink, .15), border = "white", yaxs = "i")
  rug(heights, col = ink)
  if (!is.null(mu)) {
    xx <- seq(130, 205, length.out = 400)
    lines(xx, dnorm(xx, mu, s), col = col, lwd = 2)
  }
}
pdf("assets/heights-candidates.pdf", width = 8, height = 2.3,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 3), mar = c(2.6, 2.6, 1.6, .4),
    mgp = c(1.5, .45, 0), las = 1, cex = .72)
draw_heights("Observed heights")
draw_heights(expression(theta == (list(170, 10^2))), 170, 10, blue)
draw_heights(expression(theta == (list(150, 5^2))), 150, 5, orange)
dev.off()
cat("heights summary:", range(heights), mean(heights), "\n")

# A mixture of two Normals: women and men, each weighted 0.5.
pdf("assets/heights-mixture.pdf", width = 5.2, height = 2.5,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.6, 3.2, .6, .6), mgp = c(1.6, .45, 0), las = 1, cex = .78)
xx <- seq(140, 205, length.out = 600)
fw <- .5 * dnorm(xx, 163, 6.5)
fm <- .5 * dnorm(xx, 177, 7)
plot(xx, fw + fm, type = "n", xlab = "height (cm)", ylab = "",
     ylim = c(0, .047), yaxs = "i")
grid(col = grid_col)
lines(xx, fw, col = orange, lwd = 1.6, lty = 2)
lines(xx, fm, col = blue, lwd = 1.6, lty = 2)
lines(xx, fw + fm, col = ink, lwd = 2.2)
legend("topright", bty = "n", cex = .85, lwd = c(1.6, 1.6, 2.2),
       lty = c(2, 2, 1), col = c(orange, blue, ink),
       legend = c("p(height | woman) p(woman)", "p(height | man) p(man)",
                  "p(height)"))
dev.off()

# A Gaussian mixture with K = 3: three weighted bells and their sum.
pdf("assets/gmm-three.pdf", width = 5.2, height = 2.5,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.6, 3.2, .6, .6), mgp = c(1.6, .45, 0), las = 1, cex = .78)
xx <- seq(-6, 10, length.out = 800)
w <- c(.3, .45, .25); m <- c(-2, 2.5, 6.5); s <- c(1.1, 1.3, 1)
comp <- sapply(1:3, function(j) w[j] * dnorm(xx, m[j], s[j]))
tot <- rowSums(comp)
plot(xx, tot, type = "n", xlab = "o", ylab = "", ylim = c(0, max(tot) * 1.25),
     yaxs = "i", xaxt = "n")
axis(1, at = m, labels = expression(mu[1], mu[2], mu[3]))
grid(col = grid_col)
cols3 <- c(orange, blue, green)
for (j in 1:3) lines(xx, comp[, j], col = cols3[j], lwd = 1.6, lty = 2)
lines(xx, tot, col = ink, lwd = 2.2)
legend("topright", bty = "n", cex = .8, lwd = c(1.6, 1.6, 1.6, 2.2),
       lty = c(2, 2, 2, 1), col = c(cols3, ink),
       legend = c(expression(pi[1] * N(o * "|" * mu[1], sigma[1]^2)),
                  expression(pi[2] * N(o * "|" * mu[2], sigma[2]^2)),
                  expression(pi[3] * N(o * "|" * mu[3], sigma[3]^2)),
                  expression(f[O](o))))
dev.off()

# Labelled heights: split by group and fit one Normal to each part.
set.seed(2)
grp <- sample(c("woman", "man"), 50, TRUE)
hgt <- round(ifelse(grp == "woman", rnorm(50, 163, 6.5), rnorm(50, 177, 7)))
draw_group <- function(x, main, col) {
  m <- mean(x); s <- sqrt(mean((x - m)^2))
  hist(x, breaks = seq(140, 200, by = 5), freq = FALSE, main = main,
       cex.main = 1, xlab = "height (cm)", ylab = "", xlim = c(140, 200),
       ylim = c(0, .085), col = adjustcolor(col, .25), border = "white",
       yaxs = "i")
  rug(x, col = col)
  xx <- seq(140, 200, length.out = 400)
  lines(xx, dnorm(xx, m, s), col = col, lwd = 2)
}
pdf("assets/heights-split.pdf", width = 8, height = 2.4,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 2), mar = c(2.6, 2.8, 1.6, .6),
    mgp = c(1.5, .45, 0), las = 1, cex = .75)
draw_group(hgt[grp == "woman"], "Women: 25 heights", orange)
draw_group(hgt[grp == "man"], "Men: 25 heights", blue)
dev.off()

# ELBO sketch: the log-likelihood and a lower bound F(q, theta) that never exceeds it.
pdf("assets/elbo-sketch.pdf", width = 5.2, height = 2.5,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(1.6, 1.2, .6, .6), mgp = c(1.6, .45, 0), las = 1, cex = .78)
tt <- seq(0, 10, length.out = 600)
lp <- 3 + 1.2 * exp(-(tt - 4)^2 / 6) + .8 * exp(-(tt - 7.5)^2 / 1.5)
fq <- 2.2 + 1.3 * exp(-(tt - 5)^2 / 5)
plot(tt, lp, type = "n", xlab = "", ylab = "", xaxt = "n",
     yaxt = "n", ylim = c(1.8, 4.8), yaxs = "i")
title(xlab = expression(theta), line = .5)
grid(col = grid_col)
lines(tt, lp, col = blue, lwd = 2.2)
lines(tt, fq, col = orange, lwd = 2.2, lty = 2)
legend("topleft", bty = "n", cex = .85, lwd = 2.2, lty = c(1, 2),
       col = c(blue, orange),
       legend = c(expression(log ~ p[theta](obs)), expression(F(q, theta))))
dev.off()

# ELBO before and after a change of theta: F goes up, log p_theta(obs) goes down.
elbo_lp <- function(t) 3 + 1.2 * exp(-(t - 4)^2 / 6) + .8 * exp(-(t - 7.5)^2 / 1.5)
elbo_fq <- function(t) 2.2 + 1.3 * exp(-(t - 5)^2 / 5)
elbo_panel <- function(file, t_now, t_old = NULL, label) {
  pdf(file, width = 3.6, height = 2.6, family = "Helvetica", useDingbats = FALSE)
  par(mar = c(2.6, 1.2, 1.4, .6), mgp = c(1.6, .45, 0), las = 1, cex = .78)
  tt <- seq(0, 10, length.out = 600)
  plot(tt, elbo_lp(tt), type = "n", xlab = "", ylab = "", xaxt = "n",
       yaxt = "n", ylim = c(1.8, 4.8), yaxs = "i", main = label,
       cex.main = 1, font.main = 1)
  axis(1, at = c(t_old, t_now),
       labels = if (is.null(t_old)) expression(theta[old])
                else expression(theta[old], theta[new]))
  grid(col = grid_col)
  lines(tt, elbo_lp(tt), col = blue, lwd = 2.2)
  lines(tt, elbo_fq(tt), col = orange, lwd = 2.2, lty = 2)
  if (!is.null(t_old)) {
    points(c(t_old, t_old), c(elbo_lp(t_old), elbo_fq(t_old)),
           pch = 21, col = "grey55", bg = "white", cex = 1.1)
    segments(t_old, elbo_fq(t_old), t_old, elbo_lp(t_old), col = "grey65",
             lty = 3)
  }
  segments(t_now, elbo_fq(t_now), t_now, elbo_lp(t_now), col = ink, lty = 3)
  points(t_now, elbo_lp(t_now), pch = 19, col = blue, cex = 1.1)
  points(t_now, elbo_fq(t_now), pch = 19, col = orange, cex = 1.1)
  legend("topleft", bty = "n", cex = .8, lwd = 2.2, lty = c(1, 2),
         col = c(blue, orange),
         legend = c(expression(log ~ p[theta](obs)), expression(F(q, theta))))
  dev.off()
}
elbo_panel("assets/elbo-before.pdf", t_now = 7.5, label = "Before")
elbo_panel("assets/elbo-after.pdf", t_now = 6, t_old = 7.5, label = "After")
cat("before lp", elbo_lp(7.5), "F", elbo_fq(7.5), "after lp", elbo_lp(6), "F", elbo_fq(6), "\n")

# ELBO with q equal to the posterior at theta_old: it touches log p_theta(obs) there.
pdf("assets/elbo-touch.pdf", width = 5.2, height = 2.8,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(1.8, 1.2, .6, .6), mgp = c(1.6, .45, 0), las = 1, cex = .78)
t0 <- 7.5
elbo_touch <- function(t) elbo_lp(t) - .12 * (t - t0)^2
tt <- seq(0, 10, length.out = 600)
plot(tt, elbo_lp(tt), type = "n", xlab = "", ylab = "", xaxt = "n",
     yaxt = "n", ylim = c(1.8, 4.8), yaxs = "i")
axis(1, at = t0, labels = expression(theta[old]))
grid(col = grid_col)
lines(tt, elbo_fq(tt), col = "grey70", lwd = 1.6, lty = 2)
lines(tt, elbo_lp(tt), col = blue, lwd = 2.2)
lines(tt, elbo_touch(tt), col = orange, lwd = 2.2, lty = 2)
segments(t0, 1.8, t0, elbo_lp(t0), col = ink, lty = 3)
points(t0, elbo_lp(t0), pch = 21, col = ink, bg = orange, cex = 1.2)
legend("topleft", bty = "n", cex = .8, lwd = c(2.2, 2.2, 1.6),
       lty = c(1, 2, 2), col = c(blue, orange, "grey70"),
       legend = c(expression(log ~ p[theta](obs)),
                  expression(F(q, theta) ~ "with" ~
                             q == p[theta[old]](hid ~ "|" ~ obs)),
                  expression(F(q, theta) ~ "with the" ~ q ~ "of Example 18")))
dev.off()

# Coordinate ascent on F(q, theta): a step in q, then a step in theta, and so on.
pdf("assets/em-coordinate-ascent.pdf", width = 4.2, height = 3,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.2, 2.2, .6, .6), mgp = c(1, .45, 0), las = 1, cex = .78)
a <- 1; b <- 1; cc <- .8; x0 <- 6; y0 <- 6
Fxy <- function(x, y) -(a * (x - x0)^2 + b * (y - y0)^2 + 2 * cc * (x - x0) * (y - y0))
gx <- seq(0, 10, length.out = 200); gy <- seq(0, 10, length.out = 200)
z <- outer(gx, gy, Fxy)
contour(gx, gy, z, levels = -c(1, 4, 9, 16, 25, 36, 49), drawlabels = FALSE,
        col = "grey70", xaxt = "n", yaxt = "n", xlab = "", ylab = "", xaxs = "i",
        yaxs = "i")
title(xlab = "q (a distribution)", ylab = expression(theta ~ "(a parameter)"),
      line = .6)
px <- 1.2; py <- 9; path_x <- px; path_y <- py
for (k in 1:6) {
  px <- x0 - cc * (py - y0) / a; path_x <- c(path_x, px); path_y <- c(path_y, py)
  py <- y0 - cc * (px - x0) / b; path_x <- c(path_x, px); path_y <- c(path_y, py)
}
lines(path_x, path_y, col = orange, lwd = 1.8)
points(path_x[1], path_y[1], pch = 19, col = ink, cex = .9)
points(x0, y0, pch = 4, col = ink, cex = 1.1, lwd = 1.6)
text(path_x[1], path_y[1], "start", pos = 4, cex = .85, col = ink)
dev.off()

# EM step by step: each E-step builds a lower bound that touches log p at the
# current theta, each M-step moves to the top of that bound.
em_bound <- function(t, at) elbo_lp(t) - .06 * (t - at)^2
em_argmax <- function(at) optimize(function(t) em_bound(t, at), c(0, 10),
                                   maximum = TRUE)$maximum
th <- c(.6); for (k in 1:2) th <- c(th, em_argmax(th[k]))
pdf("assets/em-steps.pdf", width = 7, height = 4.6, family = "Helvetica",
    useDingbats = FALSE)
par(mfrow = c(2, 2), mar = c(2, 1, 1.6, .6), mgp = c(1.6, .4, 0), las = 1,
    cex = .72)
tt <- seq(0, 10, length.out = 600)
em_panel <- function(title, at, show_move, labels) {
  plot(tt, elbo_lp(tt), type = "n", xlab = "", ylab = "", xaxt = "n",
       yaxt = "n", ylim = c(1.8, 4.8), yaxs = "i", main = title,
       cex.main = 1, font.main = 1)
  grid(col = grid_col)
  lines(tt, elbo_lp(tt), col = blue, lwd = 2)
  lines(tt, em_bound(tt, at), col = orange, lwd = 2, lty = 2)
  ticks <- at; labs <- labels[1]
  points(at, elbo_lp(at), pch = 21, col = ink, bg = orange, cex = 1.1)
  if (show_move) {
    nw <- em_argmax(at)
    segments(nw, em_bound(nw, at), nw, elbo_lp(nw), col = ink, lty = 3)
    points(nw, em_bound(nw, at), pch = 19, col = orange, cex = 1)
    points(nw, elbo_lp(nw), pch = 19, col = blue, cex = 1.1)
    arrows(at, 2.05, nw, 2.05, length = .07, col = ink)
    ticks <- c(at, nw); labs <- labels
    if (abs(nw - at) < 1) { ticks <- nw; labs <- labels[2] }
  }
  axis(1, at = ticks, labels = labs)
}
em_panel("E-step, t = 1", th[1], FALSE, expression(theta^(0)))
em_panel("M-step, t = 1", th[1], TRUE, expression(theta^(0), theta^(1)))
em_panel("E-step, t = 2", th[2], FALSE, expression(theta^(1)))
em_panel("M-step, t = 2", th[2], TRUE, expression(theta^(1), theta^(2)))
dev.off()
cat("EM thetas", th, "lp", elbo_lp(th), "\n")

# Risk of the share of the stock example as a function of the guess d.
share_x <- c(-2, 0, 1, 3); share_p <- c(.1, .4, .3, .2)
share_mse <- function(d) sapply(d, function(t) sum((share_x - t)^2 * share_p))
share_mae <- function(d) sapply(d, function(t) sum(abs(share_x - t) * share_p))
dd <- seq(-2.5, 3.5, length.out = 601)

pdf("assets/share-mse.pdf", width = 4.8, height = 2.6,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.6, 3.6, .6, .6), mgp = c(1.6, .45, 0), las = 1, cex = .8)
plot(dd, share_mse(dd), type = "n", xlab = "guess d", ylab = "", ylim = c(1, 12.3))
grid(col = grid_col)
mtext(expression(E(X - d)^2), side = 2, line = 2.4, las = 0, cex = .8)
lines(dd, share_mse(dd), col = blue, lwd = 2.2)
points(c(0, 1), share_mse(c(0, 1)), pch = 19, col = ink, cex = .8)
text(c(0, 1), share_mse(c(0, 1)), c("d = 0", "d = 1"), pos = 1, offset = .6,
     cex = .8, col = ink)
points(.7, share_mse(.7), pch = 19, col = orange, cex = 1.1)
text(.7, share_mse(.7), "E(X) = 0.7", pos = 3, offset = 1.6, cex = .8,
     col = orange)
dev.off()

pdf("assets/share-mae.pdf", width = 4.8, height = 2.6,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.6, 3.6, .6, .6), mgp = c(1.6, .45, 0), las = 1, cex = .8)
plot(dd, share_mae(dd), type = "n", xlab = "guess d", ylab = "")
grid(col = grid_col)
mtext("E|X - d|", side = 2, line = 2.4, las = 0, cex = .8)
lines(dd, share_mae(dd), col = blue, lwd = 2.2)
segments(0, 1.1, 1, 1.1, col = orange, lwd = 3.5)
text(.5, 1.1, "medians: [0, 1]", pos = 3, offset = 1.6, cex = .8,
     col = orange)
dev.off()

# Shift and scale: alpha moves the density, beta stretches it.
var_panel <- function(file, xlim, m2, s2, label2, main, where = "topright") {
  pdf(file, width = 3.2, height = 2.4, family = "Helvetica", useDingbats = FALSE)
  par(mar = c(2.6, 2.2, 1.4, .4), mgp = c(1.6, .45, 0), las = 1, cex = .8)
  xx <- seq(xlim[1], xlim[2], length.out = 600)
  plot(NA, xlim = xlim, ylim = c(-.07, .43), xlab = "", ylab = "",
       yaxt = "n", main = main, cex.main = 1, font.main = 1)
  grid(col = grid_col)
  lines(xx, dnorm(xx), col = blue, lwd = 2.2)
  lines(xx, dnorm(xx, m2, s2), col = orange, lwd = 2.2, lty = 2)
  # one standard deviation on each side of the centre
  segments(-1, -.035, 1, -.035, col = blue, lwd = 3)
  segments(m2 - s2, -.065, m2 + s2, -.065, col = orange, lwd = 3)
  legend(where, c("X", label2), col = c(blue, orange), lwd = 2,
         lty = c(1, 2), bty = "n", cex = .85)
  dev.off()
}
var_panel("assets/var-shift.pdf", c(-3.5, 6.5), 3, 1, "X + 3",
          "(1)", "topleft")
var_panel("assets/var-scale.pdf", c(-6, 6), 0, 2, "2X",
          "(2)")

# A degenerate distribution: all the probability sits on E(X).
pdf("assets/degenerate.pdf", width = 4.2, height = 2.4,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.6, 3.6, .6, .6), mgp = c(1.6, .45, 0), las = 1, cex = .8)
plot(NA, xlim = c(0, 4), ylim = c(0, 1.12), xlab = "x", ylab = "")
grid(col = grid_col)
mtext("P(X = x)", side = 2, line = 2.4, las = 0, cex = .8)
segments(2, 0, 2, 1, col = orange, lwd = 6, lend = 1)
text(2, 1, "P(X = 2) = 1", pos = 4, offset = .7, cex = .8, col = orange)
text(2, .86, "E(X) = 2", pos = 4, offset = .7, cex = .8, col = ink)
dev.off()

# The sign of the covariance: the dashed lines mark the means, and each
# point is coloured by the sign of the product of its two gaps.
cov_panel <- function(x, y, main, xlab, ylab) {
  plot(x, y, type = "n", xlab = xlab, ylab = ylab, xaxt = "n", yaxt = "n",
       main = main, cex.main = 1, font.main = 1)
  grid(col = grid_col)
  abline(v = mean(x), h = mean(y), col = ink, lty = 2)
  same <- (x - mean(x)) * (y - mean(y)) > 0
  points(x, y, pch = 19, cex = .8, col = ifelse(same, blue, orange))
}
set.seed(12)
pdf("assets/cov-sign.pdf", width = 8, height = 2.6,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 3), mar = c(1.8, 1.8, 1.4, .6), mgp = c(.5, 0, 0), cex = .8)
hours <- runif(60, 0, 10)
cov_panel(hours, 18 + 1.2 * hours + rnorm(60, 0, 1.6), "(1)",
          "hours of study", "grade")
speed <- runif(60, 50, 130)
cov_panel(speed, 300 / speed + rnorm(60, 0, .25), "(2)",
          "speed", "travel time")
cov_panel(rnorm(60), rnorm(60), "(3)", "X", "Y")
dev.off()

# Correlation is not transitive: hours worked, income and holidays
set.seed(32)
n_people <- 60
hours <- round(runif(n_people, 20, 55))
wealth <- rgamma(n_people, shape = 2, scale = 15)
income <- 1.5 * hours + wealth + rnorm(n_people, 0, 2)
holidays <- 7 + 0.1 * wealth - 0.1 * hours + rnorm(n_people, 0, .3)
pdf("assets/corr-transitivity.pdf", width = 8, height = 2.6,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 3), mar = c(1.8, 1.8, 1.4, .6), mgp = c(.5, 0, 0), cex = .8)
cov_panel(hours, income, "(1)", "hours worked", "income")
cov_panel(income, holidays, "(2)", "income", "weeks of holiday")
cov_panel(hours, holidays, "(3)", "hours worked", "weeks of holiday")
dev.off()

# Guess the correlation: clouds of draws with a given correlation
scatter_panel <- function(x, y, main, cex = .35) {
  plot(x, y, type = "n", xlab = "", ylab = "", xaxt = "n", yaxt = "n",
       main = main, cex.main = 1, font.main = 1)
  grid(col = grid_col)
  points(x, y, pch = 19, cex = cex, col = blue)
}
set.seed(13)
pdf("assets/corr-guess.pdf", width = 8, height = 4.6,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(2, 3), mar = c(.6, .6, 1.4, .6), cex = .8)
for (k in 1:6) {
  r <- c(.4, .8, 1, -.4, -.8, -1)[k]
  x <- rnorm(1000)
  scatter_panel(x, r * x + sqrt(1 - r^2) * rnorm(1000), sprintf("(%d)", k))
}
dev.off()

# The correlation does not see the slope of the line
pdf("assets/corr-slopes.pdf", width = 8, height = 2.2,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 4), mar = c(.6, .6, 1.4, .6), cex = .8)
x <- runif(200, -1, 1)
for (k in 1:4) {
  b <- c(0, .2, .5, 1)[k]
  plot(x, b * x, type = "n", xlab = "", ylab = "", xaxt = "n", yaxt = "n",
       ylim = c(-1.1, 1.1), main = sprintf("(%d)", k), cex.main = 1, font.main = 1)
  grid(col = grid_col)
  points(x, b * x, pch = 19, cex = .35, col = blue)
}
dev.off()

# Strong dependence, zero correlation
set.seed(14)
n <- 1000
u <- runif(n, -pi, pi)
wave_y <- cos(2 * u) + rnorm(n, 0, .15)
v <- runif(n, -1, 1)
cup_y <- v^2 + rnorm(n, 0, .08)
angle <- runif(n, 0, 2 * pi)
radius <- 1 + rnorm(n, 0, .07)
w <- runif(n, -1, 1)
cross_y <- sample(c(-1, 1), n, TRUE) * w + rnorm(n, 0, .05)
pdf("assets/corr-nonlinear.pdf", width = 8, height = 2.2,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 4), mar = c(.6, .6, 1.4, .6), cex = .8)
scatter_panel(u, wave_y, "(1)")
scatter_panel(v, cup_y, "(2)")
scatter_panel(radius * cos(angle), radius * sin(angle), "(3)")
scatter_panel(w, cross_y, "(4)")
dev.off()
cat("nonlinear correlations:",
    round(c(cor(u, wave_y), cor(v, cup_y),
            cor(radius * cos(angle), radius * sin(angle)), cor(w, cross_y)), 3), "\n")

# A spurious correlation (tylervigen.com): Nicolas Cage films and pool drownings
years <- 1999:2009
drownings <- c(109, 102, 102, 98, 85, 95, 96, 98, 123, 94, 102)
cage_films <- c(2, 2, 2, 3, 1, 1, 2, 3, 4, 1, 4)
pdf("assets/spurious-cage.pdf", width = 8, height = 2.8,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.2, 3.4, .6, 3.4), mgp = c(2.2, .5, 0), cex = .8, las = 1)
plot(years, drownings, type = "n", xlab = "", ylab = "",
     ylim = c(80, 125), xaxt = "n")
grid(col = grid_col)
axis(1, at = years)
lines(years, drownings, col = blue, lwd = 2)
points(years, drownings, pch = 19, col = blue)
mtext("drownings in a pool", side = 2, line = 2.4, col = blue, las = 0, cex = .8)
par(new = TRUE)
plot(years, cage_films, type = "o", pch = 19, lwd = 2, col = orange,
     axes = FALSE, xlab = "", ylab = "", ylim = c(0, 4.5))
axis(4, at = 0:4)
mtext("Nicolas Cage films", side = 4, line = 2.2, col = orange, las = 0, cex = .8)
dev.off()

# Bivariate Normal densities: contour plots for several covariance matrices
dnorm2 <- function(x, y, s) {
  q <- (s[2, 2] * x^2 - 2 * s[1, 2] * x * y + s[1, 1] * y^2) / det(s)
  exp(-q / 2) / (2 * pi * sqrt(det(s)))
}
contour_panel <- function(s, main) {
  g <- seq(-3.2, 3.2, length.out = 161)
  z <- outer(g, g, dnorm2, s = s)
  plot(NA, xlim = range(g), ylim = range(g), xlab = "", ylab = "",
       xaxt = "n", yaxt = "n", main = main, cex.main = 1, font.main = 1)
  grid(col = grid_col)
  abline(h = 0, v = 0, col = grid_col)
  contour(g, g, z, add = TRUE, drawlabels = FALSE, nlevels = 7, col = blue, lwd = 1.2)
}
pdf("assets/mvn-sigma-cases.pdf", width = 8, height = 2.3,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 4), mar = c(.4, .4, 1.4, .4), cex = .8, pty = "s")
contour_panel(diag(2), "(1)")
contour_panel(diag(c(2, 2)), "(2)")
contour_panel(diag(c(2, .5)), "(3)")
contour_panel(matrix(c(1, .6, .6, 1), 2), "(4)")
dev.off()
pdf("assets/mvn-rho.pdf", width = 8, height = 2.3,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 4), mar = c(.4, .4, 1.4, .4), cex = .8, pty = "s")
for (k in 1:4) {
  r <- c(0, .5, .9, -.9)[k]
  contour_panel(matrix(c(1, r, r, 1), 2), sprintf("(%d)", k))
}
dev.off()

# Recall of the univariate Normal bell before the multivariate Normal
pdf("assets/normal-bell-recall.pdf", width = 3.2, height = 2.1,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2, .4, .4, .4), mgp = c(1.2, .3, 0), cex = .9, tcl = -.2)
x <- seq(-3.4, 3.4, length.out = 400)
plot(x, dnorm(x), type = "n", xlab = "", ylab = "", yaxt = "n", bty = "n",
     xaxt = "n", ylim = c(0, .43))
grid(col = grid_col)
polygon(c(x, rev(x)), c(dnorm(x), rep(0, length(x))), col = adjustcolor(blue, .15), border = NA)
lines(x, dnorm(x), col = blue, lwd = 2)
segments(0, 0, 0, dnorm(0), col = ink, lty = 2)
arrows(0, dnorm(1), 1, dnorm(1), length = .06, code = 3, col = orange)
text(.5, dnorm(1), expression(sigma), pos = 3, col = orange)
axis(1, at = c(-1, 0, 1), labels = expression(mu - sigma, mu, mu + sigma))
dev.off()

# Six realizations of the ECDF of n = 20 heights, against the true CDF
set.seed(26)
pdf("assets/ecdf-realizations.pdf", width = 5, height = 2.6,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.2, 2.4, .4, .4), mgp = c(1.2, .3, 0), cex = .8, tcl = -.2)
x <- seq(169, 181, length.out = 400)
plot(x, pnorm(x, 175, 2), type = "n", xlab = "x (cm)", ylab = expression(hat(F)[n](x)),
     ylim = c(0, 1), bty = "n")
grid(col = grid_col)
for (k in 1:6) {
  s <- sort(rnorm(20, 175, 2))
  lines(stepfun(s, (0:20) / 20), do.points = FALSE, col = adjustcolor(blue, .55),
        verticals = TRUE, xlim = range(x))
}
lines(x, pnorm(x, 175, 2), col = orange, lwd = 2)
dev.off()

# Convergence in distribution: X_n = 1/n (n = 2, 5) against X = 0
pdf("assets/conv-distribution.pdf", width = 4.2, height = 2,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.2, 1.8, .4, .4), mgp = c(1.2, .3, 0), cex = .8, tcl = -.2, las = 1)
plot(NA, xlim = c(-.5, 1), ylim = c(-.05, 1.1), xlab = "t", ylab = "", bty = "n",
     yaxt = "n")
axis(2, at = c(0, 1))
grid(col = grid_col)
step_cdf <- function(a, col, lty = 1) {
  segments(-.5, 0, a, 0, col = col, lwd = 2, lty = lty)
  segments(a, 1, 1, 1, col = col, lwd = 2, lty = lty)
  segments(a, 0, a, 1, col = col, lwd = 1, lty = 3)
  points(a, 1, pch = 16, col = col)
  points(a, 0, pch = 21, bg = "white", col = col)
}
step_cdf(1 / 2, adjustcolor(blue, .5))
step_cdf(1 / 5, blue)
step_cdf(0, orange)
text(c(.5, .2, 0), .5, expression(F[2], F[5], F[X]), pos = 4,
     col = c(adjustcolor(blue, .6), blue, orange))
dev.off()

# LLN: sampling distribution of the average of n Bernoulli(0.6), rescaled PMF
pdf("assets/lln-bernoulli.pdf", width = 4.8, height = 2.4,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.2, 3.4, .4, .4), mgp = c(1.2, .3, 0), cex = .8, tcl = -.2, las = 1)
plot(NA, xlim = c(0, 1), ylim = c(0, 13.5), xlab = expression(bar(x)), ylab = "",
     bty = "n")
title(ylab = expression(n %.% P(bar(X)[n] == bar(x))), line = 1.9)
grid(col = grid_col)
abline(v = .6, lty = 2, col = ink)
n_cols <- c(adjustcolor(blue, .4), blue, orange)
for (k in 1:3) {
  n <- c(10, 50, 250)[k]
  lines((0:n) / n, n * dbinom(0:n, n, .6), col = n_cols[k], lwd = 2)
}
legend("topleft", legend = c("n = 10", "n = 50", "n = 250"), col = n_cols,
       lwd = 2, bty = "n")
dev.off()

# CLT: CDF of the standardised average of n Bernoulli(0.6) against Phi
pdf("assets/clt-bernoulli.pdf", width = 7, height = 2.4,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 2), mar = c(2.2, 2.4, 1.4, .4), mgp = c(1.2, .3, 0), cex = .8,
    tcl = -.2, las = 1)
tt <- seq(-3, 3, length.out = 400)
for (n in c(5, 40)) {
  plot(NA, xlim = c(-3, 3), ylim = c(0, 1), xlab = "t", ylab = "", bty = "n",
       main = paste("n =", n), cex.main = 1)
  grid(col = grid_col)
  z <- ((0:n) / n - .6) / sqrt(.24 / n)
  lines(stepfun(z, c(0, pbinom(0:n, n, .6))), do.points = FALSE, col = blue,
        lwd = 1.5, xlim = c(-3.5, 3.5))
  lines(tt, pnorm(tt), col = orange, lwd = 2)
}
legend("topleft", legend = expression(G[n], Phi), col = c(blue, orange),
       lwd = 2, bty = "n")
dev.off()

# CLT: the three averages of the LLN figure, standardised, against phi
pdf("assets/clt-standardised.pdf", width = 4.8, height = 2.4,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.2, 3.4, .4, .4), mgp = c(1.2, .3, 0), cex = .8, tcl = -.2, las = 1)
plot(NA, xlim = c(-3.5, 3.5), ylim = c(0, .45), xlab = expression(z), ylab = "",
     bty = "n")
title(ylab = expression(sigma * sqrt(n) %.% P(Z[n] == z)), line = 2.1)
grid(col = grid_col)
abline(v = 0, lty = 2, col = ink)
for (k in 1:3) {
  n <- c(10, 50, 250)[k]
  se <- sqrt(n * .24)
  lines(((0:n) - n * .6) / se, se * dbinom(0:n, n, .6), col = n_cols[k], lwd = 2)
  if (n == 10) points(((0:n) - n * .6) / se, se * dbinom(0:n, n, .6),
                      col = n_cols[k], pch = 16, cex = .6)
}
zz <- seq(-3.5, 3.5, length.out = 400)
lines(zz, dnorm(zz), col = ink, lwd = 1.5, lty = 3)
legend("topleft", legend = c("n = 10", "n = 50", "n = 250", expression(phi)),
       col = c(n_cols, ink), lwd = c(2, 2, 2, 1.5), lty = c(1, 1, 1, 3),
       bty = "n")
dev.off()

# Berry-Esseen: the fair coin, true largest gap against the bound
be_gap <- function(n, p = .5) {
  z <- ((0:n) - n * p) / sqrt(n * p * (1 - p))
  Fk <- pbinom(0:n, n, p)
  gaps <- pmax(abs(Fk - pnorm(z)), abs(c(0, Fk[-(n + 1)]) - pnorm(z)))
  list(gap = max(gaps), z = z[which.max(gaps)], hi = Fk[which.max(gaps)])
}
pdf("assets/berry-esseen-coin.pdf", width = 7, height = 2.4,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 2), mar = c(2.2, 2.4, 1.4, .4), mgp = c(1.2, .3, 0), cex = .8,
    tcl = -.2, las = 1)
n <- 10
tt <- seq(-3, 3, length.out = 400)
plot(NA, xlim = c(-3, 3), ylim = c(0, 1), xlab = "t", ylab = "", bty = "n",
     main = paste("n =", n), cex.main = 1)
grid(col = grid_col)
z <- ((0:n) - n * .5) / sqrt(n * .25)
lines(stepfun(z, c(0, pbinom(0:n, n, .5))), do.points = FALSE, col = blue,
      lwd = 1.5, xlim = c(-3.5, 3.5))
lines(tt, pnorm(tt), col = orange, lwd = 2)
g <- be_gap(n)
segments(g$z, pnorm(g$z), g$z, g$hi, col = ink, lwd = 3, lend = 1)
legend("topleft", legend = c(expression(G[n], Phi), "largest gap"),
       col = c(blue, orange, ink), lwd = c(2, 2, 3), bty = "n")
ns <- 1:5000
plot(ns, sapply(ns, function(k) be_gap(k)$gap), log = "xy", type = "l",
     col = blue, lwd = 1.5, ylim = c(.002, 10), xlab = "n", ylab = "",
     bty = "n", main = "largest gap", cex.main = 1, yaxt = "n")
axis(2, at = c(.01, .1, 1, 10), labels = c("0.01", "0.1", "1", "10"))
grid(col = grid_col, equilogs = FALSE)
lines(ns, 33 / (4 * sqrt(ns)), col = ink, lwd = 2)
abline(h = 1, lty = 2, col = ink)
points(c(10, 10), c(g$gap, 33 / (4 * sqrt(10))), col = c(blue, ink), pch = 16,
       cex = .7)
legend("bottomleft", legend = c("true", "Berry-Esseen bound"),
       col = c(blue, ink), lwd = c(1.5, 2), bty = "n")
dev.off()

# Exact PMF of the average of 5 Bernoulli(0.6), with the scaled CLT density
pdf("assets/exact-bernoulli.pdf", width = 4.2, height = 2.2,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.2, 2.4, .4, .4), mgp = c(1.2, .3, 0), cex = .8, tcl = -.2, las = 1)
plot(NA, xlim = c(-.05, 1.1), ylim = c(0, .4), xlab = expression(bar(x)), ylab = "",
     bty = "n")
grid(col = grid_col)
segments((0:5) / 5, 0, (0:5) / 5, dbinom(0:5, 5, .6), col = blue, lwd = 4, lend = 1)
xx <- seq(-.05, 1.1, length.out = 400)
lines(xx, dnorm(xx, .6, sqrt(.24 / 5)) / 5, col = orange, lwd = 2, lty = 2)
dev.off()

# Histogram density estimator: n = 500 draws, three bin widths h
set.seed(27)
hist_f <- function(x) .5 * dbeta(x, 2, 6) + .5 * dbeta(x, 7, 3)
hist_x <- ifelse(runif(500) < .5, rbeta(500, 2, 6), rbeta(500, 7, 3))
pdf("assets/histogram-binwidth.pdf", width = 7, height = 2.2,
    family = "Helvetica", useDingbats = FALSE)
par(mfrow = c(1, 3), mar = c(2.2, 2.4, 1.4, .4), mgp = c(1.2, .3, 0), cex = .8,
    tcl = -.2, las = 1)
xx <- seq(0, 1, length.out = 400)
for (h in c(.02, .1, .5)) {
  breaks <- seq(0, 1, by = h)
  theta <- as.numeric(table(cut(hist_x, breaks, include.lowest = TRUE))) / 500
  plot(NA, xlim = c(0, 1), ylim = c(0, 2.2), xlab = "x", ylab = "", bty = "n",
       main = paste("h =", h), cex.main = 1)
  grid(col = grid_col)
  rect(breaks[-length(breaks)], 0, breaks[-1], theta / h,
       col = adjustcolor(blue, .35), border = blue, lwd = .6)
  lines(xx, hist_f(xx), col = orange, lwd = 2)
}
dev.off()

# Fifty 95% Normal intervals for p = 0.6, each from n = 46 tosses
set.seed(46)
ci_p <- .6
ci_n <- 46
ci_hat <- rbinom(50, ci_n, ci_p) / ci_n
ci_se <- sqrt(ci_hat * (1 - ci_hat) / ci_n)
ci_lo <- ci_hat - qnorm(.975) * ci_se
ci_hi <- ci_hat + qnorm(.975) * ci_se
ci_miss <- ci_lo > ci_p | ci_hi < ci_p
pdf("assets/ci-coverage.pdf", width = 5, height = 2.6,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(2.2, 2.4, .4, .4), mgp = c(1.2, .3, 0), cex = .8, tcl = -.2, las = 1)
plot(NA, xlim = c(1, 50), ylim = c(.25, .95), xlab = "repetition of the experiment",
     ylab = "", bty = "n")
grid(col = grid_col)
abline(h = ci_p, lty = 2, col = ink)
segments(1:50, ci_lo, 1:50, ci_hi, col = ifelse(ci_miss, orange, blue),
         lwd = ifelse(ci_miss, 2, 1.3))
points(1:50, ci_hat, pch = 16, cex = .45, col = ifelse(ci_miss, orange, blue))
dev.off()
