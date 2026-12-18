# 第 143 轮　两张球面单层可达到弱实相的两个角谱常数

[第 142 轮 (1)–(3)、(6)–(17)](round-142.md) · [单实相出射模型](round-141-real.md)

## 1　达到哪些要求

波数一，固定入射 \(P(x)=e^{id\cdot x}\)，取实投影为实部。用 \(G(x)=e^{i|x|}/(4\pi|x|)\)，\(G_0=|G|\)。构造 \(W=P-G*S\)，其中
\[
  S=\sigma_r\,dS_{\Gamma_r}+\sigma_R\,dS_{\Gamma_R},
     \qquad \Gamma_s=\partial B_s,\qquad
  r=\pi-1/m,\quad R=\pi+1/m,\qquad m\to\infty\ \text{取偶数}.
\]
密度均光滑，场连续，\(S=(\Delta+1)W\)，两张面以外都是真空，散射场出射。也可取两张**完全固定**的球面，见 §6。记 \(S_1=\Re S,\ S_2=\Im S\)，下标对 \(W,\sigma\) 同义。令
\[
 n=\|S_1\|_{\rm TV}+\|G_0*|S_1|\|_\infty,\qquad
 N=\|S\|_{\rm TV}+\|G_0*|S|\|_\infty,\qquad
 Z=\log(1/n),\quad D=\log(2+N).
\]
这是**源强度**，不是夹层真模的质量。上轮 §2 对有固定容器的原题，两种源强度分别受相应质量范数乘固定常数控制。以下问单靠该步骤及出射、角谱和积分正交性能否改进常数。

* 弱实相有精确的 \(W_1=0\) 于整个闭球 \(\bar B_R\)。每张壁上分别有全部四个实配对
\[
        \int_{\Gamma_s}\sigma_{s,i} W_k\,dS=0
                 \quad(s=r,R,\quad i,k=1,2).                       \tag{1}
\]
  出射条件始终加在复散射场 \(W-P\) 上。
* 远幅 \(A(\omega,d)\) 满足光学定理、互易性。将公式同时用于每个入射方向，所得远场算子满足完整的幺正关系。以 \(a=\|A(\cdot,d)\|_2\)，则
\[
       n N\asymp1,\quad Z,D=m\log m+O(m),\qquad
       \frac{a\log Z}{Z},\ \frac{a\log D}{D}\ \longrightarrow\sqrt{2\pi}.
                                                                    \tag{2}
\]
  上轮 (16) 取中心为原点、截点为本稿 \(m\) 时甚至有小于任何负幂的误差，且 \(N\asymp\|W\|_{L^2(B_5)}\)。在任一固定外侧半径 \(\rho>\pi\)，\(\log(|W_1(\rho d)|/n)\sim m\log(\rho/\pi)\)。
* 但 \(W_2\) 在两张球壁上均不恒为零。(1) 在内球面加一个指定二次球谐权就以 \(N^2/m\) 量级失败。这里没有构造两件声软散射解，也没有把 \(n,N\) 当作原题精确同测列的可实现参数。
* §§7–8 另证，若只用**一张固定**球面，单靠 (1) 和光学定理就能阻止这样的角谱放大。若球面半径可在正紧区间内变动，则 \(a\log D/D\) 的最优上界常数减半，在趋近 \(\pi\) 的半径上可达到。

## 2　分配角阶和两张壁的源

记 \(\rho=|x|,\ t=d\cdot x/\rho,\ L=m-2,\ w_l=2l+1\)。\(P_l\) 为 Legendre 多项式，\(j_l,y_l\) 为第一、二类球 Bessel 函数，\(h_l=j_l+i y_l\)。采用平面波展开的归一
\[
                   W(x)=\sum_{l\ge0} w_l i^l P_l(t)\,u_l(\rho).
\]
未改变的入射系数是 \(j_l(\rho)\)。以下公式均用同一个 \(d\)，没有把入射换成 Herglotz 波。

1. \(l\) 奇时取 \(u_l=j_l\)。
2. \(l\ge m\) 偶时取
\[
   u_l=0\quad(\rho<R),\qquad
   u_l=j_l(\rho)-\frac{j_l(R)}{h_l(R)} h_l(\rho)\quad(\rho\ge R).
\]
3. \(0\le l\le L\) 偶时置
\[
    A_l=\frac{y_l(r)}{j_l(r)},\qquad B_l=\frac{y_l(R)}{j_l(R)}.
\]
   \(j_0\) 在两球面均非零，正角阶的首正根严格大于 \(\pi\)，故大 \(m\) 分母非零。取实数 \(c_l\)，定义
