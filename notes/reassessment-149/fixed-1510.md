# 第 1510 轮　固定双壁在掠点附近的正环带平均与真实散射强度

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [单束调制的四阶方程](chord-900.md) · [正弦积分核](single-878.md) · [单位模反查](modulus-1005.md) · [切向压力](transfer-1502.md)

**独立纸笔候选。** 设 \(I\Subset O\) 为固定合法异对，\(U=P+V\) 是内件真总场，\(P=e^{ikd\cdot x}\)，V 为其真实出射散射场。若全复同测，在外壁的每个掠点 \(x\)，即 \(d\cdot\nu_O(x)=0\) 处，每个充分小的同心球面上，V 的平均强度都严格大于一。包括真实压力为零的任意阶临界点，首个超出阶正好是总场消失阶的两倍。还可在**不含球心的固定比例环带**上构造只用入射的严格正权，得到精确的能量增量、所有实投影的同量正负平均以及到达真实外压力的定量界。后者的可用半径不取决于压力消失阶、外壁曲率或解析半径。给出仅用内件散射强度的全局投影分隔检验。尚未得到必能穿过该检验的通道。

## 一　每个掠点及每个小球面

设 \(x\) 在 \(X_I=\mathbb R^3\setminus\bar I\) 内某光滑总场零面 S 上，\(d\cdot\nu_S(x)=0\)。同测时取 \(S=\partial O\)，因为 Rellich 和外域唯一延拓使内件总场在这张壁上为零。置
\[
                     f=\bar P U,\qquad A=|V|^2 .
\]
于是
\[
       A=1+|f|^2-2\Re f,\qquad
       \Delta f=-2ik\partial_d f,\qquad
       L f=0,\quad L=\Delta^2+4k^2\partial_d^2.                       \tag{1}
\]
特别 \(f(x)=\partial_d f(x)=\Delta f(x)=0\)。设 U 在 x 的消失阶为 n，首项齐次调和多项式为 \(H_n\)，有 \(1\le n<\infty\)。因为 S 有切平面，沿 S 上曲线取最低阶知 \(H_n\) 在切平面为零，故 \(H_n(d)=0\)。不仅 \(f(x)=0\)，还对 \(0\le j\le n\) 有 \(\partial_d^j f(x)=0\)。从 (1) 得 \(\Delta^j f(x)=(-2ik)^j\partial_d^j f(x)=0\) 对这些 j 全部成立。

由三维球面平均的 Taylor 展开
\[
 \fint_{S^2} f(x+r\omega)\,d\omega
      =\sum_{j=0}^{n}\frac{r^{2j}\Delta^j f(x)}{(2j+1)!}
                   +O_x(r^{2n+2}) .
\]
该系数可代入 \(e^{\xi\cdot x}\) 比较 Taylor 多项式得到。又 \(|U|^2\) 的 \(2n+1\) 次项为奇函数。因此
\[
 \boxed{\quad
   \fint_{S^2} A(x+r\omega)\,d\omega
       =1+r^{2n}\fint_{S^2}|H_n(\omega)|^2\,d\omega+O_x(r^{2n+2}).
       \quad}                                                        \tag{2}
\]
首项严格正。通常的正则点为 \(1+r^2|q_O(x)|^2/3+O_x(r^4)\)，\(q_O=\partial_{\nu_O}U_O\)；同测时两侧法导一致。纯束使调制的一整列 Laplace 幂化为轴向导数。这一步若只保留 \(|V|=1\) 的整壁数据即会失去。这里半径的“充分小”可依赖点和实验，未在不同阶的掠点之间取统一的余项比。

## 二　正环带平均，不须控制高阶压力

