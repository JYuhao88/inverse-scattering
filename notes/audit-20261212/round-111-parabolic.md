# 第 111 轮　出射场在抛物面外的质量与室的横向分布

[球谐截断](round-110-uniform.md) · [第 50 轮远区电流](round-fifty-coupling.md) · [局部阈值](round-111.md)

取 \(k=1,\ I\subset B_L,\ L\ge1\)。记第 110 轮的 \(Q,N=L+\log(2+Q)\)，仍取任意有界物理零迹室 \(\Omega\subset X_I\)，不需正的内壁源份额。写 \(U=P+s,\ P=e^{id\cdot x}\)，
\[
 r=|x|,\quad z=d\cdot x,\quad \omega=x/r,\quad
 w=1+d\cdot\omega,\qquad \rho=|x-zd| .
\]
以下常数均为绝对常数。对 \(S\ge C_0N\)，有
\[
 \int_{\Omega\cap\{r+z>S\}}\left(w|U|^2+\frac{\rho^2}{r^2}\right)
                   \le C\frac{N^4}{S}.                              \tag{1}
\]
因此对 \(M\ge C_1 N^{3/2}\)，有
\[
              |\Omega\cap\{\rho>M\}|\le C N^{10}/M^4 .               \tag{2}
\]
例如半径 \(C_1 N^{5/3}\) 的圆柱外至多有 \(C N^{10/3}\) 体积。第 110 轮的全室体积界是 \(C N^4\)。这里没有说整个室都在该柱内。

## 1　出射误差

置 \(E=\nabla s-i\omega s\)。在 \(r\ge C_2N\) 上有
\[
                   \int_{|x|=r}|E|^2\,dS\le C N^4/r^2 .             \tag{3}
\]
给出常数跟踪。沿用[第 110 轮 §3](round-110-uniform.md)，截到 \(n=\lfloor r/4\rfloor\)。径向函数 \(w_l\) 满足
\[
    |w_l'-iw_l|^2\le l(l+1)|w_l|^2/r^2\quad(l\le n)
\]
由 \(\Im(\bar w_l w_l')=1\) 和递增到 2 的能量式得到。对于 \(l\le C_3 N\)，\(\sum l(l+1)\|A_l\|_2^2\le C N^4\)，其中 \(A_l\) 为远场次数 \(l\) 的部分。更高的次数由同稿 (4) 逐阶求和，取 \(C_3\) 足够大后该加权和的尾部有绝对上界。因此低于 \(n\) 的角向梯度和径向误差都给出 (3)，径向微分 \(1/r\) 另给 \(O(N^2/r^2)\)。

高于 \(n\) 的部分只需指数误差。径向求导时先固定球谐阶数，求导后按观察半径选 \(n\)，不对阶梯截断求导。对 \(F_r=r e^{-ir}s(r\cdot)\) 的解析核在复盘 \(|\omega\cdot\hat y|\le2\) 内作径向微分，仍有 \(C(1+r)^2 e^{CL}\) 上界（分母内的平方根远离零）。故 (4) 对 \(\partial_r F_r\) 也成立，允许多项式损失。角向部分可直接在 \(l>n\) 逐阶乘 \(l(l+1)\) 求平方和。因 \(Q\le e^N\)，取 \(C_2\) 大即证明 (3)。

## 2　消去平面波与球波的交叉项

由第 110 轮 \(\Omega\subset B_{C_4 N^2}\)，故只须看 \(S\le 2 C_4 N^2\)，并取 \(C_0\ge4C_2\)。取 \(0\le\chi\le1\) 为 \(r+z\) 的光滑函数，在 \(S/2\) 以下为零，在 \(S\) 以上为一。支撑上 \(r\ge S/4\)。以下积分在室中。以 \(r+z\) 的函数测总场守恒流，使其梯度为 \(\chi(\omega+d)\)。记 \(v=d-\omega\)，则
\[
       \nabla U=i\omega U+i v P+E,\qquad v\cdot(\omega+d)=0 .
\]
因此
\[
       \int\chi w|U|^2\le
          \left(2\int\chi w |U|^2\right)^{1/2}
          \left(\int\chi|E|^2\right)^{1/2}\le
          C\left(\int\chi w |U|^2\right)^{1/2}\frac{N^2}{\sqrt S}.
\]
第一项已得。再取向量场 \(B=\chi w v\)，则
\(\operatorname{div} B=-\chi w^2/r\)，没有 \(\chi'\) 项。将梯度式点乘 \(B\bar P\)，用零迹分部，得
\[
 iJ=-\int\bar P U\operatorname{div} B
       +i\int\chi w |v|^2\bar P U-\int\bar P B\cdot E,\qquad
             J=\int\chi w|v|^2 .
\]
后两项共至多 \(C\sqrt J\,N^2/\sqrt S\)。第一项由 Cauchy 至多
\(C(N^2/\sqrt S)(\int_{\Omega}\chi w^3/r^2)^{1/2}\le C N^3/\sqrt S
\le C N^4/S\)，其中只用了包围球。吸收即得 \(J\le C N^4/S\)。因 \(w|v|^2=2\rho^2/r^2\)，得 (1)。在 \(\rho>M\) 时 \(r+z=\rho^2/(r-z)>M^2/(2 C_4 N^2)\)。取此右端为 \(S\) 并再用一次包围球即得 (2)。

## 3　与有向投影的接口

对[主稿](round-111.md)的 \(A_t\)，若 \(0<t<1\) 且 \(\|A_t\|_2\ge c_1>0\)，则
\[
            \|A_t\|_1\le C(1+c_1^{-1})N^{5/3}\|A_t\|_2 .
\]
在投影圆盘内用面积和 Cauchy，在盘外用 \(w_{\rm proj}=(a+t|b|)_+\le2|u|\)、(2) 和 \(\|u\|_2=1\)。常数取决于给定下界。这里的投影量与上两节的几何权 \(w\) 分开。即使外体非凸、室在同一射线上断开多次，分部仍只需 \(H^1_0(\Omega)\)。尚未由这种分布限制排除远处的细突出部或所有同测。

