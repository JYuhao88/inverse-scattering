# 第 1393 轮　从一束真实远幅的逐项逼近到闭零集。允许隐藏内场失去无权质量界

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [平衡势先例](sat-1385.md) · [标量提取](wave-1392.md) · [逐级条件](finite-1392.md)

## 一　主要结论

固定合法内件 I、实入射方向 d、正波数 k，记真实总场 U。另有原题合法件 \(D_j\Subset B_R\)，记真实总场 \(U_j\)，向材料内补零。只要求各固定球谐的复远幅系数趋于 I 的对应系数。记 \(e_j\) 为闭材料的 Newton 平衡势，实体上为一，外部调和，趋向无穷远时为零，令 \(p_j=1-e_j\)。则 \(0\le p_j\le1\)，\(\Delta p_j\) 是支于真壁的正测度。所有权由同一几何给出，不另配填充材料。

取一子列，假定

* \(p_j\to p\) 于局部二范数，p 有连续代表。\(K=\{p=0\}\) 包含 \(\bar I\) 的邻域。在 \(\Omega=\{p>0\}\) 上 p 调和。
* 设 \(B=B_{3R}\)，\(p_j U_j\) 在 B 上一范数有界，并有
\[
 \lim_{\epsilon\downarrow0}\limsup_{j\to\infty}
       \int_{B\cap\{p_j\le\epsilon\}}p_j|U_j|=0 .                    \tag{1}
\]

**定理。** \(U=0\) 在整个 \(\partial K\) 上逐点成立。无需假设 K 边界有图、任何曲率上界、简单拓扑、\(D_j\) 与 K 的 Hausdorff 收敛、声场逐阶控制或无隐藏高振幅腔。K 的边界本身未必是原题合法外壁。若再有第五节的方向条件，就给合法严格嵌套精确解。

例如取任意可测函数 L，在每个 \([a,1]\) 上有正下界、在零端趋无穷且正处有限。只要 \(\int_{B\cap\{p_j>0\}}p_j L(p_j)|U_j|\) 一致有界即可。以下二次界也足够，
\[
           \sup_j\int_{B\cap\{p_j>0\}}
                       p_j^2 L(p_j)|U_j|^2<\infty .                  \tag{2}
\]
由 Cauchy 及零端下确界即可。L 可以增长得任意慢。也可只要求 (1) 和 \(p_j U_j\) 在某个 \(L^r,\ r>1\) 中有界。单独 \(p_j^2\) 加权二范数有界没有从这一论证得到 (1)。第一项假设若由平衡势局部一致收敛给出，正开集的调和性自动满足。相对[1385 平衡势强收敛](sat-1385.md)，这里不要求极限先给出光滑件，不改为全入射，并直接限制实际单束的隐藏响应。

## 二　避免用不受控制的内域法导

外球比较给 \(p_j(x)\ge 1-R/|x|\) 于 \(|x|>R\)，所以 K 紧含 B。由最大原理 \(\Omega\) 没有有界分量，外部连通，\(O=\Omega\cap B\) 也连通。

容量单调性给 \(\|\nabla p_j\|_2^2\le4\pi R\)，亦可直接用球平衡势作能量比较。由分布极限 \(\Delta p=\mu\ge0\)，其支撑恰为 \(\partial K\)。内部和正集上均调和，而若一个边界球内调和，非负性与取零迫使其恒零，矛盾。由次调和均值不等式与 p 连续，有
\[
             \sup_{\bar B}(p_j-p)_+\longrightarrow0 .               \tag{3}
\]
先取固定小平均半径，局部二范数收敛使所有平均误差一致趋零，再让半径趋零。另一方面 \(p_j\) 在 O 的内紧集上一阶强收敛。事实上对任意 \(\eta\in C_c^\infty(O)\)，
\(\int\eta |\nabla p_j|^2=\tfrac12\int p_j^2\Delta\eta\)，因 \(p_j\Delta p_j=0\)。右边极限为 \(\int\eta |\nabla p|^2\)，配合一阶弱收敛即得。

