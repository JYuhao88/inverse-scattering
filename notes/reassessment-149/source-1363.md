# 第 1363 轮　从包围球外积累横向导数，内件可有任意亏格

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1341 逐矩散度](transfer-1341.md) · [1343 秩一乘子](rank-1343.md) · [1343 折返项](return-1343.md) · [1362 横向应力](stretch-1362.md)

## 一　固定嵌套对的全频判据

取原题的 \(I\Subset O\)、指定入射 \(d\in S^2\)。作平移并去掉公共入射常相，使
\(\bar I\subset B_a(0)\)，不要求原点在 I 中。取一个非零实对称半正定矩阵 L 和仿射场 Y，满足
\[
             Ld=0,\qquad Y=Lx+Ax+b,\qquad A^\top=-A .
\]
两壁都取实体外法向 \(\nu\)。假设
\[
                           Y\cdot\nu\ge0\qquad(\partial I).          \tag{1}
\]
在外壁上记 \(r=|x|,\ n=x/r,\ \gamma=n\cdot\nu,\ \sigma=\sqrt{1-\gamma^2}\)，要求
\[
           r>a,\qquad \gamma>0,\qquad \sigma\le 1-a/r .              \tag{2}
\]
置
\[
 Q=2r/a-1,\qquad
 M=\frac{2(\sigma/\gamma)^2}{
         Q-1+\sqrt{(Q-1)^2-4Q(\sigma/\gamma)^2}} .
\]
若外壁满足
\[
            Y\cdot\nu\le 2(r-a)\gamma(1-M)\,\nu^\top L\nu ,          \tag{3}
\]
则对该 d 的**任何正波数**都排除相同完整复远场。允许所有弱不等式同时取等。

例如 \(L=e e^\top,\ e\perp d,\ |e|=1,\ Y=(e\cdot x)e\) 时，内壁只需
\((e\cdot x)(e\cdot\nu)\ge0\)。可有平行面对、任意多个通孔和任意多次径向折返。取 \(L=1-dd^\top,\ A=b=0\) 时，只检查内壁的横截面方向。本稿还给出不要求 (1) 的单件读数版本。外壁仍有 (2) 的限制。

出发点是将所有立体投影矩在球内一起置零。球外允许正的散度源项，恰为两倍横向导数的模平方。它由夹层的普通 Rellich 等式支付。在外壁前不必预留一整个无源环带让一阶矩的系数超过零阶矩的系数。

## 二　带已知散度的标量角矩

取 I 的真场 \(U=e^{ikd\cdot x}+V\)，V 出射。给定 \(e\perp d\)，令
\(f=\partial_e U=\partial_e V\)。在 \(r\ge a\) 取以 n 为末轴的局部右手标架，记 \(a_j\) 为 f 的第 j 个角矩。具体地，V 可由 \(\partial I\) 上的紧支分布与
\(\Phi(x-y)=e^{ik|x-y|}/(4\pi |x-y|)\) 配对，取该分布沿 e 的分布导数为 f 的源。对
\[
    v=(x-y)/|x-y|,\qquad \zeta=(v_1+i v_2)/(1+v_3)
\]
用该源配对 \(\Phi(x-y)\zeta^j\) 即得 \(a_j\)，特别 \(a_0=f\)。以下按两实坐标解码切向复数。写
\[
 K_j=(2a_{j+1}\overline{a_j},|a_j|^2-|a_{j+1}|^2),\qquad B_j=|a_j|^2 .
\]
由[逐矩式 (3)](transfer-1341.md)的标量情形或[1340 式 (9)](spin-1340.md)在小常数参数处比较系数，
\[
        -r\operatorname{div} K_j=2j B_j+2(j+1)B_{j+1}.                \tag{4}
\]
这是局部源恒等式，所需的南极排除在球外自动成立。标架在切面旋转时 \(a_{j+1}\overline{a_j}\) 按一个切向量的坐标变换，故 \(K_j\) 全局有定义。

在 \(r>a\) 设
\[
 h=2(r-a),\qquad Q=2r/a-1,\qquad
                  J_e=\sum_{j\ge0} h Q^j K_j .
\]
在 \(r\le a\) 直接置 \(J_e=0\)。设 \(a_*=\max_{\bar I}|y|<a\)。球外从 x 看半径 \(a_*\) 的球，有
\[
 |\zeta|^2\le \left(r/a_*+\sqrt{r^2/a_*^2-1}\right)^{-2}.
\]
因 \(2l-1\le l^2\) 对 \(l\ge1\) 成立，\(Q|\zeta|^2\) 在源的一小邻域与任意闭球带上一致严格小于一。逐项的源微分与场点微分保持局部一致可求和性，具体可在小片内选稍大的 \(\sup|\zeta|\) 上界使乘 Q 后仍有余量，再吸收 j 的有限幂。由 \(h(a)=0\)，J 在球面连续且局部 Lipschitz，分布散度没有球面项。

