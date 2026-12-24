# 第 1395 轮　粗糙双壁任意破坏对称后，混合入射仍需多少角谱

[1383 轴向锐界](c-1383.md) · [998 大环单束](oblique-998.md) · [997 三维角核](threshold-997.md) · [1378 有限校准](full-1378.md) · [1391 平移词](pr-1391.md)

## 一　结论和量词

取波数为一，写
\[
 X_3=(R+x)e_\rho(\varphi)+ze_3,\quad X=(x,z),\quad r=|X|,
 \qquad T_R(a)=\{r<a\}.
\]
任取两个固定常数 \(0<a<b\)。任意原题合法的两件 I、O 只需满足
\[
 T_R(a-\delta)\subset I\subset T_R(a+\delta),\qquad
 T_R(b-\delta)\subset O\subset T_R(b+\delta).
\]
不要求图、截面连通、面积上界、斜率或任何对称性。取 \(\delta\downarrow0,R\to\infty\)，不要求两者有尺度关系。写
\[
 E=\delta+R^{-1/2},\qquad N=\frac{\log(1/E)}{\log\log(1/E)}.
\]
设给同一入射
\[
 p(X_3)=e^{id\cdot X_3}+\langle h(\omega),e^{i\omega\cdot X_3}\rangle,\qquad
 \beta=d\cdot e_3,\quad \alpha=\sqrt{1-\beta^2},
\]
两件完整复散射远幅相同。方向 d、分布 h 与两件均可同步改变。h 属于球面 \(H^{-1/2}\)，配对双线性，光滑时用通常面积元。角范数按题中所写的环心取原点，平移环心时须相应调制角密度。令
\[
 B=\|(1-\Delta_{S^2})^{-1/4}h\|_2.
\]
沿任意 \(\beta\to\beta_*\ne0\) 的列有
\[
 \boxed{\displaystyle
 \liminf \frac{\pi B^2}{N}\ \ge \int_{-1}^1 \frac{dt}{\pi\sqrt{1-t^2}\sqrt{\beta_*^2+(1-\beta_*^2)t^2}} .}       \tag{1}
\]
沿任意 \(\beta\to0\) 的列有
\[
 \boxed{\displaystyle
 \liminf\frac{\pi^2 B^2}{2 N\log\min(N,|\beta|^{-1})}\ge1.}           \tag{2}
\]
零的倒数视为正无穷。所有方向同时有
\[
             B\ge(1-o(1))\sqrt{N/\pi},\qquad
             \|h\|_2\ge(1-o(1))\sqrt{RN/\pi}.                       \tag{3}
\]
第二式若 h 非二次可积则按无穷理解。对于 [1383](c-1383.md) 的两条基准圆，两项下界可在同一轴向列同时取到首项。因此，即使把刻意消除混合入射的自由度扩大到任意非对称粗壁和任意移动实方向，也不能降低全族的最优首项。逼近第一项最优时入射必须渐趋轴向。未声称固定斜角的附加代价已最优。

纯束几何排除已有 [998](oblique-998.md)。本稿的新处是混合入射的非对称耦合和斜角代价。只取轴平均会漏掉斜束的绝大部分能量。以下使用真实夹层，先控制全部角模的加和，再在离掠射有固定余量的每个角模上取对偶。

## 二　环上入射读数的两个估计

以下 \(f\) 为二维闭单位盘上的光滑函数。取
\[
 K_m[f] \big(\omega\big)=\fint_0^{2\pi}
     e^{iR\omega\cdot e_\rho(\varphi)-im\varphi}
      f(\omega\cdot e_\rho(\varphi),\omega_3)\,d\varphi ,
 \quad \nu=m/R.
\]
其球面方位阶是 \(-m\)。写 \(B_m\) 为 h 的 m 阶分量的负半阶范数，\(\sum B_m^2=B^2\)。本稿另一次使用全部论证时改取 \(B_m=\|h_m\|_2/\sqrt R, B=\|h\|_2/\sqrt R\)，下文称为二范数情形。

