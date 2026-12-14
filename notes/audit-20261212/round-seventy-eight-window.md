# 第 78 轮补充 · 固定频率的分室谱窗与严格排除

本文是[高频分室论证](round-seventy-eight-chamber.md)的独立纸笔补充，未另送 Danus，未作 Lean 验证。固定任意 \(k>0\) 和任意一个实单位方向 \(d\)。所需的物理数据仅为一张**完整障碍物**的单波散射解在若干可见面上的法导。另一个障碍物只需提供几何。本文给出三种可直接反驳匹配的检验。

- 若可见法导在某室违反有限个 Green 读数的线性相容性，排除匹配。
- 若该室的隐藏面满足弱星形符号，一张二阶实矩阵必须严格正定，零特征值也足以排除。
- 对同侧任意有限个室，以可见法导计算谱窗维数的下界。若某个允许的截断域在这个闭窗中没有足够多的 Dirichlet 特征值，排除匹配。完整保留这些室时，填充体内部连通还能严格减小每个非零方向的残差上界。

不需要高频、支撑线、第一接触构造或法导增长假设。代价是窗口和矩阵都要按实际数据检验，不能预设一个指数窄窗必然收进每室两维。

## 1. 物理约定与分室

设 \(I,O\) 是不同的三维非空有界连通光滑声软障碍物，各自外域连通。设 \(G\) 是两闭体外的无界连通分支，\(K=\mathbb R^3\setminus G\)。假定物理壁在 \(\partial G\) 上的接触横截，没有共同暴露开片。取 **同一侧** \(I\)，选取
\[
 C\text{ 为 }\operatorname{int}K\setminus\overline I
       \text{ 的连通分支},\qquad
 H_C=\partial C\cap\partial I,\qquad P_C=\partial C\setminus H_C.
\]
下文只选 \(P_C\) 含非空相对开片的室。允许严格嵌套。横交时，接缝附近可将两壁展平为两坐标平面，\(G\) 是公共外部象限，\(C\) 在此为邻接象限。其余的室边界点在一个光滑面上。由此得到有界 Lipschitz 室和分片光滑边界，接缝不带额外面测度。可参见[第 31 轮的分室与实场推导](../../experiments/danus/signed-runs/round31-phase/902e6ecd2a0d4c4d.md)。两侧定义的室可能重叠，以下计数不把相反两侧直接相加。

以 \(e^{ikd\cdot x}\) 入射，用 \(U_D\) 表示障碍物 \(D\) 的 Dirichlet 总场，散射修正满足 Sommerfeld 出射条件。已知量取为
\[
 q_C=(\Re\partial_{\nu_O}U_O,\ \Im\partial_{\nu_O}U_O)^\top\big|_{P_C}.
\]
若两全角复远场相同，Rellich 引理和延拓给出 \(U_I=U_O\) 于 \(G\)。这不涉及任何有界公共外域内的场相等。令
\[
 u_C=(\Re U_I,\ \Im U_I)^\top|_C,\qquad w_C(a)=a^\top u_C,\quad a\in\mathbb R^2 .
\]
匹配时 \(w_C(a)\in H^1_0(C)\) 满足 \((\Delta+k^2)w_C=0\)，在 \(P_C\) 上有 \(\partial_{\nu_C}w_C=a^\top q_C\)，因为 \(\nu_C=\nu_O\)。在 \(H_C\) 的光滑部分 \(\nu_C=-\nu_I\)。这些解来自光滑物理场，逐面 Green 公式有效。对每个非零 \(a\)，\(w_C(a)\) 不能在室中任何开集消失，否则实关系延拓至 \(I\) 的整个连通外域，与无穷远的入射振荡矛盾。同理，\(a^\top q_C\) 不能在 \(P_C\) 的任一开片恒零，因为 \(U_O\) 已有零迹。

## 2. 单壁法导给出严格的室内质量下界

给每个室选有限个实函数 \(\phi_j\in C^\infty_c(\mathbb R^3\setminus H_C)\)，允许其穿过 \(P_C\)。定义
\[
 R_j=(\Delta+k^2)\phi_j|_C,\quad
 G_{ij}=\int_C R_iR_j,\qquad T_{j\alpha}=-\int_{P_C}\phi_j q_{C,\alpha}\,dS .
\]
第二 Green 公式给出
\[
 \int_C R_j w_C(a)=(Ta)_j. \tag{1}
\]
负号来自室内解的零迹。若 \(\operatorname{ran} T\not\subseteq\operatorname{ran}G\)，式 (1) 已经不可能。否则用 Moore–Penrose 逆记
\[
 A_C=T^\top G^\dagger T,\qquad M_C=\int_C u_Cu_C^\top .
\]
投影到 \(\operatorname{span}\{R_j\}\) 立即得到
\[
 M_C\succeq A_C. \tag{2}
\]
只要所有 \(R_j\) 在同一非空室内开集上均为零，就有 \(M_C\succ A_C\)，因为等号将迫使非零相位 \(w_C(a)\) 在这个开集上消失。若 \(H_C\ne\varnothing\)，有限组测试的支撑与 \(H_C\) 保持正距，故自动严格。若 \(H_C=\varnothing\)，可限制在 \(P_C\) 某小片的邻域中选测试。只要该片非空，取两个局部测试就能使 \(T\) 满列秩。否则面上两个实相位在该片分布意义下相关，与上节的 Cauchy 唯一性矛盾。若 \(R_j\) 只支于某个区域，(2) 中的左端还可以只积分该区域，此时不自动声称严格。

