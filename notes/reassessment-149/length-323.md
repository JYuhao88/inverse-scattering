# 第 323 轮　撤去扩张横宽定理的全部轴长条件

[第 322 轮有长度条件的版本](work-322.md) · [局部容量与正定核](sparse-322.md) · [凸顶图的两个振荡区](transfer-322.md) · [本轮整轴端部估计](ends-323.md)

## 1　定理

沿用[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)和[上轮](work-322.md)的坐标。用 \(1/k\) 作长度单位，取某个直圆柱包含参考件 \(D\)，轴坐标 \(t\)，半径 \(B\ge2\)，轴向投影长度 \(l\)。令
\[
   \eta=\sup_{j\in\mathbb Z}
        \operatorname{cap}(\partial D\cap\{|t-j|\le2\}).
\]
存在绝对 \(c>0\)，只要
\[
                         \eta\log B\le c,                                    \tag{1}
\]
则任何不同同测对的填充体 \(H=\mathbb R^3\setminus G\) 都不凸。特别地任意不同凸比较体均被排除。没有 \(\eta\log(2+l)\) 的条件。\(k>0\) 和实入射方向任意给定，柱内允许任意俘获与近接。凸比较体的归约完全沿用上轮 §1 的空谱窗，以下只证填充体版本。

反设有不同同测对序列，\(H\) 凸而 \(\eta\log B\to0\)，故 \(\eta\to0\)。仍写 \(L=\operatorname{diam}H\)，直径坐标 \(z=e\cdot x\in[0,L]\)，\(R\) 为距该直线的最大距离，\(\theta=|d\times e|,\ d\cdot e\ge0\)，
\[
 \ell=\log\frac{\min(L,\theta^{-2})}{R^2},\qquad
 p=e^{id\cdot x},\quad q=\partial_\nu U_D\,dS,\quad
 F=\Re\int\bar p\,dq,\quad N=\|q\|_{H^{-1}}.
\]
上轮的差室、截断容量及[局部容量稿 (2)、(6)](sparse-322.md)给
\[
 \begin{gathered}
 L\ge l\to\infty,\quad R\ge\pi/2,\quad
 \eta\log(2+l)\gtrsim1,\quad B=l^{o(1)},\\
        0<F\le C\sqrt{\eta l}\,N,\qquad N\le C\sqrt{\eta l}.                  \tag{2}
 \end{gathered}
\]
\(q\ne0\) 由其单层在己壁等于纯波。对 \(q\) 仍有 \(\Phi*q=p\) 于整张 \(\partial H\)。以下完全不用壁源总变差的统一界。

## 2　长轴和正向相干区的启动

取[传递稿 §2](transfer-322.md)中积分为一且固定的非负内截断 \(\chi\)。定义观测测度 \(d\sigma=p(X)\chi(z/L)\,dz\,du/b_0\)，推到该文的凸顶图 \(X(z,u)\) 上，\(b_0=|J|\asymp R\)。于是
\[
              L=\langle\sigma,\Phi*q\rangle .
\]
配对第一槽共轭。写 \(Y=e^{-r}/(4\pi r)\)。对 \(\sigma\) 的 Yukawa 能量，因投影距离不超过空间距离，在平面上 \(e^{-r}/r\) 可积，故 \(\|\sigma\|_{H^{-1}}^2\le C L/b_0\le C L\)，从而 \(|\langle\sigma,Y*q\rangle|\le C\sqrt L N\)。这个界也可由正核配对光滑化后取极限得到。

设
\[
 A(y)=4\pi e^{id\cdot y}\int (\Phi-Y)(X-y)\,d\bar\sigma(X).
\]
在 \(\operatorname{dist}(y,H)\le1\)，对函数和一阶导均有
\[
                     |A|+|\nabla A|\le C(1+\log(L/R)).                      \tag{3}
\]
事实上 \(\Phi-Y\) 及一阶导均有 \(C/(1+r)\) 界。在 \(|z-y_z|\le R\) 用投影面积积分，外段用轴距倒数。函数 Lipschitz，界可按弱导数理解。把测试乘一个在 \(H\) 上为一、在此一邻域外为零、梯度有绝对界的距离截断。以[局部容量稿 (6)](sparse-322.md)逐片测 \(e^{-id\cdot y}A\)，得
\[
        L\le C\sqrt L N+C(1+\log(L/R))\sqrt{\eta l}\,N .
\]
先用 (2) 得 \(R/L\to0\)。