**全阶粗界。** 对任意固定有界 X，全部 m 一致有
\[
 \sqrt R\|K_m[e^{i\xi\cdot X}]\|_2+
 \|K_m[e^{i\xi\cdot X}]\|_{H^{1/2}}\le C,                          \tag{4}
\]
其中 \(\xi\) 表示 f 的二维自变量。确实，先看 \(L^2(S^2)\) 至 \(L^2(d\varphi/(2\pi))\) 的 Herglotz 限制。算子乘其伴随是圆周卷积，核为
\(4\pi\sin(2\rho\sin(\theta/2))/(2\rho\sin(\theta/2))\)，\(\rho=R+x\)。
每一阶 Fourier 系数均为 \(O(R^{-1})\)。为见这一点，在 \(0<\theta<\rho^{-1/3}\) 用偶性配 \(\cos m\theta\)，把距离换成 \(\rho\theta\)，误差积分为 \(O(\int_0^{\rho^{-1/3}}\theta^2d\theta)\)。线性相位用正弦积分一致有界。在其余部分按 \(\theta\sim l\) 倍程分段，两个相位的二阶导模至少 \(c\rho l\)，振幅及总变差之和为 \(O(1/(\rho l))\)，二阶导估计后求和为 \(O(\rho^{-1})\)。取伴随作用于一个角阶给 (4) 的二范数项。球面一阶导带出至多 R 量级的系数乘坐标函数和相邻角阶，故一阶范数 \(O(\sqrt R)\)。插值即得 (4)。

**离掠射的精确主项。** 固定 \(c<1\)，下述常数可依赖于 c。若 \(|\nu|\le c\)，令
\[
 \kappa=\sqrt{1-\nu^2},\quad
 P(\psi)= f(\kappa\cos\psi,\kappa\sin\psi),\qquad
 w_\nu(\psi)=\sqrt{1-\kappa^2\cos^2\psi}.
\]
圆上二范数用 \(d\psi\)。对某个固定整数 M，
\[
 \begin{aligned}
 R\|K_m[f]\|_2^2 &= \|P\|_2^2+O_c(R^{-1/3}\|f\|_{C^M}^2),\\
 R^{-1}\|K_m[f]\|_{H^1}^2 &= \|w_\nu P\|_2^2+O_c(R^{-1/3}\|f\|_{C^M}^2).
 \end{aligned}                                                        \tag{5}
\]
证明时将模平方中的两方位写成中点加减 \(\theta/2\)，旋转球面把中点归零。写 \(s=\omega_2,(\omega_1,\omega_3)=\sqrt{1-s^2}(\cos\psi,\sin\psi)\)，面积元 \(ds\,d\psi\)。第一行左端成为
\[
 \frac R{2\pi}\int_{-\pi}^{\pi}\int_{-1}^1
 e^{2iR\sin(\theta/2)s-im\theta}A(\theta,s)\,ds\,d\theta.
\]
这里 A 是两个 f 值共轭相乘再对 \(\psi\) 积分，\(A(0,\nu)=\|P\|_2^2\)。第二行把球面梯度除 R 后同样处理，振幅另含
\(i(e_\rho-(\omega\cdot e_\rho)\omega) f\) 及 \(O(R^{-1})\) 的光滑项，主值即第二行的权。两种振幅到 \(s=\pm1\) 具有所需的统一有限阶导数界，在横向两坐标作 Taylor 展开取圆均值，奇次消失即可。

令 \(t=R\theta,T=R^{1/3}\)。在 \(|t|\le T\) 换振幅为 \(A(0,s)\)，换相位为 \(t(s-\nu)\)，损失至多 \(C(T^2/R+T^4/R^2)\|f\|_{C^M}^2\)。换后的积分延至全实轴由 Fourier 反演给 \(A(0,\nu)\)，尾误差 \(O_c(T^{-1})\)，对 s 分部两次，首端项频率 \(\pm1-\nu\) 离零。对原积分余段同样先对 s 分部两次。第一端项以外绝对积分为 \(O(T^{-1})\)。第一端项的相位导数为 \(R(\pm\cos(\theta/2)-\nu)\)。从 \(T/R\) 至固定小角，用一阶导得 \(O_c(T^{-1})\)，再往外用二阶导得 \(O_c(R^{-1/2})\)，负半圈同理，均省略相同的振幅范数。(5) 得证。最后用
\(\|K\|_{H^{1/2}}^2\le\|K\|_2\|K\|_{H^1}\)。