\[
 u_l(\rho)=-i\begin{cases}
    (c_l A_l+(1-c_l)B_l)j_l(\rho), & \rho<r,\\
    c_l y_l(\rho)+(1-c_l)B_l j_l(\rho), &r\le\rho<R,\\
    y_l(\rho), &\rho\ge R .
 \end{cases}                                                       \tag{3}
\]
   在外面 \(-iy_l=j_l-h_l\)，故散射部分出射。由奇偶知整个球内实部为零。

由 \(j_l y_l'-j_l' y_l=1/\rho^2\)，外减内的径向导数跳跃为荷。去掉公共因子 \(w_li^lP_l\)，每阶在两壁上的密度分别为
\[
 \begin{array}{c|cc}
   & \Gamma_r & \Gamma_R\\ \hline
   l\le L\text{ 偶}&-i c_l/(r^2 j_l(r)) & -i(1-c_l)/(R^2 j_l(R))\\
   l\ge m\text{ 偶}&0&-i/(R^2 h_l(R))\\
   l\text{ 奇}&0&0 .
 \end{array}                                                       \tag{4}
\]
以下的大阶估计也给每个固定模型的级数及面上各阶切向导数收敛。利用单层跳跃及全空间齐次出射解唯一性即得 \(W=P-G*S\)，也可按球谐逐阶验证。

写
\[
 d_l=0\ (l\text{ 奇}),\qquad d_l=1\ (l\le L\text{ 偶}),\qquad
                  d_l=j_l(R)/h_l(R)\ (l\ge m\text{ 偶}).
\]
由 \(h_l(\rho)\sim(-i)^{l+1}e^{i\rho}/\rho\)（固定阶），远幅为
\[
                 A(\omega,d)=i\sum_l w_l d_l P_l(\omega\cdot d).
\]
显然 \(A(\omega,d)=A(-d,-\omega)\)。每阶 \(\Re d_l=|d_l|^2\)，故
\[
      a^2=4\pi\sum_l w_l |d_l|^2=4\pi\Im A(d,d).
\]
以 \(A\) 为积分核、球面积为测度的算子记作 \(\mathcal A\)。球谐乘子是 \(4\pi i d_l\)，于是 \(1+i\mathcal A/(2\pi)\) 的乘子 \(1-2d_l\) 全为单位模。这不代表 (1) 对不同入射的任意叠加成立。这里只对各单束要求 (1)。

## 3　精确抵消每张壁的积分

(1) 中第二下标为一时被积函数为零。第一下标为一时，实荷只含外球面的高偶阶，而 \(W_2\) 在该球面只有低偶阶和奇阶，故也成立。余下两式按 \(4\pi\) 除去常数，用 \(\int_{S^2}P_l^2=4\pi/w_l\)，外球和两球合计分别为
\[
 \begin{split}
       &\sum_{l\le L\ {\rm even}} w_l (1-c_l) B_l=0,\\
       &\sum_{l\le L\ {\rm even}} w_l
                       \big[(A_l-B_l)c_l^2+B_l\big]=0 .             \tag{5}
 \end{split}
\]
确实内球积分为 \(\sum w_l c_l[c_l A_l+(1-c_l)B_l]\)。若只用高角阶，其符号不提供所需抵消。关键是两球跨过了径向首根 \(\pi\)。

只允许 \(c_0,c_L\) 改变，其他 \(c_l=1\)。令 \(H=\cot(1/m)\)，则 \(A_0=H,\ B_0=-H,\ H\sim m\)。解第一式得
\[
                   c_L=1-\frac{B_0}{w_L B_L}(c_0-1).
\]
设 \(J=j_L(r)>0\)。用下节的初等估计，
\[
  A_L<0,\quad B_L<0,\quad
  w_L|A_L|\asymp w_L|B_L|\asymp J^{-2},\qquad
          \sum_{\substack{2\le l<L\\l\ {\rm even}}} w_l|A_l|=o(J^{-2}).
\]
取 \(c_0=\lambda/(\sqrt m J)\)，\(\lambda\) 在任意固定有界区间内。于是 \(c_L=1+O(\sqrt m J)\)。将第二式左端乘以 \(J^2\)，得
\[
                    2(H/m)\lambda^2 + J^2 w_L A_L +o(1)
                                      \longrightarrow 2\lambda^2-1/\pi .
\]
故可取 \(1/10<\lambda<1\) 的实根，且 \(\lambda\to1/\sqrt{2\pi}\)。至此 (1) 为精确等式。以上分荷只用两个实参数。