此时 (3) 右侧可改进为 \(C(1+\ell_+)\)，其中 \(\ell_+=\max(\ell,0)\)。函数值用[传递稿 §3、§5](transfer-322.md)中两端振荡估计。具体地，对 \(u\ne y_u\) 用 \(\delta=\min(1,|u-y_u|/R)\)，早段上界截在 \(c\delta^4\min(L,R^2,R/\theta)\)，晚段下界取 \(C\max(\theta^{-2},R/\theta)\)。两段各花有界常数，余段给 \(\ell_++C(1+|\log\delta|)\)。反向在 \(|z-y_z|\ge R\) 有界；近段及 Yukawa 项按绝对值积分。这里只用该文 (7)–(9)，在取得 \(\ell>0\) 前也成立。离 \(H\) 一以内只需将横距 \(2R\) 换成 \(3R\)，轴距上界换为 \(L+1\)，全部常数可绝对调整。导数在正负两段分别从作用于相位的因子 \(i(d-(X-y)/r)\) 提出常向量 \(i(d\mp e)\)，余项积分受 \(C\int_R^\infty R\,ds/s^2\) 控制，导在幅度上的项亦可积。对 \(|s|\le R\) 必须对已减去 \(Y\) 的核整体估计，避免把 \(1/r^2\) 在二维上直接累加。横向平均吸收 \(|\log\delta|\)。

再代回得
\[
            1\le C\sqrt{\eta l/L}+C(1+\ell_+)\eta l/L .
\]
因此
\[
    \ell\to\infty,\quad L/l\le C\eta\ell,\qquad
    R^2/L\le e^{-\ell},\qquad \theta R\le e^{-\ell/2}.                        \tag{4}
\]
不能在此假定 \(\ell\) 与 \(\log L\) 同阶。

## 3　外壁误差只用一次负一范数

现在用[整轴端部估计](ends-323.md)的观测测度，以纯波乘该文的实测度得到复测度，端部保留到常数尺度。总轴向权 \(L+O(1)\)。仍按上节处理 Yukawa 项，贡献 \(O(\sqrt L N)\)。按该文，减去 \(Y\) 后相应函数 \(A\) 满足
\[
 |A(y)-\ell|+|\nabla_y A(y)|
        \le C w(y_z),\qquad w(z)=1+\log_+\frac{L}{1+\max(0,\min(z,L-z))}
                                                                            \tag{5}
\]
于 \(H\) 的一邻域。若补常数尺度端测度，则用其相应版本，仍为同样的 (5)。

核对按原管轴的逐片求和。两轴的夹角正弦至多 \(C(B+R)/l\)，由 (2)、(4) 知它趋零，且 \(B(B+R)/l=o(1)\)。确实 \(L/l=O(\log L)\)，故 \(l\gtrsim L/\log L\)。选两轴正向相近，于原管半径 \(B+1\) 内的 \(z\) 坐标等于 \(t\) 乘夹角余弦再加固定平移和 \(o(1)\)。于是对[局部容量稿](sparse-322.md)中的片盒 \(\Omega_j\) 有
\[
       \sum_j\sup_{\Omega_j\cap\{\operatorname{dist}(y,H)\le1\}}
                          w(y_z)^2\le C L .
\]
空集取零。每个单位 \(z\) 区间只交有界个相应投影，每片投影长度有界，端点对数平方可积。用距离截断及 (6) 的源分解，对 \(e^{-id\cdot y}(A-\ell)\) 的误差至多 \(C\sqrt{\eta L}\,N\)。合计并取实部得
\[
                     |4\pi L-\ell F|\le C(1+\sqrt L N).                      \tag{6}
\]
结合 (2)，右侧是 \(o(L)\)。

## 4　长程能量的平方差

