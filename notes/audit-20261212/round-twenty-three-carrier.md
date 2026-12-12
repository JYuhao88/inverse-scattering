# 第二十三轮　实解析壁的凸载体可以很大，比较体还须通过双侧厚度检验

[最小凸载体的构造](round-twenty-two-carrier.md) · [旧的解析扰动](../analytic-normal-perturbations.md) · [嵌套外侧管宽](../reach-shell-width.md) · [凸体管宽](../convex-shell-width.md)

这一轮反驳一种可能的证明思路。实解析壁允许物理场在每个壁点局部延拓，但反复向内改换场的定义域，未必能把最小凸载体压到没有内点。在任意光滑形状邻域内，可以构造一整族**处处实解析**的障碍物，使所有单波实验的最小凸载体含有同一个三维球，而且与各自的闭凸包相距任意小。

这个构造也给出对任意相对位置的同测比较体的局部限制。再用法向能量比较，可以同时检验比较壁的两侧厚度。第 6 节证明，当公开壁宽严格小于比较体外侧的可达半径时，薄层中的每个差室都需要足够大的负高斯曲率积分。第 7 节去掉这一半径限制，并精确列出需要补计的割点末段体积。以下均保留实 \(k>0\)、实单位 \(d\)、同一入射 \(e^{ikd\cdot x}\)、声软零迹、Sommerfeld 出射修正和全观测方向复远场。障碍物为三维有界非空连通光滑开集，外域连通。文中的不同实验是逐个成立的全称结论，比较时只使用一束入射。

## 1　任意小尺度都能阻断实球延拓

[Danus 事实 2b2e41747798adf4](../../experiments/danus/signed-runs/round23-carrier/2b2e41747798adf4.md) · [核验 1b714bae88ec25fa](../../experiments/danus/signed-runs/round23-carrier/verification.json)

在任意给定光滑法向图坐标的非空 \(C^\infty\) 开集中，固定任意 \(r>0\)。下述实解析族中的每个 \(I\) 均有以下性质。

> 若 \(x\in\partial I\)，在实球 \(B(x,r)\) 中的 Helmholtz 解 \(w\) 在 \(\partial I\) 的 \(x\) 邻域上消失，则 \(w\) 在整个球内恒零。这里允许任意 \(k>0\)，无需辐射条件。

可以缩小工作半径。小球结论由唯一延拓推出大球结论。先在给定开集中选实解析基面 \(S\)。为此取光滑壁的有符号距离在紧管内的光滑紧支延拓，作高斯卷积。在较小的管内，卷积在每个有限阶的导数范数趋近有符号距离，法向导数保持正，实解析零面是一个趋近原壁的法向图。小变形保持嵌入、障碍物和外域的拓扑。记 \(n\) 为 \(S\) 的解析外法向，取工作半径足够小，使基体内部含闭半径 \(3r\) 球，后续小扰动保留这个球。

在 \(S\) 上选有限多个不同点 \(p_j\)，使每个基点都能沿 \(S\) 上长度小于 \(r/100\) 的曲线到达其中一点。取实单位向量 \(e\)，不平行于任一 \(n(p_j)\)，并使各 \(s_j=e\cdot p_j\) 互异。在第 \(j\) 个点附近可用 \(s=e\cdot y\) 和另一局部坐标 \(v\) 参数化 \(y=y_j(s,v)\)，其中 \(y_j(s_j,0)=p_j\)。

取含 \(S\) 的有界共轭对称复邻域 \(V\)。以在 \(\overline V\) 连续、在 \(V\) 全纯且满足共轭对称的函数 \(H_0\) 为实 Banach 参数，范数取一致范数。小参数球上，复解析坐标
\[
 \Phi_j(s,v,z)= y_j(s,v)+\big(H_0(y_j(s,v))+z\big)n(y_j(s,v))
\]
可在固定小复多圆盘上使用。原法向管的坐标变换局部可逆，增加 \(H_0\) 只是竖向平移。选小图和参数球，使图像落在 \(p_j\) 的 Hermitian 半径 \(r/20\) 球内，且 \(y_j(s,v)\in V\)。

取固定 \(\delta>0\) 远小于各图的横向半径和不同 \(s_j\) 的间隔，令
\[
 a_j(s)=\exp\!\left(-\frac{1}{(s-s_j)^2+\delta^2}\right),
 \qquad f(s)=\eta\sum_j a_j(s),\qquad
 \partial I=\{y+[H_0(y)+f(e\cdot y)]n(y):y\in S\}.
\]
在 \(|\Im s|<\delta\) 内，分母实部为正，故 \(|a_j|\le1\)。取固定 \(\eta>0\) 足够小，使 \(f\) 在带内小于所有图竖向半径的一半。再保证总高度在实面上小于 \(r/100\)，扰动属于给定开集。这只要求先固定 \(\delta\) 再选 \(\eta\)。实面处处实解析。

取 \(x\) 及上文的解 \(w\)。从其基点到近邻 \(p_j\) 的路径提升后完全落在 \(B(x,3r/100)\)，且 \(|x-p_j|<2r/100\)。实解析迹沿路径传播，故 \(w\) 在提升后的标记点附近也具有零迹。利用以 \(x\) 为心、半径 \(r/2\) 的实球的内部 Green 公式，\(w\) 全纯延拓到 \(x\) 的 Hermitian 半径 \(r/5\) 球。在这个复球内，到每个积分点的实部距离大于 \(3r/10\)，虚部范数小于 \(r/5\)，故复双线性距离平方的实部为正。基本解和法向导数均可取同一解析分支。这里不需要对解的大小作频率一致估计。