## 4　总变差、势和远幅的双边界

以下估计对 \(x\) 属于任一固定正半径紧区间一致。
\[
 j_l(x)=\frac{x^l}{(2l+1)!!}(1+O(1/l)),\qquad
 y_l(x)=-\frac{(2l-1)!!}{x^{l+1}}(1+O(1/l)).
                                                                    \tag{6}
\]
前式由幂级数相邻项绝对值比 \(x^2/[2(i+1)(2l+2i+3)]\) 得到。对后式，从固定充分大的 \(l_0\) 起，用
\(y_{k+1}/j_{k+1}-y_k/j_k=-1/(x^2j_k j_{k+1})\) 求和。末项支配，往回一项比值 \(O(k^{-2})\)。于是 \(w_l j_l y_l\to-1/x\)，
\(J/j_L(R)\to e^{-2/\pi}\)，也得到 §3 使用的总和估计。再有
\[
    J |y_m(R)|\sim (2m-1)r^{m-2}/R^{m+1}\asymp m,\qquad
    \log(1/J),\ \log|y_m(R)|=m\log m+O(m).
                                                                    \tag{7}
\]

面上 \(\|P_l\|_1\asymp\|P_l\|_2\asymp\|P_l\|_3\asymp w_l^{-1/2}\)（函数均取 \(P_l(t)\)）。为见此，令
\(p=\sqrt{\sin\theta}\,P_l(\cos\theta)\)，则
\(p''+q p=0,\ q=(l+1/2)^2+1/(4\sin^2\theta)\)。量
\(p^2+(p')^2/q\) 在两半段先增后减，赤道值为 \(O(1/w_l)\)，由
\(P_{2k}(0)=(-1)^k\binom{2k}{k}4^{-k}\) 与 \(P_l'(0)=lP_{l-1}(0)\) 即得。积分给三范数上界，配合二范数等式插值得一范数下界。又
\(\sup_x\|G_0(x-\cdot)\|_{L^{3/2}(\Gamma_s)}\le C\)，因任意半径 \(b\) 的球截面面积至多 \(C b^2\)。故各项牛顿势可用同阶上界。

实荷来自 (4) 高偶阶，因
\(|\Re(-i/h_l)|=|y_l|/|h_l|^2\)，第一项的总变差为
\(\asymp\sqrt m/|y_m(R)|\)，余项的三范数和由 (6) 知为其 \(o(1)\) 倍。全荷中内球 \(L\) 阶的三范数为 \(O(\sqrt m/J)\)，其下所有正偶阶三范数和为 \(o(\sqrt m/J)\)。外球 \(L\) 阶有因子 \(1-c_L=O(\sqrt m J)\)，可略。两个零阶均为 \(\asymp\sqrt m/J\)，特别在内球用常数测试就给出该阶的下界。因此
\[
         n\asymp \sqrt m/|y_m(R)|,\qquad N\asymp\sqrt m/J .           \tag{8}
\]
由势上界有 \(\|W\|_{L^2(B_5)}\lesssim N\)，而内球中的径向投影为
\(-i(2c_0-1)H j_0(\rho)\)，给出反向估计。

远幅高尾由 (6) 逐项求和，在截点取本稿的 \(m\)（与上轮 \(\lfloor D/\log D\rfloor\) 渐近等价）时有
\[
    \|A(\cdot,d)-2\pi i\Pi_m(\delta_d+\delta_{-d})\|_\infty
                        \le (C/m)^{2m},\qquad
    a^2=2\pi(m^2-m)+o(1),                                          \tag{9}
\]
其中 \(\Pi_m\) 取阶数小于 \(m\) 的投影。于是 (2) 全部成立。上轮 (7) 取 \(\xi=1\) 的 \(B\) 也有 (9) 的同一尾界。上轮的实整解在 \(\bar B_R\) 上由 \(W_1=0\) 与实荷的势界控制在 \(n\) 以内。因此未丢掉角谱推导时的整球小值要求。

## 5　向外增长与内壁上的具体失败

固定 \(\rho>\pi\) 后，充分大 \(m\) 时在 \(\rho d\) 只需看高偶阶实部。因
\[
 \frac{|j_l(R)h_l(\rho)|}{|h_l(R)|j_l(\rho)}
          \lesssim (R/\rho)^{2l+1}\quad(l\ge m),
\]
实部由第一项支配，\(|W_1(\rho d)|\sim w_m j_m(\rho)\)。由 (6)、(8) 得
\[
              \frac1m\log\frac{|W_1(\rho d)|}{n}\to\log(\rho/\pi).
\]
即使只外移一个固定小距离，单靠这些条件也不能把外侧放大统一降到 \(e^{o(a)}\)。

另一方面，奇阶给出 \(W_2\) 在两壁上的奇部 \(\sin(s t)\)，必不恒零。即便只要求带权积分正交，也有
\[
 \int_{\Gamma_r}P_2(t)\sigma_{r,2}W_2\,dS
 =4\pi w_L c_L[c_L A_L+(1-c_L)B_L]\,
   \frac{\int_{-1}^1 P_2 P_L^2}{\int_{-1}^1 P_L^2}
     +o(J^{-2})\sim -J^{-2}.                                      \tag{10}
\]
事实上内球密度的零阶和 \(L\) 阶各有二范数 \(O(\sqrt m/J)\)，余项为 \(o(\sqrt m/J)\)。由 (3)、(6)，对应的迹二范数各为 \(O(1/(\sqrt m J))\)，余项为 \(o(1/(\sqrt m J))\)，这里低阶固定项允许有多项式放大。常数项自配及与 \(L\) 阶交配在该权下均消失。用 \(w_l tP_l=(l+1)P_{l+1}+lP_{l-1}\) 两次得所示比值趋 \(1/4\)，故有 (10)。这正是总强度平方除以 \(m\) 的量级。原题逐点声软当然不会容许这种误差。


## 6　两张球面皆固定，仍达到两个对数常数

取 \(r=\pi-\epsilon,\ R=\pi+\epsilon\)，固定充分小的 \(\epsilon>0\)。相同的模型取 \(H=\cot\epsilon,\ J=j_L(r),\ J_R=j_L(R)\)。保留 §3 的 \(c_L\) 公式，改取 \(c_0=\lambda/J\)。这时
\[
   c_L=1+O(J_R^2/J)=1+o(1),\qquad
   J^2\sum_{l\le L\ {\rm even}} w_l[(A_l-B_l)c_l^2+B_l]
                  \to 2H\lambda^2-1/r .
\]
这里 \(J_R/J\) 至多指数增长，\(J_R\) 阶乘衰减。仍可取正根 \(\lambda\to(2Hr)^{-1/2}\)，(1) 与全部出射、幺正结论不变。(8) 也仍成立，因零阶总变差为 \(O(1/J)\)，内球 \(L\) 阶成为该球总变差的主项，外球 \(L\) 阶至多 \(O(\sqrt m J_R/J)\)。此时
\[
             n N\asymp (R/r)^m,\qquad D-Z=m\log(R/r)+O(1).
\]
故两个 \(\sqrt{2\pi}\) 与 \(Z/D\to1\) 仍成立。此变体只保证
\(1/J\lesssim\|W\|_{L^2(B_5)}\lesssim\sqrt m/J\)，已足以在该范数下保留相同的对数常数。

## 7　一张固定真外壁的障碍

更一般地，设 \(\Gamma=\partial U\)，其中 \(U\) 是固定光滑有界开集且 \(\mathbb R^3\setminus\bar U\) 连通。设 \(S\) 为支持于 \(\Gamma\) 上的 \(H^{-1}(\mathbb R^3)\) 单层，\(W=P-G*S\)，远幅仍由 \(A=-\widehat S/(4\pi)\) 给出。只要求
\[
      \Re\langle S,W\rangle\ge0,\qquad a^2\le4\pi\Im A(d).
                                                                    \tag{11}
\]
这里配对共轭第一项。则 \(a\le C_\Gamma\)，即便内部恰有特征值一。这使 (9) 在任意这样的固定单壁上都不可能。两张嵌套壁的并不满足这里的外域连通要求，内壁无法从无穷远抵达。

证明如下。在一个固定大球内支持的 \(H^{-1}\) 源上取牛顿能量范数
\(\|S\|_X^2=\langle S,G_0*S\rangle\)。它与 \(H^{-1}\) 范数等价，由 Fourier 权 \(1/|\xi|^2\) 及 \(|\xi|\le1\) 上加固定空间截断的点评价即得。算子 \(T:S\mapsto A\) 到 \(C(S^2)\) 紧，由同一截断及角导数界即得。另有
\[
 E(S)=\Re\langle S,G*S\rangle=\|S\|_X^2+K(S),                       \tag{12}
\]
其中二次型 \(K\) 沿弱收敛列连续。确实将 \(G-G_0\) 在大于直径的半径以外光滑截断，所得核的 \(\Delta^2\) 是有限测度，由 \(\Delta(G-G_0)=-G\) 知之。因此该核的 Fourier 变换为 \(O((1+|\xi|)^{-4})\)，卷积从 \(H^{-1}\) 到局部 \(H^1\) 紧。

在支持于 \(\Gamma\) 的闭子空间上，令 \(Z_0=\ker T\)。若 \(S_0\in Z_0\)，则 \(G*S_0\) 在外域为零，由 Rellich 及连通性知之，故其 \(H^1_{\rm loc}\) 迹在整张 \(\Gamma\) 上为零。于是任意同壁单层和它的配对均零。反向的 \(\langle S_0,G*S\rangle\) 也零，因为 \(\overline{S_0}\) 亦无远幅，核对换对称。可先对光滑密度用对称性再以迹对偶连续延拓。这里支持于光滑界面的 \(H^{-1}\) 分布即 \(H^{-1/2}\) 迹对偶，因其消去两侧零迹函数（分别在两侧内部逼近）。故 \(E\) 及 \(T\) 都只取决于 \(S\) 在 \(Z_0^{\perp_X}\) 上的投影 \(S^\perp\)。

在该正交补上
\[
              E(S)+C\|TS\|_2^2\ge\tfrac12\|S^\perp\|_X^2
\]
对某个固定 \(C\) 成立。否则取 \(C\to\infty\) 的单位反例，弱极限在核内，只能为零。而 (12) 迫使 \(E\to1\)，矛盾。现由 (11)
\[
          E(S)\le\Re\langle S,P\rangle\le4\pi |A(d)|,\qquad
          \|TS\|_2^2\le4\pi |A(d)|\lesssim\|S^\perp\|_X ,
\]
即得结论。

同理，若一列单层只要求支持于距固定 \(\Gamma\) 为 \(o(1)\) 的邻域，可有任意多层，且 (11) 成立，那么 \(a\to\infty\) 迫使 \(\Gamma\) 内部有特征值一。事实上 \(\|S\|_X\to\infty\)，将源按该范数归一，弱极限支持于 \(\Gamma\)，由 (11) 无远幅，故卷积场在外侧零、内部为 Dirichlet 模。归一后的 \(E\) 上极限至多零，弱极限的 \(E\) 为零，由 (12) 可知归一源强收敛，极限范数为一。卷积场因而不可能内外同时为零。本稿 §1 的两壁正是向这种共振界面收缩。

这里的障碍仅针对指定的支撑与配对。没有从 (11) 推出局部声软，也没有把双球上的非局部配对实现成真空实体。


## 8　一张可动球面时角谱上界的常数恰好减半

设源只在一张球面 \(\Gamma_s\) 上，半径可随模型改变，\(0<c\le s\le C\)，圆心平移到原点，入射在原点的相位已除去。要求 (11)。令 \(n\) 中的实部改取任意相位 \(\Re(\xi S)\)，\(|\xi|=1\)。沿 \(N\to\infty,\ n\le1\) 有
\[
                 \limsup \frac{a\log D}{D}\le\frac{\sqrt{2\pi}}2. \tag{13}
\]
此处甚至不需要弱实相有零迹。若 \(n\to0\)，且该实相在某个固定球上恒零，则上轮的低阶读数仍给 \(\limsup Z/D\le1/2\)。两者都可达到。

**高角阶的平方估计。** 取实正交归一球谐，把面密度拉回单位球，系数写成向量 \(b_l\)。远幅各阶系数与 (12) 的能量分别为
\[
       A_l^{\rm vec}=-s^2(-i)^l j_l(s)b_l,\qquad
       E=-s^4\sum_l j_l(s)y_l(s)|b_l|^2 .
\]
后式由单层迹乘子 \(i s^2j_l(s)h_l(s)\) 得到，该乘子可由径向内正则、外出射与导数跳跃负一直接求得，无需除 \(j_l\)。由 (6)，固定大 \(l_0\) 后所有 \(l\ge l_0\) 的能量权重至少为 \(c_1/w_l\)。低阶即使接近内球共振也有
\[
  \left|s^4\sum_{l<l_0}j_l(s)y_l(s)|b_l|^2\right|
                      \le C_1\sum_{l<l_0}|A_l^{\rm vec}|\,|b_l|\le C_2 a N,
\]
因固定阶 \(|b_l|\lesssim\|S\|_{\rm TV}\)。由 (11) 得 \(E\le4\pi |A(d)|\lesssim N\)，从而
\[
   \sum_{l\ge l_0}|b_l|^2/w_l\lesssim(1+a)N,\qquad
   \|(1-\Pi_p)A\|_\infty\le (C_3/p)^p\sqrt{(1+a)N}
                    \quad(p\ge l_0).                              \tag{14}
\]
第二式由加法定理及 (6) 的阶乘衰减。

令 \(B=(\xi A-\bar\xi\,\overline{A(-\cdot)})/2\)。则 \(\|\xi A-B\|_\infty\le n/(4\pi)\)，且 \(B\) 的实部为奇、虚部为偶，满足同一尾界。对
\(\Im(\bar\xi\Pi_p B)(d)\) 用实 Cauchy 不等式，其评价范数平方为
\[
    \frac{1}{4\pi}\left((\Re\xi)^2\sum_{l<p\ {\rm even}} w_l+
                         (\Im\xi)^2\sum_{l<p\ {\rm odd}} w_l\right)
                  \le (p^2+p)/(8\pi).
\]
取 \(p=\lceil(1/2+\gamma)D/\log D\rceil\)，固定 \(\gamma>0\)。由 (14) 尾界至多 \(o(1)\sqrt{1+a}\)。用光学不等式得
\(a^2\le \sqrt{2\pi(p^2+p)}\,a+1+o(1)\sqrt{1+a}\)。令 \(\gamma\downarrow0\) 即得 (13)。若弱实相在固定球恒零，上轮 (7) 的整解于该球至多 \(n\)，取固定小球半径 \(s_0\le1\)，用 \(j_l(s_0)\gtrsim s_0^l/(2l+1)!!\) 直接得上轮 (10) 中的误差至多 \((C_4 p)^p n\)。取 \(p=\lfloor(1-\gamma)Z/\log Z\rfloor\) 并用上轮 (11) 得 \(a\ge(\sqrt{2\pi}-o(1))p\)，与 (13) 合用给出所述比值上界。

**达到减半常数。** 沿用 §§2–3 的奇阶和高偶阶，将外半径改为 \(s\)。低偶阶在球外取 \(-i y_l(\rho)\)，内部取 \(-i y_l(s)j_l(\rho)/j_l(s)\)。仍有 \(W_1=0\) 于整个球。该唯一球面上的 (1) 只需
\[
                \sum_{l\le L\ {\rm even}} w_l y_l(s)/j_l(s)=0 .
\]
写 \(J_*=j_L(\pi)\)，取 \(s=\pi-\lambda J_*^2,\ 1\le\lambda\le5\)。左端乘 \(J_*^2\) 由 (6) 一致趋于 \(1/\lambda-1/\pi\)，因零阶给 \(\cot(\lambda J_*^2)\)，最高阶给负主项，其余可略。故有精确根 \(\lambda\to\pi\)。此时零阶荷独占主量，\(N\asymp J_*^{-2}\)，高偶阶仍给
\(n\asymp\sqrt m/|y_m(s)|\asymp J_*/\sqrt m\)。远幅仍有 (9)，所以
\[
      a\log D/D\to\sqrt{2\pi}/2,\qquad Z/D\to1/2 .
\]
同样保留固定单束、完整远场算子的幺正关系，同样只为非局部积分条件的模型。故在这些检验之下，允许增加第二张嵌套球面，确实改变了最优常数。

