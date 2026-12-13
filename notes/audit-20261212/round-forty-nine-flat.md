# 第四十九轮　光滑凸参考体的高频排除，无正曲率下界

[总报告](round-forty-nine.md) · [任意迎波面恢复](round-forty-nine-front.md) · [正曲率预备稿和短程试探构造](round-forty-nine-rigidity.md) · [传播法则及参考场构造](round-eleven-reach.md)

## 1　精确结论和外部输入

固定任意一个非空有界 \(C^\infty\) 凸域 \(D\subset\mathbb R^3\)。在下述固定壁传播法则下，存在 \(k_0(D)\)，对每个 \(k\ge k_0(D)\)、每个实单位向量 \(d\)，若另一非空有界 \(C^\infty\) 凸域 \(O\) 在同一 \(p=e^{ikd\cdot X}\) 下与 \(D\) 有相同的全方向复散射远场，且两者总场 Dirichlet 迹为零、散射修正满足 Sommerfeld 条件，则 \(O=D\)。

**参考体必须固定。** 比较体只需逐个有界，允许依赖 \(k,d\)。两体均不要求严格正曲率。无统一内球、统一导数、嵌套、非共振或谱重数条件。不能通过把一对未知障碍物同时缩放到高频来消去 \(k_0(D)\)。

