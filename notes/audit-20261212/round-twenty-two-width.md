# 第二十二轮　最小凸载体的特征点与谱宽限制

[本轮报告](round-twenty-two.md) · [最小凸载体与第一版界](round-twenty-two-carrier.md) · [全角度接触](round-twenty-two-access.md) · [有限阶掠切](round-twenty-two-reflect.md)

固定原题任意 \(k>0\)、实单位 \(d\) 和一方 \(O\)，只给同一束 \(e^{ikd\cdot x}\) 的全观测方向复散射远场。\(K\) 为该远区总场单值实延拓的最小凸载体，\(u\) 是延拓分支。\(K\) 非空，由远场和入射共同决定。**没有假设 \(K\) 是声软体或能在 \(\partial K\) 取迹。** 令
\[
 D(x)=a(x\cdot x)^2+(\ell\cdot x)(x\cdot x)+D_2(x),\qquad \deg D_2\le2
\]
为实系数多项式。点积总是双线性。

## 一　为什么仅有二重根不足以阻止延拓

[事实 cbd0e9745b02d6f0](../../experiments/danus/signed-runs/round22-caustic/cbd0e9745b02d6f0.md) · [审稿 e03de1617b378a29](../../experiments/danus/signed-runs/round22-caustic/verification.json)

先设仿射复零面 \(S=\{D=0\}\) 处处正则。取 \(K\) 的暴露点 \(p\) 和使之唯一支撑的实单位法向 \(n\)。沿 \(y=p+s n,\ 0\le s\le b\) 要求 \(D<0\) 到首次 \(D=0\) 的出口，\(D_n\) 全段严格正，且 \(u\) 在出口附近的实 \(S\) 开片为零。这从凸 \(O\) 的解析实壁、内部 \(D<0\)、闭体上实 Hessian 正定以及 \(D_n(p)>0\) 自动得到。因为解析领圈使 \(K\subset O\)，沿射线从出口外侧就能核对分支。

**必要条件。** 至少一个实单位 \(t\perp n\) 给出 \(L=n+i t,\ Z=p+cL,\ \Re c>0\)，满足
\[
 D(Z)=0,\qquad \nabla D(Z)\cdot\nabla D(Z)=0,\qquad
 \frac1c=\frac{D_L(p)+w}{-2D(p)},\quad
 w^2=D_L(p)^2-2D(p)D_{LL}(p),\quad \Re w\ge0 .
\]
这是复法向为特征向量的条件，不能换成判别式为零。

由[载体第 3 节](round-twenty-two-carrier.md)，在
\[
 T=\{\delta>0\},\qquad
 \delta=n\cdot(\Re Z-p)-|\Im Z-(n\cdot\Im Z)n|
\]
上的延拓 \(F\) 至少有一个方向 \(t\)，沿整个 \(\Re c>0\) 都不可去。以此方向作[全角度构造](round-twenty-two-access.md)。中间高度严格属于 \(T\)，只使用该处实际延拓以及 \(G(Z)=\overline{F(\bar Z)}\)，得到上式中从同时零芽抵达的根。

若该点非特征，则 \(d\delta=\Re(L\cdot dZ)\) 在 \(S\) 上非零，局部安全半侧连通，两场在这半侧均为零。单根已由移位椭圆切片排除。对二重根，须核对[有限阶延拓第 3 至 5 节](round-twenty-two-reflect.md)不需要任何载体处的场增长控制。

