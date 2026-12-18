# 第 113 轮　斜投影的双点圆盘与横向边缘的轴向限制

[第 112 轮斜轴紧性与开投影](round-112-tilt.md) · [第 6 轮弱星形一致体源](round-six-star.md)

## 1　单次实验的几何判据

沿用第 112 轮斜轴稿 §2–4 的物理坐标、\(K,D,\mu,M\) 和正反两式。固定 \(0<c=d\cdot v<1\)，写 \(\sigma=\sqrt{1-c^2}\)，\(\pi=\pi_v\)。在 \(v^\perp\) 内作紧集
\[
 A_v(K)=\bigcup_{y,w\in K}
   \bar B\left(\frac{\pi y-\sigma^2\pi w}{c^2},
                         \frac{\sigma |y-w|}{c^2}\right).
\]
若 \(a>0\) 且
\[
 \frac{c^2 a}{8}\exp\!\left(\frac{k c^3\sigma^2 a}{1600}\right)>M,
 \tag{1}
\]
则 \(\pi S\) 不交 \(\{\operatorname{dist}(X,A_v(K))>a\}\) 的无界连通分支。其中 \(S\) 可以是任一同测比较体的闭包、无界公共外域的补集，或任一有界真实零迹室的闭包。特别地，对每个单位 \(n\perp v\)，
\[
 \boxed{\quad h_S(n)\le a+
   \max_{y,w\in K}\frac{n\cdot(y-\sigma^2w)+\sigma|y-w|}{c^2}.\quad}
 \tag{2}
\]
给定 \(n\ne\pm d\) 且 \(n\cdot d\ne0\)，可取 \(v\) 为 \(d\) 在 \(n^\perp\) 上的归一化投影，此时 \(\sigma=|n\cdot d|\)。把极大式中 \(n\cdot(y-w)\) 和 \(|y-w|\) 都用直径控制，得
\[
             h_S(n)-h_K(n)\le a+\sigma D/(1-\sigma).
\]
每个固定的这种倾角在多项式源界下都只需 \(a=O_{c}((\log k)/k)\)。圆盘本身仍有正半径。双向使用 (2) 要分别核对两壁的源界。

## 2　证明

记 \(\rho_y=|X-\pi y|,\ \delta=\min_K\rho_y\)。先看 \(X\) 离圆盘并集大于 \(a\) 时的几何。每个圆盘都包住以 \(\pi y\) 为心、半径 \(\sigma|y-w|/(1+\sigma)\) 的圆盘，故
\[
 \delta\ge a+\frac{\sigma D}{2(1+\sigma)},\qquad
 \delta/(D+\delta)\ge\sigma/5 .
\]
设某对 \(y,w\) 的圆心、半径为 \(C,R\)，则配方给
\[
 \rho_y^2-\sigma^2\big(\rho_w^2+(v\cdot(y-w))^2/c^2\big)
                         =c^2(|X-C|^2-R^2).
\]
左边两个非负量平方之差为正，其和至多 \(2\rho_y\le2(|X-C|+R)\)，所以
\[
 \rho_y-\sigma\sqrt{\rho_w^2+(v\cdot(y-w))^2/c^2}>c^2 a/2 . \tag{3}
\]

沿用第 112 轮 (3) 的共同复根，但只要求 \(m=\min_K|r_y|\ge m_0=c^2a/8\)。实根有严格余量。设 \(m=m_0\)，取极小点 \(w\)。写 \(z=s+i\tau,\ t=|\tau|,\ b_y=s-v\cdot y\)。由 \(|\rho_w^2+(b_w+i\tau)^2|=m_0^2\) 得
\[
 t\ge\delta/2,\quad |b_w|\le m_0^2/\delta,\quad
 |t-\rho_w|\le2m_0^2/\delta .
\]
因此把 (3) 根号内的 \(\rho_w,v\cdot(y-w)\) 换成 \(t,-b_y\)，根号变化至多 \(3m_0^2/(c\delta)\le c^2a/4\)，从而
\[
 \rho_y-\sigma\sqrt{t^2+b_y^2/c^2}>c^2a/4 .
\]
写 \(r_y=A+iB\)。把 \(c^2t^2\) 代入根为 \(B^2,-A^2\) 的首一二次式得到
\[
 (c^2t^2-B^2)(c^2t^2+A^2)
       =c^2t^2\{\rho_y^2-\sigma^2(t^2+b_y^2/c^2)\}.
\]
故 \(|B|<ct\)。又 \(t^2\le2(D+\delta)^2\)，\(A^2\le\rho_y^2+b_y^2\le2(D+\delta)^2\)，所以
\[
 ct-|B|\ge\frac{c^3t a\rho_y}{8(c^2t^2+A^2)}
      \ge\frac{c^3a\delta^2}{64(D+\delta)^2}
      \ge c^3\sigma^2a/1600 .
\]
入射模大的那一式与 (1) 矛盾。

还须检查放低截断后是否仍有紧性。固定实验中若有共同根的 \(X,z\) 逃逸，取 \(m\) 极小点 \(w\)，则
\[
 |X+sv-w|^2\le t^2+m^2,\qquad
 \sup_y|r_y^2-r_w^2|\le C D(t+m+D).
\]
若 \(m\ge\epsilon t\) 沿一子列成立，必有 \(m\to\infty\)。近一比值平方根与 \(K\) 连通给 \(\operatorname{osc}_K\Im r_y\le C_\epsilon D\)，和第 112 轮模相乘估计矛盾。剩下 \(m/t\to0,\ t\to\infty\) 时，\(\sup_y|r_y|=o(t)\)，入射模大的一式给 \(e^{kct}\le(M/m_0)e^{o(kt)}\)，仍矛盾。有 \(m_0>0\)，故闭包取根、有限纤维、局部结式与无界连通分支上的无内点论证照用[第 112 轮 §3–4](round-112-tilt.md)。此处无需平坦体源。