代入 (4) 给出精确式
\[
  \boxed{\quad \operatorname{div}J_e
     =2|\partial_e U|^2-
      \frac{h}{r}(Q+1)^2
          \sum_{j\ge2}(j-1)Q^{j-2}B_j\quad (r>a).\quad}              \tag{5}
\]
事实上 \(-r\operatorname{div}J_e\) 中 \(B_0\) 的系数是 \(-rh'=-2r\)。记 \(w_j=h Q^j\)，则 \(j\ge1\) 的系数为
\[
 2j(w_j+w_{j-1})-r(w_j'-w_{j-1}')
 =hQ^{j-2}(j-1)(Q+1)^2 ,
\]
因 \(rQ'=Q+1,\ rh'/h=(Q+1)/(Q-1)\)。特别是一阶项恰为零。球内没有使用 \(K_j\)，也没有向后穿越内壁的射线余项。

在满足 (2) 的外壁上，\(\sigma\le(Q-1)/(Q+1)\) 保证 M 有意义，
\(0\le M\le (Q-1)/(2Q)\)。由 \(M(Q-1-QM)=(\sigma/\gamma)^2\) 可得
\[
  2(\sigma/\gamma)|a_j a_{j+1}|\le M B_j+(Q-1-QM)B_{j+1}.
\]
乘以 \(Q^j\) 求和，后继项逐项抵消，得到
\[
                J_e\cdot\nu\ge h\gamma(1-M)|\partial_e U|^2.        \tag{6}
\]
这里 \(Q>1\) 对任意 \(r>a\) 成立。用球内截断时若只保留零阶矩，再从一阶系数为零的状态开始传递，不能直接得到这一点。

## 三　消去外球以内的未知压力

反设同测。Rellich 与唯一延拓给出 \(U=0\) 于 \(\partial O\)，而 \(\partial I\) 上本来有 \(U=0\)。记
\(\Omega=O\setminus\bar I,\ q=\partial_\nu U,\ D_L=\nabla\bar U^\top L\nabla U\)。
把 L 分解为正本征值对应的 \(\sum_\ell \lambda_\ell e_\ell e_\ell^\top\)，每个 \(e_\ell\perp d\)。将 (5) 在壳内积分，按 \(\lambda_\ell\) 求和，内壁通量为零，(6) 给
\[
      \int_{\partial O}2(r-a)\gamma(1-M)(\nu^\top L\nu)|q|^2\,dS
                   \le 2\int_{\Omega\setminus B_a}D_L\,dx .          \tag{7}
\]
此处的散度定理只穿过完整的球外开区，球内流恒零。无需给 \(\partial I\) 的各个径向可见分支编号。

在壳内用 Y 和常数 \(\operatorname{tr}L/2\) 作 Rellich 乘子。[1362 截断稿式 (3)](cut-1362.md) 给
\[
 \int_{\partial O}(Y\cdot\nu)|q|^2\,dS
    -\int_{\partial I}(Y\cdot\nu)|q|^2\,dS
                         =2\int_\Omega D_L\,dx .                    \tag{8}
\]
反对称部分不贡献体项，常数乘子的拉普拉斯为零。由 (7) 和 (8)，同测必有
\[
 \boxed{\begin{aligned}
 &\int_{\partial O}\{2(r-a)\gamma(1-M)\nu^\top L\nu-Y\cdot\nu\}|q|^2\,dS\\
 &\qquad+\int_{\partial I}(Y\cdot\nu)|q|^2\,dS
                  +2\int_{\Omega\cap B_a}D_L\,dx \le0 .
 \end{aligned}}                                                     \tag{9}
\]
最后一项严格为正。否则取任一正本征值的 e，\(\partial_e U=0\) 在靠近内壁的非空开区成立，从而在 I 的连通外域成立。又 \(\partial_e U=\partial_e V\)，沿任一完全位于外球以外的平行直线，V 恒定且趋零。因此 V 在外部开区恒零，唯一延拓违背 \(V=-e^{ikd\cdot x}\) 的内壁值。现在 (1)(3) 与 (9) 矛盾。

**单件读数。** 即使 (1) 不成立，也可改用
\[
       \int_{\partial I} (Y\cdot\nu)|q|^2\,dS
                     + 2\int_{B_a\setminus\bar I}D_L\,dx >0 .       \tag{10}
\]
事实上 (2) 和 \(I\Subset O\) 保证 \(B_a\subset O\)，这一数量只需一次 I 真场。还可在 \(S_a\) 直接积分
\[
  2\Re\{(Y\cdot\nabla\bar U+\tfrac12\operatorname{tr}L\,\bar U)
                       \partial_r U\}
       +(Y\cdot n)(k^2|U|^2-|\nabla U|^2)
\]
得到 (10) 左端。若只用 (10) 与 (3)，不对 I 的法向、径向折回、曲率或亏格施加任何条件。未证 (10) 对一切真件自动成立。

## 四　高亏格内件与非球外件

取单位向量 \(e\perp d\)，\(x=y+ze,\ y\perp e\)。在 \(e^\perp\) 内取任一光滑有界连通平面域 G，边界有任意有限个内圈。取其光滑定义函数 p，域内为正，边界上梯度非零，域外严格负。令
\[
                        I=\{x:z^2<p(y)\}.
\]
整体缩放使 \(\bar I\subset B_a\)。此件光滑、连通，边界是 G 的双倍，亏格为内圈数。固定 y 的外部点可沿 e 或其反向走至无穷，故外域连通。取 \(Y=ze,\ L=e e^\top\)，内壁有
\(Y\cdot\nu=2z^2/(4z^2+|\nabla p|^2)^{1/2}\ge0\)。只要有内圈，就没有任何星心。可把许多小孔排在平面内同一条从球心出发的射线上，使射线穿越次数无统一上界。

给定 \(B>2a\)，取任一充分接近 B 的正径向图 \(r=b(n)\)，接近性用 \(C^2(S^2)\)，且 b 关于 \(e^\perp\) 反射对称。则 (2)(3) 成立。确实令 \(v=n\cdot e\)，外法向为
\[
      \nu=\frac{n-\nabla_S\log b}{\sqrt{1+|\nabla_S\log b|^2}} .
\]
由反射对称，\(e\cdot\nabla_S\log b\) 在赤道 \(v=0\) 为零，其绝对值一致为 \(o(1)|v|\)，这里 \(o(1)\) 指 \(C^2\) 距离趋零。因此 \(e\cdot\nu=v(1+o(1))\)，且 \(\gamma\to1,\ M\to0\) 一致。对 \(v\ne0\) 将 (3) 除以 \((e\cdot\nu)^2\)，左侧为 \(B+o(1)\)，右侧为 \(2(B-a)+o(1)>B+o(1)\)。赤道处两侧皆零。外壁可取非旋转、非实解析的光滑图。若为半径 \(2a\) 的球，(3) 到处取等，第三节仍给严格排除。

## 五　两件均无连续旋转对称时也可同时覆盖全部入射方向

固定第三轴。要求内壁水平法向分量可写为
\[
            (\nu_1,\nu_2)=(m_1 x_1,m_2 x_2),\qquad m_1\ge m_2\ge0,
\]
其中系数可逐点不同。外壁满足 (2)，并有
\[
    (\nu_1,\nu_2)=(M_1x_1,M_2x_2),\qquad
    0<M_1\le M_2,\qquad 1/M_1\le 2(r-a)\gamma(1-M).
\]
对每个入射 d，选水平单位向量 \(e=(e_1,e_2,0)\perp d\)，取
\[
 L=ee^\top,\qquad Y=(e_1^2 x_1,\ 2e_1e_2 x_1+e_2^2 x_2,\ 0).
\]
则 \(Y-Lx=e_1e_2(-x_2,x_1,0)\) 是绕第三轴的转动场。在外壁有
\[
  Y\cdot\nu=\frac{(e\cdot\nu)^2}{M_1}
              -M_2(M_2/M_1-1)e_2^2 x_2^2\le \frac{(e\cdot\nu)^2}{M_1},
\]
故 (3) 成立。在内壁则有
\[
           Y\cdot\nu=m_2(e\cdot x)^2+(m_1-m_2)e_1^2x_1^2\ge0 .
\]
由此对这整个几何类的每一固定对、每一个 \(d\in S^2\)、每一个 \(k>0\)，均排除同测。单次应用只取指定的一束。

外件例如取半轴 \(B_1>B_2>B_3\) 均充分接近一个 \(B>2a\) 的坐标椭球。此时 \(M_i=B_i^{-2}/(\sum_j B_j^{-4}x_j^2)^{1/2}\) 一致接近 \(1/B\)，且 \(M_1<M_2\)。因 \(B<2(B-a)\)，外件系数比较 \(1/M_1<2(r-a)\gamma(1-M)\) 有严格余量，(3) 本身在零点仍可取等。在离开两个坐标面 \(x_1x_2=0\) 的任一紧壁片内，允许任意充分小的 \(C^1\) 光滑图扰动，直接用 \(M_i=\nu_i/x_i\) 即可。扰动可破坏解析性、凸性和全部反射对称。

内件例如令 \(t=x_3\)，取
\[
    -1<t<1,\qquad m(t)x_1^2+x_2^2<p(t),\qquad m(t)\ge1 ,
\]
其中 m 在闭区间光滑，p 在开区间内光滑严格正，在端点光滑且有简单零点。整体缩放纳入 \(B_a\)。正的椭圆截面及端点正则性给出光滑合法实体，法向满足上述要求，横截轴比可变。可取 \(m>1\) 及任意多个细腰。

取 \(p(t)=(1-t^2)(\epsilon+(t^2-1/16)^2)\)，\(0<\epsilon<10^{-4}\)。如星心高度 \(t_0\ge0\)，连接至高度 \(-1/2\)、\(x_1=0,\ x_2=\pm1/8\) 的两个内部点，在高度 \(-1/4\) 所截两点的第二坐标差为
\((1/4)(t_0+1/4)/(t_0+1/2)\ge 1/8\)，但该截面第二坐标全宽至多 \(2\sqrt\epsilon<1/8\)。\(t_0\le0\) 时改取上半部即得同一矛盾。

本稿不要求球内任何流体段短于半波长，也不需要控制内区共振或测量球面范数。它仍需足够的外壁比较，尚未解决任意薄夹层或外法向折回时的原题。
