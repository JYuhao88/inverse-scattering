# 第 1414 轮　任意细密褶皱下的远轴辅助代价

[非圆路及平面判别](cross-1414.md) · [环核](audit-meridian-1068.md) · [真实压力](jet-1413.md)

本稿把同轮非圆路第六节的图导数上界全部去掉。代价下界改按物理子午夹层的场范数，外迹误差改按一致范数。精确同测时没有外迹误差。

## 一　命题

在 \(X=(x,y)=(\rho-R,y)\) 平面固定两个有界光滑开盘状域 \(I_*\Subset O_*\)，令 \(0\in I_*\)。取 \(k=1\)，指定方向为 y 轴正向。假设没有一份非零 \(c_+e^{iy}+c_-e^{-iy}\) 在平面这两件上有相同远场。

对平面域 D 写 \(D^{-\epsilon}=\{X\in D:\operatorname{dist}(X,D^c)>\epsilon\}\)，\(D^{+\epsilon}=\{X:\operatorname{dist}(X,D)<\epsilon\}\)。存在 \(\epsilon,c,C>0,\ R_0<\infty\)，对每对光滑开盘状域 \(I\Subset O\)，只要求
\[
    I_*^{-\epsilon}\subset I\subset I_*^{+\epsilon},
       \qquad O_*^{-\epsilon}\subset O\subset O_*^{+\epsilon},       \tag{1}
\]
旋转为轴距 \(R\ge R_0\) 的两个实心环，便有以下估计。取任意球面有限复测度 \(\delta_d+\mu,\ \mu(\{d\})=0,\ d=e_y\)，记 \(m=\|\mu\|_{\rm TV}\)。真实内件总场的轴平均为 U，写
\[
     v=\sqrt{1+x/R}\,U,\qquad A=O\setminus\bar I,\qquad
     W_p=\|v\|_{L^2(A,dx\,dy)},\qquad E_\infty=\|v\|_{C(\partial O)} .
\]
则
\[
                   m-1+C\sqrt R\,E_\infty\ \ge\ c\sqrt R\,W_p .   \tag{2}
\]
没有周长、曲率、图导数、凸性或夹层本征重数的预算。原子在平均后保留，整入射不为零，故由唯一延拓与辐射条件 \(W_p>0\)。外迹精确为零时必有 \(m>1\)。特别地这在 (1) 完整排除指定纯束同测。

若只准固定北紧斜带 \(J\Subset(0,1)\) 内的辅助测度，令
\[
       \mathcal K=\{(0,1)\}\cup\{(\pm\sqrt{1-t^2},t):t\in J\}.
\]
再假设支于 \(\mathcal K\) 且正极原子为一的任何有限测度平面入射均不能使极限对同测，则在 \(\epsilon\to0,\ R\to\infty\) 的完整同测列上有 \(m/\sqrt R\to\infty\)。

## 二　不读真实皱壁法导的室内恒等式

