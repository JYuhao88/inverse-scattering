# 第六十五轮　实入射方向强制的法导相位流与静态外域代价

[第 41 轮实轴检验](round-forty-one-cross.md) · [法向压缩](round-forty-two-normal.md) · [第 63 轮横向读数](round-sixty-three-positive.md) · [第 64 轮共同矩阵](round-sixty-four-positive.md)

**本轮缩减。** 严格嵌套时，夹层两相在两壁给出同一个向量 \(J\)，它是压力相位流的空间一阶矩。对真实实方向 \(d\)，\(d\cdot J\) 要支付一项静态外域向量能量。用外壁形状可把右端远幅完全删掉，得到尺度不限的严格符号检验。若外壁关于某球心满足第 4 节的近球条件，则有不依赖频率、曲率及内体的正下界。内体不要求星形，两壁不必有统一间距，允许夹层任意重数。

**限制。** 本文只给出实方向必须满足的条件。没有证明每个 \(m=2,r_{\rm st}=1\) 的候选都违反它们。稳定空间若恰有一条复方向直线，证明中实向量的散度和旋度配方不能直接用于排除这条复方向。

## 1　物理设置与结论

固定 \(k>0,\ d\in S^2\) 为实。\(I\Subset O\) 是三维非空有界光滑连通域，外域各自连通，夹层 \(Q=O\setminus\bar I\) 连通。假设同一束 \(e^{ikd\cdot x}\) 下声软总场壁值为零，散射修正 Sommerfeld 出射，全方向复远幅相同，以 \(e^{ikr}/r\) 为归一记为 \(A(\omega)\)。

由 Rellich 和唯一延拓，内体总场 \(U\) 在外体外域等于外体总场，两个实体各自的总场法导 \(q_D\) 都由 \(w=U|_Q\) 取得。法向 \(n\) 始终从实体指向流体。\(w\) 是夹层 Dirichlet 本征函数，其实、虚部实线性无关。否则一个实相在内体整个外域为零，与沿 \(d\) 的无穷远入射振荡矛盾。

任取共同坐标原点。对某张壁的复法导 \(q\) 写
\[
 \begin{split}
 s&=x\cdot n,\qquad c=d\cdot n,\qquad t=x-sn,\qquad
 H=\operatorname{div}_\Gamma n,\quad S=\nabla_\Gamma n,\\
 p(q)&=\int_\Gamma n |q|^2,\qquad N(q)=\int_\Gamma s |q|^2,\qquad
 j(q)=\Im(\bar q\nabla_\Gamma q),\\
 J(q)&=\int_\Gamma [s\,j(q)+n(x\cdot j(q))].
 \end{split}
\]
全程采用普通面积元。\(j\) 在零点无须定义相位。对**任一**复夹层本征函数及其两侧法导均有
\[
       p(q_I)=p(q_O),\qquad J(q_I)=J(q_O),\qquad
       N(q_O)-N(q_I)=2k^2\int_Q|w|^2.                                   \tag{1}
\]

给定 \(g\in H^1(\partial O;\mathbb C)\)，令 \(V\) 为 \(n g\) 在 \(X_O=\mathbb R^3\setminus\bar O\) 的逐分量衰减调和延拓。令
\[
 \mathcal D_O(g)=\int_{X_O}|\nabla V|^2-\int_{\partial O}H|g|^2\ \ge0.
\]
这是静态 Dirichlet 问题，使用整张外壁。取外壁上相对于**欧氏距离**的实 \(1\)-Lipschitz 函数 \(f\)，令 \(h_f(\omega)=\max_{y\in\partial O}(\omega\cdot y-f(y))\)。物理实方向匹配必有
\[
 \boxed{\;
 kN(q_O)+k\int_{\partial O} f c|q_O|^2
    +\frac{\mathcal D_O(e^{-ikf}q_O)}{2k}
 <d\cdot J(q_I)+k^3\int_{S^2}h_f(\omega)|\omega-d|^2|A(\omega)|^2 .\;}     \tag{2}
\]