## 三　夹层的全阶控制和粗壁误差

真实内件总场为 U。由同测及 Rellich，U 在整外壁为零。将 \(\sqrt{\rho/R}\,U\) 限于真实夹层后补零记为 W，写 \(W_m\) 为其方位 Fourier 系数。下用 \(dX\,d\varphi/(2\pi)\) 为体元，写 \(p_m\) 为入射的未加权方位系数，\(P_m=\sqrt{\rho/R}\,p_m\)。由 (4) 和纯束模长一，在任意固定 X 盘上有 \(\sum\|P_m\|_2^2\le C(1+B)^2\)。

自由环带上用加权场，算子为
\[
 L_{R,m}=\Delta_X+1+(1/4-m^2)/\rho^2.
\]
取光滑径向 \(\chi\)，在 a 的固定外邻域以内为一，在 b 的固定内邻域以外为零，导数支撑于 \(a<r<b\) 的固定内部紧带。记 \(C_\chi w=2\nabla\chi\cdot\nabla w+(\Delta\chi)w\)。在真自由环带内
\[
            P_m=(1-\chi)W_m-K_{R,m}C_\chi W_m,                    \tag{6}
\]
\(K_{R,m}\) 是 [997 式 (1)](threshold-997.md) 的加权出射体势，满足 \(L_{R,m}K_{R,m}=-1\)（右端为负恒等算子）。确实对真实出射部分乘 \(1-\chi\)，对整入射乘 \(\chi\)，分别应用三维自由基本解再相减。前者在实体邻域为零，后者紧支。这个论证没有在穿壁的角圈上把单模当作真解。

