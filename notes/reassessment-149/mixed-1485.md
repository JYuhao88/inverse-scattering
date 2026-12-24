# 第 1485 轮　实际混合应力的采样输入与弱相在整球的定量恢复

[临界分割](equality-1483.md) · [球帽体积](leak-1484.md) · [混合应力](boundary-1484.md) · [实际球帽压力](flux-1485.md) · [网格](grid-1485.md) · [横截加强](reviewgrid-1485.md) · [全相结论](all-1485.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**纸笔候选。** 用真实投影在固定大球的质量作分母，先拿到一个球帽上可用的值和三个梯度乘积。再把网格给出的内点小量传到整个大球，包括人工外缘。这里将整波高角尾单列，差室增益项不乘远幅因子，结果不要求预设公共场或远幅有界。

## 一　结论

沿用[全相稿](all-1485.md)单位球、角阶 n、实际波数 \(x\to\rho\)、\(M\to\infty\)、远幅二范数 \(F\le C n\) 及 \(R=D^{-1/2}\)。D 是[球帽压力稿 (1)](flux-1485.md) 右端的误差尺度，可取基本版或两号改良版。固定任一单位实投影 \(\ell z=\Re(e^{-i\theta}z)\)，它与用于选择 R 的主投影无须相同。置
\[
  v=\ell V,\quad g=\|v\|_{L^2(B_5)},\qquad t=\sum_i\|\ell W_i\|_2,
                  \qquad \lambda=(\Delta+x^2)v .
\]
总有 \(g>0\)，否则实相从球外小环延拓到无穷远，违反单平面波加衰减修正。则一致有
\[
 \boxed{\qquad g+\|\lambda\|_{\rm TV}
       \le C e^{-cR}t+C e^{-c R\log R}(1+F).\qquad}                    \tag{1}
\]
第二项用 \(1+Cn\) 代入即可完全去掉未知 F。尤其 \(x\le\rho\) 时 \(R\gtrsim\sqrt n\)，可写成 \(C e^{-cR}t+C e^{-c'R\log R}\)。任一预先固定的球半径大于三都可代替五，常数随之改变。

更精确地，若
\[
                             t\le e^{c_1R}g                           \tag{2}
\]
且 \(c_1\) 固定充分小，(1) 中只需第二项，进而 \(F\ge c_2 R\)。这里分母是实际 g，不能用 \(1+g+F\) 任意放大。后一门槛的结论见全相稿。

## 二　实压力的绝对误差与解析修正

只须处理 (2)。记 \(w=v/g\)，主正象限实场除以其较大符号的球内质量记为 u，按[球帽压力稿](flux-1485.md) 取号。固定主帽的小球 O 及其数个固定倍大邻域，适当预缩。写 \(L=\Delta+x^2\)，\(\mu=Lu\)。在 O 有
\[
   \|u\|_{H^1(O)}\le C,\qquad
    \|\mu-\sigma\,dS\|_{H^{-1}(O)}\le C/R,\qquad
                  \sigma=-\partial_rY/b_+\ge c>0 .                   \tag{3}
\]
可同样在稍大球中使用。Kato 配截断在 O 给 \(\|\mu\|_{\rm TV}\le C\)。这里 Y 是每次投影得到的二次模，未假定它按指定速度趋于极限。

按 [漏出第二节](leak-1484.md) 和 [1007](common-1007.md)，主帽及相邻另一象限的内点球帽均有
\[
  |Lw|\le LZ,\qquad Z=\sum_i |\ell W_i|/g,\qquad
                   \sup_{4O} Z\le C e^{-c_3 R}\, t/g\le C e^{-c_4 R}.
                                                                         \tag{4}
\]
第二个帽的证明只须五列组合中**分别归一**的球内符号，不要求其在除以较大符号后仍有正极限质量。式 (4) 适用任意强弱质量比。选 \(c_1<c_3/2\)。

取实截断 \(0\le\chi\le1\)，在 \(2O\) 为一、支在 \(3O\)。设 \(\gamma=\chi Lw\)，则
\[
 \|\gamma\|_{\rm TV}+\sup_X\int |X-Y|^{-1}d|\gamma|(Y)
                                                       \le C e^{-c_4R}.
\]
第一项由 (4) 配截断。第二项在截断导数支撑远离 X 时直接用正则化 Newton 核，其他位置也可统一估计。具体以
\(\chi(Y)(|X-Y|^2+\epsilon^2)^{-1/2}\) 测 (4)，核自身 Laplace 非正，余项由核和一阶导的局部一范数一致有界。令 \(\epsilon\) 下降即可。故
\[
       e=\frac{\cos(x|\cdot|)}{4\pi|\cdot|}*\gamma,\qquad h=w+e
\]
满足
\[
  Lh=0\ \text{于 }2O,\qquad
  \|e\|_{L^\infty}+\|e\|_{H^1(2O)}\le C e^{-c_4R},\qquad
                      \|h\|_{L^2(2O)}\le C.                          \tag{5}
\]
一阶界可先卷积平滑 e 及 \(\gamma\)，用截断平方乘平滑 e 测 \(Le=-\gamma\) 的平滑式，梯度平方积分至多 \(C(\|e\|_\infty^2+\|\gamma\|_{\rm TV}\|e\|_\infty)\)，取弱下极限。这里用绝对核控制，允许真实压力有很细的正负振荡。

## 三　四个采样乘积

在整个流体中 u 和 w 均取自同一真复场，且在公共壁上零迹。分布意义有
\[
    \operatorname{div}(w\nabla u-u\nabla w)=0,\quad
    \operatorname{div}T_x(u,w)=q_u q_w\,\nu\,dS_{\partial G},
\]
其中
\(T_x(a,b)=\nabla a\otimes\nabla b+\nabla b\otimes\nabla a-
(\nabla a\cdot\nabla b-x^2ab)I\)，\(\nu\) 指向公共流体，q 是按 \(\nu\) 的法导。见 [285](stress-285.md) 和[混合应力稿第二节](boundary-1484.md)。在每个公开独占点，用 w 和其穿到相应差室的 \(\ell W_i/g\) 作四维两相单调，固定小半径以 (4) 及 \(\|w\|_{L^2(B_5)}=1\) 估计，得
\[
          \sup_{\partial G\cap O}|q_w|^2\le C e^{-c_4R},
                 \qquad \int_{\partial G\cap O}|q_u q_w|
                                                   \le C e^{-c_4R/2}.
\]
第二式只用 \(\int|q_u|\le C\)。公共接触压为零，交线不产生额外应力荷。没有估计壁面积。

将 w 换成 h。由 (3)(5)，两式散度内部的向量及张量改变的局部一范数均至多 \(C e^{-c_4R}\)。而 h 是光滑实解，直接用分布乘法得
\[
   \operatorname{div}(h\nabla u-u\nabla h)=h\mu,\qquad
                     \operatorname{div}T_x(u,h)=(\nabla h)\mu .
\]
所以对任一支于 O 的光滑测试 \(\varphi\)，
\[
  |\langle\mu,h\varphi\rangle|
      +\sum_{a=1}^3|\langle\mu,(\partial_a h)\varphi\rangle|
                    \le C e^{-c_4R/2}\|\varphi\|_{C^1}.               \tag{6}
\]
以上导数是环境中的笛卡尔导数。将 h 除以固定常数，(3)(5)(6) 正好是[网格稿](grid-1485.md)的全部输入。用[横截加强](reviewgrid-1485.md)恢复原尺度，得同心小球 \(O'\) 上
\[
                        \|w\|_{L^\infty(O')}\le C e^{-c_5 R}.          \tag{7}
\]

## 四　一定比例的真实质量须在自由环

在 (2) 下，记 \(\mathcal A=\{2<|X|<5\}\)，则
\[
                           \|w\|_{L^2(\mathcal A)}\ge c_6>0 .         \tag{8}
\]
这里无需把 (7) 定量传进变动的狭窄通道。反设有违例列，左边趋零。用真实方程的零迹能量截断在 \(B_5\) 内部取弱一阶、强二范数极限 f。总质量不会逃到外缘，故 f 在 \(B_2\) 中二范数为一。自由外环有齐次方程，唯一延拓给 f 在 \(1<|X|<5\) 为零。主帽和另一象限的内点帽由 (4) 给跨球面齐次，故 f 在两帽邻域都为零。

按[临界分割第一节](equality-1483.md)，B 中 G 在测度上趋于两个相邻开象限的并，且每一象限都有支于 G 的归一化符号部 \(b_j\) 强一阶趋于其严格正首模 b。在该象限的紧支光滑测试 \(\psi\) 上用 \((\psi/b)b_j\) 测 w 的真方程，以强弱配对过极限。故 f 在两象限内部各自齐次，均由相应帽的零值延拓为零。剩余半球内 G 体积趋零，所以在那里 f 几乎处处为零。与单位内球质量矛盾。这只使用固定净余量下的定性紧性，不需要对几何给出新的速度。

## 五　外环传播保留阶乘尾

在 \(O'\) 的球外部分取小自由球。由 (7) 和 \(B_5\) 内二范数归一，固定球链上的三球及内估计给
\[
                \sup_{2\le|X|\le3}(|w|+|\nabla w|)\le C e^{-c_7R}.
                                                                         \tag{9}
\]
可用四维调和提升后沿固定开外环的有限链，终点只到固定内缩紧环。没有将上式直接延伸至人工边界。

先处理次数 \(\ell'\le J\) 的球谐。令 y 为任一层径向系数，满足
\(y''+2y'/r+(x^2-\ell'(\ell'+1)/r^2)y=0\)。
从 \(r=5/2\) 到 5，向量 \((y,y'/(1+\ell'))\) 的一阶方程矩阵范数至多 \(C(1+\ell')\)。由 Gronwall 和 (9)，低阶的环上二范数至多 \(C e^{CJ-c_7R}\)。

再处理高阶。由[临界分割 (4)](equality-1483.md)，在球外有
\[
  v=H+S_{\rm out},\qquad
  H(X)=\Re(e^{ix\xi\cdot X-i\theta})
      -\frac{ix}{4\pi}\int e^{ix\omega\cdot X}
                           e^{i\theta}\overline{A(-\omega)}\,d\omega .
\]
\(S_{\rm out}\) 出射。此处分解容许复值抵消，未称实相本身出射。在 \(2\le r\le5\)，H 的高于 J 次的球谐二范数至多 \(C(1+F)(C/J)^J\)，直接对整波的指数核作 Taylor 截断。高阶出射项从 \(r=5/2\) 向外按球 Hankel 比传播，乘子模一致有界，故
\[
 c_6\le\|w\|_{L^2(\mathcal A)}
       \le C e^{CJ-c_7R}
                    + C\frac{1+F}{g}(C/J)^J .                        \tag{10}
\]
其中 \(2<r<5/2\) 已用 (9)。取 \(J=\lfloor\kappa R\rfloor\)，固定 \(\kappa>0\) 充分小，第一项吸收，严格得到
\[
                         g\le C(1+F)e^{-c R\log R}
                                      \qquad\text{在 (2) 下}.        \tag{11}
\]
若 (2) 不成立，直接 \(g< e^{-c_1R}t\)。再以固定截断测试 \(|\lambda|\le L|v|\)，得 \(\|\lambda\|_{\rm TV}\le Cg\)，合并为 (1)。即便只取网格原稿带对数的 (7)，将 \(J\) 改成 \(\lfloor\kappa R/\log R\rfloor\) 也可得到 \(g\le C e^{-cR}(1+F+t)\)。

最后核对实际纯束。若 \(F\ge R\) 已够。否则 (11) 使 g 至多 \(C e^{-c'R\log R}\)。按[混合应力稿第四节](boundary-1484.md)，令 \(e^{-i\theta}LV=\lambda+i\gamma_0\)，整解
\[
       \Re(e^{ix\xi\cdot X-i\theta})+
           \frac{x}{16\pi^2}\int e^{ix\omega\cdot X}
                                     \widehat\gamma_0(x\omega)\,d\omega
\]
在固定小球的二范数至多 Cg，由 v 加余弦层及 \(\|\lambda\|_{\rm TV}\le Cg\) 得到。取固定小球面 \(xr_0<1/2\) 作球谐投影，内估计及球 Bessel 逆乘子给前 \(\lfloor\kappa'R\rfloor\) 阶的密度二范数至多 \(Cg\exp(\kappa'R\log R+C R)\)。选 \(\kappa'\) 小则趋零。两颗反足原子的相同投影范数至少 \(cR\)，由奇偶分层与加法公式。连续部分的二范数至多 \(C(F+g)\)，用实际远幅和实荷公式即可。故 \(F\ge c_2R\)。

**未闭合处。** (2) 是以 g 计的条件。一般情况下 (1) 也容许 t 极大，或真实弱相及其整份压力同时极小、反足高角信号逃逸。未从某个正项下界直接推出同测不可能。