### 隐藏星形的固定频率排除

若有 \(x_0\in\mathbb R^3\) 使 \(h_I=(x-x_0)\cdot\nu_I\ge0\) 几乎处处成立于 \(H_C\)，记 \(h_C=(x-x_0)\cdot\nu_C\)。对实相位应用膨胀向量场的 Rellich 恒等式并极化，得
\[
 S_C:=\int_{P_C} h_C q_C q_C^\top\,dS
 =2k^2 M_C+\int_{H_C} h_I\,
  (\partial_{\nu_C}u_C)(\partial_{\nu_C}u_C)^\top\,dS .
 \tag{3}
\]
右端的加号来自隐藏面的法向反转。没有要求可见面上的 \(h_C\) 非负。因而若采用上面在同一开集上均为零的测试，必须有
\[
 \boxed{\ S_C-2k^2 A_C\succ0\ }. \tag{4}
\]
有任何一个非零实相位方向给出非正值，即可排除。第二种严格性来源是 \(h_I\) 在隐藏面某个光滑开片严格为正，此时 (3) 的末项也严格正定。若无隐藏面符号，不能丢掉末项。

## 3. 保留完整室的闭谱窗

取上述同侧的 \(h\) 个不同室，把每室两维系数独立列入 \(a=(a_C)_{C}\in\mathbb R^{2h}\)。这些独立系数仅用于在一个匹配的逻辑后果中计数，不代表可以分别选择入射波。取任意有界开集 \(B\) 包含所有选中室的闭包，\(\Omega=B\setminus\overline I\)，并令
\[
 W(a)=\sum_C 1_C w_C(a_C),\qquad L=\operatorname{diag}_C A_C,\qquad
 \mu(a)=\sum_C (a_C^\top q_C)\,dS|_{P_C}.
\]
由室内紧支逼近，\(W(a)\in H^1_0(\Omega)\)。在 \(\Omega\) 的弱方程中
\[
 (-\Delta-k^2)W(a)=\mu(a). \tag{5}
\]
对紧支测试先逐室分部积分，得到正号法导。隐藏面在 \(\overline I\) 上，测试为零，故这里没有隐藏面项。全空间零延拓的分布方程一般还有隐藏面项，不能把 (5) 当作全空间恒等式。

### 负范数及归一化

任取 \(\sigma>0\)，使用
\[
 \|v\|_{1,\sigma}^2=\int(|\nabla v|^2+\sigma^2|v|^2),\qquad
 \|F\|_{-1,\sigma}=\sup_{v\ne0}\frac{|\langle F,v\rangle|}{\|v\|_{1,\sigma}} .
\]
在 \(\Omega\) 上用 \(H^1_0(\Omega)\)，全空间用 \(H^1(\mathbb R^3)\)。零延拓等距，故全空间负范数控制域内负范数。光滑壁的迹估计保证上述面测度属于全空间 \(H^{-1}\)。令
\[
 Y_\sigma(x)=\frac{e^{-\sigma|x|}}{4\pi|x|},\qquad
 a^\top R a=\|\mu(a)\|_{-1,\sigma,\mathbb R^3}^2
 =\iint Y_\sigma(x-y)\,d\mu(a)(x)\,d\mu(a)(y).
 \tag{6}
\]
这是 \((-\Delta+\sigma^2)Y_\sigma=\delta_0\) 的能量等式。实 Gram 矩阵 \(R\) 必须保留不同室之间的交叉积分。