只要 \(f(x)\ge |x|\)，就有 \(h_f\le0\)。特别地
\[
 \begin{aligned}
 d\cdot J(q_I)&>k\int_{\partial O}n\cdot(x+|x|d)|q_O|^2,
                                                  && f=|x|,             \tag{3}\\
 d\cdot\big[J(q_I)-k R p(q_I)\big]&>
       kN(q_I)+2k^3\int_Q |w|^2+\mathcal D_O(q_O)/(2k),
                                                  && f=R,\quad O\subset B_R .
                                                                          \tag{4}
 \end{aligned}
\]
(4) 中左侧换成方括号内向量的模可消去方向。两式都不需要求任何额外的外部 Helmholtz 辐射问题。

## 2　为什么会出现 \(J\)

真实出射向量场取为 \(Z=(\nabla-ikd)U\)。它消去实入射，远幅是 \(ik(\omega-d)A\)，并且
\[
             \operatorname{curl}Z=ikd\times Z,\qquad
             \operatorname{div}Z=-ikd\cdot Z.                           \tag{5}
\]
任意实 Lipschitz 相位 \(\phi\)，令 \(W=e^{-ik\phi} Z\) 和
\[
 \begin{split}
 j_Z&=\sum_\ell \Im(\bar Z_\ell\nabla Z_\ell),\\
 T&=2\Re\sum_\ell[(x\cdot\nabla\bar Z_\ell+\bar Z_\ell)\nabla Z_\ell]
       -x(|\nabla Z|^2-k^2|Z|^2)-2k\phi j_Z.
 \end{split}
\]
Helmholtz 方程及乘积法则给
\[
 \operatorname{div}T=|\nabla Z|^2+k^2|Z|^2-2k\nabla\phi\cdot j_Z
       =|\nabla W|^2+k^2(1-|\nabla\phi|^2)|W|^2 .                         \tag{6}
\]

在零迹壁上 \(Z=nq\)，混合 Hessian 为压力切导，法法分量为 \(-Hq\)，故
\[
    \partial_n Z=\nabla_\Gamma q-Hnq-ikd q .
\]
将 \(-T\cdot n\) 分为
\[
 s(|\nabla_\Gamma Z|^2-|\partial_n Z|^2-k^2|Z|^2)
 -2\Re[(\partial_t\bar Z+\bar Z)\cdot\partial_n Z]
 +2k\phi\Im(\bar Z\cdot\partial_n Z).
\]
此处 \(\partial_t\) 表示沿切向量 \(t\) 微分。三项分别为
\[
 \begin{split}
 &s[(-2\det S-2k^2)|q|^2+2k d\cdot j],\\
 &((H\,\mathrm{Id}-S)t)\cdot\nabla_\Gamma |q|^2+2H|q|^2+2k c\,t\cdot j,\\
 &-2k^2\phi c |q|^2 .
 \end{split}
\]
用 \(\operatorname{div}_\Gamma S=\nabla_\Gamma H\) 及 \(t\) 的切协变导数 \(\mathrm{Id}-sS\)，得到 \(\operatorname{div}_\Gamma((H\,\mathrm{Id}-S)t)=H-2s\det S\)。整壁分部积分后高斯曲率项抵消，
\[
 -\int_\Gamma T\cdot n=\int_\Gamma H|q|^2+2k d\cdot J(q)
              -2k^2 N(q)-2k^2\int_\Gamma\phi c|q|^2.                    \tag{7}
\]

再次抵消用到向量场 \(V\) 的散度恒等式
\[
 |\operatorname{curl}V|^2+|\operatorname{div}V|^2-|\nabla V|^2
 =\Re\operatorname{div}\{\bar V\operatorname{div}V-(\bar V\cdot\nabla)V\}.
\]
迹为 \(n g\) 时右端括号沿 \(n\) 的通量实部正好是 \(H|g|^2\)。对外域内边界取负号，因而 \(\mathcal D_O(g)=\int_{X_O}(|\operatorname{curl}V|^2+|\operatorname{div}V|^2)\)。对 \(H^1\) 迹可用光滑逼近，固定领圈上的紧支撑延拓和能量极小性保证调和延拓在 Dirichlet 能量收敛。