有绝对常数 \(\epsilon,c,C>0\)，对 \(0<kr\le\epsilon\)，存在由 \(k,r,d,x\) 指定的实权 \(W_{x,r}\)，支在闭环带
\[
         \mathcal A_{x,r}=\{y:r/2<|y-x|< r\}
\]
的闭包。令 \(a=1/2,\ V_0=4\pi(1-a^3)/3,\ D_0=4\pi(1-a^5)/30\)。则
\[
 \int W_{x,r}=1,\qquad
  |V_0 r^3 W_{x,r}(y)-1|\le C(kr)^2 \quad(y\in\mathcal A_{x,r}),       \tag{3}
\]
特别权可取在环带内至少 \(c/r^3\)。对在闭球邻域中解 (1) 四阶方程的任意函数 g，
\[
           \int W_{x,r}g
                  =g(x)+\frac{D_0}{V_0}r^2\Delta g(x).                \tag{4}
\]
实权同时适用于整个复解，无须逐实投影变动。

证明。缩放至 \(x=0,r=1\)，记 \(b=kr,\ \rho=|y|,\ z=d\cdot y,\ L_b=\Delta^2+4b^2\partial_d^2\)。定义
\[
   B_b(y)=-\frac{\operatorname{Si}(b(\rho+z))+
                      \operatorname{Si}(b(\rho-z))}{16\pi b},\qquad
   B_0=-\frac{\rho}{8\pi},\quad
   \operatorname{Si}(s)=\int_0^s \frac{\sin t}{t}\,dt .
\]
直接用 \(|\nabla(\rho\pm z)|^2=2(\rho\pm z)/\rho\) 和 \(\Delta\rho=2/\rho\) 得
\[
    \Delta B_b=-\frac{\cos(b\rho)\cos(bz)}{4\pi\rho},\qquad
    \partial_d B_b=-\frac{\cos(b\rho)\sin(bz)}{8\pi b\rho},
                       \qquad L_b B_b=\delta_0 .                    \tag{5}
\]
第三式将前两式代入即可，\((-\Delta-b^2)\cos(b\rho)/(4\pi\rho)=\delta_0\)，其余一阶导不添点荷。第一式中无点荷由 \(B_b=O(\rho),\ \nabla B_b=O(1)\) 得到。


对 \(s>0\) 取
\[
 H_s^0(\rho)=1_{\rho<s}\left(\rho^4/120-s^2\rho^2/12-s^4/8
                                    +s^3\rho/6+s^5/(30\rho)\right).
\]
在 \(\rho=s\) 到三阶全为零，利用 \(\Delta^2\rho=-8\pi\delta_0\) 得
\[
   \Delta^2 H^0=1_{\{a<\rho<1\}}-V_0\delta_0-D_0\Delta\delta_0,
                         \qquad H^0=H_1^0-H_a^0 .
\]
在 \(\rho<a\) 有
\[
 H^0=C_0+C_2\rho^2-V_0 B_0-D_0\Delta B_0,\qquad
       C_0=-(1-a^4)/8,\quad C_2=-(1-a^2)/12 .
\]
为使内球没有任何平滑残余，置
\[
 Q_b=\rho^2-z^2+\frac{1-\cos(2bz)}{2b^2},\qquad
 T_b=C_0+C_2 Q_b-V_0 B_b-D_0\Delta B_b .
\]
\(Q_0=\rho^2\)，\(L_b Q_b=0\) 是精确等式。选固定径向光滑截断 \(\chi\) 等于一于 \(\rho\le5/8\)，等于零于 \(\rho\ge7/8\)，定义
\[
      H^b=H^0+\chi(T_b-T_0),\qquad
      w_b=L_bH^b+V_0\delta_0+D_0\Delta\delta_0 .
\]
内球中 \(H^b=T_b\)，故 \(w_b=0\)；单位球外亦零。在中间环带 \(T_b-T_0=O(b^2)\) 连同前四阶导数一致成立，直接用正弦、余弦幂级数。由此 \(w_b=1+O(b^2)\)。两条球界均没有附加面分布，因为 \(H_s^0\) 到三阶匹配。以 \(L_b g=0\) 测试得到 \(\int w_b g=V_0 g(0)+D_0\Delta g(0)\)。特别常函数给质量。最后
\(W_{x,r}(y)=w_{kr}((y-x)/r)/(V_0r^3)\)，即得 (3)、(4)。切去中球是为了把原先未知的掠点附近整体留空。

