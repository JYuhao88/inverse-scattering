# 第 1134 轮　任意光滑参考壁的半波长排除，允许内件非图形

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [同轮支撑帽](rough-1134.md) · [1133 解析版](threshold-1133.md) · [1021](cap-1021.md) · [1094 临界弦](chord-1094.md)

**纸笔定理，待独立复核。** 取任意固定原题光滑参考体，连通壁 M，外法向 n，用内法管 \(X(x,r)=x-r n(x)\)。存在 \(k_0,\eta>0\)，只依赖参考体，使下列原题真件 O、I 在任何实方向的同一纯束下都不可能同测。要求 \(k\ge k_0,\ \bar I\subset O\)，并存在两个实 \(C^1\) 函数 \(a,h\) 与一个数 \(\epsilon>0\)。以
\[
                r=a(x)+\pi h(x)s/k                                  \tag{1}
\]
标定两壁的位置，满足

1. 外壁为 \(r=A(x)\) 的光滑法图，落在 \(-\epsilon\le s\le0\)。
2. 内件整壁落在 \(1\le s\le1+\epsilon\)，内件包含法管深侧的全部核心。即夹层 \(\Omega=O\setminus\bar I\) 含 \(0<s<1\)，且完全在 \(-\epsilon<s<1+\epsilon\) 内。内件不要求为法图，也不限制内壁曲率、斜率或亏格。
3. 用 M 的固定度量 g 计，
\[
  \|A\|_{C^1}+\|a\|_\infty+k^{1/4}\|\nabla a\|_\infty+
                 \|h-1\|_{C^1}+\sqrt{k}\epsilon\le\eta .             \tag{2}
\]

没有非俘获假设。实际内壁可以在给定两面之间任意起伏。特别对固定光滑外件，令 \(a=0\)。只须内壁深度在某个靠近半波长的慢变参考图 \(\pi h/k\) 及其下方 \(O(k^{-3/2})\) 的带内，系数取得充分小。先把参考图略微上移即可允许双侧误差。两壁间距和位置条件只是阶段性定理的适用范围。

## 一　反证列与能量

反设无此 \(\eta,k_0\)，取 \(k\to\infty\) 且 (2) 左端趋零的同测列。方向允许变动。U 为内件真实总场，夹层中是非零 Dirichlet 本征函数。由[同轮支撑帽](rough-1134.md)，有固定非空开帽 V 及 \(\gamma>0\)，
\[
            \|U\|_{L^2(\Omega|_V)}\le e^{-\gamma k}\|U\|_{L^2(\Omega)}. \tag{3}
\]
这里参考法线下任一内壁点相对于外图的深度乘 k 一致趋向 \(\pi\)，外图 \(C^1\) 趋零。若两实际壁本来均是 \(C^1\) 趋近的法图，也可由 [1133 §一](threshold-1133.md) 直接得 (3)，只需将夹层 Rellich 截断的起点移到 A。后文只使用精确双壁方程、(3) 和上述夹层包含关系。

写 \(g_r\) 为平行面度量，\(J(x,r)=dS_{g_r}/dS_g\)，\(G_r=g_r^{-1}\) 为作用在余切向量上的二次型。拉回并置 \(u=(hJ(x,a))^{1/2} U\)，在 \(M\times(-\epsilon,1+\epsilon)\) 中向夹层外补零。取固定乘积测度 \(dS_g ds\) 和归一 \(\|u\|_2=1\)。记 E 为拉回夹层的 \(H^1_0\)，取范数
\[
 \|v\|_E^2=\|\nabla_xv\|_2^2+k^2\|v_s\|_2^2 .
\]
所有 E 函数均补零，故 \(k\|v\|\lesssim\|v\|_E\)。不对内壁用变域的二阶正则性。