先只在 \(Q\) 中取任意复模态 \(w\)，任意实单位 \(d\)，以 \(w\) 代替 \(U\)，\(\phi=0\)。由 (5)，\(|\operatorname{curl}Z|^2+|\operatorname{div}Z|^2=k^2|Z|^2\)。又
\[
 \int_Q \bar w\nabla w=0,\qquad
 \int_Q |Z|^2=2k^2\int_Q|w|^2.
\]
第一式用 \(x_\ell w\) 的零迹和 \((-\Delta-k^2)(x_\ell w)=-2\partial_\ell w\) 与 \(w\) 配对。故 (6) 的体积分为 \(H|q|^2\) 的内壁积分减外壁积分，加 \(4k^4\int_Q |w|^2\)。标量 \(w\) 的 Rellich 恒等式给 \(N(q_O)-N(q_I)=2k^2\int_Q|w|^2\)，平移原点得 \(p(q_O)=p(q_I)\)。再将 (7) 按内壁减外壁比较，即得 \(d\cdot(J(q_I)-J(q_O))=0\)。这里 \(d\) 可任取，故 (1) 得证。

## 3　全外域的严格正余量

在 \(X_O\) 取
\[
     \phi(x)=\min_{y\in\partial O}(f(y)+|x-y|).
\]
欧氏 Lipschitz 条件保证壁迹等于 \(f\)。在可微点与取最小值的锥面比较，\(|\nabla\phi|=1\) 几乎处处。无穷远处一致有
\[
 \phi(r\omega)=r-h_f(\omega)+O(1/r),\qquad
 \nabla\phi=\omega+O(1/r)\quad\text{几乎处处}.
\]
故 \(W=O(1/r),\ \nabla W=O(1/r^2)\)。大球上的 \(T\) 通量密度恰为
\[
 r|\partial_r Z-ikZ|^2-r|\nabla_{\tan} Z|^2+
 2\Re(\bar Z\cdot\partial_r Z)+2k(r-\phi)j_Z\cdot\omega .
\]
\(\nabla_{\tan}\) 用实际球面长度。出射展开给前三项积分趋零，末项趋于 \(2k^4\int h_f|\omega-d|^2 |A|^2\)。

现在 (6) 和 (7) 给出 \(\int_{X_O}|\nabla W|^2\) 的精确表达。同迹衰减调和延拓 \(V\) 的能量严格较小。若相同，零迹变分的正交性迫使 \(W=V\)，故 \(rW\) 在无穷远趋于常向量。然而它趋于
\[
             e^{ik h_f(\omega)}ik(\omega-d)A(\omega).
\]
这个向量在 \(d\) 为零，又因 \(A\) 连续且不恒零而不能恒零。\(A=0\) 由 Rellich 会迫使入射本身满足整壁零迹。减去曲率积分、除以 \(2k\) 便得 (2)，严格差正是 \(\int_{X_O}|\nabla(W-V)|^2/(2k)\)。

本节只使用外壁本身的散射问题。跨越两壁时调用的是 (1)，并未要求内体的任意模态延伸到无穷远。

## 4　不限制波长的几何强制

设 \(O\subset B_R\)，且 \(x\cdot n\ge(1-\delta)R\) 在整张外壁成立。存在普适 \(\delta>0\) 和 \(c_*>0\)，使得
\[
       d\cdot J(q_I)=d\cdot J(q_O)
       \ \ge\ c_* kR\|q_O\|_{L^2(\partial O)}^2
       \ \ge\ c_*^2 kR(1+kR)^2 .                                      \tag{8}
\]
不预设凸性。该条件允许振幅及一阶导数很小、二阶导数却无界的光滑径向扰动，例如在单位球的一张角图内加 \(\epsilon m^{-1}\chi\sin(m\theta_1)\) 再统一缩小使最大半径为一，固定充分小 \(\epsilon\) 后可令 \(m\to\infty\)。

**证明。** 缩放 \(R=1\)，\(k\) 换成 \(kR\)。压力 \(L^2\) 范数和 \(J\) 均不变。取 \(\delta\le1/4\)。原点必在实体内，否则最近点有 \(x\cdot n\le0\)。每一条径向射线都只能从内向外横截，故外壁为径向图，实体包含 \(B_{1/2}\)。

