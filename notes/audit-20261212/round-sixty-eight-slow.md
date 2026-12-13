# 第六十八轮　缓变屏蔽密度与任意比较体的单束唯一性

[同轮静态积分判据](round-sixty-eight-positive.md) · [第 67 轮分散小簇](round-sixty-seven-positive.md)

## 1　适用范围和新增的严格类

先把空间坐标乘以物理波数 \(k>0\)，使下文波数为一。参考体 \(I\) 为三维非空有界连通光滑实体，外域连通，\(\bar I\subset B_L\)。比较体只要求非空、有界、连通、光滑且外域连通，不要求在 \(B_L\) 内。入射为一束实单位方向的 \(p_d(x)=e^{id\cdot x}\)。总场零 Dirichlet 迹，散射修正满足 Sommerfeld 出射条件，测量全方向复远场。

静态势 \(V_I\) 在实体闭包上为一，在外域满足 \((-\Delta+1)V_I=0\)，远处衰减。相应正测度为 \(\mu_I=(-\Delta+1)V_I/(4\pi)\)。下述弱邻域总是在支撑于 \(\overline{B_L}\) 的有限正测度空间中取。

* **第一版。** 任取非零非负 \(f\in C_c^\infty(B_{3/4})\)，振幅和导数均不限制。对每个充分大的 \(L\)（可依赖 \(f\)），存在 \(L^{-1}f(x/L)\,dx\) 的弱邻域，其中每个真实参考体都由任一束平面波唯一确定。若 \(f=A\gamma\)，可以先给任意大而固定的 \(A\)，再取 \(L\)。
* **加强版。** 取一族非零非负 \(f_L\in C_c^\infty(B_{3/4})\)，各固定阶导数均一致有界，且 \(\|f_L\|_{C^2}\) 小于充分小的绝对常数。令
  \[
                   \rho(x)=f_L(x/L).
  \]
  对每个充分大的 \(L\)，存在 \(\rho(x)\,dx\) 的弱邻域，使所有 \(\mu_I\) 落在其中的参考体都满足 \(\lambda_1^D(I)>1\)，且上述单束唯一性对每个实入射方向都成立。邻域可依赖 \(L\)，不依赖方向。取 \(f_L=f/L\) 包含第一版。固定 \(f_L=f\) 时不再需要除以长度。

两版均有整壁实解析、材料体积任意小的真实连通例。固定非零 \(f_L=f\) 可使屏蔽测度总量达到 \(\Theta_f(L^3)\)，且
\[
 L\int_{B_6}\min\bigl\{|\widehat\mu_I|,|\widehat\mu_I|^2\bigr\}\,d\xi
                \ \ge\ c_f L .
\]
因此[单积分判据](../../experiments/danus/signed-runs/round68-positive-single/ab63ae20e9b1a35c.md)的左端可以无界。这里去掉的是总传播量的小性，固定密度版仍有宏观轮廓的 \(C^2\) 小性条件。本文不声称在所有远区位置排除了有界非零分支。

## 2　有效方程和出射逆估计

取 \(Y(x)=e^{-|x|}/|x|,\ G(x)=e^{i|x|}/|x|\)，令 \(V=Y*\rho\)。\(Y\) 的积分为 \(4\pi\)，故 \(V<1/2\)。先对任一形如入射加出射修正的全空间解
\[
      (\Delta+1)u=4\pi\frac{\rho}{1-V}u                                    \tag{1}
\]
作估计，第 4 节从真实体的极限推出这条方程。令 \(y=x/L,\ h=1/L\)，在缩放坐标中记
\[
 P=h^2\Delta_y+n(y),\qquad n=1-\frac{4\pi f_L(y)}{1-V(Ly)},\qquad
 V(Ly)=\int Y(z)f_L(y-hz)\,dz.
\]
于是 \(n-1\) 支撑在 \(B_{3/4}\)，各固定阶导数一致有界，\(\epsilon=\|n-1\|_{C^2}\) 可取绝对小。