令 \(N_\Omega(k,\delta)\) 为 \(-\Delta_\Omega^{\rm Dir}\) 在闭窗 \([k^2-\delta,k^2+\delta]\) 中按重数计的特征值个数，\(\delta>0\) 取在特征值尺度。写
\[
 \rho=\frac{\sigma^2+k^2+\delta}{\delta^2},\qquad
 \boxed{\ N_\Omega(k,\delta)\ \ge\ n_{\ge0}(L-\rho R)\ }. \tag{7}
\]
这里 \(n_{\ge0}\) 计入零本征值。证明如下。若非零 \(a\) 的 \(W(a)\) 在闭窗上的投影为零，它在每个非零谱分量上都满足
\((\sigma^2+\lambda)/|\lambda-k^2|^2<\rho\)。
有界开集上的 Dirichlet 形式具有离散谱，即使人工边界不光滑也成立。按此谱展开，负范数平方为
\(\sum_\lambda |\lambda-k^2|^2 |W_\lambda|^2/(\lambda+\sigma^2)\)。
不同室内部不交且实相位独立，故 \(W(a)\ne0\)。于是
\[
 a^\top L a\le\|W(a)\|_2^2
 <\rho\|(-\Delta-k^2)W(a)\|_{-1,\sigma,\Omega}^2
 \le \rho a^\top R a.
\]
投影在 \(L-\rho R\) 的非负谱子空间上单射，得到 (7)。严格不等式依赖使用**闭**窗，改成开窗时不能照搬。

### 可严格减小残差的内体补偿

若 \(\operatorname{int}K\) 连通，则在任意小的固定开球 \(D_0\Subset I\) 中可以选择 \(2h\) 个实光滑紧支源 \(\zeta_j\)，使 (7) 可将 \(R\) 换为一个在**所有非零系数方向都严格更小**的矩阵。严格嵌套满足该连通性。

事实上 \(a\mapsto (Y_\sigma*\mu(a))|_{D_0}\) 单射。若该势在 \(D_0\) 消失，因源全在 \(\partial K\)，唯一延拓使势在 \(\operatorname{int}K\) 恒零。势属于全空间 \(H^1\)，从而在 \(\partial K\) 的迹为零。在 \(G\) 上测试其齐次修正 Helmholtz 方程得到零能量，可先用大球截断再由 \(H^1\) 收敛取极限。因此势处处为零，\(\mu(a)=0\)。各 \(P_C\) 的开面互不重叠，每一片上真实两相线性无关，故 \(a=0\)。

由有限维对偶性，可取上述源使
\[
 J_{j\alpha}=\int_{D_0}\zeta_j (Y_\sigma*\mu(e_\alpha))\,dx
\]
可逆。这里只用光滑测试，不能直接以三维点质量代入 \(H^{-1}\)。令 \(Z_{ij}=\langle\zeta_i,\zeta_j\rangle_{-1,\sigma,\mathbb R^3}\)，这是正定 Gram 矩阵。所有这些内体源在 \(\Omega\) 的测试上恒为零，因此不改变 (5)。在全空间把 \(\mu(a)\) 减去它对这些源的正交投影，给出可用矩阵
\[
 R_{\rm red}=R-J^\top Z^{-1}J\prec R. \tag{8}
\]
这严格缩小残差上界，但不保证非负惯性数每次都增加。若不假定 \(\operatorname{int} K\) 连通，任意有限组内体源仍给半正定改善，此时可使用伪逆，不能保证所有方向同时严格改善。

## 4. 只保留部分室时的有限数据恢复

若人工边界穿过原室，不能直接在 (5) 中删去被切掉的部分。下面给出一个不依赖高频弦集估计的定量替代。对每个室取开集 \(N_C\)，选实 \(\chi_C\in C^\infty_c(N_C)\)，在该室至少一块开集上不为零。现只要求 \(B\) 包含各 \(\operatorname{supp}\chi_C\)，允许 \(B\) 切过室。令
\[
 W_\chi(a)=\sum_C 1_C\chi_C w_C(a_C).
\]
仍有 \(W_\chi(a)\in H^1_0(\Omega)\)，且 \(a\mapsto W_\chi(a)\) 单射。若每个 \(\chi_C\) 在某块区域为一，可取第 2 节中 \(R_j\) 的室内支撑都落入该区域，得到 \(\|W_\chi(a)\|^2\ge a^\top L a\)。不具备这样的平台时也可用下文的恢复下界。

### 固定 \(k\) 的相对误差

记 \(\mathcal R_C=\{(\Delta+k^2)\phi|_C:\phi\in C^\infty_c(\mathbb R^3\setminus H_C;\mathbb R)\}\)。该空间在 \(L^2(C;\mathbb R)\) 中稠密。若 \(f\) 与它正交，则 \(f\) 的全空间零延拓在 \(\mathbb R^3\setminus H_C\) 上是分布解。它在一块 \(P_C\) 两侧的小球中解齐次方程，且在室外半边为零。由椭圆正则性和唯一延拓，它在连通室 \(C\) 上恒零。此处允许测试同时控制 \(P_C\) 上的值与导数，是稠密性的关键。若强制所有测试只支于室内，结论就不成立。