对真实室取沿线最后一个闭室点。对比较体另取最后一个闭体点，其后射线在公共外域的无界分支中，整线又避开 \(K\)，故有参考总场的真实零点。若投影击中上述开分支，由室或实体的开性及取闭包，即给出一片开集上的共同根。对公共填充体只用整条直线避开两体时必在无界公共外域。没有把平面上的有界洞解释为三维真实室。最后，超出 (2) 的开半平面可直通无穷，故 (2) 成立。

## 3　只用一次倾角极限约束纵向高度

设 \(k_j\to\infty\)，入射方向 \(d\) 固定，\(K_j\) 在 Hausdorff 距离下趋于紧集 \(K_0\)，\(\log(2+M_j)=o(k_j)\)。取 \(x_j\in S_j\) 有有限极限 \(x\)。对单位 \(e\perp d\) 令
\[
 F_e=\{y\in K_0:e\cdot y=h_{K_0}(e)\},\qquad
 R(y)=\max_{w\in K_0}|y-w|.
\]
则 \(e\cdot x\le h_{K_0}(e)\)。若取等，另有
\[
 \boxed{\qquad\min_{y\in F_e}(d\cdot y-R(y))
         \le d\cdot x\le
              \max_{y\in F_e}(d\cdot y+R(y)).\qquad} \tag{4}
\]
确实，对 \(n=ce\pm\sigma d,\ v=cd\mp\sigma e\)，先固定 \(0<\sigma<1\) 和任意 \(a>0\) 令 \(j\to\infty\)，再令 \(a\downarrow0\)，(2) 对 \(x,K_0\) 成立且无余量。右侧取极大值的函数一致展开为
\[
 e\cdot y+\sigma(\pm d\cdot y+|y-w|)+O_{K_0}(\sigma^2).
\]
令 \(\sigma\downarrow0\) 先得横向界。取等时极大点的任一聚点满足 \(y\in F_e\)，扣掉横向支撑值并除以 \(\sigma\) 得 (4)。这不要求纵向高度或横向接近的速度，也不要求 \(x\) 是某个真实室点。

特别地，若各参考体弱星形、在共同固定球内且闭体趋于 \(K_0\)，可用[第 6 轮 §2](round-six-star.md) 的 \(1/k_j\) 加厚与 \(M_j=O(k_j^2)\)。比较体完全任意。若另一侧也具备相应条件且有极限，交换参考体得到另一向的 (4)。例如两侧极限实体在同一横向法向 \(e\) 都有唯一支撑点 \(p,p'\)，则横向支撑值相等且
\[
 |d\cdot(p-p')|\le\min\big(\max_{w\in K_0}|p-w|,
                        \max_{w'\in K'_0}|p'-w'|\big).
\]

## 4　同一横向投影的非嵌套例子

取 \(d=e_z,\ X=(r\cos\phi,r\sin\phi)\)，令
\[
 f(X)=1-r^4-\tfrac14\beta(r)g(\phi).
\]
其中 \(\beta\) 光滑非降，在 \(r\le3/4\) 为零，在 \(r\ge9/10\) 为一。光滑 \(0\le g\le1\) 支于 \(|\phi-\pi/2|<1/10\)，且 \(g(\pi/2)=1\)。只取 \(k\ge1\)。令 \(A_k=2+1/k\)，取 \(r_k\in(0,3/4)\) 为
\[
 4A_k r_k^6=1-r_k^4
\]
的唯一根，\(b_k=(1+A_k)\sqrt{1-r_k^4}\)。考虑
\[
 I=\{z^2<f(X)\},\qquad O_k=\{(z-b_k)^2/A_k^2<f(X)\}.
\]
两者关于各自中心严格星形、壁光滑，投影相同且非凸（凹口两边单位圆上的点连线越出凹口）。两体相交而互不包含。相交代数式的另一支 \(z=-b_k/(A_k-1)\) 满足 \(|z|>1\)，因 \(A_k\le3\) 且 \(\sqrt{1-r_k^4}>\sqrt{3}/2\)。两壁只在 \(r=r_k,\ z=b_k/(1+A_k)\) 横交，法向内积为零，因为 \(16r_k^6=4(1-r_k^4)/A_k\)。故这个例子也符合公开横交的有理角必要条件。这里的几何族随 \(k\) 变化。

在 \(e=e_x\) 处唯一支撑点分别为 \(p=(1,0,0)\) 和 \(p+b_kd\)。参考体在半径 \(\sqrt5/2\) 的球内，因 \(r^2+1-r^4\le5/4\)，故 \(R(p)\le\sqrt5\)。而 \(r_k^2<1/2\) 给 \(b_k>3\sqrt3/2>\sqrt5\)。由 (4)，充分大 \(k\) 时不可能同测。

比较[第 112 轮斜轴稿 (2)](round-112-tilt.md)，原倾角条件强制 \(a\ge4D\sqrt{1-c}\ge2\sqrt2 D\sigma\)。即使对整张投影，每对由竖直仿射变换对应的点在 \(v^\perp\) 上的距离也至多 \((b_k+A_k-1)\sigma<2\sqrt2 D\sigma\)（充分大 \(k\)，两体直径都至少二）。故原倾角判据和原轴判据均不能靠这组投影直接检出此例。这里比较的是这些具体几何判据，不主张其他局部延拓或散射方法都失效。

本稿为纸笔推导，未作形式化核验。