若 \(Pw=g\)，右端支撑在 \(B_6\)，\(w\) 以波数 \(1/h\) 出射，则
\[
               \|w\|_{L^2(B_7)}\le C h^{-1}\|g\|_2 .                         \tag{2}
\]
具体令 \(r=|y|,\ \psi=\max(7,r)\)，在 \(B_R\) 上取 \(g\) 与
\(y\cdot\nabla\bar w+\bar w+i\psi\bar w/h\) 乘积积分的两倍实部。分部后等于
\[
\begin{aligned}
 &\int_{\partial B_R}
  \bigl(R|h\partial_r w-iw|^2-Rh^2|\nabla_{\rm tan}w|^2
                 +2h^2\Re(\partial_rw\,\bar w)\bigr)\\
 &-\int_{B_7}\left(h^2|\nabla w|^2+(n+y\cdot\nabla n)|w|^2\right)
 -\int_{7<r<R}|h\nabla w-i(y/r)w|^2 .
\end{aligned}
\]
只需对连续的 \(\psi\) 求一次弱导数，\(r=7\) 上没有新增跳跃项。固定 \(h\) 后令 \(R\to\infty\)，由自由出射展开第一行趋零。\(n+y\cdot\nabla n\ge1/2\)，Cauchy–Schwarz 给出 (2) 及出射齐次解的唯一性。令 \(R_h\) 为核
\(-e^{i|y|/h}/(4\pi h^2 |y|)\) 的自由卷积。再用
\[
 w=R_h(g+(1-n)w),\qquad
 \|R_h\|_{L^2(B_7)\to L^\infty(\mathbb R^3)}\le C h^{-2}.                 \tag{3}
\]
后式只用三维逆距离的局部平方可积。

## 3　无焦散区域和下游截断