令 g 为轴平均整入射，仍满足[非圆稿式 (8)](cross-1414.md)。令 \(X\) 在中心的固定小闭盘内，设
\[
 k_R(X,Y)=\sqrt{(R+x)(R+x')}\int_0^{2\pi}
       \Phi_3((R+x,0,y),((R+x')\cos\varphi,(R+x')\sin\varphi,y'))\,d\varphi,
 \qquad Y=(x',y').
\]
\(\Phi_3\) 为三维出射基本解。此半密度核在远离对角的固定紧集含任意固定阶两槽导数趋于平面出射基本解 \(\Phi_2\)，见 [1068 第五节](audit-meridian-1068.md)。在 Y 槽离对角处满足
\[
       (\Delta_Y+b_R(Y))k_R=0,\qquad b_R(Y)=1+\frac1{4(R+x')^2}.
\]
\(v\) 在 A 内也解此方程。取一个固定光滑截断 \(\chi\)，在 \(\partial I_*\) 附近为一，支于更宽的内壁领圈且不碰中心盘和 \(\partial O_*\)。充分小的 (1) 使 \(\chi\) 在整张 \(\partial I\) 附近为一，在 \(\partial O\) 附近为零。于是
\[
 \begin{split}
      \sqrt{1+x/R}\,g(X)
       &=\int_{\partial I} k_R(X,Y)\,\partial_{n_I}v(Y)\,ds_Y\\
       &=\int_A v(Y)
        \left(2\nabla\chi(Y)\cdot\nabla_Y k_R(X,Y)
                      +(\Delta\chi)(Y) k_R(X,Y)\right)\,dY .       \tag{3}
 \end{split}
\]
首式是内盘中的入射单层表示，半密度由 \(\partial_{n_I}U=(1+x'/R)^{-1/2}\partial_{n_I}v\) 给出。次式对 \(v,\chi k_R\) 用 Green 公式，因夹层内端外法向为 \(-n_I\)，符号为正。测试核的有效支持在远离两壁的固定紧集内。故 \(|g(0)|\le C_*W_p\)，\(m-1\ge-C_*W_p\)。各阶 X 导数同样有界。若 \(v/W_p\) 在室外补零后强 \(L^2\) 收敛，(3) 可直接逐阶传到极限。

## 三　体积紧性与排除

取 \(R_i\to\infty,\ \epsilon_i\to0,\ E_{\infty,i}/W_{p,i}\to0\)。将 v 除以 \(W_p\) 后记为 V。以两壁上的 V 为 Dirichlet 数据求 A 内调和提升 h，最大值原理给 \(\|h\|_\infty=o(1)\)。\(z=V-h\) 属于 \(H^1_0(A)\)，
\[
         \int_A|\nabla z|^2=\Re\int_A b_R V\bar z\le C .
\]
把 z 向两侧补零即在固定大盘的 \(H^1_0\) 有界。可取子列弱 \(H^1\) 且强 \(L^2\) 收敛，V 的零延拓亦有同一强 \(L^2\) 极限 \(V_*\)，范数一。由 (1) 极限支在 \(\overline A_*\)，\(A_*=O_*\setminus\overline I_*\) 光滑，故限制在 \(H^1_0(A_*)\)。每个夹层内部紧集最终属于 A，所以极限在室内解平面 Helmholtz 方程，是光滑 Dirichlet 室模。每个真实 h 的导数可以很大，本论证未使用统一迹提升常数。

假设 (2) 的统一常数不存在，取 \(\epsilon=1/i,\ R\ge i,\ c=1/i,\ C=i\) 的失败列。由 (3) 得 \(E_\infty/W_p\to0\) 且
\[
             0\le\frac{m-1+|g(0)|}{\sqrt R W_p}
                             \le\frac1i+\frac{C_*}{\sqrt R}\to0 .
\]
由[非圆稿式 (8)](cross-1414.md) 全部含 x 导数的中心读数除以 \(W_p\) 后趋零。(3) 传到极限，再反用一次平面 Green 公式，有
\[
   \frac{g(X)}{W_p}\longrightarrow
        \int_{\partial I_*}\Phi_2(X,Y)\partial_{n_{I_*}}V_*(Y)\,ds_Y
\]
在中心盘含任意固定阶导数成立。故极限单层在整个内盘为 \(c_+e^{iy}+c_-e^{-iy}\)。若恒零，单层内外均零，跳跃给 \(V_*\) 在内壁两迹零，违反范数一。否则将该两波组合延成平面整入射并减去同一出射单层，内壁外侧的 Cauchy 数据与 \(V_*\) 完全相同。于是总场在夹层为 \(V_*\)，外壁零，违反平面假设。证得 (2)。

对所述固定北斜带，若 \(m/\sqrt R\) 有界，Bessel 两支展开给 g 的平面极限，其谱支于 \(\mathcal K\) 且正极原子一。按 (3)，\(W_p\) 不可能趋零，也不可能发散，否则分别得到平面入射为零，或单位室模的单层内场为零。取 \(W_p\) 的正有限极限，以上跳跃论证给该平面入射的双壁根，亦矛盾。

## 四　与原夹层标度和非圆路的关系

精确外迹为零时，对任一共形圆环坐标 \(w=e^{u+i\theta}\) 有
\[
   \int_{[0,\ell]\times S^1}|\nabla_{u,\theta} V|^2\,du\,d\theta
       =\int_A|\nabla v|^2=\int_A b_R|v|^2\le 2W_p^2,\qquad V=v\circ F .
\]
此处 V 恢复未归一值。由一维 Poincaré 得 [1413 延续稿](continuation-1413.md) 的 \(W\le\sqrt2\,\ell W_p/\pi\)。模数有统一上界，因为环的 Dirichlet 容量为 \(2\pi/\ell\)，把内端值一、外端值零的竞争函数向内延一、向外延零，给固定内核到固定外包盘的竞争函数，后者容量严格正。因此 (2) 对精确根也给 \(m-1\ge c'\sqrt R\,W\)。

取 \(I_*,O_*\) 为第一对一阶 Bessel 零点圆盘，极限总场只能含角阶 \(\pm1\)，故任一同测入射的圆谱应绝对连续且仅有这两个角阶。两份排除假设都成立。对[非圆稿](cross-1414.md)无论 M 多大，先定 \(r_0\) 再令 N 足够大，可使整路落入这里同一个 (1) 邻域，真根路亦可如此。因而即使子午周长、等周商趋无穷且图导数失去上界，仍有相同的 \(c',R_0\) 排除小辅助谱。这个结论只依赖位置包夹，不能推广到已经失去内核或夹层极限退化的图列，也未处理失去旋转对称的障碍。