取长方盒 \(D_C\supset\overline C\)，用其归一化实 Dirichlet 基 \(e_j^{(C)}\)，特征值 \(\lambda_j^{(C)}\) 按重数升序排列。选择 \(m_C\) 个测试，使
\[
 \sum_{j=1}^{m_C}\|R_j-e_j^{(C)}|_C\|_{L^2(C)}^2\le\varepsilon_C^2,\qquad
 \beta_C^2=\varepsilon_C^2+
        k^2/\lambda_{m_C+1}^{(C)}<1 .
\]
这些近似测试不必局限于截断平台，下面的 \(T\) 按这组新测试重算。由 (1) 算出
\[
 \widetilde w_C(a_C)=\left.\sum_{j\le m_C}(Ta_C)_j e_j^{(C)}\right|_C,
 \qquad b_C=\frac{\beta_C}{1-\beta_C}.
\]
零延拓的 \(w_C\) 在盒中有 \(\|\nabla w_C\|_2^2=k^2\|w_C\|_2^2\)，故谱尾的平方范数至多 \(k^2\|w_C\|_2^2/\lambda_{m_C+1}^{(C)}\)。前 \(m_C\) 项的系数误差平方和至多 \(\varepsilon_C^2\|w_C\|_2^2\)。先在盒中合并正交误差，再限制回室，得
\[
 \|w_C-\widetilde w_C\|_2\le \beta_C\|w_C\|_2
                         \le b_C\|\widetilde w_C\|_2 . \tag{9}
\]
对固定 \(k\) 和任意目标小误差，可以先取足够多的盒模态再作足够准确的测试逼近。这是精确数据下的存在和误差结论，不提供逆问题的噪声稳定性。测试函数的范数可能很大。

### 截断后的矩阵

以下把 \(\widetilde w_C\) 从 \(C\) 零延拓。记
\[
 \widetilde W_\chi=\sum_C\chi_C\widetilde w_C,\qquad
 E_0(a)=\sum_C b_C^2\|\chi_C\|_\infty^2\|\widetilde w_C(a_C)\|_2^2 .
\]
由 (9) 和不同室内部不交，对任意 \(0<\theta<1\)，可用质量下界
\[
 a^\top L_\chi a=(1-\theta)\|\widetilde W_\chi(a)\|_2^2
                       -(\theta^{-1}-1)E_0(a)
   \le\|W_\chi(a)\|_2^2 . \tag{10}
\]
若已有平台上的 Bessel 下界，也可以用它代替 (10)。在全空间构造可计算的近似源
\[
 F_\chi(a)=\sum_C \big[
 \chi_C(a_C^\top q_C)\,dS|_{P_C}
 -2\operatorname{div}(\widetilde w_C\nabla\chi_C)
 +\widetilde w_C\Delta\chi_C\big].
\]
由乘积法则，在 \(\Omega\) 中将 \(\widetilde w_C\) 换成 \(w_C\) 就是 \((-\Delta-k^2)W_\chi\)。散度按分布解释，绝不对盒近似零延拓的跳跃作光滑假设。定义
\[
 E_1(a)=\sum_C b_C^2\big(4\|\nabla\chi_C\|_\infty^2+
     \sigma^{-2}\|\Delta\chi_C\|_\infty^2\big)\|\widetilde w_C(a_C)\|_2^2 .
\]
对测试 \(v\) 按 \((\nabla v,\sigma v)\) 作 Cauchy–Schwarz，再用各室内部不重叠，得残差与 \(F_\chi\) 的差在域内负范数下至多为 \(\sqrt{E_1(a)}\)。因此任意 \(t>0\) 均可取
\[
 a^\top R_\chi a=(1+t)\|F_\chi(a)\|_{-1,\sigma,\mathbb R^3}^2
                   +(1+t^{-1})E_1(a).
 \tag{11}
\]
式 (11) 第一项使用全空间分布的对偶范数，不能把含散度项的源当作普通面测度。若另取内体源作投影减除，仍给上界，但不沿用完整室的单射结论。

由第 3 节完全相同的闭窗投影论证，
\[
 \boxed{\quad N_\Omega(k,\delta)\ge n_{\ge0}(L_\chi-\rho R_\chi).\quad} \tag{12}
\]
没有丢掉人工切口的代价。若 \(\nabla\chi_C\) 穿过一个强场区域，即使 (9) 非常准确，(11) 的第一项也可能很大。

## 5. 如何使用及不能推出什么

在固定几何、频率和方向下，先检查 (1) 的相容性和有符号前提的 (4)。再任选 \(B,\delta,\sigma\)，完整室用 (7)、(8)，局部截断用 (12)。若左端有严格小于右端的可证谱计数上界，匹配不成立。矩阵和测试仅涉及几何、单壁 \(O\) 的真实法导以及辅助积分。具体例子的谱计数、积分和符号仍需各自的误差认证，数值近零本身不能当作等号。

与高频稿不同，本文没有证明对所有固定频率必存在使这些不等式失败的截断或测试。尤其在隐藏面无符号、截断源很大、谱窗中已有足够多模态时，本文不作排除。
