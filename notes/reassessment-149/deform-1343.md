# 第 1343 轮　只在流体上变形的应力乘子与对手体积

[842 径向恒等式](lift-842.md) · [1307 隔离内区](outside-1307.md) · [仿射加转动](shape-1343.md) · [轴向全局延拓](rank-1343.md) · [同轮全频邻域](weights-1343.md)

## 一　允许内区只控制一个方向，甚至没有一致方向

任意真实光滑障碍物 I，外域 D，向外法向 ν 指向 D。假设 \(\bar I\subset B_a\)，有实 Lipschitz 场 X 在 \(\bar D\) 上，\(X=x\) 于 \(r\ge a\)。令
\[
 b=\operatorname{div}X-2,\qquad A=2\operatorname{sym}DX-bI_3 ,
 \qquad b\ge0,\quad A\succeq0\quad\text{a.e. 于 D},\qquad X\cdot\nu\ge0
                                          \quad\text{于 }\partial I .   \tag{1}
\]
不要求在实体内成立。若 \(Y=x-X,\ g=\operatorname{div}Y\)，则 \(b=1-g,\ A=(1+g)I_3-2\operatorname{sym}DY\)。两个几何附稿给出满足条件的全空间场，例如 [轴向](rank-1343.md) 的任意亏格族可取 a 为该稿包围半径的 19 倍。附稿关于全空间的拓扑必要条件不自动移到 (1)。

令 \(P=e^{ikd\cdot x},\ U=P+V,\ q=\partial_\nu U\)，散射场 V 出射。结论是
\[
 \boxed{\ 
 \int_{\partial I} X\cdot\nu |q|^2+
 \int_{B_a\cap D}\big(A\nabla U\cdot\nabla\bar U+k^2 b|U|^2\big)
 +(3a)^{-1}\int_{S_{3a}} |V|^2
 +\int_{2a<r<3a}(|\nabla V|^2+k^2|V|^2)
 \ \le\ C a(1+ka)^2 .\ }                                           \tag{2}
\]
C 为绝对常数，不涉及乘子导数上界、真壁面积和曲率。由球面二范数单调性（[642](scale-642.md)，也见 [多权稿 §二](weights-1343.md)）有
\[
         F(3a):=\int_{S_{3a}}|V|^2
           \le \frac{C a^2(1+ka)^2}{1/3+(ka)^2}\le C' a^2.            \tag{3}
\]
在强俘获区并未要求径向场穿壁有利，亦没有在 b 为零时从 (2) 声称 \(k^2\int |U|^2\) 受控。

## 二　证明

取径向截断 \(\chi\) 在 \(r\le a\) 为一，\(r\ge 2a\) 为零，中间用 \(1-3t^2+2t^3,\ t=r/a-1\)。令 \(W=V+\chi P,\ f=(\Delta+k^2)W\)。W 在壁上零，法导 q，f 支于过渡段。直接估计
\[
       \|f\|_2^2\le C a^{-1}(1+ka)^2 .
\]
写 \(n=x/r,\ m_0=(\partial_r+1/r)W,\ m=m_0-ikW,\ N=\nabla_TW\)，其中 T 表球面切向。由 [842 §六 (4)](lift-842.md) 的局部计算
\[
 Z=(|m|^2-|N|^2)n+2\Re(\bar m N),\qquad
 \operatorname{div}(rZ)=|m|^2+|N|^2+2r\Re(\bar m f).
\]
记 \(T_W=2\Re(\nabla W\otimes\nabla\bar W)+(k^2|W|^2-|\nabla W|^2)I_3\)，其散度是 \(2\Re(f\nabla\bar W)\)。对 \(rZ-T_W Y\) 在外域积分，无穷远通量零，内壁外域法向为 \(-\nu\)，\(Y f=0\)。故
\[
 \int_{\partial I} X\cdot\nu |q|^2+
 \int_D ( |m|^2+|N|^2 - T_W:DY)=-2\Re\int_D r\bar m f .
\]
若原点属于流体闭包，可先挖半径 \(\epsilon\) 小球，\(rZ\) 至多 \(O(1/r)\)，积分余项趋零。Lipschitz 乘子可用弱分部积分。