记 \(W=w\circ\Phi_j\)。由实开集上的恒等式，\(W(s,v,f(s))=0\) 在 \(s\) 图与带的交集、\(v\) 图的连通乘积上成立。在 \(s_*=s_j+i\delta\) 附近写 \(f=f_0+\eta a_j\)，其余项之和 \(f_0\) 在 \(s_*\) 全纯。沿 \(s=s_j+i(\delta-h)\)、\(h\downarrow0\)，有
\[
 0\ne \eta a_j(s)=\eta e^{-1/(2\delta h-h^2)}=o(h^m)
 \qquad (m=0,1,\ldots).
\]
若 \(W(s,v,f_0(s)+z)\) 在 \((s_*,0,0)\) 不是零芽，取它关于 \(z\) 的第一个系数不为零芽的阶数。可固定小 \(v\) 使这个系数作为 \(s\) 的函数也不是零芽。代入 \(z=\eta a_j(s)\)，除去首个可能非零幂，余项全纯有界使该系数为 \(O(|z|)\)。这与它在 \(s_*\) 的有限消失阶矛盾。故 \(W\) 在某复开集恒零，坐标可逆与唯一延拓给出所需球内结论。

## 2　最小凸载体和真实比较壁

记闭凸包 \(C_I=\operatorname{conv}\overline I\)。由[事实 81cd4cba6bdabd31](../../experiments/danus/signed-runs/round22-carrier/81cd4cba6bdabd31.md)，物理总场 \(U_I\) 在远区的实 Helmholtz 芽有最小紧凸载体 \(K\subset C_I\)，即它在 \(\mathbb R^3\setminus K\) 上有同一单值延拓 \(u\)。这里不要求 \(K\) 是物理障碍物。

若 \(x\in\partial I\) 为全局支撑点，支撑单位向量为 \(n\)，则 \(x+sn\) 对 \(s>0\) 严格位于两个凸体的支撑平面之外。两场沿这条从无穷远进入的射线相合。若 \(\operatorname{dist}(x,K)\ge r\)，则 \(u\) 定义在 \(B(x,r)\) 中，沿壁点附近连通的外侧与 \(U_I\) 一致，在这块壁上为零。第 1 节迫使 \(u\) 恒零，和远区入射模为一而出射修正衰减矛盾。这里不要求支撑点唯一。

在每个单位方向取一个支撑点，支撑函数满足 \(0\le h_{C_I}-h_K<r\)，其差的最大值也严格小于 \(r\)。用凸分离得
\[
  d_H(K,C_I)<r,\qquad \{z:z+\overline B(0,r)\subset C_I\}\subset K .
\]
特别是前述固定球的同心半径 \(r\) 闭球在所有 \(K\) 内。即便每点可作短距离解析延拓，也不能由此推出凸载体没有内部。这里没有构造一对同测的不同障碍物。

对任意同测比较体 \(O\)，记 \(G\) 为 \(\mathbb R^3\setminus(\overline I\cup\overline O)\) 的无界分支，则
\[
 \operatorname{dist}(x,\partial O)<r \qquad (x\in\partial I\cap\overline G). \tag{1}
\]
否则 \(x\) 不在 \(O\) 内，且 \(B(x,r)\) 不交 \(\overline O\)。\(U_O\) 在球内有定义，在 \(G\) 上由 Rellich 引理和唯一延拓与 \(U_I\) 一致。小壁图的外侧连通，遇到 \(G\) 且避开 \(\overline O\)，因此全在 \(G\)。故 \(U_O\) 在这块壁上为零，违反第 1 节及其连通外域内的非平凡性。如果 \(O\subseteq I\)，式 (1) 适用于整个 \(\partial I\)。任意交叠时，离 \(\overline O\) 至少 \(r\) 的 \(I\) 壁点旁边只能是有界公共外域分支。没有把两个场在这类分支中认作相同。

### 2.1　可选的全频外域限制

式 (1) 对整个参数球成立。另可在该球选一个剩余子集，使每个 \(k>0,d\in S^2\) 的 \(U_I\) 都没有外域光滑二维零面开片。这部分沿用[事实 60bd32e74c159491 的第一步](../../experiments/danus/signed-runs/round7-analytic/60bd32e74c159491.md)及其前驱 `3e8c0a335791c6ba`、`c1f5229a75309133` 的四点横截法。不能直接对一个稠密像取剩余集的原像。这里重新确认有限维扰动如何作用。

* 参数空间可分，限制到 \(S\) 连续地取值于 \(C^\infty(S)\)，像稠密。连续性来自 Cauchy 估计，稠密性来自管投影延拓、紧支截断和实对称整函数的高斯卷积逼近。固定附加高度 \(f\) 只改变图的中心。任一当前图上的实际法向速度等于基面上的参数变化乘两个法向的非零投影。
* 给定四个不同外点及 \(k,d\)，四个复场值的参数导数若实秩不足八，则一个实单位余向量消去所有参数方向，由连续性也消去所有光滑方向。上述前驱表明这迫使壁上一个由物理法向迹和对应 Green 函数线性组合法向迹构成的实函数恒零。并且在该元组能跟踪 23 个壁点，使这些函数值对 23 个光滑方向的导数可逆。固定元组的其余变量维数为 \(1+2+12+7=22\)。近似这 23 个方向保留非零行列式，包括跟踪点随图的移动。
* 在保持秩的乘积邻域，取其余变量的紧坐标盒。零集在参数空间的投影相对闭，并且没有内点，因为任一小的 23 维参数切片上，联合零集的维数为 22，其投影在切片中为零测。取可数覆盖即可同时排除全部降秩元组。在满秩开集上，同理排除四条平行某坐标轴、横向坐标取互异有理数对的直线上同时出现四个零点。此时有八个实方程，变量 \(k,d\) 和四个线上自由坐标共七维。第二次论证在满秩开集上进行，不要求有限维切片落进剩余集。
* 光滑零面开片在某个坐标平面上投影含非空开集，势必给出上述四条线。Baire 定理得到所述剩余集。若 \(O\not\subseteq I\)，从 \(O\setminus\overline I\) 中一点沿 \(I\) 的外域走向无穷远，在最后离开 \(\overline O\) 处得到一张与 \(G\) 邻接、严格在 \(\overline I\) 外的 \(O\) 壁片。这是 \(U_I\) 的外域零面片，矛盾。

