# 第 1514 轮　两张非转动真壁的复纬度波动、零特征边和固定频率

独立纸笔候选。用 [1328](wave-1328.md) 的解析移动边界能量和 [1513](wave-1513.md) 的复纬度变量。1328 的后段要求零弧逃出特征锥；这里两壁可始终紧贴光锥内缘，且任何方位的真核都可在中途碰撞。这里不用球谐分离，也没有球层跳跃。

## 一　固定对的排除条件

取任意实正交坐标，中心平移的入射常相位归一为 1。记
\[
 x=(r\sqrt{1-u^2}\,\omega_\phi,ru),\qquad
 \omega_\phi=(\cos\phi,\sin\phi),\quad s=\log r.
\]
\(D\) 是原题真实障碍物，\(U\) 是它在实入射 \(e^{ikd\cdot x}\) 下的真实总场。在 \(u=0\) 附近给两张实解析环带
\[
 s=a(u,\phi),\qquad s=b(u,\phi),\quad a<b .
\]
内带属于 \(\partial D\)，赤道面上 \(s>a(0,\phi)\) 的点全在真实外域。外带在真实外域内。两函数在 \(\phi\) 上周期 \(2\pi\)。设
\[
 A(t,\phi)=a(-i\sinh t,\phi),\qquad B(t,\phi)=b(-i\sinh t,\phi)
\]
的芽沿 \(0\le t<\infty\) 有实值实解析延拓。只需每个有限闭柱附近解析。取以下基础假设，常数均针对给定的几何。

1. \(A<B\le C,\quad |A_t|,|B_t|\le1-\delta\)，其中 \(\delta>0\)。
2. 两图一、二阶导数有界，\(\left|\partial_t\log(B-A)\right|\le C\)。

**结论甲。** 若 \(d_z\ne0\)，则 \(U\) 不可能在外带恒为零。这里允许带宽指数收缩，允许两张图振荡而没有极限，允许 \(A\) 下方无界。