若 \(B\le R\)，取原管轴，若 \(B>R\) 则改取 \(e\)，半径 \(B_0=\max(2,R)\)。前者取 \(B_0=B\)。因上节对坐标差的核对及一个单位 \(z\) 区间与原轴片的有界相交，新坐标片容量仍为 \(O(\eta)\)。统一将新坐标写成 \(t\)，令轴向支撑落入 \([0,L]\)，令 \(\alpha\) 为 \(d\) 沿新轴的分量，\(b=\sqrt{1-\alpha^2}\)，选向使 \(\alpha\ge0\)。在原轴情形，
\[
 b\le\theta+C R/l,\qquad \frac{R^2 L}{l^2}\le C(\eta\ell)^2 e^{-\ell}=o(1) .
\]
在新轴情形 \(b=\theta\)。因此对 \(T=B_0^2\)，
\[
 \Lambda=\log\frac{\min(L,b^{-2})}{T}\ge\ell-C,\qquad
  b B_0\le e^{-\Lambda/2},\qquad
 F\ge N^2/2+\langle q,K_T*q\rangle .                                        \tag{7}
\]
长程核 \(K_T=\cos t/(4\pi\sqrt{T^2+t^2})\) 正定，(7) 用[局部容量稿 (2)](sparse-322.md)。注意这里用长度 \(L\) 检验，不需要把 \(L/l\) 控制成绝对常数。

以新轴原点 \(x_0\) 记 \(p_0(t)=e^{id\cdot x_0+i\alpha t}\)，取 \(dg=p_0(t)\mathbf1_{[0,L]}\,dt\)，仅用纵向推前。由[上轮 (7) 的单侧积分](work-322.md)，对 \(0\le t\le L\)
\[
 \begin{split}
     K_T*g&=p_0(t)\,(\Lambda+E(t))/(4\pi),\\
 |E(t)|+|E'(t)|&\le C w(t),\qquad
 \langle g,K_T*g\rangle\le L(\Lambda+C)/(4\pi).
 \end{split}                                                               \tag{8}
\]
端点缺少的对数至多 \(C+\log_+(L/(1+\min(t,L-t)))\)，导数只需对两端点求值，模至多 \(2/T\)。测试在两端作有界距离的延拓，或直接用同一积分式。对半径 \(B_0+1\) 管内 \(p_0-p\) 及其梯度均为 \(O(b B_0)\)，故 \(\Lambda(p_0-p)\) 的同样两项有界。逐片再用负一范数分解，得
\[
       \left|4\pi\Re\langle q,K_T*g\rangle-\Lambda F\right|
                                     \le C\sqrt{\eta L}\,N .
\]
取 \(a=4\pi/\Lambda\)，在 \(K_T\) 的非负二次型中用 \(q-ag\)。展开并代回 (7) 得
\[
   N^2/2+F\le\frac{4\pi L}{\Lambda}
               +C\frac{L}{\Lambda^2}
               +C\frac{\sqrt{\eta L}\,N}{\Lambda}.                            \tag{9}
\]
用 (6)、\(\Lambda\ge\ell-C\) 及 \(\ell\le\log L\)，
\[
    N^2\le C\left(\frac{L}{\ell^2}+\frac{\sqrt L\,N}{\ell}\right),
             \qquad N\le C\sqrt L/\ell .
\]
但 (2) 给 \(F\le C\sqrt\eta L/\ell\)，与 (6) 的 \(F\sim 4\pi L/\ell\) 矛盾。证毕。

## 5　覆盖核对

例如令 \(B=\log l\)，将[上轮例](work-322.md)横向振幅和周期参数都换成 \(B\)，实际小管半径取 \(\exp(-\sqrt{\log l})\)。单位片容量与 \(1/\sqrt{\log l}\) 同阶。上界沿用上轮。下界在直圆柱一个高一的侧面带上取概率面积，轴向差在管半径以下的能量有界，以上至多对数阶，见[第 321 轮 §2](tube-321.md)，变形前后距离可比。因此 \(\eta\log l\to\infty\) 而 \(\eta\log B\to0\)，新结论直接适用。仍未排除任意非凸比较体。此次未去掉单件稀疏性，且仅为项目内纸笔证明。

补充核对。[端部稿 §6](ends-323.md)还将主项写成 \(\ell_+\) 后覆盖任意 \(R,\theta\)。§2 保留只用固定中央试验的独立启动，可免在两根轴尚未接近时处理全部端权。

**再次核对。** 项目内独立 AI 反查未发现两稿拼接的实质问题。还可在 (2) 先用 \(l'=\max(2,l)\le L\)（直线 Poincaré 给 \(L\ge\pi\)），不预引入长度下界。§2 粗估计直接给 \(L/R\to\infty\)、\(l'\gtrsim L/\log L\)、\(\eta\log L\gtrsim1\)。故 \(l\to\infty\)，且由 \(\eta\log B\to0\) 得 \(B=l^{o(1)}\)。这样可省去第 28、313 轮的小容量依赖。
