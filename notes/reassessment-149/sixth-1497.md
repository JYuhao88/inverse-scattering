# 第 1497 轮　完整零壁上的抛物纤维与远端六次幂界

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [逐面流](parabola-647.md) · [下游平面](downstream-788.md) · [真壁压力](pressure-789.md) · [径向相位](scalar-458.md) · [外部能量](hull-161.md)

**纸笔候选。** 沿用 647 的逐截面零流。新增输入是沿另一族纤维的两端零迹对二次多项式的约束，以及一个仅用一阶壁迹、在散射余项中却由三阶导数控制的乘子。对任一固定严格嵌套候选，得出同时限制远端体积、真实外压力及室能量的六次幂界。无统一曲率、面积、连通颈宽和谱位条件。仍允许近区内的孤立同测。

## 一　结论

用波数一的坐标。给定光滑合法 \(I\Subset O\)，\(\bar I\subset B_R,\ R\ge1\)。记 \(p=e^{id\cdot x}\)，\(U=p+V\) 为内件的真实总场，\(q_O\) 为外件真实总场沿材料朝外法向 \(\nu\) 的法导。置
\[
 \Omega=O\setminus\bar I,\quad M=\int_{\partial B_R}|V|^2,\quad
 r=|x|,\quad n=x/r,\quad z=d\cdot x,\quad
 s=(r+z)/2,\qquad \alpha=s/r .
\]
若指定束同测，则对任意 \(T\ge32R\)，以绝对常数 C 有
\[
\begin{split}
 &\int_{\Omega\cap\{s>T\}}\alpha
 \left(|U|^2+|\nabla U|^2+|n-d|^6+\frac{|n-d|^2}{r^2}+\frac1{r^4}\right)dx\\
 &\quad+\int_{\partial O\cap\{s>T\}}\alpha\,|q_O|^2\,dS
       \ \le\ C MT(R/T)^6.                                         \tag{1}
\end{split}
\]
可分别对不同包围球及 T 使用。只取总体积项时不需解外件。只取下游真压力时，因 \(z>T\) 给 \(s>T,\ \alpha\ge1/2\)，原 [789 的无权界](pressure-789.md) 的 \(O(MR^2/T)\) 可改为 \(O(MR^6/T^5)\)。特别在任何 \(n\cdot d\in[-1+\delta,1-\delta]\) 的固定角带，半径 \(r>L\ge64R/\delta\) 的外伸材料体积至多 \(C_\delta MR^6/L^5\)。原来的 [647](parabola-647.md) 结合球外梯度尾式在同一角带给 \(O_\delta(MR^2/L)\)。

同测时 \(U\) 在 \(\partial O\) 为零，法导为 \(q_O\)，这是由 Rellich 和外域唯一延拓给出的整张真实 Cauchy 数据。证明中不会由两场远幅相同断言它们在外件内部都物理存在。

## 二　球外慢变化部分