### 2.1　把正权延至任意大的完整球

不要求 \(kr\) 小也能得到严格正权，代价是内侧空球的尺度固定，且远侧的权可随 \(kr\) 变小。记 \(r_0=\min(r,\epsilon/k)\)，先取 \(W_{x,r_0}\)。若 \(r>r_0\)，在 \(r_0/2<|y-x|<r\) 造一个正权，同时保留 (4) 右端的半径 \(r_0\)。证明时以 \(r_0\) 为单位，写 \(R=r/r_0>1,\ b=kr_0=\epsilon\)。取光滑非负截断 \(\zeta\) 于 \(\rho\le5/8\) 为零、于 \(\rho\ge3/4\) 为一，令
\[
        H(\rho)=\zeta(\rho)e^{-\lambda\rho}(1-\rho/R)_+^4 .
\]
在 \(3/4<\rho<R\) 记 \(g_j=(-1)^jH^{(j)}\)，\(0\le j\le4\)。由乘积法则 \(g_j\ge\lambda g_{j-1}\)，且 \(g_4\ge24R^{-4}e^{-\lambda\rho}\)。三维有 \(\Delta^2 H=H^{(4)}+4H'''/\rho\)，又 \(\partial_d^2H\ge -g_1/\rho\)。故固定充分大 \(\lambda\) 给
\[
    L_b H\ge g_4\left(1-4/(\rho\lambda)-4b^2/(\rho\lambda^3)\right)
                \ge g_4/2 .
\]
在 \(\rho=R\) 前三阶为零，不增面荷。过渡带内 \(L_b H\) 一致有界。把 \(w_b/V_0\) 加上足够小的固定正倍 \(L_b H\) 再缩放回去，即得所需概率权。其下界可取为 \(c r_0^{-3}R^{-4}e^{-\lambda R}\)，而 \(r_0/2<|y-x|<r_0\) 中仍有 \(c r_0^{-3}\) 下界。只要整个球闭包含在解域内，所有这类修正都精确保留平均值公式。

## 三　可直接用真实散射强度的必要条件

对任一 \(x\in X_I\) 和 \(\bar B_r(x)\subset X_I,\ 0<kr\le\epsilon\)，写 \(\langle g\rangle=\int W_{x,r}g\)。在真实第二零壁 S 的 x 上，单位法向取 \(\nu\)，法导取 q。由 (1)、(4) 有
\[
 \begin{split}
    \langle f\rangle
        &=-2ik(D_0/V_0)\,r^2 (d\cdot\nu)\bar P(x)q(x),\\
    \langle A-1\rangle
        &=\langle|U|^2\rangle
           -4k(D_0/V_0)\,r^2(d\cdot\nu)\Im(\bar P(x)q(x)).
 \end{split}                                                         \tag{6}
\]
所以在掠点有**任意允许半径的精确正增量**
\[
     \langle f\rangle=0,\qquad
     \boxed{\quad \langle A\rangle=1+\langle |U|^2\rangle>1 .\quad}   \tag{7}
\]
非零性由真总场的唯一延拓和无穷远入射。掠点处 \(U\) 可以在壁上高阶退化，(7) 仍严格。若给出整面压力候选，(7) 还有一致下界
\[
    \langle A\rangle-1\ \ge\ c_1 r^2 |q(x)|^2 .                       \tag{8}
\]
事实上令 \(M(s)=\fint_{S^2}\omega U(x+s\omega)\,d\omega\)。取一阶球谐投影或解径向方程得
\(M(s)=j_1(ks)\nabla U(x)/k\)，其中 \(j_1(t)=\sin t/t^2-\cos t/t\)，因在零点 \(M'(0)=\nabla U(x)/3\)。Cauchy 不等式给 \(\fint |U|^2\ge3|M(s)|^2\)，而小 \(ks\) 时 \(j_1(ks)\ge ks/4\)。在环带用 (3) 求平均得 (8)。在一般零壁点也有 \(\langle |U|^2\rangle\ge c_1r^2|q|^2\)，故若某一球读数 \(\langle A\rangle\le1\)，必须
\[
                        0< |q(x)|\le C_1 k |d\cdot\nu| .              \tag{9}
\]
右端小的法向带内会迫使压力同时变小。若 q 为零，(6) 已给严格增量。

进一步，对每个常实相 \(\theta\)，\(a_\theta=\Re(e^{-i\theta} f)\)，在掠点有
\[
          \langle(a_\theta)_+\rangle
            =\langle(a_\theta)_-\rangle
            =\tfrac12\langle |a_\theta|\rangle>0 .                    \tag{10}
\]
若 \(a_\theta\) 在一个开球为零，由解析性在整个内件外域为零。无穷远极限迫使 \(\cos\theta=0\)，故 f 实值。(1) 给 \(\partial_d f=0\)，在大球上游通过每条平行线的无穷端得 \(f=1\)，再延拓回壁矛盾。由 (3) 转回普通体积，两号部分的积分各占绝对值积分的 \(1/2+O((kr)^2)\)，常数与相角和消失阶无关。另有
\[
         \langle(A-1)_+\rangle\ge
                \max\{\langle|U|^2\rangle,\ \langle|\Re f|\rangle\}.
                                                                        \tag{11}
\]
第一项来自 (7)，第二项在 \(\Re f<0\) 上用 \(A-1\ge-2\Re f\) 和 (10)。[第 900 轮](chord-900.md)是整个有界零室的调制变号，(10) 只取掠点旁任一指定比例的小环带，含零壁两侧，未称每一侧单独变号。

## 四　横向投影必须被强度可行点包住

以 \(\Pi\) 记沿 d 向 \(d^\perp\) 的投影。在 \(X_I\) 中仅用 \(A=|V|^2\) 选点集 E，要求
\[
  A(x)=1,\quad \partial_d A(x)=0,\qquad
     \int W_{x,r}A>1\quad
      \text{对一切 }0<r<\min(\epsilon/k,{\rm dist}(x,\bar I)).
                                                                        \tag{12}
\]
还可要求在 (2) 的球均值函数中，第一个非常数 Taylor 系数存在且为正。所有真掠点均在 E。特别严格嵌套同测强制
\[
               \partial(\Pi\bar O)\subset\Pi E .                     \tag{13}
\]
确实每条对应直线都碰到闭材料且不进开材料。任何交点都在光滑外壁上，若方向不相切则会进入材料。故从 \(\Pi\bar I\) 中任一点走向无穷远的平面连续路径都要碰到 \(\Pi E\)。这里 \(\Pi\bar I\subset\Pi O\)，且 \(\Pi O\) 是开集。若找到一条避开 \(\Pi E\) 的路径，即排除所有严格外件。可以把 E 放大为只检验任意较少半径的集合，避开较大集仍足够。该检验不使用凸性或星形性，未把强度等于一直接当作外壁的复相位条件。


## 五　反向制造一个通过整圈、整壁单位模和光学定理的出射假解

这一节保留指定纯入射、真实出射支、紧单点源以及标量光学定理。它显示 (2)、(7)、(10)、(13) 同时成立仍不能把掠圈延成总场零壁。该假解缺少内件的真实整壁边值，不能作为原题反例。

令 \(d=e_3\)，固定 k，取 \(a>0,\ h=ka\) 小，\(s=|x|/a,\ t=z/|x|\)，记 \(P_3(t)=(5t^3-3t)/2\)。取球 Hankel 出射函数 \(h_l^{(1)}\)，令
\[
     g_l(s)=h_l^{(1)}(hs)/h_l^{(1)}(h),\qquad
     V=-g_0(s)+(-ih+3b/2)g_1(s)t+b g_3(s)P_3(t),                    \tag{14}
\]
b 实。于是 \(V\) 在原点外真实出射且解 Helmholtz 方程。这里总场仍取 \(U=e^{ikz}+V\)。在 \(s=1\) 有
\[
 U=e^{iht}-1-iht+(5b/2)t^3 .
\]
所以赤道整圈 \(s=1,t=0\) 上 \(U=U_t=0,\ U_s=1-ih,\ U_{tt}=-h^2\)。每点均有 \(U=\partial_d U=0\)，且消失阶一。第一到四节掠点检验均通过，球均值 (2) 的证明对一阶只需这两个零值。任一实投影也不能在开球恒零，理由同 (10)，此时用原点外部连通和 \(V\not\equiv0\)。

可同时强制单束光学定理。V 的远幅为 \(a F(t)\)，其中
\[
 F(t)=-\gamma_0+(-ih+3b/2)\gamma_1 t+b\gamma_3 P_3(t),\qquad
        \gamma_l=\frac{(-i)^{l+1}}{h h_l^{(1)}(h)} .
\]
有 \(\gamma_0=e^{-ih},\ \gamma_1=h e^{-ih}/(h+i)=-ih+O(h^2),\
\gamma_3=O(h^3)\)，均关于 h 在零附近解析。由 \(h_0^{(1)}(u)=-i e^{iu}/u\)、\(h_1^{(1)}(u)=-(u+i)e^{iu}/u^2\) 及 \(h_{l+1}^{(1)}=(2l+1)h_l^{(1)}/u-h_{l-1}^{(1)}\) 直接验证。定义
\[
 D(h,b)=\frac{\Im F(1)}{h}-\frac12\int_{-1}^1|F(t)|^2dt .
\]
它在实零点附近实解析，\(D(0,b)=-3b/2\)，\(D(h,0)=O(h^2)\)。后一式用 \(-ih\gamma_1=-h^2+O(h^3)\)。由隐函数定理有 \(b=b(h)=O(h^2)\) 使 \(D(h,b)=0\)，恰为
\(4\pi\Im(aF(1))=k\int_{S^2}|aF|^2\)。

在 \(1/2<s<3/2\) 的固定紧子带，\(g_l(s)\to s^{-l-1}\) 连同任意固定阶导数，故 \(|V|^2\to s^{-2}\)。于是邻近 \(s=1\) 有整张实解析径向图 \(s=\rho(t)\)，\(|V|=1\) 且图在 \(C^2\) 意义趋于单位球。它严格凸，\(\rho(0)=1,\ \rho'(0)=0\)，沿 d 的掠点恰为上述整圈。特别投影包住 \(B_{a/2}\) 的投影，在 \(\mathbb R^3\setminus\bar B_{a/2}\) 上按 (12) 取 E 已通过 (13)。本章不要求缩放到小波数，此处的尺度仅为了显式制造反模型。

但在赤道一点都没有光滑总场零面芽。若有，因 \(U_s\ne0\) 可沿任一固定子午面写为实图 \(s=s(t)\)，有 \(s'(0)=0,\ (1-ih)s''(0)=h^2\)，矛盾。更不可能有严格位于整张单位模图内部的合法内件以 (14) 为实际散射场。原点处 V 有不可去奇性，单极球均值已发散，故由外域连通性和解析延拓，原点只能落在该件闭材料中。若原点恰在壁上，最高非零阶球多极项在外侧开锥的一些方向发散，违反壁上有界性。因此原点在内部。沿赤道任一径向离开该件时真总场必须为零，但在 \(t=0\) 有 \(U=1-s^{-1}e^{ih(s-1)}\)，只有 \(s=1\) 可能为零，和严格位于图内冲突。

[第 1005 轮](modulus-1005.md)保留合法内件且有整壁单位模与多条正则零线。本文假解则使整条掠圈达到一阶复相切并通过光学校准，代价是没有合法内件。两种反查不能合并。要判定一般严格嵌套，仍缺使真实内件的可行点投影无法包住自身，或使这些点失去全壁二阶及更高相容的全局依据。