取光滑 \(\zeta\) 紧支于 B，在 \(B_{2R}\) 为一。外环上的 \(U_j\) 有统一局部一范数界，因 \(p_j\) 在那里有正下界。由内估计及球谐读数，
\[
 U_j\longrightarrow U\quad\text{于 }\{R<|x|<3R\}
                      \text{ 的每个内紧集上逐阶收敛}.
\]
确实每个子列可抽光滑极限，散射场每个固定球谐系数是对应远幅系数乘同一出射径向函数和固定常数，故极限由完备性唯一。于是
\[
  (-\Delta-k^2)(\zeta U_j)=F_j=-2\nabla\zeta\cdot\nabla U_j-U_j\Delta\zeta
            \quad\text{于 }O_j=B\setminus\bar D_j,
\]
且 \(\zeta U_j\in H^1_0(O_j)\)。\(F_j\) 在固定环内光滑收敛到同式换成 U 的 F。

## 三　在 Poisson 测试中避开低势区域

取任意实 \(f\in C_c^\infty(O)\)，非零。固定 \(0<2a<\min_{\operatorname{supp} f}p\)。令 \(\chi_a\) 在 \([0,a]\) 为零、\([2a,1]\) 为一，中间光滑单调。用零 Dirichlet 逆记
\[
 f_j=\chi_a(p_j)p_j f/p,\qquad
 \psi_j=(-\Delta_{O_j})^{-1}f_j,\qquad
 \psi=(-\Delta_O)^{-1} f .                                         \tag{4}
\]
源项在 f 支撑外取零。所有解按零延拓。

三条关键估计是
\[
 \begin{split}
  &|\psi_j|\le C_{a,f}p_j,\quad|\psi|\le C_{a,f}p,\\
  &\psi_j\to\psi \quad\text{强收敛于 }L^2(B),\\
  &\psi_j-(\psi/p)p_j\to0
                           \quad\text{在 O 内紧集上一致}.             \tag{5}
 \end{split}
\]
第一条先以大球的常源解控制 \(\psi_j\) 的上确界，再在 \(0<p_j<a\) 中作调和比较，边界不是正则值也可用正部截断。真壁及外球上 \(\psi_j=0\)。

由 \(f_j\to f\) 于二范数，\(\psi_j\) 在 \(H^1_0(B)\) 中有统一界，抽出一阶弱、二范数强极限 v。它满足 \(|v|\le C_{a,f}p\) 几乎处处，故 \(v\in H^1_0(O)\)。确实先取 \(v\) 的带符号小值截断，支撑离 K 有正距，再用避开 K 的截断乘紧支于 B 的逼近函数。最后解除小值截断。对任意 \(\varphi\in C_c^\infty(O)\)，以 \(\varphi p_j\) 作 (4) 的测试，它在每个真壁零迹。由第二节内紧区一阶强收敛，极限得
\[
                      \int\nabla v\cdot\nabla(\varphi p)
                              =\int f\varphi p.
\]
p 在 O 正且光滑，故 \(v=\psi\)，无需子列。