故对这一子族，任意同测 \(O\) 都满足 \(O\subseteq I\)，并且整张 \(I\) 壁都通过式 (1)。第 3 至 7 节均不需要这一步。

## 3　公开壁宽与外侧可达半径

[Danus 事实 73bf192f5653cb07](../../experiments/danus/signed-runs/round23-reach/73bf192f5653cb07.md) · [核验 bc5b16a884f12239](../../experiments/danus/signed-runs/round23-reach/verification.json)

现令 \(I,O\) 是任意同测对，且 \(I\not\subseteq O\)，不再假设第 1 节的构造。令
\[
 A=\overline O,\qquad
 a=\sup_{x\in\partial I\cap\overline G}\operatorname{dist}(x,A),
 \qquad R=\operatorname{reach}(A).
\]
空集的上确界暂记为零。\(R\) 是从外侧量到 \(A\) 的最近点唯一半径，可为无穷。则 \(a>0\)。当 \(a<R\) 时令
\[
 b(t)=t(1-t/R),\qquad
 \lambda_*(a,R)=\inf_{0\ne v\in C_c^\infty(0,a)}
 \frac{\int_0^a b|v'|^2\,dt}{\int_0^a b|v|^2\,dt},
 \qquad H(a,R)=\frac{a^2-Ra+R^2\log(R/(R-a))}{6}.
\]
约定 \(b(t)=t\)、\(H(a,\infty)=a^2/4\) 对应 \(R=\infty\)。必要条件为
\[
 \boxed{\quad k^2>\lambda_*(a,R)\ \ge\ \frac{1}{H(a,R)} .\quad} \tag{2}
\]
当 \(R=\infty\) 时，\(\lambda_*=j_{0,1}^2/a^2\)，其中 \(j_{0,1}\) 是普通 Bessel 函数 \(J_0\) 的首个正零点。若互不包含，须对两个次序分别使用这个判据。

### 3.1　只使用无界分支能看到的壁

令 \(Q=\mathbb R^3\setminus(A\cup\overline G)\)。它是有界非空开集，因为 \(I\not\subseteq O\)、\(O=\operatorname{int}A\) 保证 \(I\) 内有 \(A\) 以外的点。令 \(u=U_O|_Q\)。在 \(\partial O\) 上使用物理零迹。其余边界点属于 \(\partial G\setminus A\subseteq\partial I\cap\overline G\)，从 \(G\) 一侧两场一致给出 \(u\) 的连续零边值。

这里 \(Q\) 可能有切触和尖点。\(u\in H^1(Q)\) 由物理场至壁光滑给出。复值截断 \((|u|-\epsilon)_+u/|u|\) 在零点取零，支撑紧含在 \(Q\) 内。其导数由常数倍的 \(|\nabla u|\) 控制，且几乎处处收敛到 \(\nabla u\)，使用了 \(\{u=0\}\) 上梯度几乎处处为零。对截断在内部光滑化可知 \(u\in H^1_0(Q)\)。由连通外域唯一延拓及远区非零，\(u\) 非平凡，故
\[
  0<k^2\int_Q|u|^2=\int_Q|\nabla u|^2.
\]

对 \(0<t=\operatorname{dist}(x,A)<R\)，最近点 \(p(x)\) 连续且 \(x=p(x)+t\nu(p(x))\)。反过来每个 \((p,t)\in\partial O\times(0,R)\) 都给出这样的最近点和距离。事实上 \(x\mapsto(p(x),t)\) 连续单射，由同维流形的区域不变性，像是开集。由 \(p+t\nu(p)\) 和距离函数连续，其像相对闭。普通紧光滑管保证 \(R>0\) 且每个分支都遇到这个像。沿单位主曲线对到 \(p+t\nu(p)\) 的距离平方的一半求二阶导，极小性给出 \(1+t\kappa_i\ge0\)，其中 \(\kappa_i\) 为 \(D\nu\) 的主曲率，球面取正。故 \(\kappa_i\ge-1/R\)，在开管内乘子严格正，法向图为微分同胚，Jacobian 为 \(J_p=(1+t\kappa_1)(1+t\kappa_2)\)。

当 \(a<R\)，集合 \(\{\operatorname{dist}(\cdot,A)>a\}\) 道路连通。给定两点，取小于两端距离及 \(R\) 且大于 \(a\) 的高度，将外域连接路径中低于该高度的点沿法向连续推到这一层。整条新路径避开 \(\partial G\)，故集合全部在 \(G\) 内。因此 \(Q\) 的距离至多为 \(a\)。这也说明 \(a>0\)。由于开管内沿法向距离严格递增，开集 \(Q\) 中甚至处处 \(0<t<a\)。

### 3.2　与奇端点权的严格比较

对任意正光滑权 \(J\) 及 \(f\in C_c^\infty(0,a)\)，令 \(z=\sqrt J f\)。分部积分给出
\[
 \int J|f'|^2=\int\big(|z'|^2+V_J|z|^2\big),\qquad V_J=\frac{(\sqrt J)''}{\sqrt J}.
\]
令 \(\alpha_i=\kappa_i/(1+t\kappa_i)\)，则
\[
 V_{J_p}=-\tfrac14(\alpha_1-\alpha_2)^2,\qquad
 V_b=-\tfrac14\left(\frac1t+\frac1{R-t}\right)^2 .
\]
由 \(-1/(R-t)\le\alpha_i<1/t\)，得到 \(D(p,t)=V_{J_p}-V_b>0\)。以 \(z/\sqrt b\) 作模型检验函数，
\[
 \int J_p|f'|^2\ \ge\
 \lambda_*\int J_p|f|^2+\int D J_p|f|^2.
\]
先将 \(C_c^\infty(Q)\) 函数按零延拓到法向管，取法向切片作 \(f\)，再对基面积分，舍去非负切向能量。用 \(H^1_0(Q)\) 逼近 \(u\)，取几乎处处收敛的子列，对最后的非负项应用 Fatou 引理。因 \(u\ne0\)，该项严格正，故式 (2) 的首个不等号严格成立。没有在奇端点给 \(u/\sqrt b\) 强加迹条件。