令
\[
 D=d_x-\beta\partial_s,\quad
 \beta=\frac{k\,da}{\pi h}+\frac{s\,dh}{h},\qquad
 l=d_x\log(hJ(x,a(x))).
\]
D 是固定 r 的切导。对所有 \(v\in E\)，两槽同时除以权的平方根后有精确弱式
\[
 \mathfrak p(u,v)=\int\frac{J(x,r)}{J(x,a)}
 \left\{G_r(Du-lu/2,D\bar v-l\bar v/2)
    +\frac{k^2}{\pi^2 h^2}u_s\bar v_s-k^2u\bar v\right\}=0.         \tag{4}
\]
由真实能量及拉回得 \(\|u\|_E=O(k)\)。由 (3) 在稍小帽内得 \(\|u\|_{E(V')}\le Ck e^{-\gamma k}\)。确实在真实夹层以固定帽截断平方乘 \(U\) 为测试函数（弱配对中取共轭），再拉回，\(\beta=O(k)\)，\(l=O(1)\)，度量及正权可比。

## 二　切向共轭与一阶误差

取光滑实权 \(\phi(x)\)，\(\tau=c k\)，其中 \(c>0\) 固定且小。对任一型记
\(\mathfrak b_\tau(w,v)=\mathfrak b(e^{-\tau\phi}w,e^{\tau\phi}v)\)。
用基本型
\[
 \mathfrak p_0(w,v)=\int\left\{
    G_a(d_xw,d_x\bar v)
   +\frac{k^2}{\pi^2 h^2}w_s\bar v_s-k^2w\bar v\right\}.             \tag{5}
\]
系数 \(G_a(x)=G_{a(x)}(x)\) 一致椭圆且有一致一阶界。令 \(\chi(s)=\sqrt2\sin(\pi s)\) 于 \([0,1]\)，其余为零。对 \(w\in E\)，分解
\[
                 w=f(x)\chi(s)+z,\quad \int_0^1 z\chi\,ds=0.        \tag{6}
\]
\(f\in H^1(M)\)，低模范数记 \(\|f\|_1^2=\|d_x f\|^2+k^2\|f\|^2\)。\(f\chi\) 属于 E，因为 \(0<s<1\) 的整柱在夹层内，可从该开柱紧支逼近。分解在 E 中一致有界，导数估计只用补零后固定 s 区间的积分。

记 \(b_k=k^{-1}+\|da\|_\infty=o(k^{-1/4})\)。共轭后 \(\mathfrak p-\mathfrak p_0\) 的 E 到对偶范数至多 \(C b_k\)，限制到两个低模时至多 \(C(k^{-1}+b_k^2)\)。第一项由
\[
 G_r-G_a=O(k^{-1}),\quad J(x,r)/J(x,a)=1+O(k^{-1}),\quad
                 |\beta|\le C k b_k,\quad |l|\le C
\]
和 \(\tau=O(k)\) 直接展开。第二项只须另看含一次 \(\beta\) 的导数交叉项。把系数换成 \(G_a\) 及 1 后，\(k\,da/(\pi h)\) 对 s 为常数，故乘 \(\int_0^1\chi'\chi=0\)。剩余 \(s\,dh/h\) 有界。权的导数不依赖 s，故相同消去成立。

高模 z 有一致隙
\[
                \|z_s\|^2\ge 3\pi^2\|z\|^2.                         \tag{7}
\]
逐 x 在长区间 \((-\epsilon,1+\epsilon)\) 取 Dirichlet 正弦基。其单位首模与补零的 \(\chi\) 在 \(L^2\) 差趋零，故 z 的首模分量为 \(o(1)\|z\|\)，其余谱至少 \(4\pi^2/(1+2\epsilon)^2\)。于是 c 小时 \(\Re(\mathfrak p_0)_\tau(z,z)\gtrsim\|z\|_E^2\)，因为共轭只从实部再减去 \(\tau^2G_a(d\phi,d\phi)|z|^2\) 的积分。扰动后仍成立。

(5) 中低高模交叉只剩法向项，按 s 分部得到 \(\chi'(1)z(1)-\chi'(0)z(0)\)。两端迹的 \(L^2(M)\) 范数和至多 \(2\sqrt\epsilon\|z_s\|\)，由两侧短区间和补零得到。故在 (4) 的共轭型中两种低高交叉均受
\[
           C\alpha_k\|f\|_1\|z\|_E,\qquad
           \alpha_k=b_k+\sqrt\epsilon=o(k^{-1/4})                   \tag{8}
\]
控制。这里两侧短区间可以有任意多材料段。

## 三　首模的全局 Carleman 估计

在 M 上选非恒定实光滑函数 \(\psi\)，临界点全在 \(V'\) 内一个更小开帽 \(V_0\Subset V'\)。可取一般高度函数，由 Gauss 映射的两个正则值方向得到有限临界点，再用微分同胚移入开帽。后一步可逐点沿避开其余有限点的光滑路用局部流完成，因为连通二维曲面删有限点仍道路连通。取 \(V_0\Subset V_1\Subset V'\)。令 \(\phi=\exp(L\psi)\)。先选大而固定的 L，后选任意足够小的固定 c。所有散度相对于固定 \(dS_g\)。

(5) 的低模式对应
\[
 P=-\operatorname{div}(G_a d)+V_k,\qquad
 V_k=k^2(h^{-2}-1),\qquad \|V_k\|_{C^1}=o(k^2).
\]
记 \(P_\tau=e^{\tau\phi}P e^{-\tau\phi}\)。对支撑避开 \(V_0\) 的 \(w\in H^2(M)\) 有
\[
                 \|w\|_1\le C k^{-1/2}\|P_\tau w\|_2.               \tag{9}
\]
详证以免暗用图的二阶一致性。写 \(G=G_a,\ Z=Gd\psi,\ q=d\psi(Z),\ W=Gd\phi=L\phi Z,\ Q=d\phi(W)\)，支撑上 q 有统一正下界。令
\[
 S=-\operatorname{div}(Gd)+V_k-\tau^2 Q,\qquad
 T=2\tau W\cdot d+\tau B,\quad B=L^2\phi q+K L\phi .
\]
则 \(P_\tau=S+T-\tau(B-\operatorname{div} W)\)，其中
\(B-\operatorname{div}W=L\phi(K-\operatorname{div} Z)\)。用固定度量 g 的协变导数，直接分部给 \(2\Re\langle Sw,Tw\rangle\) 如下三部分。

* 梯度二次项为
\[
 2\tau\int\left\{
 (B-\operatorname{div}W)G(dw,d\bar w)
 +2\Re (G^{ij}\partial_j w\,\nabla_i W^l\,\partial_l\bar w)
 -(\nabla_W G)(dw,d\bar w)\right\}.
\]
其中 \(\nabla_i W^l=L^2\phi\,\partial_i\psi\, Z^l+L\phi\,\nabla_iZ^l\)，首项给非负平方。其余可能的负项至多为常数乘 \(\tau L\phi |dw|^2\)。先选 K 充分大得正下界 \(c_1\tau\int L\phi |dw|^2\)。
* 混合项为 \(2\tau\Re\int G(dw,dB)\bar w\)，吸收半个上述正项后只损失 \(C_L\tau\|w\|^2\)。
* 势项为
\[
 2\tau\int\left\{\tau^2\big(W Q-(B-\operatorname{div}W)Q\big)
    +(B-\operatorname{div}W)V_k-W V_k\right\}|w|^2 .
\]
其中 \(W Q\) 表示方向导数。第一括号系数
\[
 W Q-(B-\operatorname{div}W)Q
  =2L^4\phi^3 q^2+L^3\phi^3
               \{Z q-(K-\operatorname{div} Z)q\}
\]
在 L 足够大时有统一严格正下界。最后两项为 \(o_L(k^2)\)，对任意固定 c 由大 k 吸收。

故 \(\|(S+T)w\|^2\) 控制 \(\tau\|dw\|^2+\tau^3\|w\|^2\)。已减去的零阶项范数 \(O_L(\tau)\|w\|\) 也可吸收，得到 (9)。整个推导仅用 G 一阶导数，不对 \(\operatorname{div} W\) 再求导。

记 \(\|\cdot\|_{-1}\) 为 \(\|\cdot\|_1\) 的对偶范数。对在 \(V_1\) 为零的 \(f\in H^1\) 有
\[
                     \|f\|_1\le C\sqrt k\|P_\tau f\|_{-1}.          \tag{10}
\]
置 \(A_*=-\operatorname{div}(Gd)+k^2\)，取 \(v=A_*^{-1}P_\tau f\)，则 \(\|v\|_1\le C\|P_\tau f\|_{-1}\)。又
\(P_\tau(f-v)=(A_*-P_\tau)v\) 只含至多一阶导数，二范数至多 \(C k\|v\|_1\)，故 \(f-v\in H^2\) 由 Lipschitz 系数椭圆正则性（或局部差商）。取光滑截断在 \(V_0\) 附近为零、在 \(V_1\) 外为一。对截断后的 \(f-v\) 用 (9)，交换子支在 \(f=0\) 处，只作用于 v，代价 \(O(\|v\|_1)\)。再加回截断的 v 即得 (10)。

## 四　回代并消去高模

给在 \(V_1\) 上为零的 \(w=f\chi+z\in E\)，记 \(R_*=\|\mathfrak p_\tau(w,\cdot)\|_{E^*}\)。由高模强制性、(8)、(10) 及低低误差依次有
\[
 \begin{split}
 \|z\|_E&\le C(R_*+\alpha_k\|f\|_1),\\
 \|f\|_1&\le C\sqrt k\big(R_*+
          (k^{-1}+b_k^2)\|f\|_1+\alpha_k\|z\|_E\big).
 \end{split}
\]
\(\sqrt k(k^{-1}+\alpha_k^2)=o(1)\) 因而得到
\[
                      \|w\|_E\le C\sqrt k\,R_* .                    \tag{11}
\]
这解释了为什么允许短区间的端迹误差为 \(\sqrt\epsilon\) 和参考图斜率仅 \(o(k^{-1/4})\)。它们都经历两次低高交换。

取实截断 \(\zeta=0\) 于 \(V_1\)，在 \(V'\) 外为一。用 \(w=e^{\tau\phi}\zeta u\)。由 (4) 减去以 \(\zeta e^{\tau\phi}v\) 为测试函数的原等式，余项全支在 \(d\zeta\) 所在的帽内。第二节的型估计及 (3) 后的局部能量给
\[
 R_*\le C k e^{-\gamma k+\tau\max\phi},\qquad
 \|w\|_E\ge c_2 k e^{\tau\min\phi}
\]
后式由帽外几乎全部二范数及 s 上 Poincaré 得。取固定 c 还使 \(c(\max\phi-\min\phi)<\gamma/2\)，与 (11) 矛盾。于是 (1)–(2) 下的统一排除成立。

## 五　常厚层及停止线

对固定光滑壁向任一侧平移常厚 \(\delta\)，存在 \(\delta_0,\eta'>0\) 使 \(0<\delta<\delta_0,\ 0<k\delta\le\pi+\eta'\) 的所有实验均排除。确实靠近 \(\pi\) 时取 \(h=k\delta/\pi,\ a=0\) 或 \(-\delta\)，\(\epsilon>0\) 任意小；取小 \(\delta_0\) 确保这段 k 大。低于 \(\pi\) 一固定量时，法向 Poincaré 和 \(J=1+O(\delta)\) 给 \(k^2\delta^2\ge(1-O(\delta))\pi^2\)，矛盾。与 1094 相比，近临界情形允许任何外部双法线弦和俘获。

(3) 来自带辐射的真外问题；只给夹层两行本征函数，未必有这样的指数小帽。高频若宽到首法向模保有固定比例的切向频率，则 \(V_k\) 未必可由任意小 c 的 Carleman 主项吸收。若夹层某些地方缺失或截断，也不能补出整柱低模。当前证明尚未覆盖这些 N 和一般 X。