传播输入采用[第 11 轮第 4 节](round-eleven-reach.md)的精确版本。对固定光滑壁上局部 \(H^1\) 零迹波动解，若波动算子右端光滑达壁，能量 \(b\) 波前包含于压缩特征集并沿极大广义折射线双向传播。内部自由，横截镜面反射保留时频和切动量，严格绕射处沿自由线，贴壁区间服从壁面测地流。无此波前时，任意时间和切向导数局部在 \(H^1\) 中。使用 [Vasy 定理 8.1](https://virtualmath1.stanford.edu/~andras/psmcrrb.pdf#page=49) 和[光滑边界广义射线定义](https://msp.org/apde/2017/10-4/apde-v10-n4-p07-s.pdf#page=9)。只对固定参考壁调用，审稿把它明确列为外部输入。没有在这里重证波前传播，也未把任意法向导数控制当作该定理的直接结论。

反设有不同同测序列，\(k\to\infty\)，取子列 \(d\to d_0\)。根据[迎波面定理](../../experiments/danus/signed-runs/round49-rigid-flatfront/dff6ffe589d82940.md)，在以 \(-d=e_z\) 为竖直方向、\(D\) 的相应支撑点为原点的收敛标架上，\(D,O\) 的顶图 \(z=g(u),h(u)\) 在固定小斜率盘上满足
\[
 H=g-h\ge(\log k/k)^{2/3},\qquad H\to0\quad\text{于 }C^1.
\]
这里和下文均保留绝对相位。中心支撑点的唯一性是反设序列与参考壁迎波面解析性的推论。单靠凸性不能断言支撑点唯一。令
\[
 G=-g,\quad c=(1+|\nabla g|^2)^{-1/2},\quad m=c(-\nabla g,1),
 \quad Q=q_O/(-2ik),\quad q_E=\partial_{\nu_E}U_E.
\]
此处 \(G\) 只表示高度损失。所有法向从实体指向流体。已有估计在缓冲盘上给出
\[
 q_D/(-2ik)=c p+O(k^{-1}),\quad
 \|Q\|_2\le C,\quad
 \int_{O_{\rm top}} b Q\bar p\,dS=\int b\,du+O(k^{-1})
\]
对有界光滑水平测试函数 \(b\) 成立。\(U_O,\nabla U_O/k\) 在固定有界外侧区域的 \(L^2\) 范数一致有界。以上对 \(O\) 的估计只用实际同测和凸性，比较体可逃往无穷。

## 2　曲率退化时如何控制间隙

取固定小 \(a_1>0\)，使 \(\{G\le4a_1\}\) 留在盘内。令 \(\phi=\chi(G)\)，其中 \(\chi\) 非增，在 \(a_1\) 以内为一、从 \(2a_1\) 起为零，各正幂均光滑。置
\[
 \zeta=k^{-1/2},\qquad W=\frac{|\nabla G|^2}{\sqrt{G+\zeta}},\qquad
 A=\int W\phi^{1.01}H\,du .
\]
由支撑切面与非负光滑函数的二次上界，
\(G/C\le|\nabla G|\le C\sqrt G\)。存在一块固定小盘，其极限高度严格在 \(0,a_1\) 之间。因此
\[
 c_1(\log k/k)^{2/3}\le A=o(1).
\]
所需的定量界为
\[
 \sup\phi^{.42}H\le C A^{.36},\qquad
 \sup\phi^{.23}|\nabla H|\le C A^{.18}. \tag{1}
\]

固定 \(b=H(u)>0,\phi(u)>0\)。由 \(h\) 凹得 \(\nabla^2 H\ge-CI\)。以 \(u\) 为中心，半径 \(\delta\sqrt b\,\phi(u)^{.01}\) 的顺梯度半盘上有 \(H\ge b/2\)，且 \(\phi\ge c_2\phi(u)\)，后者用 \(\phi^{.01}\) 的 Lipschitz 界。当 \(G(u)\ge a_1/2\)，半盘上 \(W\) 有正下界，故 \(A\ge c_2\phi(u)^{1.03}b^2\)。

当 \(G(u)<a_1/2\) 可设 \(b\ge\zeta\)，否则已满足第一界。若 \(G(u)\ge\sqrt b\)，取小的固定 \(\delta\)，半盘上 \(G\ge G(u)/2\)，故 \(W\ge c_2 G(u)^{3/2}\)，得 \(A\ge c_2 b^{11/4}\)。若 \(G(u)<\sqrt b\)，取所有使 \(h\) 的方向导数非正的水平射线，至少一整个半圆。沿每条射线 \(h\) 不增。到 \(G\) 首次达到 \(G(u)+b/2\) 时停下，此前 \(H\ge b/2,\phi=1\)。停时有统一上界。在距离 \(\delta_1 b\) 之后的部分，沿线 \(|\partial_r G|\) 积分至少 \(b/4\)。以面积权 \(r\,dr\) 作 Cauchy 不等式，得到
\[
 \int|\nabla G|^2 r\,dr\ge \frac{c_2 b^2}{\log(C/b)} .
\]
到停时为止 \(\sqrt{G+\zeta}\le C b^{1/4}\)，再积分方向给出 \(A\ge c_2 b^{11/4}/\log(C/b)\)。因 \(.36<4/11\)，三种情形均得第一界。顺 \(\nabla H\) 走 \(\delta\phi^{.01}|\nabla H|\)，半凸性给出终点 \(H\ge c_2\phi^{.01}|\nabla H|^2\)，代回第一界即得第二界。

## 3　用竖直乘子代替正曲率

在真间隙 \(h<z<g\) 内取 \(U=U_O\)。上壁由 Rellich 和延拓得到 \(U=0\) 且法导为 \(q_D\)，下壁有物理零迹。取散度为零的应力
\(S_{ij}=2\operatorname{Re}(\partial_i U\overline{\partial_j U})-\delta_{ij}(|\nabla U|^2-k^2|U|^2)\)。
对水平紧支、二阶导数以内一致有界的光滑向量场 \(V\)，有
\[
 \int_D V\cdot m\,|q_D/k|^2\,dS-\int_O V\cdot\nu_O\,|q_O/k|^2\,dS
 =2\operatorname{Re}\int_{\rm gap}\sum_{ij}
 \frac{\partial_i U}{k}\frac{\overline{\partial_j U}}k\,\partial_i V_j+O(k^{-1}).
\]
左边只在两片顶图积分。应力标量项用零迹与 Helmholtz 分部，得到所写误差。

先用 \(V=\phi^{.7}(z-g)m\)。主项为 \(2\int\phi^{.7}|m\cdot\nabla U/k|^2/c\)，其余系数至多 \(CH\phi^{.6}=O(A^{.36})\)。下壁通量用前驱的无权压力上界，上壁通量为零，故主项 \(O(A^{.36})\)。

再用 \(V=\phi^{.8}e_z\)。体积分的被积函数为
\[
 -2(\chi^{.8})'(G)\operatorname{Re}
 \left(\frac{\nabla g\cdot\nabla_u U}{k}\frac{\overline{U_z}}k\right).
\]
系数在 \(0\) 与 \(C\phi^{.7}\) 之间，用 \(U_z=\nabla g\cdot\nabla_u U+(m\cdot\nabla U)/c\) 配方即得下界 \(-C A^{.36}\)。竖直通量恰用水平面积，因此
\[
 \int\phi^{.8}|Q|^2du\le\int\phi^{.8} c^2du+O(A^{.36}).
\]
以 \(b=\phi^{.8}c^2\) 使用第一节的混合积分。将左边的 \(c^2dS\) 换成 \(c\,du\)，密度差的线性部分为光滑系数乘 \(\nabla H\)，余项 \(O(|\nabla H|^2)\)。对 \(Q=cp+(Q-cp)\) 的第一项分部，第二项用任意小系数的 Young 不等式与 (1)。展开平方并吸收小项，得到
\[
 \int_{O_{\rm top}}\phi^{.8}|Q-cp|^2\,dS\le C A^{.36}.\tag{2}
\]
这一估计没有对快速变化的比较壁法向求导。

## 4　短程误差小于加权厚度

在 \(D\) 上用水平标记 \(y\)，令 \(Y=(y,g(y)),\ v=d+2cm\)。反射坐标、相位和输运振幅为
\[
 X=Y+t v,\quad\psi=d\cdot Y+t,\quad
 A_0=\det(I+tL_y)^{-1/2},\qquad L_y(P_v l)=D_l v
\]
其中 \(l\) 为表面切向，\(P_v\) 为投到 \(v^\perp\) 的正交投影。横截性给出统一短的双侧管，\(\nabla\psi=v\)，\(2v\cdot\nabla A_0+A_0\operatorname{div}v=0\)。取足够大的固定 \(C_0\)，定义
\[
 a=A_0\phi(y)\big(C_0-\sqrt{G(y)+\zeta}\big),\qquad F=a(v-d).
\]
对 \(j\ge1\) 有 \(|D^ja|\le C_j k^{(j-1)/4}\)，链式法则中每个一阶的 \(\nabla G\) 可用 \(C\sqrt G\) 控制。间隙内有
\[
 t\le0,\quad |t|\le C(g(u)-z),\qquad
 u=y+tv_{\rm hor}(y),\quad v_{\rm hor}=2c^2\nabla G.
\]
泰勒公式给 \(G(u)\le G(y)\)，因为线性增量为 \(2tc^2|\nabla G|^2\)，余项至多 \(Ct^2|\nabla G|^2\)。梯度长度和 \(G+\zeta\) 在两点各自可比，故 \(W\) 也可比，且 \(\phi(y)\le\phi(u)\)。

在任一真壁 \(E=D,O\) 上需要
\[
 \int_E q_E a e^{-ik\psi}\,dS
 =ik\int_E a(d-v)\cdot\nu_E\, e^{ik(d\cdot X-\psi)}\,dS+o(k A).\tag{3}
\]
参考壁直接使用第一节的法导展开。对 \(O\) 用[短程试探](../../experiments/danus/signed-runs/round49-rigid-top/ff5c9ba09ff917ae.md)的标量构造，改取 \(s=k^{-.999},\ L=ks=k^{.001}\)。这里不能原样套用该命题的固定尺度。核对改动如下。

* 用偶核在尺度 \(s\) 平滑顶图为 \(h_s\)。在固定缓冲盘上置
\[
 B=s+|h_s-h|/s+|\nabla h_s-\nabla h|
        +s\fint_{|u'-u|\le Cs}|\nabla^2h(u')|\,du'.
\]
凹性给 \(\int B\le Cs\)，逐点上界为 \(C(s+\operatorname{osc}_{Cs}\nabla h)\)。在 \(s\) 单位下，平滑顶图与切平面在各固定阶的差均为 \(O_j(B)\)，缩放相位减线性部分为 \(O_j(s)\)。小斜率保证出射短管一致可逆，正端截断在实际支撑面之上至少 \(c_3s\)。振幅满足物理导数界 \(C_js^{1-j}\)。
* 任意固定阶 \(J\) 输运后的内残差为 \(O_J(s^{-2}L^{-J})\)。正端与出射势配对时，支撑分离保证相位梯度有统一下界，缩放距离正阶导数有界，每次分部赚取 \(L^{-1}\)。距离截断源质量仅多项式增长，因 \(O\) 在半径 \(Ck\) 内、固定球外比较场等于参考场，且固定有界区域有能量界。增大固定阶数仍可使两项达 \(O(k^{-4})\)。
* 由 (1) 与 \(\phi^{.23}\) 的 Lipschitz 界，\(\sup\phi^{.23}B\le C(A^{.18}+s)\)。真壁附近 \(Cs\) 内标记移动 \(O(s)\)，每个固定阶的 \(\phi\) 导数为 \(O_j(\phi^{.99})\)，这是把 \(\phi\) 分成足够多的光滑小次幂再用乘法法则的结果。由 \(\phi^{.99/4}\) 的 Lipschitz 界，邻域权可用 \(C(\phi(u)^{.99}+s^4)\) 控制。真壁缩放相位误差 \(O(B)\)，指数差至多 \(CLB\)，无需处处趋零。

所以 (3) 的误差除以 \(k\) 后至多
\[
 \begin{aligned}
 &O(k^{-5})+C\int(1+|Q|)LB(\phi^{.99}+s^4)\,du\\
 &\le O(k^{-5})+C\big(Ls+Ls^4+L A^{.18}(\int\phi^{1.18}B^2du)^{1/2}\big)\\
 &\le O(k^{-5})+C\big(Ls+Ls^4+L\sqrt{s}A^{.27}\big)=o(A).
 \end{aligned}
\]
第二行用了 (2)，最后一项除以 \(A\) 至多 \(C k^{-.4985} A^{-.73}=o(1)\)。这正是调整短程尺度的理由。

## 5　通量矛盾

对两边的总场都在顶图上方用 \(ae^{-ik\psi}\) 测试，于固定小正 \(t\) 带截断。两图 \(C^1\) 接近，横截反射线离开后由凸性直达无穷，故截断带在公共无界外域，两边带内贡献相同。余残差为 \(e^{-ik\psi}\Delta a\)，局部体积 \(L^2\) 界给壁配对差 \(O(k^{1/4})=o(k A)\)。在 \(D\) 上相差为零，在 \(O\) 上 \(F\cdot\nu_O\ge0\)。由 (3) 与三角不等式，
\[
 \int_D F\cdot\nu_D\,dS-\int_O F\cdot\nu_O\,dS\le o(A).\tag{4}
\]

另一方面，\(\operatorname{div}(A_0(v-d))=-(v+d)\cdot\nabla A_0\)。\(v+d\) 在起点切向，沿线恒定，大小至多 \(C|\nabla G(y)|\)，且起点 \(A_0=1\)，故该散度为 \(O(|t||\nabla G(y)|)\)。还可直接解反射坐标的微分得到
\[
 D_Xy[d]=2c^2\nabla G(y)+O(|t||\nabla G(y)|).
\]
在起点，水平式为 \(0=dy+v_{\rm hor}dt\)，竖直式为 \(-1=\nabla g\cdot dy+v_zdt\)，且 \(v_z-\nabla g\cdot v_{\rm hor}=1\)。离开起点后只多 \(t Dv\,dy\)，由一致可逆性得所写误差。沿 \(v\) 微分标记为零，\(\chi\) 非增，于是
\[
 \operatorname{div}F\ge\phi(y)\big(c_4 W(y)-C|t||\nabla G(y)|\big).
\]
在 \(G(u)\ge a_1/2\) 区，负项逐点被正项的一半吸收。其余处 \(\phi(u)=1\)，负项总量至多
\[
 C\int_{G(u)<a_1/2}|\nabla G(u)|H(u)^2du
 \le C\sqrt A\,(\sup_{G<a_1/2}H)^{3/2}
 \le C A^{1.04}=o(A).
\]
在每列上部 \(0\le g(u)-z\le\delta\phi(u)^{.01}H(u)\)，\(\phi^{.01}\) 的 Lipschitz 界给出 \(\phi(y)\ge c_5\phi(u)\)。仅在这些部分积分正项就得到 \(c_6 A\)。横向边缘由 \(\phi(y)\le\phi(u)\) 无贡献。用散度定理得到 (4) 左端至少 \(c_6 A-o(A)\)，矛盾。

## 6　验证范围

[压力比较](../../experiments/danus/signed-runs/round49-pressure/5b6309196dc8491c.md)在[首次网关错误](../../experiments/danus/signed-runs/round49-flatgap/receipt.json)后原稿重审入图。独立反驳代理对上下壁符号、平坦点、权重指数、试探尺度及最后收支逐项复算。[最终高频定理](../../experiments/danus/signed-runs/round49-flat/94dead0ca7b2da16.md)通过[独立 Danus 文字审稿](../../experiments/danus/signed-runs/round49-flat/verification.json)，保留固定参考壁上的外部传播输入。