第三条不能从二范数收敛直接相除，逼近件可能在固定外球内部留下趋细部分。在任一球 \(B'\Subset O\) 写 \(b=\psi/p\)，\(z_j=\psi_j-bp_j\)。在 \(B'\cap O_j\) 中
\[
                 -\Delta z_j=f_j+p_j\Delta b+2\nabla p_j\cdot\nabla b
                       =:r_j\to0\quad\text{于 }L^2(B').
\]
因 p 调和且 \(bp=\psi\)。\(z_j\) 在每个真壁零迹。以模的凸正则化或截去小值的正负部得补零后
\(-\Delta |z_j|\le |r_j|\)
于整个 \(B'\)。减去 \(|r_j|1_{B'}\) 的 Newton 势得次调和函数。该势上确界至多 \(C_{B'}\|r_j\|_2\)，因为三维 \(1/|x|\) 局部二次可积。由均值不等式及 \(z_j\) 二范数趋零得内球一致收敛，完成 (5)。

## 四　只对限场作除法

抽出有限复测度弱星极限
\[
                   d\nu_j=\zeta p_jU_j\,dx\rightharpoonup d\nu .
\]
支撑在固定内紧集。由 (3) 和 (1)，\(|\nu|(K)=0\)。具体对开集 \(p<\delta\)，其质量至多为对应 \(|\nu_j|\) 质量的下极限，而后者按 \(p_j<2\delta\) 控制。令 \(dV=p^{-1}d\nu\) 于 O，它起初只是局部有限测度。

有
\[
                           \int \zeta U_j\psi_j
                                \longrightarrow\int_O\psi\,dV.      \tag{6}
\]
先在低 p 区域以固定连续截断丢掉 \(p<\delta\)，由 (5) 第一条及 (3)(1) 使两端误差任意小。余下在 \(\zeta\) 支撑内为 O 内紧集。在其上 \(\psi/p\) 连续有界，\(\psi_j/p_j\) 在 \(p_j\ge\epsilon\) 部分由 (5) 第三条与它一致接近，低于 \(\epsilon\) 部分按 (1) 控制。故可用 \(\psi/p\) 对 \(\nu_j\) 作弱星极限。这是先固定 a 再取 j 极限。

在 \(O_j\) 用两个 Dirichlet 问题作双线性配对，
\[
      \int \chi_a(p_j)(f/p)\,d\nu_j
                   = k^2\int\zeta U_j\psi_j + \int F_j\psi_j .
\]
左端与 \(\int(f/p)\,d\nu_j\) 的差至多 \(C_f|\nu_j|(\{p_j<2a\})\)。右端极限由 (6) 已知且与 a 无关。先令 j 趋无穷，再令 a 趋零，
\[
                  \int_O f\,dV=k^2\int_O\psi\,dV+\int F\psi.         \tag{7}
\]
特别取 \(f=-\Delta\varphi,\ \varphi\in C_c^\infty(O)\)，即得
\((-\Delta-k^2)V=F\) 于 O。由二节的外环收敛，V 在外环是 \(\zeta U\)。唯一延拓给 \(V=\zeta U\) 于全部 O。

现在右端的 V 在 O 有界，由 \(\bar I\) 与 \(\bar O\) 有正距。用零 Dirichlet 逆的对称性将 (7) 写成
\[
         \zeta U|_O=(-\Delta_O)^{-1}(k^2\zeta U|_O+F)
                    \in H^1_0(O).
\]
仍须恢复整个边界，不可从零迹直接断言任意闭集上的逐点零值。对任一 \(\varphi\in C_c^\infty(B_{2R}\setminus\bar I)\)，用 p 在 O 调和及上式的零迹给
\[
       \int U\varphi\,d\mu=-\int_B\nabla p\cdot\nabla(U\varphi)
              =-\int_O\nabla p\cdot\nabla((\zeta U|_O)\varphi)=0.
\]
中间用了 p 在 K 上梯度几乎处处为零，乘积只在测试支撑定义即可。由 U 连续和 \(\operatorname{supp}\mu=\partial K\)，定理得证。

## 五　从闭集到合法件

在 \(B\setminus\bar I\) 内，\(g=1_K\) 在 U 的每个非零室为常数，靠内领取一，靠外领取零。因此若 g 在每一点至多有一个无向局部 Fourier 非快速衰减方向，则[体积函数稿](wave-1392.md)第二、三节给一张包住 I 的光滑闭零面，构成精确同测外件。若 K 另含薄屏，只用体积指示时它可能被忽略，抽取一张光滑壁已足够。