对模型检验函数 \(v\)，从 \(a\) 端积分后用 Cauchy 不等式，
\[
 |v(t)|^2\le\left(\int_0^a b|v'|^2\right)\int_t^a\frac{ds}{b(s)}.
\]
乘 \(b(t)\) 并换序积分，常数恰为
\[
 \int_0^a \frac{s^2/2-s^3/(3R)}{s(1-s/R)}\,ds=H(a,R).
\]
当 \(R=\infty\)，权为 \(t\) 的商正是平面圆盘上径向函数的商。圆盘基态 \(J_0(j_{0,1}t/a)\) 在外端线性为零，可在外端作趋零宽度的截断。内端从 \(\epsilon^2\) 到 \(\epsilon\) 用关于 \(\log t\) 的线性截断，增加的加权导数能量为 \(O(1/|\log\epsilon|)\)。再在紧子区间光滑逼近即得上述精确值。

### 3.3　指数精度的几何推论

若 \(a\le r\) 且 \(kr<2\)，必要条件为
\[
 R<\frac{r}{1-\exp(3/2-6/(kr)^2)} .\tag{3}
\]
\(R\le r\) 时显然。否则 \(H(a,R)\le H(r,R)\)，置 \(x=r/R\in[0,1)\) 后有
\[
 \frac6{(kr)^2}<\frac{6H(r,R)}{r^2}
 =\frac32+\sum_{n\ge1}\frac{x^n}{n+2}
 \le\frac32+\log\frac1{1-x}.
\]
整理即得。对于第 1 节构造出的整个参数球，式 (1) 及公开壁子集的紧性保证 \(a<r\)。因此所有未包含 \(I\) 的同测比较体，包括横交的情形，都受到式 (3) 约束。这强化了旧的严格嵌套情形 \(ka\ge(\pi/2)(1-a/R)\) 在接近割点时的限制。对包含 \(I\) 的更大比较体，不可把 \(I\) 上式 (1) 的宽度直接套到反向判据。

## 4　两侧厚度须共同付出的代价

[Danus 事实 b6dcb7c55eeaaab7](../../experiments/danus/signed-runs/round23-both/b6dcb7c55eeaaab7.md) · [核验 45c4963dfec0399e](../../experiments/danus/signed-runs/round23-both/verification.json)

继续取 \(I\not\subseteq O\)、\(a<R\)。令
\[
  L=\operatorname{reach}(\mathbb R^3\setminus O)
\]
为从 \(O\) 内侧量到补集的最近点唯一半径。则
\[
 \boxed{\qquad k^2> \frac{1}{H(a,a+L)} .\qquad} \tag{4}
\]
当 \(R<\infty\)，置 \(S=L+R\)，还有
\[
 \boxed{\qquad k^2\ge \frac{1}{H(R,S)}+\frac{1}{H(a+L,S)} .\qquad} \tag{5}
\]
式 (5) 两项必须相加。两边分别成立不足以代替这一条件。

从内侧重复第 3 节中的管坐标证明，只需紧壁的最近点和反向法向，不要求整个补集有界。由于内法向线段不可能在有界体内任意长地实现距离，得 \(0<L<\infty\) 且 \(\kappa_i\le1/L\)。于是
\[
 -\frac1{a-t}<-\frac1{R-t}\le\alpha_i\le\frac1{t+L}.
\]
与权 \(b_1(t)=(t+L)(a-t)\) 的势作严格比较。反射 \(t\mapsto a-t\) 将其化为 \((a+L)t(1-t/(a+L))\)，第 3 节的严格余项和端点估计给出式 (4)。

当 \(R<\infty\) 时，另与 \(b_2(t)=(t+L)(R-t)\) 比较，此时只使用 \(V_{J_p}\ge V_{b_2}\)。对 \(v\in C_c^\infty(0,a)\) 及任意实数 \(c\)，有
\[
 v(t)=c\int_0^t v'(s)\,ds-(1-c)\int_t^a v'(s)\,ds .
\]
在两个不交区间合起来使用加权 Cauchy 不等式，再对 \(t\) 加权积分，得到
\[
 \int_0^a b_2|v|^2\le [c^2 A_1+(1-c)^2 A_2]\int_0^a b_2|v'|^2,
\]
其中
\[
 A_1=\int_0^a b_2(t)\int_0^t\frac{ds}{b_2(s)}\,dt,\qquad
 A_2=\int_0^a b_2(t)\int_t^a\frac{ds}{b_2(s)}\,dt .
\]
把 \(A_1\) 的外积分上端增至 \(R\)，再把两变量关于 \(R/2\) 反射，权变为 \(St(1-t/S)\)，故 \(A_1\le H(R,S)\)。把 \(A_2\) 的外积分下端延至 \(-L\)，再把两变量加 \(L\)，得 \(A_2\le H(a+L,S)\)。因 \(L>0,\ R>a\)，这些积分都有限。对 \(c\) 最小化，括号最小值为 \(A_1 A_2/(A_1+A_2)\)，其倒数即两个倒数之和。照第 3 节代入 \(v=\sqrt{J_p/b_2}f\)，在壁上积分并作 \(H^1_0(Q)\) 逼近，得到式 (5)。

### 4.1　两个不同的指数

沿任何满足上述条件且 \(ka\to0\) 的假想同测对序列，必有
\[
 \begin{aligned}
 \max\{L,R-a\}&\le (1+o(1))\,a\,e^{-6/(ka)^2},\\
 \min\{L,R-a\}&\le (1+o(1))\,a\,e^{-12/(ka)^2}.
 \end{aligned} \tag{6}
\]
令 \(q=6/(ka)^2\)。式 (2)、(4) 给出 \(k^2>1/H(a,Y)\)，其中 \(Y=R,a+L\)。对充分大的 \(q\)，\(Y\) 有限，且如第 3.3 节 \(1-a/Y<e^{3/2-q}\)。因此 \(S/a=1+O(e^{-q})\)。再将 \(y=Y/a\) 代回精确式
\[
 q<1-y+y^2\log\frac y{y-1}.
\]
因 \(y=1+O(e^{-q})\)，有 \(y-1\le(1+o(1))e^{-q}\)。这给第一行。第二行使用 \(6H(x,S)/S^2\le \log(S/(S-x))\)，由式 (5) 得
\[
 \frac{6}{k^2S^2}\left(\frac1{\log(S/L)}+\frac1{\log(S/(R-a))}\right)\le1 .
\]
两个对数中至少一个不小于 \(12/(k^2S^2)=2q+o(1)\)。再用 \(S/a\to1\)，即得第二行。

**适用边界。** 若 \(a=R\)，在最近点唯一性结束的高度就可能封住通往无穷远的路，公开壁宽不能保证全部 \(Q\) 仍在开管内。因此式 (4) 至 (6) 只在 \(a<R\) 使用。第 1 节构造有严格 \(a<r\)，故 \(R\ge r\) 时可以使用。若 \(R\le a\)，可改用第 7 节含割点体积项的检验。

## 5　同一个真实鞍点和同一条法向线

[Danus 事实 bb218950ee28734c](../../experiments/danus/signed-runs/round23-saddle/bb218950ee28734c.md) · [核验 4969a4ac0896d98e](../../experiments/danus/signed-runs/round23-saddle/verification.json)

保持 \(a<R\)，假定 \(ka\le j_{0,1}\)。第 4 节中的两个极端尺度还可以落在**同一个真实脚点**。对 \(Q\) 的每个连通分支 \(C\)，有一个正面积的 \(p\in\partial O\) 集合。对其中每个 \(p\)，令 \(\nu=\nu_O(p)\)，可取
\[
 (b,c)\text{ 为 }\{t\in(0,a):p+t\nu\in C\}\text{ 的一个分支},\quad
 0\le b<c\le a,\quad \ell=c-b .
\]
出口 \(x=p+c\nu\in\partial I\cap\overline G\)，且 \(\nu_I(x)\cdot\nu>0\)。若 \(b>0\)，入口 \(y=p+b\nu\in\partial I\cap\overline G\)，且 \(\nu_I(y)\cdot\nu<0\)。脚点 \(p\) 的主曲率满足 \(\kappa_-<0<\kappa_+\)。定义
\[
 R_p=-1/\kappa_-,\qquad L_p=1/\kappa_+,\qquad
 Y=R_p-b,\quad Z=L_p+b,\quad S=Y+Z.
\]
则 \(Y>\ell,\ Z>0\)，且
\[
 k^2>\max\left\{
 \frac1{H(\ell,Y)},\
 \frac1{H(\ell,\ell+Z)},\
 \frac1{H(Y,S)}+\frac1{H(\ell+Z,S)}
 \right\}. \tag{7}
\]

**为什么能选严格小于 \(k^2\) 的切片。** 开集的连通分支满足 \(\partial C\subseteq\partial Q\)。照第 3 节，\(U_O|_C\) 是非零的 \(H^1_0(C)\) 解。若其法向能量等于全部能量，则在 \(C\) 内各等距面方向的导数由光滑性处处为零。局部坐标盒内场只依赖 \(t\)。取一条含非零场值的法向分段，沿该段有实系数方程
\[
 f''+\frac{J_p'}{J_p}f'+k^2 f=0,\qquad f(t)=U_O(p+t\nu).
\]
两端均在 \(\partial C\)，连续端点迹为零。即使 \(b=0\) 或 \(c=a\)，因 \(a<R\)，方程直到两端都正则。单个条件 \(f(b)=0\) 已使 \(f\) 为某实解的复常数倍。在该段非零点的小坐标盒中，场只依赖 \(t\)，故同一个相位旋转使它在此开集取实值。由唯一延拓，这在 \(O\) 整个外域成立，与 \(x=sd,\ s\to\infty\) 上入射虚部振荡而出射部分衰减矛盾。

因此法向能量严格小于 \(k^2\) 倍质量。Fubini 定理给出正面积脚点，在每条这样的法向线上，沿 \(C\) 各段求和的能量减去 \(k^2\) 倍质量为负。至少一段单独为负。物理场光滑至壁，两端连续取零，故直接有 \(f\in H^1_0(b,c)\)。不需要对粗糙的 \(C\) 使用任意方向的迹定理。

从这些脚点中去掉最近点投影 \(\pi\) 限制在开管内 \(\partial I\) 的临界值。由 Sard 定理去掉的是零测集。余下 \(p\) 的出口 \(x\) 在 \(\partial C\setminus\overline O\subseteq\partial I\cap\overline G\)，且法向线与 \(I\) 壁横截，因为 \(d\pi\) 的核恰是这条直线的方向。出口小图的外侧连通，遇到 \(G\)，故全在 \(G\)。递增 \(t\) 时从 \(C\) 穿到外侧，给出正点积。正的入口高度处方向相反。

**为什么必须有鞍点。** 若两主曲率都非负，则 \(0\le\alpha_i<1/(t-b)\)。若都非正，则 \(-1/(c-t)<\alpha_i\le0\)。对应的势分别不小于权 \(t-b\) 或 \(c-t\) 的势。用第 3 节的圆盘常数，商至少为 \(j_{0,1}^2/\ell^2\)，违反所选段的严格不等式。故 \(\kappa_-<0<\kappa_+\)。令 \(s=t-b\)，实际权 \(J_p\) 正是 \((s+Z)(Y-s)\) 的正常数倍。由 \(R_p\ge R>c\)，可以直接复用第 3、4 节的一维比较。严格号来自这段的商严格小于 \(k^2\)，不需要再次证明点态余量严格为正。

因而沿 \(ka\to0\) 的假想序列，
\[
 \begin{aligned}
  \max\{L_p+b,R_p-c\}&\le(1+o(1))\ell\,e^{-6/(k\ell)^2},\\
  \min\{L_p+b,R_p-c\}&\le(1+o(1))\ell\,e^{-12/(k\ell)^2}.
 \end{aligned}
\]
特别是 \(b\) 和 \(a-c\) 都不超过 \((1+o(1))a\,e^{-6/(ka)^2}\)。这里使用 \(a-c\le R_p-c\) 以及 \(s\,e^{-6/(ks)^2}\) 在 \(s>0\) 上递增。

## 6　负高斯曲率的总量

[Danus 修订事实 2cf3d2fb45476203](../../experiments/danus/signed-runs/round23-total/2cf3d2fb45476203.md) · [核验 eba1c0e26ae67700](../../experiments/danus/signed-runs/round23-total/verification.json)

本节仍取 \(a<R\)，并设 \(ka<2\)。任取辅助数 \(k<h<2/a\)，记
\[
 \delta=\frac kh,\qquad E=e^{3/2-6/(ha)^2}\in(0,1),\qquad
 D=\frac16+\frac{E}{(1-E)^2}.
\]
\(h\) 只是法向商阈值，数据仍只在 \(k\) 处取得。令
\[
 \Sigma=\left\{p\in\partial O:
  \kappa_-<0<\kappa_+,\quad
  -\frac1{\kappa_-}<\frac a{1-E},\quad
  \frac1{\kappa_+}<\frac{aE}{1-E}\right\},
 \qquad K_G=\kappa_-\kappa_+.
\]
设 \(N\) 为 \(Q\) 的连通分支数。对于 \(0<\theta<\sqrt{1-\delta^2}\) 定义
\[
 M=\max\left\{
 2\pi^2(1-\delta^2),\
 \frac{4\pi^4}3\,
 \frac{(\sqrt{1-\delta^2}-\theta)^3}{1+(\delta/\theta)^2}
 \right\}.
\]
则 \(1\le N<\infty\)，且
\[
 \boxed{\quad
 \int_{\partial O}(-K_G)_+\,dS\ \ge\ \int_\Sigma(-K_G)\,dS\
 \ge\ \frac{2NM}{D(ka)^3}.
 \quad} \tag{8}
\]
这将曲率条件从某个孤立的极值推广到一组脚点的面积积分。

### 6.1　哪些法向线上能承载低能量

对固定 \(p\)，取
\[
 P=\frac1{(-\kappa_-)_+},\qquad L'=\frac1{(\kappa_+)_+},
\]
约定零的倒数为无穷。这里 \(P\ge R>a\)。沿 \(0<t<a\)，有 \(-1/(P-t)\le\alpha_i\le1/(L'+t)\)。第 3 节的势比较直接给出法向商至少为 \(1/H(a,P)\) 及 \(1/H(a,a+L')\)。如果商低于 \(h^2\)，第 3.3 节的对数估计要求 \(P,a+L'<a/(1-E)\)，恰好强制 \(p\in\Sigma\)。

令 \(B\) 是 \(\Sigma\) 上方 \(0<t<a\) 的管。在任一分支 \(C\)，对 \(\phi\in C_c^\infty(C)\) 按零延拓，并在 \(\partial O\setminus\Sigma\) 上应用法向商估计。取极限得到
\[
 \int_C|\nabla\phi|^2\ge h^2\int_{C\setminus B}|\phi|^2
 \qquad(\phi\in H^1_0(C)). \tag{9}
\]
另一方面在 \(\Sigma\) 上
\[
 J_p=(-K_G)(t+L')(P-t)
 \le(-K_G)\left[t(a-t)+\frac{a^2E}{(1-E)^2}\right].
\]
所以
\[
 |B|\le a^3 D\int_\Sigma(-K_G)\,dS . \tag{10}
\]

### 6.2　每个差室的两个符号都要占据体积

在 \(C\) 内 \(U_O\) 的实部与虚部线性独立，否则旋转后在开集取实值，仍与远区矛盾。取两个值向量不共线的点，可以选实线性组合 \(v\) 在两点取异号值。连续零边值及截断法给出 \(v\in H^1_0(C)\)。任选正部或负部，均取成非负函数，各自归一化为 \(L^2\) 范数一，按零延拓并记为 \(w\)。用对应符号部分测试实方程，得 \(\int|\nabla w|^2=k^2\)。由式 (9)，\(T=B\cap\{w>0\}\) 至少承载 \(1-\delta^2\) 的平方质量。

**球平均界。** 将符号和归一化吸收到 \(v\)。取支撑在 \((\epsilon,3\epsilon)\) 内的非负光滑概率密度 \(\rho_\epsilon\)，定义
\[
 g_\epsilon(s)=\int (s-t)_+\rho_\epsilon(t)\,dt,
 \qquad 0\le s g'_\epsilon(s)-g_\epsilon(s)
   =\int_{t<s}t\rho_\epsilon(t)\,dt\le3\epsilon .
\]
于是 \(g_\epsilon(v)\) 紧支于 \(C\)，按零延拓后全空间光滑，并一致逼近 \(w\)。链式法则给出
\[
 (\Delta+k^2)g_\epsilon(v)
   = g''_\epsilon(v)|\nabla v|^2
      -k^2\big(vg'_\epsilon(v)-g_\epsilon(v)\big)
   \ge -3k^2\epsilon.
\]
先在分布意义取极限得 \((\Delta+k^2)w\ge0\)，再用全空间非负标准光滑核卷积，得到一致逼近 \(w\) 的光滑次解。以任意 \(x\) 为心，这些次解的球平均 \(m(r)\) 满足 \(z=rm\) 有
\[
 z''+k^2z\ge0,\qquad z(0)=0,\qquad z'(0)=m(0).
\]
到半径 \(\pi/k\) 为止，Duhamel 积分中的正弦核非负，故 \(z(r)\ge m(0)\sin(kr)/k\)。将极限传给 \(w\)，对各球面用 Jensen 不等式后积分，
\[
 1\ge 4\pi w(x)^2\int_0^{\pi/k}\frac{\sin^2(kr)}{k^2}\,dr
   =\frac{2\pi^2}{k^3}w(x)^2.
\]
故 \(|T|\ge2\pi^2(1-\delta^2)/k^3\)。

**截断与 Faber–Krahn 界。** 取 \(\tau=\theta/\sqrt{|T|}\)、\(W=\{w>\tau\}\)、\(f=(w-\tau)_+\)。再作一次截断及内部光滑化，得 \(f\in H^1_0(W)\)。在 \(T\) 内 \(w-f\) 的 \(L^2\) 范数至多 \(\theta\)，所以 \(\|f\|_2\ge\sqrt{1-\delta^2}-\theta>0\)，且 \(\|\nabla f\|_2\le k\)。在 \(T\) 之外平方质量至多为 \(\delta^2\)，故 \(|W|\le |T|(1+(\delta/\theta)^2)\)。三维球的首 Dirichlet 特征值为 \(\pi^2/r^2\)，Faber–Krahn 给出
\[
 |W|\ge\frac{4\pi^4}3
 \left(\frac{\|f\|_2}{\|\nabla f\|_2}\right)^3.
\]
合起来 \(|T|\ge M/k^3\)。不要求符号域或水平集边界光滑。

各室与各符号的 \(T\) 两两不交。对任意选出的 \(n\) 个分支，\(|B|\ge2nM/k^3\)。结合式 (10) 及紧光滑壁面上的有限曲率积分，得到分支数有限和式 (8)。当 \(ka\to0\)，取 \(h=\sqrt{k/a}\)、\(\theta=\sqrt{\delta}\)，有 \(D\to1/6\)、\(M\to4\pi^4/3\)。因此
\[
 \liminf\frac{(ka)^3}{N}\int_{\partial O}(-K_G)_+\,dS
 \ge 16\pi^4 .
\]

## 7　去除全局可达半径假设

[Danus 修订事实 17c250442aad017d](../../experiments/danus/signed-runs/round23-cut/17c250442aad017d.md) · [核验 0086905fd7e98923](../../experiments/danus/signed-runs/round23-cut/verification.json)

本节只要求 \(I\not\subseteq O\) 和 \(ka<2\)。允许比较体在别处有任意小的可达半径、允许最近投影退化。定义 \(F(p,t)=p+t\nu_O(p)\) 和
\[
 \tau(p)=\sup\{t\ge0:\operatorname{dist}(F(p,t),A)=t\},
\]
允许为无穷。令
\[
 B_{\rm cut}=\big\{F(p,t):0<t<\tau(p)<\infty,\quad
 F(p,[t,\tau(p)])\subset Q\big\}.
\]
这部分沿最近法向走到**最后一个仍实现距离的点**，闭线段全在同一差室内。最后一个点可以是最近点仍唯一的焦点。第 6 节的 \(h,\delta,E,D,\Sigma,M\) 保持不变，则 \(1\le N<\infty\)，每室都满足
\[
 |B_{\rm cut}\cap C|+Da^3\int_\Sigma(-K_G)\,dS
   \ \ge\ \frac{2M}{k^3},
\]
且所有分支合起来只需计一次曲率项，
\[
 \boxed{\quad |B_{\rm cut}|+Da^3\int_\Sigma(-K_G)\,dS
   \ \ge\ \frac{2NM}{k^3}.\quad} \tag{11}
\]
如果 \(Q\) 避开所有有限法向末点，式 (8) 原样成立。若 \(ka\to0\) 且 \((ka)^3\int_{\partial O}(-K_G)_+\,dS\to0\)，则对每个分支一致地有
\[
 k^3|B_{\rm cut}\cap C|\ge\frac{8\pi^4}{3}-o(1).
\]
因此少数极小尺度的割点本身不足以解除约束。若曲率积分受控，必须有足够多的法向末段停在差室内部。

### 7.1　末点图与单值法向坐标

展开 \(|F(p,t)-y|^2-t^2\) 得
\[
 \tau(p)=\inf_{\substack{y\in A\\ (y-p)\cdot\nu_O(p)>0}}
 \frac{|y-p|^2}{2(y-p)\cdot\nu_O(p)}.
\]
空下确界取无穷。对有限 \(s\)，集合 \(\{\tau<s\}\) 为开集，故 \(\tau\) 是 Borel 函数。光滑紧壁的通常管保证 \(\tau(p)>0\)。当 \(0<t<\tau(p)\)，点 \(p\) 严格优于任意 \(y\ne p\)，是唯一最近点。在有限末点仍有距离等于 \(\tau(p)\)，只不保证最近点唯一。沿主方向对距离平方求二阶导，得 \(1+t\kappa_i>0\) 在开段成立。

因此 \(F\) 在 \(0<t<\tau(p)\) 的参数集上单射且 \(J_p>0\)。每个外点都有最近点，遗漏的外点至多是有限末点图的像。该图在参数空间的三维测度由 Fubini 定理为零，其像也为零测，因为可以取可数个有界局部 Lipschitz 图。对开段的 Borel 参数集，用可数个局部逆函数邻域覆盖，再分成不交 Borel 片即可使用换元公式。末段的条件可由
\[
 \inf_{s\in\mathbb Q\cap[0,1]}
 \operatorname{dist}\big(F(p,t+s(\tau(p)-t)),\,\mathbb R^3\setminus Q\big)>0
\]
在 \(\tau(p)<\infty\) 时表达。这与整个闭线段在 \(Q\) 内等价，给出可测性。

### 7.2　只舍去终止在差室内部的那段

对固定分支 \(C\)，把每条开法向段上落在 \(C\) 的参数分解为区间 \((b,c)\)。由 \(Q\) 有界，\(c\) 有限。下端总在 \(\partial C\)。若上端不是边界点，则必有 \(c=\tau(p)\) 且 \(F(p,c)\in C\)。这时整段都在 \(B_{\rm cut}\)，舍去这一段。若末点在 \(Q\)，其小球交 \(C\)，故末点确实在 \(C\)。其余各段的上端都在 \(\partial C\setminus A\subseteq\partial I\cap\overline G\)，故 \(c\le a\)。

沿其余各段写 \(\ell=c-b\)，\(P,L'\) 如第 6 节。此时只有 \(P\ge\tau(p)\ge c\)，等号允许出现。若 \(f\) 是紧支于 \((b,c)\) 的光滑测试函数，则
\[
 \alpha_+-\alpha_-\le
 \frac1{L'+t}+\frac1{c-t},
 \qquad
 \alpha_+-\alpha_-\le
 \frac1{t-b}+\frac1{P-t}.
\]
取 \(s=t-b\)。第一项估计比较反射权 \((\ell-s)(1-(\ell-s)/(\ell+b+L'))\)，即使 \(P=c\) 也有效。若 \(P>c\)，还可以用第二项估计比较 \(s(1-s/(P-b))\)。因而商低于 \(h^2\) 时，令 \(U=\ell+b+L'\)，以及在 \(P>c\) 时取 \(U=P-b\)，都得到
\[
 \frac6{(h\ell)^2}<\frac{6H(\ell,U)}{\ell^2}
   \le \frac32+\log\frac1{1-\ell/U}.
\]
由于 \(\ell\le a\)，有 \(U<\ell/(1-E)\)。所以 \(L'<aE/(1-E)\)、\(P<a/(1-E)\)，后者在 \(P=c\) 时直接由 \(c\le a\) 成立。因此脚点必须在 \(\Sigma\) 内。

设 \(B\) 是 \(B_{\rm cut}\) 与 \(p\in\Sigma,\ 0<t<\min(a,\tau(p))\) 所对应区域的并。每个 \(\phi\in C_c^\infty(C)\) 在未舍去区间上的切片都在两端附近恒零。对 \(\Sigma\) 以外的这类区间求和，忽略末点的零测像并换元，再作 \(H^1_0(C)\) 逼近，即得式 (9)。整个过程没有要求 \(J_p(c)\) 在退化端点仍然正。对 \(\Sigma\) 上的开段积分，式 (10) 右侧只需另加 \(|B_{\rm cut}|\)，对 \(B\cap C\) 则只需加 \(|B_{\rm cut}\cap C|\)。现在第 6.2 节的两符号体积下界原样适用，给出式 (11) 和逐室版本。

## 8　复核边界

第 6 节的[初稿回执 7ee3704c288dce11](../../experiments/danus/signed-runs/round23-total/original/receipt.json)和第 7 节的[初稿回执 69d963b5af248626](../../experiments/danus/signed-runs/round23-cut/original/receipt.json)均为退回。两份初稿都从 \(s g'(s)-g(s)\ge0\) 推出逐个平滑截断都满足 Helmholtz 次解不等式，漏掉链式法则中的负号。第 6.2 节已按修稿先估计 \(3k^2\epsilon\) 误差，取分布极限后才作全空间平滑。截断后使用 Faber–Krahn 的第二条界独立于该步骤，渐近常数取自这条独立界。

[第 6 节修订回执 eba1c0e26ae67700](../../experiments/danus/signed-runs/round23-total/receipt.json)和[第 7 节修订回执 0086905fd7e98923](../../experiments/danus/signed-runs/round23-cut/receipt.json)均已接受。

本文的构造和管宽检验都没有证明一般光滑障碍物的单波唯一性，也没有构造两个不同的同测障碍物。第 7 节允许大的割点末段区域，尚未证明这种区域与物理出射条件矛盾。这些回执均为独立 AI 文字审稿，本稿没有新增 Lean 内核证明。