以接触为原点，沿用其中的 \(A,B,s'\) 三个坐标。在小 \(A\) 盘上，\(\delta=0,\ d\delta=\Re dB\) 于 \(B=s'=0\) 恒成立，故 \(|\delta-\Re B|\le C(|B|+|s'|)^2\)。令
\[
 A=\lambda a',\qquad B=\lambda^3 z,\qquad s'=\lambda^2 v .
\]
图 \(v=\phi_\lambda(a',z)\) 趋于 \(\kappa(a')^2\)，其中 \(\kappa\ne0\)。方程变为 \(4\partial_{a'}\partial_z+\partial_v^2+(k\lambda^2)^2\)，在固定大多圆盘上 \(|\delta/\lambda^3-\Re z|\le C_0\lambda\)。取 \(B_0>C_0+3\)。固定足够小的 \(\lambda>0\)，\(|z-B_0\lambda|\le\lambda\) 的中间盒严格在 \(T\) 内。对 \(|v_0|=1\) 取 \(\kappa(a'_0)^2=v_0\)，在 \(z=B_0\lambda\) 的图上得到统一横截的半球。按上述第 4 节，半球含底面都在 \(T\) 内。故对**每个固定的** \(\lambda\)，所有这些半球上的 \(H^1\) 范数和中间盒上场的模都有共同有限上界 \(M_\lambda\ge1\)。

把场除以 \(M_\lambda\) 后，半球的解析半径有统一正下界 \(\epsilon\)。按第 5 节沿 \(a'\) 用三圆定理，把 \(z\) 的 Taylor 系数界传到 \(a'=0\) 附近，再沿 \(v\) 的单位圆用最大模原理。未归一化系数界为
\[
             M'_\lambda[\epsilon^\theta\lambda^{1-\theta}]^{-j},
             \qquad \theta>0 .
\]
先对阶数 \(j\) 取根，\(M'_\lambda\) 对半径无影响。一次选定足够小的 \(\lambda\)，使括号超过 \(2B_0\lambda\)，就能覆盖原点。由凸性核对 \(T\) 内分支，与不可去矛盾。论证没有交换增长极限。

## 二　梯度射线上的谱宽条件

[修订事实 15c866d2020a4fdc](../../experiments/danus/signed-runs/round22-width/15c866d2020a4fdc.md) · [审稿 f5ef17421c03e109](../../experiments/danus/signed-runs/round22-width/verification.json)

本节只需 \(\partial O\subset\{D=0\}\) 为正则实零面，\(O\) 凸，\(D<0\) 在内部，\(M=\nabla^2D/2\) 在 \(\bar O\) 上正定。复零面在远处可以有奇点。取 \(p\) 在 \(K\) 上最大化 \(D\)。若 \(g=|\nabla D(p)|/2>0\)，令 \(n=\nabla D(p)/(2g)\)。由强凸性 \(n\) 严格暴露 \(p\)。沿上一节的射线到首次出口，令
\[
 \delta_s=-D(y),\quad g_s=\tfrac12 D_n(y),\quad u_s=\nabla D(y)/2-g_s n,
 \quad W_s=\lambda_{\max}(M(y))-\lambda_{\min}(M(y)).
\]
这里 \(\delta_s\) 表示多项式余量。至少一项成立
\[
 \exists s\in[0,b]\quad g_s^2-|u_s|^2\le\delta_s W_s,\qquad
 \text{或}\qquad
 \delta_0|\ell+4ap|\ge g\,\lambda_{\min}(M(p)).
\]
若 \(g=0\) 则 \(K\) 只能是极小点单点，无需定义 \(n\)。

假设两项都不成立。固定 \(t,L\)，取 \(A=\nabla D(y)\cdot L/2,\ B=L\cdot M(y)L\)。由
\[
 \Re(A^2+\delta_s B)\ge g_s^2-|u_s|^2-\delta_s W_s>0
\]
可取实部正的平方根。于是 \(h=(A+\sqrt{A^2+\delta_s B})/\delta_s\) 有 \(\Re h>g_s/\delta_s\)。沿 \(y+L/h\) 从实出口抵达 \(s=0\)，全程是简单根，\(s>0\) 时在 \(T\) 内，零芽随之传递。

端点用 \(h=h(0),\,M=M(p),\,\chi=(\ell+4ap)\cdot L/h\)。二阶 Taylor 项之后恰为 \(((\ell+4ap)\cdot x)x^2+a(x^2)^2\)，其中 \(x\) 是位移。故
\[
 Y=h\nabla D(p+L/h)/2=g h n+M L+\chi L .
\]
由实向量在正交两方向的投影界，\(|\chi|<\lambda_{\min}(M)\)。若 \(Y^2=0\)，实虚部等长正交，所以 \(|n\cdot\Re Y|\le|\operatorname{proj}_{n^\perp}\Im Y|\)。左边至少 \(g\Re h+n\cdot Mn+\Re\chi\)，右边为 \(|(M_T+\Re\chi\,\mathrm{Id})t|\)，其中 \(M_T\) 是切向压缩。压缩移位后仍正定，故右边至多 \(\lambda_{\max}(M)+\Re\chi\)。这与 \(g\Re h>g^2/\delta_0>W_0\) 矛盾。所有方向均有非特征横截点，违反最小凸载体的不可去方向结论。

## 三　近球四次壁的显式推论

用[第一版第 4 节](round-twenty-two-carrier.md)的无量纲尺度，\(0<\varepsilon\le1/1024\)，
\[
 D(x)=x^2-1+a(x^2)^2+(\ell\cdot x)x^2+x\cdot Jx+v\cdot x+q .
\]
\(J\) 实对称，\(|a|,|\ell|,\|J\|_{\rm op},|v|,|q|\) 各不超过 \(\varepsilon\)。取 \(|x|<11/10\) 内的负域为 \(O\)。则对任意 \(k,d\) 有
\[
                       K\subset B(0,\tfrac{25}{16}\sqrt\varepsilon).
\]
只限制载体，不限制真实障碍物在该球内。

设 \(r=|p|\ge1.5\sqrt\varepsilon\)。第一版的导数估计给 \(\delta_s<1.007,\ \|M(y)-\mathrm{Id}\|\le12\varepsilon\)。又有
\[
 \frac{|\nabla D(p)/2-p|}{r}\le
 \varepsilon(2r^2+1.5r+1+0.5/r)<0.016 .
\]
故 \(g>0.984r\)。积分 \(M(y)n\) 得 \(g_s>0.984(r+s),\ |u_s|\le0.012s\)。去掉标量矩阵，\(M(y)\) 余下
\(4ayy^{\mathsf T}+\ell y^{\mathsf T}+y\ell^{\mathsf T}+J\)，中间两项合计谱宽 \(2|\ell|\,|y|\)。写 \(R=r+s\)，则
\[
 \frac{W_s}{R^2}\le\varepsilon(4+2/R+2/R^2)
 \le\frac4{1024}+\frac{2}{1.5\cdot32}+\frac2{1.5^2}
 =\frac{2153}{2304}<0.935.
\]
而 \(0.984^2-0.012^2>1.007\cdot0.935\)。第二项也不可能，因为
\(\delta_0|\ell+4ap|/g\le1.007\cdot5.4/(0.984\cdot1.5\cdot32)<0.12<\lambda_{\min}(M(p))\)。
因此 \(r<1.5\sqrt\varepsilon\)。

对任意 \(x\in\bar O,\ R=|x|\)，
\[
 0.996R^2-\varepsilon R\le D(x)+1-q\le1.004 R^2+\varepsilon R .
\]
若 \(R\ge(25/16)\sqrt\varepsilon\)，左边超过 \((1.004\cdot1.5^2+1.5/32)\varepsilon\)，比 \(p\) 点的上界还大，所以 \(x\notin K\)。

根据[支撑差论证](round-twenty-two-carrier.md)，任何同远场比较体要么闭包在上述闭球内，要么在球外有自身严格支撑的实解析开片。再使用[第二十一轮计算机辅助定理](round-twenty-one-double.md)，当 \(k\sqrt\varepsilon\le8/5\)，不同的比较体只能属于第二项，因为 \((25/16)(8/5)=5/2\)。这一步没有证明带解析开片的比较体也不可能存在。

## 四　算术校验

[首稿审稿 e2529c2777adc90b](../../experiments/danus/signed-runs/round22-width/original/verification.json)和独立代理均指出 \(2153/2304\) 大于初稿的 \(0.934\)，本稿保留精确值并改用严格上界 \(0.935\)。[ContactWidth.lean](../../InverseScattering/ContactWidth.lean) 的[三个核验](../../experiments/devcloud/20261212T161652Z-d20b0871/lean-target-axioms.log)验证谱宽标量界、修正后的正余量及从极大点过渡到全部载体的半径代数。导数估计、矩阵谱宽、实解析延拓及载体存在性仍为纸笔论证。