**结论乙。** 若再有 \(A,B\) 有界、\(B-A\ge\delta'>0\)，两图所有有限阶导数有界，且含至少一次 \(t\) 微分的各阶导数在 \(t\to\infty\) 时一致趋零，则结论适用于任意 \(d\)。各导数的界和趋零速度可随阶数变化。

由实轴上图为实、虚轴上取值为实，两环带局部关于 \(z=0\) 镜面对称，故改变 z 的定向仍可用。这是实质性的几何限制。方位依赖可任意，特别没有轴对称要求。其他位置的真实内壁只要求原题的光滑性。

若声软对手 \(O\) 的上述外带位于无界公共外域 \(G\) 的边界，则复远场相同会由 Rellich、唯一延拓和真实零迹推出矛盾。严格包含 \(\bar D\subset O\) 时自动适用这一公开条件。稍强一点，只要同一连通解析外带位于 \(D\) 的真实外域，且其中有非空相对开片是对手公开壁，就能把零迹延至整个带。这里不把隐藏有界分支当作 \(G\)。

## 二　移动零壁和扇区内的真实支

反设外带为零。取 \(d_z\ge0\)，令
\[
 \rho=e^s\cosh t,\qquad \tau=e^s\sinh t,\qquad
 W(s,\phi,t)=\sqrt{\rho}\,U(\rho\omega_\phi,-i\tau)
\]
先从 \(t=0\) 的实解析芽出发。记 \(c=\operatorname{sech}t\)。由
\(\partial_t^2-\partial_s^2=e^{2s}(\partial_\tau^2-\partial_\rho^2)\) 和极坐标拉普拉斯算子，得
\[
 LW:= W_{tt}-W_{ss}-c^2 W_{\phi\phi}=QW,\qquad
 Q=k^2 e^{2s}+c^2/4 .                                      \tag{1}
\]
以下先说明 \(W\) 在 \(t\ge0,\ s\ge A(t,\phi)\) 处处有相合的实解析芽，且
\[
                  W(A,\phi,t)=W(B,\phi,t)=0 .               \tag{2}
\]
初始闭截面在内壁的解析性由齐次 Dirichlet 解析边界正则性给出，见 [1118](torus-1118.md) 及 1328 §二。两零迹从真实环带复化，故有初始兼容性。

写出后面也要用的能量。对复函数 v 令
\[
\begin{split}
 e&=(|v_t|^2+|v_s|^2+c^2|v_\phi|^2+|v|^2)/2,\qquad
 P=\Re(\bar v_t v_s),\\
 S&=e-c^2|v_\phi|^2-|v|^2,\qquad E=e+\alpha P,\\
 J_s&=P+\alpha S,\qquad
 J_\phi=c^2\Re((\bar v_t+\alpha\bar v_s)v_\phi).
\end{split}
\]
对实系数 \(|\alpha|\le1-\delta\)，有 \(E\asymp e\) 和
\[
 \partial_t E-\partial_sJ_s-\partial_\phi J_\phi
 =\Re((Lv+v)(\bar v_t+\alpha\bar v_s))
 +cc'|v_\phi|^2+\alpha_t P-\alpha_s S
 -\alpha_\phi c^2\Re(\bar v_s v_\phi).                         \tag{3}
\]
在 \(s=F(t,\phi)\) 上若 \(v=0,\alpha=F_t\)，则 \(v_t+\alpha v_s=0\)，且
\(J_s-F_\phi J_\phi+F_t E=0\)。在右端 \(s=C_*-t\) 则
\[
 E-J_s=\tfrac12(1-\alpha)|v_t-v_s|^2+
       \tfrac12(1+\alpha)(c^2|v_\phi|^2+|v|^2)\ge0 .
\]
因此对任意固定有限 \(T\)，取 \(C_*\) 任意大而 \(C_*-T>\sup B+1\)，在 \(A<s<C_*-t,\ 0\le t\le T\) 上取 \(\alpha=A_t\)，
\(\mathcal E(v)=(\int E\,ds\,d\phi)^{1/2}\) 满足
\[
 \frac{d}{dt}\mathcal E(v)
 \le C\big(\mathcal E(v)+\|(L-Q)v\|_2\big)                    \tag{4}
\]
只需 v 在左壁零。零能量处用积分形式。此处常数可依赖有限柱。

为避免先假定长时间解析延拓，给出 1328 §四在本柱的改动。在已经解析接通的部分，拉平 \(x=s-A\)，记 \(w(x,\phi,t)=W(x+A,\phi,t)\)，\(D=(\partial_t,\partial_\phi)\) 固定 x。法二导主系数的绝对值
\(h=1-A_t^2+c^2 A_\phi^2\ge\delta\)，于是
\[
 \partial_x^2w=\sum_{j\le1,\ j+|\beta|\le2}
            q_{j\beta}(x,\phi,t)\partial_x^j D^\beta w .     \tag{5}
\]
全部系数在有限闭柱上实解析，包含 \(\partial_x\) 的总阶 l 导数也有界 \(CL_0^l l!\)。各 \(D^\gamma w\) 仍有零左迹。以 \(E_n\) 记总切阶 n 的这些函数拉回后 (4) 左边能量范数的最大值。因 \(c\) 在有限柱有正下界，法阶至多一的二阶项能由切导的能量范数控制。微分 (5) 后移回无系数微分项，得到
\[
 E_n'\le C\left[E_n+\sum_{l=1}^n\binom nl L_0^l l!
                 (E_{n-l+1}+E_{n-l})\right] .
\]
初值由解析芽满足阶乘界。取足够大的 \(P_0>2L_0\)，如 1328 式 (8) 后逐个有限截断比较
\(C_0P_0^n n!\exp(C_1(n+1)t)\)，成立的原因是
\(\sum_{l=1}^n L_0^l((n-l+1)P_0^{1-l}+P_0^{-l})=O(n+1)\)。
由 (5) 对法阶 m 归纳得总阶 N 的各导二范数界 \(C_2 H^m P_1^N N!\)。
这里 x 也可落到系数上，l 个导数落到系数上的全部组合数为 \(\binom{N-2}l\)，其余函数法阶至多 \(m-1\)、总阶至多 \(N-l\)，故相对上界为
\((C/H)\sum_l(L_0/P_1)^l\)。先放大 \(P_1\)，再放大 H 即可。