记左侧 (2) 中前两项加上
\[
       \int_{a<r<t}(|\nabla W|^2+k^2|W|^2)+t^{-1}\int_{S_t}|W|^2
\]
为 \(E_t\)，\(t\ge2a\)。利用
\[
 |m_0|^2+|N|^2=|\nabla W|^2+\operatorname{div}(n|W|^2/r),\qquad
 \int_{D\cap B_t}\Im(\bar W\partial_r W)=\int_D(t-r)\Im(\bar W f)
\]
（第二式用虚流分部），得
\[
 E_t+\int_{r>t}(|m|^2+|N|^2)=
     -2\Re\int_D (x\cdot\nabla\bar W+\bar W) f
                         +2kt\Im\int_D\bar W f .                    \tag{4}
\]
确实 \(|\nabla W|^2+k^2|W|^2-T_W:DY=A\nabla W\cdot\nabla\bar W+k^2 b|W|^2\)。取 \(t=3a\)。在 \(a<r<t\) 沿半径从 t 向回积分 W，Cauchy 及 \(t/a=3\) 给
\(\|W\|_{L^2(a<r<t)}\le C a\sqrt{E_t}\)。
例如模方至多 \(2|W(t,\omega)|^2+4a\int_a^t|\partial_sW|^2 ds\)，再以 \(r^2drd\omega\) 积分。(4) 右侧至多 \(Ca\|f\|_2\sqrt{E_t}\)，除去公共因子即证 (2)。这一做法保留了低频所需的外球面正项。

## 三　真单束的两类应用

**填充体积。** 若原题另有同测件，H 为无界公共外域之补，\(H\subset\bar B_L,\ L\ge a\)，则
\[
                         |H|\le C_0 a^2 L                            \tag{5}
\]
常数绝对。若 \(L\le6a\)，直接用球体积。若 \(ka\ge1/3,\ L>6a\)，用 [1307 式 (4)](outside-1307.md)，其中该稿的 a 取 \(3a\)，代入 (3) 即得。不必估计 H 在 \(B_{3a}\) 内的强共振。若 \(ka<1/3\)，对 \(3ka\ge1/2\) 同一公式仍给绝对界。余下 \(3ka<1/2\) 可直接控制远端逐点值。写 \(s=3a,\ r\ge2s,\ G_\ell(t)=t^2|h_\ell^{(1)}(t)|^2\)。对 \(\ell\ge1\) 从最高项倒推，连续系数比至少 \(\ell/2\)（由 [多权稿 §二](weights-1343.md) 的递推），故
\[
 \frac{G_\ell(kr)}{G_\ell(ks)}
 \le\frac{G_\ell(2ks)}{G_\ell(ks)}
 \le 4^{-\ell}\sum_{j=0}^{\ell}(2/\ell)^j \le 3\cdot 4^{-\ell}
\]
（\(\ell=1,2\) 直接代入）。零阶比为一。加法公式和 Cauchy 给
\[
 |V(r\omega)|\le \frac{\sqrt{F(s)}}r
       \left(\sum_{\ell\ge0}\frac{2\ell+1}{4\pi}\,3\cdot4^{-\ell}\right)^{1/2}.
\]
若 H 的最远点在此球外，它是对手公开壁点，故 \(|V|=1\)，得到最远距离至多 \(C a\)。这也给 (5)。没有把两件的场在隐藏口袋内认同。

**局部场。** 若还存在一个固定单位向量 e 和 \(\lambda>0\)，使 \(A\succeq\lambda e\otimes e\) 在流体上成立，则 W 在实体内补零，在 \(B_{3a}\) 上属于 \(H^1\)。用支于 \(B_{3a}\)、等于一于 \(B_{2a}\) 的截断乘 W，沿平行 e 的弦用 Poincaré，截断误差由第二节的环带估计控制。于是
\[
      \|U\|_{L^2(B_a)}\le C(1+\lambda^{-1/2})a^{3/2}(1+ka).
\]
扩大到任意固定倍数球，过渡区用 W 和 P，远区用 (3)。同一类真件在 a 有统一上界、\(\lambda\) 有统一正下界且位置有界时，得到多项式局部场界。与 [1029](all-1029.md) 结合可排除其中高频同测列趋于任一对光滑参考体。这里须对每个真件有同样的乘子控制。[多权稿](weights-1343.md) 对另一组几何条件只查极限参考壁，给固定邻域而无需真壁满足同样符号。

**范围。** 本文 (2) 至 (5) 为纸笔推导。绝对常数没有优化。一般固定对未给出满足 (1) 的 X，大体积条件也可能很松。