记 \(B=e^{-ir}V\)。使用如下固定阶估计，对 \(0\le m\le4,\ r\ge4R\)，
\[
          \|\nabla^m B\|_{L^2(\partial B_r)}
                       \le C_m(R/r)^m\sqrt M .                      \tag{2}
\]
给出证明避免额外的高频近似。以二范数归一的球谐展开出射 V，每一角阶 l 的 \(rB\) 径向因子在常数相位外是
\[
 b_l(1/r)=i^{l+1}r e^{-ir}h_l^{(1)}(r),\qquad
 |b_l(w)|^2=\sum_{j=0}^l c_{lj}w^{2j}\quad(w\in\mathbb R),\quad
 c_{l0}=1,\quad
 \frac{c_{l,j+1}}{c_{lj}}
   =\frac{2j+1}{2j+2}(l-j)(l+j+1).
\]
\(b_l\) 为 l 次多项式，由球 Hankel 递推即得。平方模递推也可从 \(Y=|rh_l^{(1)}|^2\) 的
\(Y'''+4(1-l(l+1)/r^2)Y'+4l(l+1)Y/r^3=0\) 比幂核对。

在实函数参数 \(\theta\) 上，三角多项式 \(b_l(2\cos\theta/r)\) 模至多 \(|b_l(2/r)|\)。延到虚高 h 后至多再乘 \(e^{l|h|}\)，由 Laurent 多项式两端的最大模原理。用半径 \(1/(l+1)\) 的 Cauchy 估计，在 \(\theta=\pi/3\) 处换回变量 w，得
\[
 |b_l^{(i)}(1/r)|\le C_i r^i(1+l)^i |b_l(2/r)|.
\]
故径向求 m 阶导数至多损失 \(C_m(1+l)^m/r^m\)。笛卡尔导数可由径向导数和 \(r^{-1}\) 乘球面转动场写出，系数是 n 的光滑函数。转动场在 l 阶内算子范数至多 \(\sqrt{l(l+1)}\)。展开各项，先以系数上确界提出，再按角阶正交求和即可。所需逐阶比较为
\[
 (1+l)^m |b_l(2/r)|\le C_m R^m |b_l(1/R)|.
\]
在 \(l\le8R\) 用单调性。其余 l，\(c_{lj}R^{-2j}\) 在 \(j\le\lfloor l/2\rfloor\) 前各步增长至少十六倍，前四分之一的和比全和小指数因子；后面各项在 \(2/r\le1/(2R)\) 自带指数因子。得 (2)，可先取有限和再在外部内紧集取极限。

用 \(\tau=r-z,\ \varphi\) 为另外两坐标，\(\varphi\) 绕 d。则
\[
 r=s+\tau/2,\quad z=s-\tau/2,\quad |x-zd|=\sqrt{2s\tau},\quad
 dx=r\,ds\,d\tau\,d\varphi,\quad |\nabla s|^2=\alpha.
\]
三坐标正交，轴的零测集可略。固定 \(\tau,\varphi\) 对 s 求导，\(|\partial_s^i x|\le C_i(r/s)^{1/2}s^{1-i}\) 对 \(i\ge1\) 成立。故 \(1\le m\le3,\ L\ge4R\) 时
\[
 \int_{s>L}\alpha |\partial_s^m B|^2\,dx
       \le C_m ML(R/L)^{2m}.                                       \tag{3}
\]
事实上链式法则的 j 阶笛卡尔项平方乘 \(\alpha\) 后至多
\(C_m L^{-2(m-j)}(r/L)^{j-1}|\nabla^j B|^2\)，其中 \(1\le j\le m\)。按 (2) 在 \(r>L\) 积分即得。这里允许 \(\tau/s\) 无界。

## 三　两端为零时，积分相流不能由二次多项式承担

对任意有界实区间 J，复值 \(f\in H^3(J)\) 在两端取零。存在与长度无关的常数 C，使
\[
       \left|\int_J\Im(\bar f f')\right|
             \le \tfrac12\int_J|f|^2+C\int_J |f'''|^2 .              \tag{4}
\]
右端的高阶导数只取在开区间内，不对补零函数求高阶导数。

为证此式，先在单位段用 \(\|f'\|_2\le C_0(\|f\|_2+\|f'''\|_2)\)，无端点条件。可由起点 Taylor 二次项和积分余项以及二次多项式上的范数等价得到。选固定 \(N>4C_0\)。长度不小于 N 时均分成长度在 \([N,2N]\) 的段，逐段缩放上式，Cauchy 不等式即给 (4)。