只在有限传播长度构造相位。令 \(t=d\cdot y\)，\(z\in\mathbb R^2\) 为横向坐标。在 \(t\le6\) 解 \(|\nabla S|^2=n\)，取 \(\partial_t S>0\) 且 \(t\le-1\) 时 \(S=t\)。设
\[
 H(t,z,b)=-\sqrt{n(t,z)-|b|^2},\quad Z'=H_b,\quad b'=-H_z,\quad
 Z(-1)=a,\quad b(-1)=0 .
\]
在 \([-1,6]\) 上先限制到 \(|b|\le1/4\)，则 \(b'=O(\epsilon)\)，因而不能到达该阈值，且 \(|Z-a|+|b|\le C\epsilon\)。对初值 \(a\) 求导，\(b'\) 的两项变分系数都是 \(O(\epsilon)\)，\(Z'\) 对 \(b\) 的系数有界，对 \(Z\) 的系数是 \(O(\epsilon)\)。有限时间 Gronwall 给出
\[
             |D_a b|+|D_a Z-I|\le C\epsilon .
\]
故 \(a\mapsto Z(t,a)\) 是全局微分同胚，逆映射可由压缩映射求出。再求导给各固定阶的一致控制。\(|a|\ge3/4\) 的轨道静止。定义
\[
 S(t,Z(t,a))=-1+\int_{-1}^t(b\cdot Z'-H)\,ds .
\]
对 \(a\) 求导并用两条轨道方程分部，得 \(D_a S(t,Z(t,a))=b\cdot D_a Z\)，故 \(\nabla_z S=b\)，\(\partial_t S=-H\ge1/2\)。横向柱外 \(S=t\)，并且 \(\|S-t\|_{C^2}\le C\epsilon\)。

写 \(D_S=2\nabla S\cdot\nabla+\Delta S\)，依次解
\[
 D_S a_0=0,\qquad D_Sa_j=i\Delta a_{j-1}\quad(j=1,2)
\]
并取初值 \((1,0,0)\)。除以 \(2\partial_t S\) 后沿同一轨道用积分因子求解，得 \(a_0\) 实且 \(a_0=1+O(\epsilon)\)，各有限阶导数一致有界。柱外三项保持初值。令
\[
 a=a_0+h a_1+h^2a_2,\quad v=e^{iS/h}a,\quad p_h=e^{it/h}.
\]
直接展开有 \(Pv=h^4e^{iS/h}\Delta a_2\)。只在下游切换，取 \(\chi=1\) 于 \(t\le4\)，\(\chi=0\) 于 \(t\ge5\)。设 \(u_a=p_h+\chi(v-p_h)\)，其中 \(t\ge5\) 后可直接取 \(p_h\)。则
\[
 Pu_a=\chi h^4 e^{iS/h}\Delta a_2+B,\quad
 B=h^2\{\chi''(v-p_h)+2\chi'(\partial_t v-\partial_t p_h)\}.
\]
没有 \((1-\chi)Pp_h\) 项，因为 \(n-1\) 的支撑在上游。将 \(B\) 按两相位拆开时，两项乘**同一个**横向截断，在 \(|z|\le3/4\) 取一，支在 \(|z|<1\)。这不改变差，因为柱外两项逐点相消。截断在分部前作用于已经算出的右端，不会引入额外源。两项都是 \(h\) 乘一致光滑振幅及各自的振荡指数。

若 \(|y|\le3\)，或 \(y=-s d,\ s\ge2\)，则对源变量 \(Y'\) 有
\[
 \partial_{d,Y'}\bigl(|y-Y'|+S(Y')\bigr)
 =\frac{(Y'-y)\cdot d}{|Y'-y|}+\partial_t S(Y')\ge\tfrac12 .
\]
把 \(S(Y')\) 换成 \(d\cdot Y'\) 也成立。距离至少为一，所有正阶相位导数及逆距离核导数一致有界，故任意多次分部得 \(R_h B=O_N(h^N)\)，对整条上游射线一致。这里的估计是绝对误差，不是除以一个可能消失的场值。

由
\[
 P(u_a-R_h B)=\chi h^4 e^{iS/h}\Delta a_2+(1-n)R_hB
\]
可见右端支在 \(B_6\)，\(L^2\) 范数 \(O(h^4)\)。有效场与该近似之差是出射解，由 (2) 在 \(B_7\) 为 \(O(h^3)\) 的 \(L^2\) 误差，由 (3) 为全局 \(O(h)\) 的绝对误差。近似本身在后方远处可能有显著衍射；只在已经控制 \(R_hB\) 的区域使用它。回到原坐标，得
\[
             |u(x)|\ge\tfrac12\quad
   \text{若 } |x|\le3L\ \text{或 } x=-s d,\ s\ge2L.                     \tag{4}
\]

## 4　真实微结构的极限与压力源

下面固定充分大的 \(L\)。若没有所述弱邻域，由固定紧集上正测度弱拓扑的可度量性和方向紧性，可取反例序列 \(\mu_j\rightharpoonup\rho\,dx\)，\(d_j\to d\)。其实体记为 \(I_j\)，静态势为 \(V_j\)。用 \(V_j\) 测试静态方程，
\[
 \|V_j\|_{H^1}^2=4\pi\mu_j(\mathbb R^3).
\]
故 \(V_j\) 沿子列弱 \(H^1\)、局部强 \(L^2\) 收敛到 \(V\)，极限由静态方程唯一确定。\(V_j=1\) 在 \(I_j\) 上而 \(V<1/2\)，故 \(|I_j|\to0\)，由零延拓和 Sobolev 不等式最终 \(\lambda_1^D(I_j)>1\)。

记 \(U_j\) 为向实体内补零的真实总场，\(q_j=\partial_n U_j\,dS/(4\pi)\)，法向从实体指向外域。由[零延拓和模跳量](../../experiments/danus/signed-runs/round68-positive/3f412b973193feef.md)，
\[
 U_j=p_{d_j}-G*q_j,\qquad (\Delta+1)|U_j|\ge4\pi|q_j|.
\]
把 \(M_j=\max(1,\|U_j\|_{L^2(B_{5L})})\)，\(u_j=U_j/M_j\)，\(\nu_j=q_j/M_j\)。对模不等式取在 \(B_L\) 为一、支于 \(B_{5L}\) 的非负测试，给出 \(\nu_j\) 的一致总变差界，其常数可依赖这个固定的 \(L\)。取子列使 \(\nu_j\rightharpoonup\nu\)，\(1/M_j\to\alpha\)。Green 公式和逆距离的局部平方可积给出 \(u_j\) 的局部 \(L^2\) 界。再用平方截断乘 \(\bar u_j\) 测试外域方程，零迹使内壁不产生边界项，得到局部 \(H^1\) 界。抽取子列局部弱 \(H^1\)、强 \(L^2\) 收敛至
\[
                        u_*=\alpha p_d-G*\nu .
\]

**极限闭合的关键。** 令 \(w_j=1-V_j\)，精确分布恒等式为
\[
  \operatorname{div}(w_j\nabla u_j-u_j\nabla w_j)=(2V_j-1)u_j.         \tag{5}
\]
在外域 \(\Delta w_j=-V_j\)、\(\Delta u_j=-u_j\)。两因子在壁上都为零，故通量无面跳量。在实体内部等式两边同为零。强 \(L^2\) 与弱导数配对可通过 (5) 的极限。写 \(w=1-V\)，利用 \(\Delta w=-V+4\pi\rho\)，展开得到
\[
                    (\Delta+1)u_*=\frac{4\pi\rho}{1-V}u_* .
\]
分母来自实体内置零的边界条件。如果 \(\alpha=0\)，则 \(u_*\) 为出射齐次解，由 (2) 为零，违反 \(B_{5L}\) 上归一化范数最终为一与强收敛。故 \(\alpha>0\)。撤去归一化可知 \(U_j\to u=u_*/\alpha\) 局部强 \(L^2\)，极限即 (1) 的光滑解。在 \(\overline B_L\) 外的每个紧集上，Green 核连续，测度弱收敛及一致变差界还给出一致收敛。

## 5　只用核心和一条射线排除任意比较体

由 (4)，充分晚时半径 \(2L\) 的整张球面无零点，沿固定的 \(x=-s d\) 射线在非零集中连至无穷。这里 \(d\) 是所取子列的方向极限。对任意固定有限段可用上节的一致收敛，其后由 \(\sup_j\|q_j\|_{\rm TV}/(s-L)\) 和 \(|p_{d_j}|=1\) 控制。这避免了把 \(d_j\to d\) 误作无穷远相位一致收敛。

若有一列有界非零分支 \(W_j\subset B_{2L}\)，置 \(z_j=1_{W_j}U_j\)。每个 \(j\) 固定后补零的真实场局部 Lipschitz，且在 \(\partial W_j\) 上为零。在内部距边界 \(t\) 的薄层截断，导数代价为 \(O(1/t)\)，乘上距边界控制且利用内边带体积趋零，得到 \(H^1_0(W_j)\) 归属。局部 Lipschitz 常数无须对 \(j\) 一致。因
\[
 \|\nabla z_j\|_2=\|z_j\|_2\le\|U_j\|_{L^2(B_{2L})},
\]
Sobolev 给 \(|W_j|\) 统一正下界，同时 \(z_j\) 在 \(B_{3L}\) 强 \(L^2\) 子列收敛至某个 \(z\in H^1\)。使用 (4) 的非零下界，
\[
 \|1_{W_j}-z/u\|_{L^2(B_{3L})}
 \le 2\|u-U_j\|_{L^2(B_{3L})}+2\|z_j-z\|_{L^2(B_{3L})}\to0 .
\]
极限为 \(H^1\) 指示函数，微分其平方等式可知梯度几乎处处为零，连通性使之为常数。它在外环上为零，违反体积下界。这一步不要求控制微结构壁的曲率或总面积。

因此 \(B_{2L}\) 中每个外域非零点都在无界非零分支。若其分支离开此球，必碰到上面已连至无穷的整张球面。设比较体 \(O\) 与 \(I_j\) 对同一入射同测，则 \(\bar O\) 不碰无界非零分支。否则从交点沿非零通路走到任意充分远的点，取**最后接触 \(\bar O\)** 的时刻。后段在无界公共外域，Rellich 迫使接触点为零。

于是 \(\bar O\) 不碰半径 \(2L\) 的球面。由连通性分两种情形。

1. \(\bar O\) 在该球外。球内任一 \(I_j\) 外域点都可以沿 \(I_j\) 外域通路走到首次出球处。另取从球面沿 \(O\) 外域走到无穷的路径，从最后离球处向外走。两端可由自由球面相连，所以这些点均属于无界公共外域。\(O\) 总场穿过整个 \(\bar I_j\) 光滑，且在 \(I_j\) 壁上为零，与 \(\lambda_1^D(I_j)>1\) 矛盾。
2. \(\bar O\) 在该球内。因外域非零点稠密，\(O\subset I_j\)。若真包含，取 \(O\) 总场在 \(I_j\setminus\bar O\) 的限制。两个边界上的值都为零，同样的距边界截断给 \(H^1_0(I_j)\) 中 Rayleigh 商为一的非零试验函数，矛盾。

两种情形中的非平凡性均由物理外域连通、唯一延拓和远区入射保证。由此排除了弱收敛反例序列。

## 6　实现与验证边界

[屏蔽密度实现的送审证明](../../experiments/danus/signed-runs/round68-positive-mixed/a303c6041738e139.md)允许固定 \(L\) 后指定任意非负非零光滑 \(\rho\)，支于 \(B_{3L/4}\)，满足 \(\|Y*\rho\|_\infty<1/2\)。以小球及薄连接、再作解析近似，可使真实屏蔽测度弱逼近它，且材料体积任意小。若 \(f_L=f\) 固定非零，目标 Fourier 变换为 \(L^3\widehat f(L\xi)\)，在 \(|\xi|\le c_f/L\) 上模至少 \(c'_f L^3\)。共同紧支撑使充分近的实际测度也保留这个量级，故单积分检验的左端至少 \(c''_f L\)。总质量的量级同理由零频取得。逼近的几何精度可以依赖 \(L\)，没有证明某个给定微结构尺度对所有长度同时足够。

第一版[事实 b8ca1f1117a3a57a](../../experiments/danus/signed-runs/round68-counter-slow/b8ca1f1117a3a57a.md) · [审稿 18871e01d38fcf8a](../../experiments/danus/signed-runs/round68-counter-slow/verification.json) · [回执](../../experiments/danus/signed-runs/round68-counter-slow/receipt.json)。第一版原稿把 \(L^{-1}f(x/L)\) 引起的相位留在复振幅中，使用局部屏蔽能量和 Poincaré 估计。正文采用加强版的变相位和指示函数极限。

加强版[事实 797074206354d1de](../../experiments/danus/signed-runs/round68-counter-eikonal/797074206354d1de.md) · [审稿 8103bba24bc227db](../../experiments/danus/signed-runs/round68-counter-eikonal/verification.json) · [回执](../../experiments/danus/signed-runs/round68-counter-eikonal/receipt.json)。两稿均经 Danus 独立 AI 文字审查，首次即入图，已核对原生回执哈希。未做 Lean 内核验证，未提供有效邻域半径。一般光滑体不必满足这些屏蔽密度条件，原题的全称命题仍未解决。