写 \(q=q_O\)。外体内部的单层恒等式为
\[
   e^{ikd\cdot x}=\int_{\partial O}\frac{e^{ik|x-y|}}{4\pi|x-y|}q(y)\,dS_y
                 \qquad(x\in O).
\]
这是外体总场在外体内部补零的 Green 表示，不用内 Dirichlet 非共振。取 \(x=0\) 给 \(\|q\|_1\ge2\pi\)。另在过原点且垂直于 \(d\) 的半径 \(1/2\) 圆盘积分，左端为 \(\pi/4\)。对固定 \(y\)，用其盘平面投影为极坐标中心，各方向至多遇一段径向区间。轴距为 \(a\) 时
\[
 \left|\int_{r_1}^{r_2}
      e^{ik\sqrt{r^2+a^2}}\frac{r\,dr}{\sqrt{r^2+a^2}}\right|\le2/k .
\]
积分角度并乘 \(1/(4\pi)\)，得 \(\|q\|_1\ge\pi k/4\)。

还有普适的 \(\|q\|_2\le C_0(1+k)\)。取 \(\chi\) 在 \(B_2\) 上等于一、支于 \(B_3\)，设 \(u=U-e^{ikd\cdot x}+\chi e^{ikd\cdot x}\)。它零迹、出射，\((\Delta+k^2)u=g\)，\(\|g\|_2\le C(1+k)\)。在 (6) 的标量版用 \(\phi=\max(4,|x|)\)，右端需另加
\[
  2\Re\left(\overline{x\cdot\nabla u+u-ik\phi u}\,g\right).
\]
大球通量趋零，内端通量为 \(-s|q|^2\)。令 \(E=\int_{B_4\setminus\bar O}(|\nabla u|^2+k^2|u|^2)\)。将 \(u\) 在 \(O\) 内补零，Poincaré 不等式因 \(B_{1/2}\) 固定而对低频也一致，故
\[
          E+(1-\delta)\|q\|_2^2\le C(1+k)\sqrt E .
\]
上界得证。

由于 \(|n-x/|x||\le\sqrt{2\delta}\)，且径向图面积因子 \(|x|^3/(x\cdot n)\le2\)，迎波帽 \(\{d\cdot n<-1+\eta\}\) 的面积至多 \(C(\eta+\delta)\)。选普适小 \(\eta\)，再选 \(\delta\le\eta\) 充分小。Cauchy–Schwarz 使迎波帽最多消耗前述 \(L^1\) 下界的一半。总面积有界，故帽外 \(L^2\) 平方质量至少为 \(c_1(1+k)^2\)，也至少为 \(c_2\|q\|_2^2\)。式 (3) 的权在全壁至少为 \(-\delta\)，在帽外至少为 \(\eta-\delta\)。再减小 \(\delta\) 即得 (8)。

**实相不可塌缩。** 若 \(O/R\) 还属于这一近球类的固定光滑紧族，则
\[
             \min_{|a|=1}\|\Re(aq_O)\|_2\ \ge\ c_{\rm family}\,kR .      \tag{9}
\]
仍取 \(R=1\)。上面的乘子估计给外端固定领圈的 \(\|U\|_{H^1}\le C(1+k),\ \|U\|_2\le C\)。局部 Dirichlet 估计给较小领圈的 \(H^2\) 范数至多 \(C(1+k)^2\)。取紧支光滑向量场 \(Y\)，在壁上为坐标向量的切投影，靠壁时沿法线常值。则 \(z=YU\) 零迹，\(\|z\|_{H^1}+\|[\Delta,Y]U\|_2\le C(1+k)^2\)。对 \(z\) 用上述带源恒等式，取 \(\phi=0\) 并舍去非负体积分，得 \(\|\partial_n z\|_2\le C(1+k)^2\)。壁上 \(\partial_n z=Yq\)，故 \(\|\nabla_\Gamma q\|_2\le C(1+k)^2\)。这些常数依赖光滑紧族，不能仅靠原来的近球条件。

旋相使 \(q=g+i h\) 中实部范数最小。在 \(d\cdot J\) 对 \(h\nabla_\Gamma g\) 分部积分，所乘切场 \(s d_{\rm tan}+(d\cdot n)t\) 的散度一致有界，故
\[
             |d\cdot J(q)|\le C\|g\|_2(1+k)^2 .
\]
与 (8) 比较得 (9)。近球条件下的 (8) 和 (9) 都只需一体真实散射，内壁只用于相位流传回。