用 \(x/(C_*-t-A)\) 化到固定柱，统一的空间 \(H^2\) 嵌入将所有时空导数提升为逐点阶乘界。于是对已接通的内点存在与到达时间无关的 Taylor 半径。把这批芽再放在上述固定柱的 \(\phi\) 周期展开上，缩小统一半径，使每个中心的复球落在其收敛范围。相交的等半径球以中心中点为共同实内点，与原解相合，故拼成闭柱邻域上的解析延拓。若最大时间小于 T，就能越过它。由初段恒等得到 (2)，B 仅作为已接通区域内的解析取值图。不同 \(C_*,T\) 的延拓在交叠上从同一初芽出发，故一致。

## 三　截去未知内区，保留多项式大小的源

写 \(\ell=B-A,\ x=(s-A)/\ell\)。在真零壁间 \(0<x<1\) 用
\(\alpha=A_t+x\ell_t\) 于 (3)。由于
\[
 \alpha_s=\ell_t/\ell,\quad
 \alpha_t=A_{tt}+x\ell_{tt}-\alpha\ell_t/\ell,\quad
 \alpha_\phi=A_{t\phi}+x\ell_{t\phi}-(A_\phi+x\ell_\phi)\ell_t/\ell,
\]
这些系数全程有界，且 \(|\alpha|\le1-\delta\)。两壁均无输入，\(Q\) 有界，\(cc'\le0\)。于是 (4) 在该带有与时间无关的常数，特别
\[
 \|W\|_2+\|W_t\|_2+\|W_s\|_2+\|c W_\phi\|_2\le C e^{Ct}.      \tag{6}
\]
任取光滑函数 \(\chi(x)\)，在 \(x\le1/4\) 为 0、\(x\ge3/4\) 为 1。置 \(Z=\chi W\)，并在 \(s<A\) 补零，则
\[
 (L-Q)Z=F=(L\chi) W+2\chi_tW_t-2\chi_s W_s-2c^2\chi_\phi W_\phi .
                                                                    \tag{7}
\]
右边支集位于两壁间。由于 \(\ell^{-1}\le C e^{Ct}\)，截断的各一、二阶导数至多指数大，故 \(\|F\|_{L^2_{s,\phi}}\le C e^{Ct}\)。

取 \(Z,F\) 的方位平均 \(m,H\)，更换特征坐标
\[
 X=\rho+\tau=e^{s+t},\qquad Y=\rho-\tau=e^{s-t}.
\]
在 \(X\ge X_0>Y_0,\ 0<Y\le Y_0\) 上，
\[
 m_{XY}+p m=f,\qquad
 p=\tfrac{k^2}4+\tfrac1{4(X+Y)^2},\qquad
 f=-H/(4XY).                                                   \tag{8}
\]
方位平均在截断后进行，故没有未知的移动角端点项。由 \(A(t,\phi)\ge-C-(1-\delta)t\)，只要 Z 或 F 非零就有
\(\log X=s+t\ge-C+\delta t\)。所以在每个有限 X 区间，m 和 f 在 \(Y=0\) 邻域恒为零。在 \(R\le X\le 2R\) 上，支集中 \(t=O(1+\log R)\)，又 \(XY=e^{2s}\)，\(s\ge-C(1+\log R)\)。用 \(dX\,dY=2XY\,ds\,dt\) 及 (6)–(7) 得到
\[
 \|f\|_{L^1_Y([0,Y_0])L^2_X([R,2R])}\le C R^{C}.              \tag{9}
\]

关键是 (8) 中 \(p>0,\ p_X\le0\)。若 \(v_{XY}+pv=g\)，在 \(Y=0\) 零迹，则
\[
 \partial_Y|v_X|^2+\partial_X(p|v|^2)
         =2\Re(g\bar v_X)+p_X|v|^2 .
\]
在 \(X_0\le X\le R\) 积分，再沿 Y 积分，取 Y 上确界并解二次不等式，得
\[
 \sup_{0\le Y\le Y_0}\|v_X(\cdot,Y)\|_{L^2_X(X_0,R)}
 \le C(v)+2\|g\|_{L^1_Y L^2_X},                              \tag{10}
\]
其中 \(C(v)\) 仅用 \(X=X_0\) 上的固定边值。由 (9) 在二倍区间求和，(10) 和一次 X 积分推出
\[
                 |m(X,Y)|\le C X^C .                           \tag{11}
\]
全程不要求两张壁的主根单层沿虚纬度直接无碰。

## 四　回到物理单层，排除有法向入射分量

选 \(Y_0>\max(\sup e^B,\sup_{y\in\bar D}|y_\perp|)+1\)，\(X_0>Y_0+1\)。
沿 \(Y=Y_0\)，\(\chi=1\)。由真实单层表示，
\[
 m(X,Y_0)=\sqrt\rho\,e^{k d_z\tau}J_0(k|d_\perp|\rho)+S(X),\qquad
 \rho=(X+Y_0)/2,\quad \tau=(X-Y_0)/2 ,                         \tag{12}
\]
其中 S 是乘上 \(\sqrt\rho\) 并平均后的散射单层。确实，可沿固定实 \(\rho\) 从 \(\tau=0\) 到指定终点。全段 \(e^s=\sqrt{\rho^2-\tau^2}\ge Y_0>\sup e^B\)，且
\[
 Q_y=(\rho\omega_\phi-y_\perp)^2+(-i\tau-y_z)^2,\qquad
 \Re Q_y\ge(X-|y_\perp|)(Y_0-|y_\perp|)>0
\]
在终点成立，在此前段实部更大。故全程主根的单层与第二节解析支相合。终点 \(Q_y\) 是 X 的仿射函数，系数一致有界。对充分大的实 X，甚至在 \(|\zeta-X|\le\epsilon X\) 上也有 \(\Re Q_y(\zeta)\gtrsim X\)，\(|Q_y(\zeta)|\lesssim X\)，\(\epsilon>0\) 固定。核 \(e^{ik\sqrt{Q_y}}/(4\pi\sqrt{Q_y})\) 配以真实有限压力测度，因此
\[
 S\ \text{在这些盘上全纯},\qquad |S(\zeta)|\le C e^{C\sqrt X}.       \tag{13}
\]

设 \(\lambda=k|d_\perp|\)。当 \(\lambda>0\)，\(q(\rho)=\sqrt\rho J_0(\lambda\rho)\) 由角平均直接满足
\[
 q''+(\lambda^2+1/(4\rho^2))q=0 .
\]
\((q,q')\) 去掉频率 \(\lambda\) 的自由演化后满足系数 \(O(\rho^{-2})\) 的实二阶系统，故其极限非零。具体地，基本矩阵及逆矩阵均由可积系数有界且收敛，初始向量不为零。积分尾得
\(q=a_1\cos(\lambda\rho)+a_2\sin(\lambda\rho)+O(\rho^{-1})\)，导数同阶，任意固定阶导数的相应渐近由方程递推得到。当 \(\lambda=0\) 则 \(q=\sqrt\rho\)。故 \(d_z>0\) 时 (12) 沿某列含有严格线性指数增长，(13) 无法抵消，违反 (11)。结论甲得证。

## 五　切向入射所需的同一指数

现在采用结论乙的附加条件。将证明存在与 j 无关的 \(C_*\)，使
\[
 \|(\partial_s+\partial_t)^j F\|_{L^2_{s,\phi}}\le C_j e^{C_* t},
                       \qquad j=0,1,\ldots .                    \tag{14}
\]
这里只求各固定阶，不要求 \(C_j\) 对阶数的增长率。时间无穷端不能直接沿用第二节的解析半径。

沿用第三节的 x，令 \(w(x,\phi,t)=W(A+x\ell,\phi,t)\)。记
\[
 a_*=(A_t+x\ell_t)/\ell,\quad b_*=(A_\phi+x\ell_\phi)/\ell,
 \quad h=\ell^{-2}+c^2 b_*^2-a_*^2\ge c_0>0 .
\]
在固定带上 (1) 写成
\[
 w_{xx}= h^{-1}\!\left[
 w_{tt}-2a_*w_{tx}-c^2 w_{\phi\phi}+2c^2 b_* w_{\phi x}
     +\gamma w_x-Qw\right],                                   \tag{15}
\]
其中 \(\gamma=-\partial_t a_*+a_*\partial_x a_*+
c^2(\partial_\phi b_*-b_*\partial_x b_*)\)。以下固定 x 微分。所有系数均有各固定阶的统一界。\(a_*\) 及其各阶导数趋零，\(h^{-1}\) 及 \(b_*\) 的含时间微分的各导数趋零。

记 \(v_{pq}=\partial_t^p\partial_\phi^q w\)，拉回物理带后仍记为同一符号。令
\[
 E_{pq}=c^q\mathcal E(v_{pq}),\quad M_n=\sum_{p+q=n} E_{pq}.
\]
由 \(\ell\) 两侧有界和第三节的乘子，\(E_{pq}\) 一致可比于
\[
 c^q(\|v_{pq}\|_2+\|\partial_x v_{pq}\|_2+
                \|\partial_t v_{pq}\|_2+\|c\partial_\phi v_{pq}\|_2)
\]
在固定带的值。对每个 n，存在 \(\eta_n(t)\to0\)，使 \(p+q=n\) 时
\[
 E_{pq}'\le C E_{pq}+C_n\left(
   {\bf1}_{p>0}E_{p-1,q+1}+\eta_n(t) M_n+\sum_{l<n}M_l\right),  \tag{16}
\]
其中首个 C 与 n 无关。

逐项检查 (16)。将切微分施于已除 h 的 (15)，把无系数微分项恢复为原方程。此时交换子都没有二阶法导。若落到主系数的导数有 r 个时间、l 个方位，\(r+l\ge1\)，则余下导数记为 \(p'=p-r,q'=q-l\)。用 (4) 估计强迫项，乘 \(c^q\) 后：

* \(w_{tt},w_{tx}\) 贡献至多常数乘 \(c^l E_{p'+1,q'}\)。若 \(l=0\)，还有系数趋零，因为 \(h^{-1},a_*h^{-1}\) 被时间微分。若 \(l\ge1\)，已有 \(c^l\to0\)。
* \(w_{\phi x}\) 的系数及其切导数均 \(O_n(c^2)\)，贡献至多 \(C_n c^{l+1} E_{p',q'+1}\)。
* \(w_{\phi\phi}\) 的系数及其切导数也 \(O_n(c^2)\)，贡献至多 \(C_n c^l E_{p',q'+1}\)。唯一不带小量的同阶项是 \(r=1,l=0\)，只从更大方位阶传入。
* 一阶和零阶项只有低阶贡献。能量外的 \(c^q\) 导数给非正项。其余 (4) 中无交换子的常数仅取决于基础能量。

这证明 (16)。给同一总阶的 \(E_{pq}\) 配正权 \(\kappa_n^q\)，取 \(\kappa_n>2C_n+1\) 吸收第一种同阶传入的系数至 1 以内。对每个 n，由某有限 \(T_n\) 起，趋零项对这组固定权的贡献也不超过 1 倍。故加权和满足同阶系数 \(\le C+2\)、另加低阶项的微分不等式。取 \(C_*>C+3\) 固定，按 n 归纳并在 \([0,T_n]\) 用第二节已有的光滑性，得
\(M_n(t)\le C_n' e^{C_*t}\)。初值常数可随 n 变化。

由 (15) 递推所有法阶，同样有
\[
 c^q\|\partial_x^m\partial_t^p\partial_\phi^q w\|_2
                 \le C_{mpq} e^{C_* t}.
\]
确实，右侧各项法阶严格更低，含一、二个新增方位导数的项带 \(c^2\)，其余系数导数有界。把 (7) 写回固定带，时间、径向微分分别是 \(\partial_t-a_*\partial_x,\ \ell^{-1}\partial_x\)，一次方位导数仍带 \(c^2\)，由此得到 (14)。

## 六　零边能量排除切向入射的固定频率

用 \(d_z=0\)，所以 \(\lambda=k>0\)。由于 \(X\partial_X=(\partial_s+\partial_t)/2\)，且 (7) 右边支集在固定有界 s 区间，(14) 和第三节的换元给出某个固定的非整数 \(M>1\)，对一切 j 有
\[
 \|\partial_X^j f\|_{L^1_Y L^2_X(R,2R)}\le C_j R^{M-j}.       \tag{17}
\]
这里 \(t=\log R+O(1)\)，\(1/(XY)\) 及其对数微分一致有界，支集与 \(R\le X\le2R\) 的交在 \((s,t)\) 平面有界宽高，故同一个 M 可用。

写
\(N_j(R)=\sup_{0\le Y\le Y_0}\|\partial_X^j m(\cdot,Y)\|_{L^2_X(X_0,R)}\)。
断言
\[
                  N_j(R)\le C_j R^{\max(M+1-j,0)} .             \tag{18}
\]
由 (10)、(17) 得 \(j=1\)，再沿 X 积分得 \(j=0\)。若已至 j，对 \(v=\partial_X^j m\) 用 (10)；其在 \(Y=0\) 邻域仍为零，强迫项是
\[
 \partial_X^j f-\sum_{l=1}^j\binom jl(\partial_X^l p)\partial_X^{j-l}m .
\]
在二倍区间 \(D\le X\le 2D\) 上，各交换子项由归纳假设的混合范数上界为
\[
 C_j D^{-2-l+\max(M+1-j+l,0)}
 \le C_j\big(D^{M-1-j}+D^{-2-l}\big).
\]
与 \(C_j D^{M-j}\) 一起逐二倍区间求和，因 M 非整数，得到 (18) 的 \(j+1\) 情形。特别是每个 \(j>M+1\) 都有
\[
                 \partial_X^j m(\cdot,Y_0)\in L^2(X_0,\infty). \tag{19}
\]

还需排除散射项自身含同一固定频率。由 (11)–(12)，S 在实正射线上至多多项式大，设 \(|S(X)|\le C X^P\)。结合 (13) 在以实 X 为心，半径 \(\epsilon X\) 的上下半圆盘，分别对 \(\log|S|\) 用两常数原理。以单位半圆盘直径中点为中心，其弧的调和测度在 \(|w|\le1/2\) 至多 \(C|\Im w|\)，因为该调和函数在直径中段为零，可奇反射并用内梯度界。因此 \(|\zeta-X|\le\sqrt X\) 时
\[
 \log|S(\zeta)|\le \log(C'X^P)+C\sqrt X\,\frac{\sqrt X}{\epsilon X},
 \qquad |S^{(j)}(X)|\le C_j X^{P-j/2}.                          \tag{20}
\]
第二式是 Cauchy 导数估计。取固定 \(j>\max(M+1,2P+1)\)，则 (19)、(20) 迫使
\(\partial_X^j q((X+Y_0)/2)\) 在正半轴尾部平方可积。这与第四节的非零正弦余弦渐近矛盾。结论乙得证。

## 七　非凸且没有连续转动对称的实解析例

把球面点记为 \(\omega=(\omega_1,\omega_2,u)\)。取 \(m\ge8\) 为偶数，\(h_m=1+1/m\)，令
\[
 a(\omega)=a_0+\frac{2}{m^2}\,
 \frac{h_m^{m/2}\Re[(\omega_1+i\omega_2)^m]}{(h_m-u^2)^{m/2}},
 \qquad
 A(t,\phi)=a_0+\frac{2}{m^2}
 \left(\frac{h_m\cosh^2t}{h_m+\sinh^2 t}\right)^{m/2}\cos(m\phi).
\]
这里先在实球面取实部，再复化真实函数。虚纬度幅因子在 1 与 \(\sqrt e\) 之间，其对数时间导数为
\(\tanh t/(h_m+\sinh^2t)\)。取 \(b\) 为同型，平均值 \(b_0=a_0+8/m^2\)，次数 n 亦为任意不小于 m 的偶数，可取不同次数，并可任意旋转其相位。两图满足结论乙。取完整实径向体 \(0\le r<e^{a(\omega)}\) 和 \(0\le r<e^{b(\omega)}\)，两者均是实解析球状拓扑体且严格嵌套。赤道径向最小处平面曲率分子的符号为 \(1-a_{\phi\phi}=1-2<0\)，两体均非凸。各自最大半径恰在赤道 m 或 n 个等距点上，因为实幅因子随 \(u^2\) 严格减小。中心对称使连续转轴须过原点，有限个非共线最远点又迫使每个连续转动都为恒等，故无连续转轴。

在虚纬度上两壁各自 \(Y=e^{A-t}, e^{B-t}\to0\)。本证明利用两壁间的能量产生小 Y 处的零边，再沿 X、Y 传到实际单层可读区。仅凭实解析性无法保证上述无限实时间延拓、类时壁或两壁不交，也未处理一般无局部镜面的固定对。