长度 \(l<N\) 时取两端零的二次多项式 Q，\(Q''\) 等于 \(f''\) 的平均。令 \(h=f-Q\)，其二阶导和一阶导都均值零，故
\(\|h'\|_2\le C l^2\|f'''\|_2,\quad \|h\|_2\le C l^3\|f'''\|_2\)。
Q 只是实二次函数乘一个复常数，点态 \(\Im(\bar Q Q')=0\)。写
\[
 \int\bar f f'=\int\bar Q Q'+\int\bar h Q'+\int\bar f h' .
\]
中项分部，故虚部绝对值至多 \((2\|f\|_2+\|h\|_2)\|h'\|_2\)，得 (4)。

**反查。** 不能仅凭积分流把三阶换成四阶。在 \(J=(-a,a),\ a=\sqrt7/2\) 取
\(f=(1-y^2)(1-i\sqrt7\,y),\ y=s/a\)。
则 \(\int_J \Im(\bar f f')=-\int_J|f|^2\) 且 \(f^{(4)}=0\)，由 \(\int y^2(1-y^2)^2/\int(1-y^2)^2=1/7\) 即得（两积分在 \([-1,1]\)）。这只是积分型引理的反模型，不是真室和逐截面零流的反例。

## 四　先得六次幂的总场界

令 \(A=e^{-is}U=e^{-i\tau/2}+e^{i\tau/2}B\)。无散流 \(J=\Im(\bar U\nabla U)\) 在两壁为零，故对几乎每个 \(s>0\)
\[
                 \int_{\Omega_s}(|A|^2+\Im(\bar A A_s))
                         \,d\tau\,d\varphi=0 .                       \tag{5}
\]
确实 \(J\cdot\nabla s=\alpha(|A|^2+\Im(\bar A A_s))\)。用 s 的紧支实函数测试，得到 (5) 左边乘 s 在正半轴为常数，因 \(\Omega\) 有界故为零。相位正负号由 \(U=e^{is}A\) 决定。由此先得对 \(L\ge4R\)
\[
 \int_{\Omega\cap\{s>L\}}\alpha |U|^2\,dx
   \le\int_{s>L}\alpha |B_s|^2\,dx\le C ML(R/L)^2.                   \tag{6}
\]

对 \(L\ge8R\)，取 \(\chi\) 为 s 的实光滑截断，在 \(s\le L/2\) 为零，\(s\ge L\) 为一，i 阶导数至多 \(C_i L^{-i}\)。固定 \(\tau,\varphi\)，把
\(f=\sqrt{s}\chi(s)A\)
限制于 \(\Omega\) 沿该纤维的每一个开区间。两端必为零，来自壁的零迹或截断。即使有任意多个区间，也可按非负积分求和。将 (4) 逐段积分于 \(d\tau\,d\varphi\)，用 (5) 及实权求导不贡献虚部，得
\[
 \int_{\Omega\cap\{s>L\}}\alpha |U|^2\,dx
 \le\int |f|^2\,ds\,d\tau\,d\varphi
 \le 2C\int |\partial_s^3 f|^2\,ds\,d\tau\,d\varphi
 \le C' ML(R/L)^6 .                                                 \tag{7}
\]
最后两积分均只在室内计算。末步用 \(|(\sqrt{s}\chi)^{(i)}|\le C_i\sqrt{s}\,L^{-i}\) 和 (3)。有至少一次导数落在 A 上时只剩 B 的导数；无导数落在 A 上时用 (6) 乘 \(L^{-6}\)。所有量都可积，故区间求和与虚部配对有效。未沿纤维逐根假定相流为零。

同一估计适用于 \(\nabla U\)，取 \(L\ge16R\)。以 \(b=\sqrt{\alpha}\chi\) 测试 Dirichlet 方程，得
\[
              \|\nabla(bU)\|_2^2=\|bU\|_2^2+\|U\nabla b\|_2^2 .
\]
在 \(s>L/2\)，\(|\nabla\alpha|\le C\alpha/s,\ |\nabla b|\le C\sqrt{\alpha}/L\)，故由 (7) 即得。

## 五　从流量到几何和完整外压力

本节取 \(L=T\)，\(w=\alpha\chi^2,\ E=(MT)^{1/2}(R/T)^3\)。记 \(\|H\|_w^2=\int_\Omega w|H|^2\)。由上节，\(\sqrt\alpha\,U,\sqrt\alpha\,\nabla U\) 在 \(s>T/2\) 的室内二范数至多 \(CE\)。对任意光滑标量或张量 H，有
\[
        \int_{\partial O}w|q_O||H|\,dS
              \le CE(\|H\|_w+\|\nabla H\|_w).                        \tag{8}
\]
确实 U 在室外补零后，\((\Delta+1)|U|\) 是非负测度，在外壁至少为 \(|q_O|dS\)，见 [789 第二节](pressure-789.md)。可在室内对 \((|U|^2+\varepsilon^2)^{1/2}-\varepsilon\) 用凸性，再在 \(q_O\ne0\) 的壁片用模的单侧展开识别边界系数。测试 \(w|H|\) 分部一次，用 \(|\nabla w|\le C\alpha|\chi|/T\) 及 \(|\nabla|H||\le|\nabla H|\) 得 (8)。所有测试只在 \(r>T/2\) 使用，故可在外壁两侧用内件的同一个光滑场，再作大球截断和光滑逼近。

改用径向调制
\[
 F=e^{-ir}U=P+B,\qquad P=e^{i(z-r)},\qquad
 G=(\partial_r+1/r)F=\tfrac i2\Delta F .
\]
最后一等式由 Helmholtz 方程给出，对 P 和 B 各自成立，相应部分记 \(G_P,G_B\)。在外壁有 \(G=e^{-ir}(n\cdot\nu)q_O\)，故 \(|G|\le |q_O|\)。由 (2) 球层积分，
\[
          \|\nabla^3 B\|_w+\|\nabla^4 B\|_w\le CE.
\]
设 \(\eta=d-n,\ \delta=1-n\cdot d=|\eta|^2/2\)。直接微分给
\[
 G_P=(1/r-i\delta)P,\qquad
 \bar P\nabla G_P=\delta\eta-n/r^2+i(\eta/r-\nabla\delta).
\]
实部两项的内积非负。虚部乘 r 在 n 的切平面上的分量为两倍 \(\eta\) 的切向分量，沿 n 分量等于 \(\eta\cdot n\)。所以
\[
 |\nabla G_P|^2\ge |\eta|^6/4+|\eta|^2/r^2+1/r^4,\qquad
 |\nabla^2 G_P|+|\nabla^3P|\le C|\nabla G_P| .                        \tag{9}
\]
后一式由 \(|\nabla^i n|\le C_i/r^i,\ |\nabla\delta|\le|\eta|/r,\ |\eta|\le2,\ r>1\) 即得，各项至多 \(C(|\eta|^3+|\eta|/r+1/r^2)\)。特别
\[
             \|\nabla^2G\|_w+\|\nabla^3F\|_w
                     \le C(\|\nabla G\|_w+E).                       \tag{10}
\]

置 \(X=\|\nabla G\|_w\)。对其平方分部，
\[
 X^2\le \int_{\partial O} w|q_O||\nabla G|
        +\int_\Omega w|G||\Delta G|
        +\int_\Omega|\nabla w||G||\nabla G|
      \le CE(X+E).
\]
第一项用 (8) 测 \(\nabla G\) 及 (10)，后两项用 (10) 和 \(\sqrt\alpha\,G\) 在 \(s>T/2\) 的二范数界。内壁全部在截断外。得 \(X\le CE\)，由 (9) 和 \(\nabla G_B=\tfrac i2\nabla\Delta B\) 已得 (1) 的几何部分。

**去掉径向法向权。** 只用 G 的迹会留下 \(|n\cdot\nu|\)。令 \(Y=\|\nabla^2 F\|_w\)。对 \(\partial_i F\) 逐列作同一分部，外壁有 \(|\nabla F|=|q_O|\)，故
\[
 Y^2\le C\int_{\partial O}w|q_O||\nabla^2 F|
     +C\int_\Omega w|\nabla F||\nabla^3 F|
     +C\int_\Omega |\nabla w||\nabla F||\nabla^2F|
     \le CE(Y+E).
\]
这次 (8) 测 \(\nabla^2F\)，三阶项用 (10) 和刚得的 X 界。于是 \(Y\le CE\)。最后 (8) 测 \(\nabla F\)，得到 (1) 的压力项。无须形算子界，也未把完整零迹在切除部分当成高阶零迹。证毕。

## 六　任意薄的伸出也按单位邻域付费

给定 \(0<\sigma<1\)，记
\[
              K_L=\bar O\cap\{r\ge L,\ |n\cdot d|\le1-\sigma\}.
\]
存在 \(C_\sigma\) 使 \(L\ge C_\sigma R\) 时
\[
    |\{x:\operatorname{dist}(x,K_L)<1\}|
                   \le C_\sigma MR^6/L^5,\qquad
    \sup_{x\in\bar O,\ |n\cdot d|\le1-\sigma} r
                   \le C_\sigma R(1+M^{1/6}).                       \tag{11}
\]
这是在两极以外控制每一个点。不给薄端施加任何内球、曲率或体积分数条件。

证明先取 \(p_0\in K_L\)。在 \(B_3(p_0)\) 内 \(r>L/2,\ |n\cdot d|\le1-\sigma/2\)，可取 \(s>c_\sigma L\)。若
\[
   \sum_{j=3}^5\int_{B_3(p_0)}|\nabla^jB|^2\ge b_\sigma,             \tag{12}
\]
直接按 (2) 的同一证明用至五阶计费。否则 Sobolev 嵌入给 \(B_2(p_0)\) 内 \(|\nabla^3B|\le C\sqrt{b_\sigma}\)。这里各点整球都在内件外。取固定方向 \(e=(d-n(p_0))/|d-n(p_0)|\)，
\[
             \partial_e^3P=P\bigl((i\eta\cdot e)^3+O(1/r)\bigr).
\]
故选小的固定 \(a_\sigma>0\)，再取 \(b_\sigma\) 足够小，L 下界足够大，在 \(B_{2a_\sigma}(p_0)\) 中 F 的一实单位投影的三阶 e 导数始终 \(\ge c_\sigma>0\)。投影沿 \(p_0\) 处主项；该球内 P 的相位变化至多 \(4a_\sigma\)。并有 \(\sup|\nabla^3 F|\le C\)。

下面证明 \(|O\cap B_{a_\sigma}(p_0)|\ge c'_\sigma>0\)。为自足起见，先列出统一的小值估计。对 \(0<h\le a_\sigma\) 置
\[
 N_h=h^3+\sum_{j=0}^2 h^j|\nabla^jF(p_0)|,\qquad
 Z_h(y)=F(p_0+hy)/N_h .
\]
在单位球 \(\|Z_h\|_{C^3}\le C\)，由 Taylor 即得，且
\[
         |\{y\in B_{1/2}: |Z_h(y)|<u\}|\le C_\sigma u^{1/3}
                          \qquad(0<u<1).                           \tag{13}
\]
若 \(h^3/N_h\) 不小于预定小常数，沿 e 的上述实投影三阶导数有固定下界。否则 \(Z_h\) 与其二阶 Taylor 多项式在 \(C^2\) 内相差至多 \(C h^3/N_h\)。该多项式于中心的零至二阶系数范数和有下界，平移至任意单位球点仍有统一下界，因反向平移矩阵有界。取得预定常数充分小，在每点 Z 本身的一实或虚分量的某个零至二阶方向导数模有正下界，二次混合项可用极化。由三阶上界，该下界减半后保持于固定小球，有限个球足够。在各球上沿相应方向作一维估计，即得 (13)。一维事实可由差商看出：模低于 u 的集合长度为 m 时，能在其中取 \(j+1\) 个间距至少 \(m/(2j+2)\) 的点，j 阶差商至多 \(C_j u/m^j\)，若 j 阶导数模有正下界，则 \(m\le C_j' u^{1/j}\)。零阶直接用模下界。

若体积分数从小球到 \(a_\sigma\) 首次跌至 \(\varepsilon\)，取该半径 h。因 \(p_0\) 在闭实体内且每一件光滑，起始密度为一或二分之一。于是
\[
             |D_h|\le C\varepsilon,\qquad
             |D_h\cap B_{1/2}|\ge c\varepsilon,\qquad
             D_h=\{y\in B_1:p_0+hy\in O\}.
\]
将 \(Y_h(y)=U(p_0+hy)/N_h\) 在 \(D_h\) 之外补零。模在 \(D_h\) 上等于 \(|Z_h|\)，且 \((\Delta+h^2)Y_h=0\) 在 \(D_h\)，球内实际壁零迹。由 (13) 取 \(u=c_\sigma''\varepsilon^3\)，得
\(\|Y_h\|_{L^2(B_{1/2})}\ge c_\sigma'''\varepsilon^{7/2}\)。
反之对 \(1/2\le r_1<r_2\le1\)，以球内截断乘场作 Dirichlet 测试，再用三维 Sobolev 和 Hölder，有
\[
   \|Y_h\|_{L^2(B_{r_1})}
          \le C (r_2-r_1)^{-1}\varepsilon^{1/3}\|Y_h\|_{L^2(B_{r_2})}.
\]
在半径一至一半等距用十二次，右侧至多 \(C'\varepsilon^4\)，与固定充分小的 \(\varepsilon\) 矛盾。端点本属内点时同样适用。由此得到所说体积下界。

现在从 \(K_L\) 选极大的一族互距至少六的点。半径三球内部不交。满足 (12) 的点数由球层积分至多 \(C_\sigma MR^6/L^5\)，其余点各有固定正体积落在 (1) 的角带内，个数也受同一界控制。半径七的球覆盖整个单位邻域，证得 (11) 第一式。

若一处 \(p_0\) 的半径 \(r_0\) 足够大，在以它为心的 \(c_\sigma r_0\) 球中仍有 \(r\ge r_0/2,\ |n\cdot d|\le1-\sigma/2\)。由实体连通且包含 I，沿到 \(p_0\) 的距离取值可选 \(\gtrsim_\sigma r_0\) 个互距至少三的闭体点。对这些单位球用第一式，得 \(r_0\le C_\sigma MR^6/r_0^5\)，证毕。只需这一段距离取遍，不要在整条通路上有角带限制。

## 七　非空应用和界限

例如内件在 \(B_{R/2}\)，\(x\cdot\nu_I\ge cR\) 对固定 \(c>0\) 成立。则 \(M\le C_cR^2\)，故不论外件如何选择，任何离开两极固定角度的材料点均须在 \(C_{c,\sigma}R^{4/3}\) 以内。

核对 M。壁面积由散度定理至多 \(C_cR^2\)。令 \(A\) 为 \(e^{ir}A/r\) 归一的远幅，\(N=\int_{\partial I} x\cdot\nu_I |q_I|^2\)，\(Q=\|q_I\|_{L^2(\partial I)}\)。[161 式 (1)](hull-161.md)、光学定理及壁荷表示给
\[
 cRQ^2\le N\le 2R\|A\|_2^2+8\pi |A(d)|
          \le C R |A(d)|\le C_c R^2 Q .
\]
因而 \(Q\le C_cR,\ \|A\|_2^2\le C_cR^2\)。由 [647 式 (4)](parabola-647.md) 或径向相位的伸缩恒等式，
\(\int_{X_I}|\nabla B|^2\le 2\int_{\partial I}(1+|r-z|)|q_I|\le C_cR^3\)，这里 \(X_I\) 为内件外域。对 \(l\le R/2\)，第二节的系数比给 \(|b_l(1/R)|\le C\)（\(R\ge2\)），故 M 中这些项由远幅二范数平方控制。对 \(l>R/2\)，在 \(R/2<r<R\) 仅用球面梯度，因 \(l(l+1)/r^2\ge1/4\) 且径向平方模单调，至少给出 R 乘 M 的这些项的八分之一。证得所需界。

可取具有固定正径向下界和固定斜率上界的星形内件族，允许非凸、无对称性和任意高阶振荡。具体如取
\[
 r_I(\omega)=\tfrac R4\{1+\epsilon m^{-1}\cos(m\omega_3)
                                     +\epsilon^2\omega_1\omega_2\},
 \qquad 0<\epsilon<1/10 ,
\]
m 为足够大的整数。赤道附近振荡谷的子午曲率反号，法向与径向夹角仍一致小。取外件为包住 \(B_R\) 的光滑主体，沿垂直 d 的一方向用任意细的光滑长指连至距离 \(R^{3/2}\)，末端可以比任何指定幂更细。对所有充分大 R 排除同测，甚至不要求该长指形状、途中朝向或末端有统一尺度。若只保留 (1) 的体积上界，细指本身可使其贡献任意小；第六节才消除了这个障碍。没有声称这些实例通过项目其他全部必要检验。

局限在两极仍然明显，尤其不能把 (11) 的离轴限制替成无角条件。M 取真实内件球上读数，未给任意俘获几何的通用频率增长率。本稿未判定一般同测或任何构造的存在。