## 5　用于完整二重空间及更高重数

固定夹层实模态两平面，基为 \(w_1,w_2\)，内壁法导记 \(q_I(v)\)。置 \(J_0=J(q_I(w_1+i w_2))\)。若
\(w=c_1w_1+c_2w_2\)，\(C=[\Re c,\Im c]\)，则 \(J(q_I(w))=(\det C)J_0\)。物理 \(C\) 必可逆。

**用共同矩阵。** 在此实平面上写二次型
\[
 K(d)[v]=k N(q_I(v))+2k^3\|v\|_{L^2(Q)}^2
           +\mathcal D_O(q_O(v))/(2k)+kR\,d\cdot p(q_I(v)).
\]
静态延拓保实，故 (4) 要求
\[
 \operatorname{tr}\big(S_* K(d)\big)<\sigma d\cdot J_0,\qquad
 S_*=CC^t/|\det C|,\quad \sigma=\operatorname{sgn}\det C .                \tag{10}
\]
这里的 \(S_*\) 与第 64 轮通量式的行列式一矩阵必须相同。若 \(K(d)\succeq0\)，即使奇异也有 \(|d\cdot J_0|>2\sqrt{\det K(d)}\)。若不定，不应套用此平方根下界，仍可对候选 \(S_*\) 使用 (10)。对任意重数，只要完整复本征空间每一元素都满足
\[
 k N(q_I(w))+2k^3\|w\|_2^2+\mathcal D_O(q_O(w))/(2k)
       \ge |J(q_I(w))-kR\,p(q_I(w))| ,
\]
则无实方向匹配。

**尺度一致的相位障碍。** 在 (8) 的条件下，取 \(q_O\) 的实 \(L^2\) 配对作实模态内积，外壁零 Cauchy 唯一性保证正定。用此内积的任意两平面规范基，记 \(C\) 的两奇异值为 \(\sigma_1,\sigma_2>0\)。则
\[
 |d\cdot J_0|\ \ge\
 c_* kR\left(\frac{\sigma_1}{\sigma_2}+\frac{\sigma_2}{\sigma_1}\right)
 \ \ge\ 2c_* kR .                                                       \tag{11}
\]
这要求相位越失衡，归一化后的转动越大。完整重数二时 \(J_0\) 仅差符号，若 \(|J_0|<2c_* kR\) 就排除所有实方向。任意重数可在所有规范两标架上取最大值。特别是其最大值为 \(o(kR)\) 的几何序列不可能一直匹配，不需要先下界化任何辐射 Gram。

## 6　几何说明和反驳检查

以下几何说明为直接书面推论，未另送审。

1. 若 \(\partial_n(|x|+d\cdot x)\ge0\) 于整外壁，且原点在实体内，则 (3) 已强制 \(d\cdot J(q_I)>0\)。例如 \(d=e_3\)，椭球三轴 \(a,b,l\) 满足 \(a,b\le l\)，不限制长宽比，按未归一化外法向计算权为 \(1+|x|x_3/l^2\ge0\)。还可在避开后极的紧片作充分小光滑扰动，无需保留任何轴对称。单凭这一相位流条件不能推出所有长形内外壁对都不匹配。
2. 对固定严格星形外壁，若该权非负、零集面积为零，则固定 \(d\) 也有 (8) 式，常数允许依赖外壁和方向。将 \(s/R\) 的下界和内切球半径改成相应固定正数，\(L^1,L^2\) 两估计照常成立。权的小正次水平集面积趋零，可用它替换迎波帽。这里不声称对任意星形体或微扰后的入射方向统一。
3. 更换原点 \(x\mapsto x-z\) 会将 \(J\) 改为 \(J-2Lz\)，其中 \(L=\int\operatorname{sym}(n\otimes j)\)。因此不能在 (1) 中两壁各用不同球心。第 64 轮给了 \(L\) 的通量等式，未给这里对选定原点 \(J\) 的正下界。无向轴在 (10) 中要分开检验两种朝向，不能随意调换 \(\sigma\)。
4. 本文的 \(Z\) 是真实总场导出的出射向量。取复稳定线时 \(|d|^2\) 可能大于一，而且复向量的散度与旋度配方不再消去交叉项。从 (11) 排除的是实轴实现，不能反推所有稳定线均消失。没有证明任意几何中的 \(K(d)\) 必有指定符号，亦未证明归一化的 \(J_0\) 必小。
5. 静态型的复零空间至多一维。对光滑 \(g\)，若 \(\mathcal D_O(g)=0\)，其调和延拓 \(V\) 既无旋也无散。向实体内补零后仍分布无旋，因为切向跳跃为零。因此全空间存在势 \(F\)，\(\nabla F=V\)，其在连通的实体内为常数。球外调和展开 \(V=a/r+O(r^{-2})\) 的首项由无散给出 \(a=0\)。故 \(F\) 在无穷远趋于常数，减去这个常数后就是外域静电容量势的某个倍数，由内外同迹、Dirichlet 唯一性确定。反过来容量势的梯度也给出核向量。所以在任一真实夹层两相平面上，\(\mathcal D_O\) 的实秩至少一。真实 \(q_O\) 本身不会是常相位的容量密度，否则一个实相在外壁上有零 Cauchy 数据。这里不能因此断言两相平面上严格正定。