当 \(|\nu|\le c<1\)，固定有界且离对角有正距的点对上有
\[
 K_{R,m}(X,Y)=G_\kappa(X,Y)+O_c(R^{-1/2}),\qquad
 G_\kappa=\tfrac i4H_0^{(1)}(\kappa|X-Y|).                         \tag{7}
\]
为核速率，按 997 记 \(p_0=\sqrt{\rho\rho'}/R=1+O(1/R)\)，
\(F_d(s)=e^{i\sqrt{d^2+s^2}}/\sqrt{d^2+s^2},\ d=|X-Y|,\ S_R=2R\sin(s/(2R))\)。
在 \(|s|\le\sqrt R\)，把 \(p_0 F_d(p_0 S_R)\) 换为 \(F_d(s)\)，误差绝对值 \(O(R^{-1}+s^2/R^2)\) 可积得所需阶。其余两尾用主项 \(e^{ip_0 S_R}/S_R\) 及直线对应项（负端取绝对距离），余项为 \(O(s^{-2})\)。至小常数乘 R 前相位含 \(-\nu s\) 的一阶导有正隙，再往外环相位二阶导模至少 \(c'/R\)。一阶、二阶估计分别给所需阶。直线振荡积分的识别见 997 §四。

**夹层界。** 有
\[
 M_0=\|W\|_2\le C(1+B),\qquad
 \sum_m\big(\|\nabla_X W_m\|_2^2+\nu^2\|W_m\|_2^2\big)
                 \le(1+O(R^{-1})) M_0^2.                           \tag{8}
\]
第二式来自在真实零壁夹层自测，再用 \(\rho/R=1+O(1/R)\)。若第一式失效，令 \(M_0/(1+B)\to\infty\)。每模在固定大盘零边值，故横向梯度平方至少是其二范数平方的固定正倍 \(c_0\)，可令 \(0<c_0<1\)。因此 \(|\nu|\le\sqrt{1-c_0/2}\) 的模携带至少固定正比例质量。以 \(\|W_m\|_2^2/M_0^2\) 为权选其中一模，使
\[
 \|\nabla_X W_m\|_2\le C\|W_m\|_2,\qquad
 \|P_m\|_2=o(\|W_m\|_2).
\]
前者由加权平均保留至少一半该质量，后者再取最小比值。归一至 \(\|W_m\|_2=1\)，抽列 \(\nu\) 有极限。横向紧嵌入给非零强二范数极限 w，支于闭圆环，故两圆零迹。开环内方程给局部光滑收敛及极限正波数方程。由 (6)、(7)，在切带以外的外侧自由带 w 等于出射体势 \(G_\kappa C_\chi w\)（此处 \(\kappa\) 取极限值）。于是有过 b 圆的出射延拓，b 圆零迹给 w 为零，矛盾。

**夹逼带的线性误差。** 置 \(a'=a+2\delta,b'=b-2\delta\)，有
\[
    \|W(a')\|_{L^2_{\theta,\varphi}}+
    \|W(b')\|_{L^2_{\theta,\varphi}}\le C\delta M_0,                 \tag{9}
\]
\(\theta\) 是 X 的极角。这里不能只用 (8) 作一维迹估计，否则会损失平方根。给出内圈证明。选固定很小 \(l>0\)，在理想整层 \(a-\delta<r<a+l\) 解真实三维 Helmholtz 方程，内端零、外端取 U，记解为 v。以下使用真实体元除 \(2\pi R\)，与上述体元等价。两端零迹空间沿径向有 \(C(l+\delta)\) 的 Poincaré 常数，故实能量型一致强制。外端数据由固定自由带中 U 乘截断提升，至二阶体范数为 \(O(M_0)\)，由内估计。于是 v 的二阶体范数也为 \(O(M_0)\)。具体地，减去提升后先用强制性，再用零边值 Laplace 二阶估计。理想层两端由固定半径局部图覆盖，图的二阶导和覆盖重数一致有界，两端相隔 l 以上，故二阶常数与 R 无关。

沿径向对 v 的梯度作一维迹估计得 \(a-\delta<r<a+2\delta\) 内梯度体二范数 \(O(\sqrt\delta M_0)\)，由零迹，函数本身体二范数 \(O(\delta^{3/2}M_0)\)。故把 v 截到 \(r\le a+\delta\) 为零、\(r\ge a+2\delta\) 不变，所改一阶体范数至多 \(C\sqrt\delta M_0\)。在此理想层中把 U 补零入 I。U 是约束为在 I 内零的同一 Dirichlet 能量极小元，v 是无此约束的极小元，二者两端数据相同。截断 v 可用，所以 \(\|U-v\|_{H^1}\le C\sqrt\delta M_0\)，由能量差等于差的二次型。再由 U 在内端零和该薄带的梯度界得 (9)。外圈将方向反过来，在 \(b-l<r<b+\delta\) 把 U 向 O 外补零即可。若 \(\delta=0\) 直接取零迹。

## 四　逐模二维传递的误差可平方求和

令 \(\mathcal B_m v\) 表示在二维正波数 \(\kappa\)，取半径 \(a'\) 外的出射解使其在该圆为 \(-v\)，加 v 后在 \(b'\) 圆读数。对 \(|\nu|\le c<1\)，两圆间出射 Dirichlet 传递在二范数一致有界。确实其各阶乘子为 \(H_j^{(1)}(\kappa b')/H_j^{(1)}(\kappa a')\)，大阶一致指数衰减，有限阶分母无实正零。断言
\[
      D_m=\|\mathcal B_m p_m\|_{L^2(d\theta)},\qquad
      \sum_{|m|\le cR}D_m^2\le C_c E^2(1+B)^2.                      \tag{10}
\]
在 \(a'<r<b'\) 内令
\(f_m^0=(\Delta_X+\kappa^2)W_m=O_c(1/R)W_m\)。
将其在此环外补零。构造二维出射场
\[
 s_m=\chi W_m+G_\kappa(C_\chi W_m+\chi f_m^0)\qquad(r>a').
\]
首项在 b' 之前即已切零。直接计算给齐次方程。由 (6)、(7)，在两圆上
\[
 s_m+p_m=W_m+(p_m-P_m)+(G_\kappa-K_{R,m})C_\chi W_m+
                          G_\kappa(\chi f_m^0).
\]
二维核的对数奇性在有界盘内二次可积，一致给末项 \(O_c(R^{-1}\|W_m\|_2)\)。第二项用 (4) 和纯束 Parseval，第三项用 (7)、(8)。连同 (9)，两圆误差的平方和为 \(O_c(E^2(1+B)^2)\)。再由两圆间出射传递界得 (10)。

选固定整数 \(j_0>b+1\)。对 \(j_0\le|j|\le n\)，置
\[
 c_{mj}=i^j\left[J_j(\kappa b')-
 \frac{H_j^{(1)}(\kappa b')}{H_j^{(1)}(\kappa a')}J_j(\kappa a')\right].
\]
均非零，否则存在角阶 j 的圆环本征模，径向能量不允许。固定正参数紧区的大阶式给
\(|c_{mj}|^{-1}\le\exp(|j|\log|j|+C_c |j|)\)，因第二项相对第一项指数小。对任意只含这些阶的 \(P=\sum P_j e^{-ij\psi}\) 取
\[
 f_{m,P}(\xi)=\sum_j P_j c_{mj}^{-1}(\mathcal B_m e^{i\xi\cdot X})_j,
\]
括号为标准 Fourier 系数。则在 \(\xi=\kappa(\cos\psi,\sin\psi)\) 时恰等于 P。且
\[
           \|f_{m,P}\|_{C^M}\le e^{C_c n}\|P\|_2.                    \tag{11}
\]
这里没有阶乘损失。对每一个圆，平面指数的 Taylor 级数在次数小于 \(|j|\) 时均不贡献第 j 阶，余尾及固定阶 \(\xi\) 导数为 \(\exp(-|j|\log|j|+C |j|)\)。代入两圆公式可得 (11)。由 (10) 的定义逐项测得
\[
 |K_m[f_{m,P}] \big(d\big)|\le
 |\langle h,K_m[f_{m,P}]\rangle|
       +e^{n\log n+C_c n}D_m\|P\|_2.                             \tag{12}
\]
下取固定 \(0<\eta<1\)，\(n=\lfloor(1-\eta)N\rfloor\)。于是对任意固定 A，
\[
 n^A e^{n\log n+C_c n} E\to0,\qquad
 n^A e^{C_c n}R^{-1/3}\to0.
\]
由 (5)、(11)，当 \(\|P\|_2=1\)，(12) 右首项不超过
\[
 B_m\left(\|w_\nu P\|_2+O_c(R^{-1/6}e^{C_c n})\right)^{1/2}.       \tag{13}
\]
二范数情形将 \(\|w_\nu P\|_2\) 换为一。以下一律可先限于 \(B\le n\)，否则对应目标下界已成立。

## 五　原子给出的全部非掠射读数

取方位原点使 \(d=(\alpha,0,\beta)\)，记 \(L=R\alpha\)。此时
\[
 K_m[f] \big(d\big)=\fint e^{iL\cos\varphi-im\varphi}
                   f(\alpha\cos\varphi,\beta)\,d\varphi .
\]
先处理 \(\alpha\le R^{-1/2}\)。用 \(|m|\le R^{2/3}\)，取各允许角阶在 \((0,\operatorname{sgn}\beta)\) 方向同相等幅的归一 Dirichlet 和 P。每阶的 f 由 (11) 在 \((\alpha\cos\varphi,\beta)\) 与对应的 \((0,\kappa\operatorname{sgn}\beta)\) 处相差 \(O(e^{Cn}R^{-1/2})\)。故这些 m 上左侧复读数与
\[
 i^m J_m(L)\sqrt{(n-j_0+1)/\pi}
\]
之差的序列二范数趋零。Parseval 给 \(\sum|J_m(L)|^2=1\)，且 \(\sum m^2|J_m(L)|^2\le L^2\)，所丢质量趋零。用 (12)、(13) 取序列二范数，得 \(B\ge(1-o(1))\sqrt{n/\pi}\)。

余下 \(L>\sqrt R\)。固定 \(0<c<1\)，取 \(|m|\le c L\)。写
\[
 t=m/L,\quad u=\sqrt{1-t^2},\quad
 \varphi_+=-\arcsin t,\quad \varphi_-=\pi+\arcsin t,
 \qquad
 \kappa(\cos\psi_\pm,\sin\psi_\pm)=(\pm\alpha u,\beta).
\]
一维驻相给，对所有允许的单位 P 一致，
\[
 K_m[f_{m,P}] \big(d\big)=\sum_{\sigma=\pm} A_\sigma P(\psi_\sigma)
                +O_c(L^{-3/2}e^{C_c n}),
 \qquad
 A_\pm=\frac{e^{iL(\cos\varphi_\pm-t\varphi_\pm)\mp i\pi/4}}
                          {\sqrt{2\pi L u}} .                       \tag{14}
\]
确实两驻点在圆上分离，二阶导模 \(u\) 下界固定。切离驻点后两次分部。在两邻域分别以相位差的有号平方根作变量，把相位化成 \(\pm Ly^2/2\) 加常数。对截断振幅 Fourier 反演用高斯积分，主项余差由 \(|e^{\pm i\zeta^2/(2L)}-1|\le |\zeta|^2/(2L)\) 给出，常数受振幅固定阶导控制。(11) 因此足够。

取固定实光滑 \(0\le g\le1\) 紧支于 \((-1,0)\cup(0,1)\)，非零，令
\[
 D_n(y)=\frac1{2\pi}\sum_j g(j/n)e^{-ijy},\quad
 Q_m(\psi)=\sum_{\sigma=\pm}\bar A_\sigma D_n(\psi-\psi_\sigma),
 \quad q_m=\|Q_m\|_2,
 \qquad H_n=\frac1{2\pi}\sum_j g(j/n)^2 .
\]
大 n 时只含允许角阶。取 \(P=Q_m/q_m\)（若为零略去该 m），(14) 主项实且至少 \(q_m\)。因为未归一化时它是
\((2\pi)^{-1}\sum_j g(j/n)|\sum A_\sigma e^{-ij\psi_\sigma}|^2\)，把 g 换成 \(g^2\) 恰得 \(q_m^2\)。

不论 \(\alpha\) 是否趋零，均有
\[
              \sum_{|m|\le cL}q_m^2
          = H_n\left(\int_{-c}^c\frac{dt}{\pi\sqrt{1-t^2}}+o(1)\right).
                                                                         \tag{15}
\]
对角项直接是 Riemann 和。交叉项对每 j 含有因子 \(e^{iL F(m/L)}\)，其中
\(F(t)=(\cos\varphi_+-t\varphi_+)-(\cos\varphi_--t\varphi_-)\)，
\(F'(t)=\pi+2\arcsin t\) 单调且离 \(0,2\pi\) 均有正距，故在任意子段上该指数和一致有界。确实相邻相位差单调且仍在此内紧区间内，除以相邻指数比减一作分部求和即得。除去固定系数，交叉项其余权为 \(u^{-1}e^{-ij(\psi_+-\psi_-)}\)，总变差 \(O_c(1+n)\)，因角支可光滑选取且 \(\kappa\) 有正下界。各 j 求和后交叉项为 \(O_c(n(1+n)/L)\)，给出 (15)。

用 (12)–(15) 和 \(\|w_\nu P\|_2\le1\)，由 (10) 控制全部余项取序列二范数，得
\[
 B\ge \sqrt{H_n}\left(\int_{-c}^c\frac{dt}{\pi\sqrt{1-t^2}}\right)^{1/2}
         -o(\sqrt n).
\]
先取几何极限，再令 c 近一、\(\int g^2\) 近二、\(\eta\) 近零，得 (3)。这也给 \(|\beta_*|=1\) 的 (1)。

## 六　斜束附加代价

现只需负半阶情形且 \(\alpha\to\alpha_*>0\)。固定 c、g 如上，两个 \(\psi_\pm\) 在圆上有正间距，所以逐模有
\[
 q_m^2=(1+o(1))\frac{H_n}{\pi L u},\qquad
 \|w_\nu Q_m/q_m\|_2\le W_m^*+C_g/n,\quad
 W_m^*=\sqrt{\beta^2+\alpha^2 t^2}.                               \tag{16}
\]
常数亦可依赖 c、\(\alpha_*\)。第一式对两平移的交叉项作离散分部，\(g^2\) 光滑使任意逆幂成立。第二式用
\(w_\nu(\psi)=|(\nu,\kappa\sin\psi)|\) 对角距离一致 Lipschitz，且在两中心皆等于 \(W_m^*\)。由 Parseval 和 g 的一阶差分
\(\|(e^{iy}-1)D_n(y)\|_2\le C_g n^{-1}\sqrt{H_n}\)，故得 (16)。

把 (12) 除以 \((W_m^*+C'_g/n)^{1/2}\)，常数取足够大。由 (13)、(14)、(16) 再取序列二范数。全部误差至多多乘 \(C\sqrt n\)，仍趋零。得到
\[
 B+o(1)\ge (1-o(1))
   \left(H_n\int_{-c}^c
       \frac{dt}{\pi\sqrt{1-t^2}(\sqrt{\beta^2+\alpha^2t^2}+C'_g/n)}
    \right)^{1/2}.                                                   \tag{17}
\]
此处离散和换积分误差在括号内为 \(O_c(H_n n^2/L)=o(1)\)，用分片 Lipschitz 界即可。若 \(\beta_*\ne0\)，先取几何极限再如上放宽三个参数得 (1)。若 \(\beta\to0\)，积分渐近于
\((2/\pi)\log\min(n,|\beta|^{-1})\)。例如在 \(0\le t\le c\) 可把 \((1-t^2)^{-1/2}\) 换成一，损失有界。再用
\[
 \max(|\beta|,\alpha t)+C'_g/n
 \le\sqrt{\beta^2+\alpha^2t^2}+C'_g/n
 \le |\beta|+\alpha t+C'_g/n
\]
积分即得，两端首项相同，因 \(\alpha\to1\)。代回 (17) 得 (2)。

## 七　首项可达及纬带版本

若 a、b 为 \(J_1\) 前两正零，[1383 §§四至六](c-1383.md) 给轴向真双壁的构造，图范数至多 \(\delta\)，可在每一级取任意大的 R。其第三节以后的上界论证中，令 \(n\sim(1+\eta)N(\delta)\)，二维角密度的两部分满足
\[
 \|b^{(0)}\|_2,\ \|b^{(0)}/\sin\psi\|_2\le\sqrt{(2n+5)/(2\pi)},\qquad
 \|b^{(1)}\|_2=O(1),\quad \|b^{(1)}/\sin\psi\|_2=O(\sqrt n).
\]
按该稿 (7)、(8)，三维二范数除 \(\sqrt R\) 的上界为两部分普通二范数之和加 \(o_R(1)\)，负半阶上界为各部分两个范数几何均值的和加 \(o_R(1)\)。故 (3) 在同一列同时达首项，取 \(R\ge\delta^{-2}\) 并逐级足够大，再令 \(\eta\downarrow0\) 即可。此可达性依赖旧稿的真实装配，上面所有下界独立于它。

若限定 \(d=e_3\) 且 \(\operatorname{supp}h\subset\{u\le\omega_3\le v\}\)，\(-1<u<v<1\)，则在这里的粗壁上仍有
\[
 \liminf N^{-1}\log B\ge\operatorname{arcosh}\frac{2-u-v}{v-u}
\]
（两种 B 均可）。为避免误读，这一附加结论不使用第五节的 \(B\le n\) 约定。取 m 为零，\(K_0[f] \big(d\big)=P(\pi/2)\)。在 (12) 的配对中将 K 乘一个在纬带邻域恒一的固定纬度截断，等于对 f 乘同一截断，可用 (5)。取
\[
 P=\prod_{l=0}^{j_0-1}(\partial_\psi^2+l^2)
      T_n((2\sin\psi-u-v)/(v-u)),
\]
\(T_n\) 为 Chebyshev 多项式。它只用允许阶，角值在 \(\pi/2\) 为 \(\asymp n^{j_0}e^{n\lambda}\)，其中 \(\lambda\) 为上式 arcosh。因该点 arcosh 的一阶导为零、二阶导非零，最高阶项不会消去。全圈范数至多 \(e^{Cn}\)，截断后范数至多 \(C_\epsilon n^C e^{n\epsilon}\)，后者取充分窄的加宽支撑由多项式 Markov 界得。将 (5)、(10)–(12) 合并得
\[
 n^{j_0} e^{n\lambda}\le C_\epsilon n^C e^{n\epsilon} B+o(1)(1+B).
\]
送 \(\epsilon,\eta\downarrow0\) 即得。若纬带严格在同一开半球且 a、b 为上述基准零点，旧稿 §七的构造同样给两种范数的对数首项上界。

本稿未排除离开固定夹逼带的自由形变，也没有推出一般固定对的唯一性。它具体排除了在双壁只作小幅但任意复杂的改形、允许改变实方向的同时，把混合入射在临界范数中压小的策略。