## 7　数值大小与证据边界

**可复算的保守常数，未另送审。** 为使 (8) 和 (11) 能直接作充分检验，给一组刻意取小的数。令 \(R=1\)，在 \(2\le r\le3\) 取 \(\chi=1-3(r-2)^2+2(r-2)^3\)，两侧接常数。它分片光滑且一阶连续，弱二阶导数有界，可直接在两界面拼接乘子积分。于是 \(|\chi'|\le3/2,\ |\Delta\chi|\le15/2\)，\(\|g\|_2\le80(1+k)\)。零延拓后沿每条射线从 \(1/2\) 积分，用 \(\int_{1/2}^4r^{-2}dr\le2\) 得
\(\|u\|_{L^2(B_4)}\le8\sqrt E\)。故乘子范数至多 \(16\sqrt E\)，
\[
   E+\tfrac34\|q\|_2^2\le2560(1+k)\sqrt E,\qquad
   \|q\|_2\le1600(1+k).
\]
\(L^1\) 下界至少 \(\tfrac12(1+k)\)，总面积不超过 \(8\pi\)。取 \(\eta=10^{-10}\) 且 \(\delta\le\eta\)，迎波帽投影到单位球后弦半径至多 \(2\sqrt{2\eta}\)，面积放大因子至多二，故帽面积不超过 \(16\pi\eta\)。帽上 \(L^1\) 质量至多 \(1600\sqrt{16\pi\eta}(1+k)<(1+k)/4\)，帽外 \(L^2\) 平方质量大于 \((1+k)^2/500\)。由 (3)，
\[
 \frac{d\cdot J(q_I)}{k\|q_O\|_2^2}>
             \frac{\eta}{500\cdot1600^2}-\delta .
\]
因此 \(\delta=c_*=10^{-20}\) 可用。这一显式数值仅保证检验非空，实际判断优先使用 (2)、(3)、(4) 的几何权和真实压力。

**审查记录。** [合并加强稿的原生事实 b6d81e57b668b036](../../experiments/danus/signed-runs/round65-positive-uniform/b6d81e57b668b036.md) · [核验 46f290751b3edce6](../../experiments/danus/signed-runs/round65-positive-uniform/receipt.json) · [独立意见](../../experiments/danus/signed-runs/round65-positive-uniform/verification.json)。该事实包括 (1)、(2) 的证明，(3)、(8)、(9)、(11) 的结论与排除。式 (4) 和 (10) 是直接代入常数相位并取两列配对的推论。

[初稿](../../experiments/danus/signed-runs/round65-positive/proposal.json)的[首次意见](../../experiments/danus/signed-runs/round65-positive/gateway-error/verification.json)与[再次意见](../../experiments/danus/signed-runs/round65-positive/gateway-error2/verification.json)均为 correct，但[首次网关](../../experiments/danus/signed-runs/round65-positive/gateway-error/receipt.json)及[再次网关](../../experiments/danus/signed-runs/round65-positive/gateway-error2/receipt.json)都返回 HTTP 500。两次均没有签发事实或核验编号。仅以上合并稿计为入图。全文为数学推导及 AI 文字审查，没有 Lean 内核证书。
