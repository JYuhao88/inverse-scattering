# 第 128 轮　第三谱端点迫使向内缩放漏出固定容量

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [第三谱端点及三室极限](round-125.md) · [带容量缺口的双指数估计](round-127.md)

## 1　全方向的几何排除

缩放到 \(k=1\)，固定有界光滑内外连通的 \(K\)，按重数计 \(\lambda_3(K)=1\)。容量用核 \(1/|x|\)，非闭集可取内容量。写
\[
 T_{o,\lambda,A}x=o+\lambda A(x-o),\qquad
 A=B Q B^{-1},\quad Q\in O(3),\quad \|B\|\,\|B^{-1}\|\le\kappa.
\]
**定理。** 任给 \(0<\lambda_0<1,\ 1\le\kappa<\infty\)，可取常数 \(c>0\) 和 \(K\) 的固定光滑法向图邻域，使以下断言成立。若邻域中的 \(L\) 容纳原题不同的同测对 \(I,O\)，\(O\not\subset I\)，则对每个 \(o\in\mathbb R^3\)、每个 \(\lambda_0\le\lambda<1\) 及每个上述 \(A\)，都有
\[
 \boxed{\quad
 \operatorname{cap}\big(T_{o,\lambda,A}\bar I\setminus\bar I\big)
 \ \ge c(1-\lambda) .
 \quad}                                                               \tag{1}
\]
方向可变，无例外轴，不要求 \(\operatorname{cap}(\bar L)-\operatorname{cap}(\bar I)\) 正下界，也不限制有界口袋。特别地，仅一次严格相似缩小后完全落入自身就足以排除，因而排除 \(I\) 关于任意可变点弱星形的情形，包括星心在壁上。这里的单次缩放倍率须有给定正下界，邻域依赖该下界。互不包含时两件各须满足 (1)，严格嵌套时只对内体。故该加厚容器内的弱星形类至多一件。这里没有断言严格嵌套时仅外体星形即有矛盾。

与[第 123 轮半球稿 §7](round-123-half.md)的差别包括容器的谱位置和件数。此处处理两件，容器可非解析。定理也排除在容量意义下仅有很小部分违反向内缩放包含的序列，即使这些部分分布在各个方向。

## 2　极限源的方向集

对任意紧集 \(C\) 和 \(T=T_{o,\lambda,A}\)，有
\[
 \operatorname{cap}(T^m C\setminus C)
 \le \kappa\sum_{l=0}^{m-1}\lambda^l\operatorname{cap}(TC\setminus C).
\]
确实左侧集合包含在 \(T^l(TC\setminus C)\) 的并中。因 \(A^l=B Q^l B^{-1}\)，距离及容量在 \(T^l\) 下的倍率介于 \(\lambda^l/\kappa\) 与 \(\kappa\lambda^l\) 之间，容量界由概率测度的 Newton 能量即得。用内容量时，各差集可由紧集递增穷尽，有限并的次可加性也可将任一试验概率测度按这些 Borel 集分摊后由能量定义得到。

若 (1) 失败，取 \(L_j\to K\) 使左边除以 \(1-\lambda_j\) 趋零。先将每个变换迭代到倍率首次不超过 \(1/2\)，新倍率在 \([\min(\lambda_0,1/4),1/2]\) 内，新差集容量趋零。重记新变换为 \(T_j=T_{o_j,\lambda_j,A_j}\)。归一化 \(\|B_j\|=1\)，则 \(\|B_j^{-1}\|\le\kappa\)，取子列有 \(\lambda_j\to\lambda\in(0,1),\ A_j\to A=BQB^{-1}\)，入射方向 \(d_j\to d\)，且 \(o_j\to o\in\mathbb R^3\) 或 \(|o_j|\to\infty\)。再用上式，对每个固定正整数 \(n\) 有
\[
       \operatorname{cap}(T_j^n\bar I_j\setminus\bar I_j)\to0 .
                                                                         \tag{2}
\]
以下述记号使用[第 125 轮 §§1、2、4.1](round-125.md)。\(G_j\) 是无界公共外域，\(H_j=\mathbb R^3\setminus G_j\)，
\(\Omega_j=\operatorname{int}H_j\setminus\bar I_j\)，\(U_j\) 为 \(I_j\) 实际总场向自身内补零，\(W_j=1_{G_j}U_j,\ F_j=U_j-W_j\)。\(F_j\) 的两实列在 \(H^1_0(\Omega_j)\) 上独立且为本征值一的模。\(W_j\) 在局部强 \(H^1\) 趋于 \(W\)，即 \(K\) 的实际总场 \(U_K^d\) 向内补零。全程没有在口袋内认同两件的场。

记 \(r_j=1-\lambda_3(L_j)>0,\ \delta_j=1-\lambda_1(\Omega_j)>0\)，丢弃有限项使 \(\Omega_j\) 连通。\(f_j,g_j\) 是两实列的任一质量正交归一基，\(\psi_j\) 是正单位首模。按所引第 125 轮 (1)–(2)，可取
\[
 z_j=a_j f_j+b_j g_j+c_j\psi_j,\quad \|z_j\|_2=1,\qquad
 \delta_j c_j^2\le r_j,\qquad \|z_j-p_j\|_{H^1}\le C\sqrt{r_j},
                                                                         \tag{3}
\]
其中 \(p_j\) 为 \(L_j\) 第三模至一所在极限簇末端的投影。拉回后 \(p_j\) 光滑收敛到非零全域 Dirichlet 模 \(h\in E=\ker(-\Delta_K-1)\)，补零后 \(z_j\to h\) 强 \(H^1\)。对每个紧集 \(Q\subset K\cap\{h\ne0\}\) 有
\[
                      \operatorname{cap}(\bar I_j\cap Q)\le C_Q r_j .     \tag{4}
\]
确实用 \(\Omega_j\) 内光滑紧支函数逼近 \(z_j\) 到误差 \(\sqrt{r_j}\)，从 \(p_j\) 减去该函数，除以 \(p_j\) 再乘以 \(Q\) 附近等于一的固定截断，得到容量测试。截断支撑在 \(|p_j|\) 一致远离零的区内。

若 \(|o_j|\to\infty\)，因 \(\|(\mathrm{Id}-\lambda_j A_j)^{-1}\|\le2\kappa\)，整个 \(T_j\bar I_j\) 趋于无穷远，(2) 和容量下界给 \(\operatorname{cap}(\bar I_j)\to0\)。此时直接置 \(S=\varnothing\)，后文径向投影用任一固定中心 \(o\)。若 \(o_j\to o\)，用极限变换 \(T\) 置
\[
 Z=\partial K\ \cup\ \{x\in K:h(x)=0\},\qquad
 S=\{x\in\bar K:T^nx\in Z\ \text{对所有 }n\ge1\}.
                                                                         \tag{5}
\]
若 \(o\notin\bar K\) 则同样 \(S=\varnothing\)，因为每个轨道都收敛到 \(o\)。若 \(x\notin S\)，则某个闭球 \(Q_x\) 以 \(x\) 为内点，满足
\(\operatorname{cap}(\bar I_j\cap Q_x)\to0\)。在 \(\bar K\) 外结论显然。否则由 \(Z\) 闭，可固定 \(n\)，令整个 \(T_j^n Q_x\) 留在 \(K\cap\{h\ne0\}\) 或 \(\mathbb R^3\setminus\bar K\) 的某个固定紧集。像中属于 \(\bar I_j\) 的部分由 (4) 或外部空集处理，其余来自 \(\bar I_j\cap Q_x\) 的部分由 (2) 处理。容量在此变换下的倍率至少为 \(\lambda_j^n/\kappa\to\lambda^n/\kappa>0\)。

故任意局部弱 \(H^1\) 收敛的 \(U_j\) 的常数倍，其极限 \(V\) 都满足
\[
                     \operatorname{supp}(\Delta+1)V\subset S.              \tag{6}
\]
在小球内给紧支测试乘以一减去 \(\bar I_j\cap Q_x\) 上等于一的截断，截断可在 \([0,1]\) 内取值，局部 \(H^1\) 范数趋零，用真实外域方程即得。相同结论适用于实相。

关键是从 \(o\) 看，\(S\setminus\{o\}\) 仅占球面零测方向。只须处理 \(S\ne\varnothing\)，此时 \(o\in\bar K\)。取 \(h\) 在 \(o\) 的首个非零 Taylor 齐次多项式 \(P_m\)。若 \(o\) 在壁上，使用内侧光滑延拓的有限阶展开，有限消失阶由[第 125 轮 §3](round-125.md)所用的边界唯一延拓给出。若 \(h(o)\ne0\) 就取 \(m=0\)。由正交群紧性，有 \(n_l\to\infty\) 使 \(Q^{n_l}\to\mathrm{Id}\)，因而 \(A^{n_l}\to\mathrm{Id}\)，例如从同一收敛幂子列取趋于无穷的指标差。对 \(x\in S\)，全体 \(o+\lambda^n A^n(x-o)\) 在 \(Z\)，将展开除以 \(\lambda^{mn}\) 后沿 \(n_l\) 取极限，得
\[
                              P_m(x-o)=0 .
\]
非零齐次多项式在单位球面的零集面积为零，得证。

## 3　两相有界，至少一相在内侧为全域模

必有 \(\|F_j\|_2=O(1)\)。否则除 \(U_j\) 以趋于无穷的这个范数。由于 \(F_j\) 的梯度和质量范数相等，且 \(F_j\) 支于共同紧集，极限 \(V\) 在 \(K\) 内质量范数一，外部为零。由 (6)，沿每条不碰 \(S\) 的开射线，都可从无穷远所在分支唯一延拓得零。故 \(V=0\) 几乎处处，矛盾。这里不需移动域上一致的外场估计来控制 \(U_j\) 本身。

取弱极限 \(\widetilde U\) 于局部 \(H^1\)，在 \(K\) 外等于 \(U_K^d\)。写 \(\Gamma=\partial K\)，\(X=x-o\)，\(\nu\) 指向 \(K\) 外。在 \(X\cdot\nu\ne0\) 的壁片，径向投影为局部微分同胚，因而 \(S\) 在此处面积零。满足 \(X\cdot\nu>0\) 的开片由散度定理存在，其中 \(\partial_\nu h\ne0\) 的点稠密，由边界唯一延拓即知。故可取同时满足这两个严格不等式且不在 \(S\) 的正规点。

若 \(\delta_j\to0\)，第 125 轮 §2 给出三室及 \(f_j,g_j\) 的强极限。它们在每室各为 \(h\) 的常倍数。实际两相在这两列上的系数已知有界，故在上述一个正规点内侧的小片上，\(\widetilde U\) 的实虚两列至多秩一。因 (6) 可跨壁，某个非零实组合在整个外部为零，与无穷远的实行波相加 \(O(1/|x|)\) 矛盾。

剩下 \(\inf_j\delta_j>0\) 的子列。(3) 给 \(c_j\to0\)，故
\[
 \frac{a_j f_j+b_jg_j}{\sqrt{1-c_j^2}}
       =\frac{\Re(\beta_j F_j)}{M_j}\longrightarrow h,\qquad
 |\beta_j|=1,\quad M_j=\|\Re(\beta_j F_j)\|_2\to M<\infty ,
\]
其中取 \(\beta_j\to\beta\)。于是
\[
             u=\Re(\beta\widetilde U)
         =\begin{cases}Mh&\text{在 }K,\\
                         \Re(\beta U_K^d)&\text{在 }\mathbb R^3\setminus\bar K .
           \end{cases}                                                  \tag{7}
\]
同一跨壁论证给 \(M>0\)。\(u\) 两侧光滑到壁，迹为零，故 \(\sigma=(\Delta+1)u\) 是 \(\Gamma\) 上的光滑密度乘面元。(6) 及前述稠密性给出这个密度在所有 \(X\cdot\nu\ne0\) 的点为零。不能只凭稠密性把结论扩大到整壁，光滑壁完全可能含有径向切片。

## 4　仅切向处有跳差时的径向解析性

**引理。** 若全空间分片光滑到紧光滑壁的函数 \(u\) 在两侧解 \((\Delta+1)u=0\)，壁上两侧零迹，且法导跳差仅支于 \(X\cdot\nu=0\)，则 \((\Delta+1)u=0\) 于全空间。

记 \(D=X\cdot\nabla,\ u_n=D^nu\)。跳差非零的相对开集上 \(X\) 处处切壁，故 \(u_n\) 两侧迹由归纳全为零，由连续性在跳差支撑上仍然如此。在其余点 \(u\) 本已跨壁解方程。因而每个 \(u_n\) 都是局部 \(H^1\)，分片导数也就是分布意义的迭代导数。由 \(\Delta D=(D+2)\Delta\)，两侧分别有
\[
        (\Delta+1)u_n=-\sum_{l<n}\binom nl 2^{n-l}u_l .
\]
用截断平方乘 \(\bar u_n\) 作测试时，界面项恒为零，因为跳差支撑外光滑跨壁，支撑上测试值为零。

固定 \(R>1\)，写 \(A_n(t)=\|u_n\|_{H^1(B_t(o))}\)。对 \(R-1\le t<t'<R,\ n\ge1\)，Caccioppoli 估计和 \(\|u_n\|_{L^2(B_{t'})}\le R A_{n-1}(t')\) 给
\[
 A_n(t)\le C_R\left[(t'-t)^{-1}A_{n-1}(t')
               +\sum_{l<n}\binom nl 2^{n-l} A_l(t')\right].
\]
令 \(t'=t+(R-t)/(n+1)\)，归纳得
\[
                   A_n(t)\le A_0(R)\, B^n n!/(R-t)^n .
\]
确实除以目标右边，首项至多 \(2e C_R/B\)，余项和至多 \(e C_R(e^{2/B}-1)\)，取 \(B\) 充分大即可。

于是 \(s\mapsto u(o+e^s(x-o))\) 在局部 \(L^2_x\) 实解析。其各阶分布导数为 \(u_n\) 的相同拉回，在 \(L^2\) 连续，任一紧的参数区间及有界空间球所需的阶乘界只须放大固定的 \(R\)。再施加 \(e^{-2s}\Delta_x+1\)，得到 \(\sigma(o+e^s(x-o))\) 与任意紧支测试的配对也是实解析的。测试若避开 \(o\)，因 \(\sigma\) 紧支，\(s\) 充分大时配对为零，故 \(s=0\) 时也为零。这样 \(\sigma\) 至多支在一点，而它是光滑面密度，必为零。引理得证。

## 5　另一相留下的平面源

由引理，(7) 是整空间实解析解。写
\[
           (\Delta+1)(\beta\widetilde U)=i\tau ,
\]
其中 \(\tau\) 实、紧支，属于 \(H^{-1}\)。对 \(x\in\operatorname{supp}\tau\setminus\{o\}\) 及 \(\xi=x-o\)，由 (5)–(7)，\(u(o+\lambda^n A^n\xi)=0\) 对每个正整数 \(n\) 成立。写 \(P_l^u\) 为 \(u\) 在 \(o\) 的第 \(l\) 次 Taylor 齐次项。对每个固定的非负整数 \(a\)，用 \(n=n_j+a\) 及 §2 的 \(A^{n_j}\to\mathrm{Id}\) 归纳得
\[
                    P_l^u(A^a\xi)=0\qquad(l,a\ge0).
\]
确实常数项由取极限得到。若所有低阶项已在每个 \(A^a\xi\) 上为零，则在 \(A^n\xi\) 上它们逐项消失，将展开除以 \(\lambda^{nl}\) 后再取极限即可。故 \(u\) 在过 \(o,x\) 的直线上恒零。沿线走向无穷远，利用外侧
\[
                  u(x)=\Re(\beta e^{id\cdot x})+O(1/|x|)
\]
得 \(d\cdot(x-o)=0,\ \Re(\beta e^{id\cdot o})=0\)。若 \(\tau\) 仅支在一点，它作为 \(H^{-1}\) 分布为零。否则它支于同一平面，且 \(u\) 与实入射相在其支撑上都为零。

散射修正出射，故用自由空间核有
\[
 \beta\widetilde U=\beta e^{id\cdot x}
       -i\,\frac{e^{i|\cdot|}}{4\pi|\cdot|}*\tau,\qquad
 u-\Re(\beta e^{id\cdot x})=\frac1{4\pi}\operatorname{sinc}(|\cdot|)*\tau .
\]
左边的光滑实函数与 \(\tau\) 配对为零。确实先乘固定紧支截断，再截去支撑的 \(\epsilon\) 邻域，误差在 \(H^1\) 趋零，因为该函数在邻域内为 \(O(\epsilon)\)，而支撑体积为零。因此由球面平面波平均恒等式
\[
        0=\langle\tau,u-\Re(\beta e^{id\cdot x})\rangle
          =\frac1{16\pi^2}\int_{\mathbb S^2}|\widehat\tau(\omega)|^2\,d\omega .
\]
这使复场的整个远幅为零，Rellich 及外域唯一延拓给 \(U_K^d=e^{id\cdot x}\)，违反零迹。至此证明 (1)。只在最后使用单束平面波沿无限直线的相位，以及实源乘 \(i\) 的出射核实部。普通两条中性实列不能代替这些输入。

## 6　另一条无容量缺口的厚度限制

本节独立于缩放假设。保留 §1 的容器和标签，置 \(r=1-\lambda_3(L)>0\)，以 \(\rho(I)\) 表示在每个壁点均可放入的内切球半径的上确界。固定 \(0<\zeta<|\partial K|/2\)，令 \(n=\dim E\)。可去掉至多 \(\lfloor 8n|\partial K|/\zeta\rfloor\) 条无向轴，在剩余方向的任意固定紧集上，取充分小的固定容器邻域，有
\[
 \boxed{\qquad \rho(I)\le Cr,\qquad
    \big|\{x\in\partial L:\operatorname{dist}(x,\bar I)>Cr\}\big|\le\zeta .
       \qquad}                                                        \tag{8}
\]
解析容器至多去掉 \(n\) 条轴。互不包含时即使两件容量都趋于容器容量，除去面积至多 \(2\zeta\) 的部分，壁上每点也必须同时离两件都在 \(Cr\) 内。这里没有把两体在近壁处的份额相加成一。

**选轴。** 令 \(q_d=\partial_\nu U_K^d\)，用实虚两坐标表示。去掉存在代表 \(d\)、非零实向量 \(B\) 和 \(p\in E\)，使 \(B\cdot q_d=\partial_\nu p\) 的集合面积至少 \(\zeta/8\) 的轴。按[第 125 轮 §5.3](round-125.md)的重数论证，任何 \(n+1\) 条不同轴的匹配集没有正面积公共交。否则依 \(p\) 的线性关系合并，外部实组合的零迹和法导在正面积集同时为零，由密度点全阶平坦、边界唯一延拓和不同轴的远区频率独立性得矛盾。积分即得轴数。解析时一个匹配关系已延及整壁，用相同的线性关系即得更强计数。单个非零全域模或外场非零实相的法导零集均为零面积。

**沿序列选片。** 取任一 \(L_j\to K\) 的候选序列，用 §2 的 (3)，不假设 (2)。取方向极限。下文在有限个正则壁片上取固定厚的内外盒，允许略缩，沿法向图移到 \(\partial L_j\)。所谓正则指 \(\partial_\nu h\ne0\)。每个这样的盒内侧有 \(|p_j|\ge c s\)，\(s\) 是内法向深度。因 \(z_j\) 在 \(G_j\cap L_j\) 上为零，壁距 Hardy 不等式和 (3) 给出 \(|G_j\cap L_j\cap\text{盒}|\le Cr_j\)。由[第 127 轮 §3](round-127.md)，在较小盒上有外侧 \(C^{1,\sigma}\) 一致有界的 \(Z_j\)，于 \(\partial L_j\) 零迹并往内补零，外侧拉回 \(C^1\) 趋于 \(U_K^d\)，且
\[
                \int_{\text{盒}}|\nabla(W_j-Z_j)|^2\le Cr_j .
                                                                         \tag{9}
\]
所引证明只用刚得的局部体积界和共同外场的有界性与收敛，不用容量缺口。

分两种子列讨论。先设 \(\delta_j/r_j\to\infty\)，故 \(c_j=o(1)\)。取 §3 的真实单位质量列
\[
   y_j=(z_j-c_j\psi_j)/\sqrt{1-c_j^2}=b'_j\cdot F_j/M_j ,
   \qquad |b'_j|=1,\qquad M_j=\|b'_j\cdot F_j\|_2 .
\]
这里 \(M_j\) 未必有界。令
\[
    (\alpha_j,B_j)=(M_j,b'_j)/\sqrt{1+M_j^2}\to(\alpha,B),\qquad
    V_j=B_j\cdot U_j=\alpha_j y_j+B_j\cdot W_j .
\]
在任一正则盒内，此真实物理相可与两侧零迹函数
\[
                 \alpha_j p_j/\sqrt{1-c_j^2}+B_j\cdot Z_j
                                                                         \tag{10}
\]
比较。除 \(c_j\psi_j\) 项外，误差的梯度平方积分为 \(O(r_j)\)。若直接以全域能量估计这项会损失所需尺度。实际在每个以壁点为心、半径 \(R\) 充分小的球上，有
\[
       0\le\psi_j\le C R,\qquad \int_{B_R}|\nabla\psi_j|^2\le C R^3 .
                                                                         \tag{11}
\]
因正首模补零满足 \((\Delta+1)\psi_j\ge0\)，固定半径的升维次平均给统一上界。又 \(-\Delta\psi_j\le C\)，与 \(L_j\) 上零边值、右端常数 \(C\) 的 Poisson 解比较得壁距上界。对实际首模作 \(B_{2R}\) 内的截断能量测试即得第二式。故任意壁球上这一项相对于一次尺度都是 \(o(1)\)。

再设 \(\delta_j=O(r_j)\)。[第 125 轮 §2](round-125.md)给三室及正单位室模 \(e_i\)。写
\[
      (\psi_j,f_j,g_j)^\top\longrightarrow
           \sum_{i=1}^3 (a_i^*,v_i)^\top e_i,\qquad v_i\in\mathbb R^2 ,
\]
三向量正交归一。若这里有三室，则必 \(\lambda_2(K)<1\)，因为第二模只有两个符号室。按[第 125 轮三室稿 §2 式 (6)](round-125-three.md)，在每个邻接第 \(i\) 室的正则盒上，\((f_j,g_j)\) 距某个常向量乘以 \(p_j\) 的 \(H^1\) 误差为 \(O(\sqrt{r_j})\)，常向量趋于 \(v_i\) 除以 \(h/e_i\) 在该室的常值。对 \(v_i\ne0\) 的室，取 \(y_j\) 为 \(f_j,g_j\) 的固定单位实组合，系数向量不正交于 \(v_i\)。用上段相同的 \(M_j,\alpha_j,B_j,V_j\) 归一化。此时 (10) 的第一项换成 \(\alpha_j k_{ij}p_j\)，\(k_{ij}\to k_i\ne0\)，没有 (11) 的余项。各室的组合和极限可不同，同一室只选一次。

至多有一个室 \(v_i=0\)。若有，重排为第三室，则 \(\psi_j\to e_3\)，旋转后 \(f_j\to e_1,\ g_j\to e_2\)。取 \(y_j=(f_j+g_j)/\sqrt2\)，\(\ell_j=\|y_j^-\|_2>0,\ t_j=y_j^-/\ell_j\)，写 \(y_j=D'_j\cdot F_j\)。按[三室稿 §5.1](round-125-three.md)，\(t_j\to e_3\)，且在邻第三室的正则盒
\[
   \|t_j-k_{3j}p_j\|_{H^1}\le C\sqrt{r_j},\quad
           k_{3j}\to k_3\ne0,\qquad |\{y_j>0\}\cap\text{盒}|\le Cr_j .
\]
这里只需那一节的谱投影和 Hardy 步骤，均不用平衡势正迹集。具体地，\(t_j\) 质量及能量均为一，第四模起有统一隙，投影至前三模的 \(H^1\) 误差 \(O(\sqrt{\delta_j})\)。极限与 \(e_1+e_2\) 正交且非负，必为 \(e_3\)，再用三列的盒内近似和 \(t_j\) 在正集取零即得。令
\[
 s_j=\ell_j+|D'_j|,\qquad
 (\alpha_j,B_j)=(\ell_j,D'_j)/s_j\to(\alpha,B),\qquad
 V_j=B_j\cdot U_j=y_j^+/s_j-\alpha_j t_j+B_j\cdot W_j .
\]
与 \(-\alpha_j k_{3j}p_j+B_j\cdot Z_j\) 比较时，要保留可能无界的正项。

**小球检验。** 上述每一室的内外比较函数，在壁上的极限法导差均为
\[
              A_0\partial_\nu h-B\cdot q_d,\qquad |A_0|+|B|>0 ,
\]
其中第一种子列全壁只有同一组系数。由选轴规则，去掉至多三份面积各小于 \(\zeta/8\) 的集合后，几乎处处为正则点且法导差非零。取有限个略缩后仍覆盖除面积小于 \(\zeta/2\) 以外部分的片，使各自的法导差绝对值有正下界。可先在各室的开好集内取紧子集再取有限覆盖，所有比较估计在较大的盒上成立。

每片上记 \(E_j\) 为前述 \(O(r_j)\) 的内外梯度平方误差密度之和，加上 \(G_j\cap L_j\) 的指示函数，在第三室特殊情形再加 \(\{y_j>0\}\) 的指示函数。(11) 项单独处理。存在 \(\epsilon,R_0>0\) 使充分晚的项对每个片上中心、每个 \(0<R<R_0\) 成立
\[
 B_R(x)\cap\bar I_j=\varnothing
     \quad\Longrightarrow\quad
            \int_{B_R(x)} E_j\ge\epsilon R^3 .                        \tag{12}
\]
在不含特殊正项的各片，左边甚至可以换为
\(\operatorname{cap}(\bar I_j\cap\bar B_R(x))\le\epsilon R\)。

事实上若否，取 \(R\to0\) 且右侧归一误差趋零。把 \(V_j\) 放到单位球上并除以 \(R\)。内侧误差在外侧为零，外侧误差 \(W_j-Z_j\) 在内侧除 \(G_j\) 外为零，由固定比例零集 Poincaré 及 (11)，没有特殊正项时，场在 \(H^1\) 上趋近于两个半球的分片一次函数。孔的相对容量趋零即得此极限调和，和两个法导不同矛盾。若有特殊正项而球内无孔，则照[第 127 轮 §4](round-127.md)，负部二范数有界，外半球小固定球内值有界。次平均给内缩球统一下界，再对升维调和函数加常数用 Harnack，得中心小球双侧界。故在该小球可取调和极限。特殊正项只支在体积趋零的集合上，依测度极限仍是两法导不同的分片一次函数，矛盾。后一步不能直接套用到低容量但有孔的球。

因此在没有特殊正项的片上，任取 \(R<R_0\)，相对容量小于 \(\epsilon\) 的中心面积至多 \(Cr_j/R\)，由 (12) 积分和球帽面积界即得。在所有所选片上则取 \(R\) 为离壁距离一半与 \(R_0/2\) 的较小值，用不交球五倍覆盖如第 127 轮 (8)，得
\[
              \int_{\text{所选片之并}}\operatorname{dist}(x,\bar I_j)
                      \,dS_x\le Cr_j .
\]
拉回面积误差趋零，增大常数即得 (8) 第二式。

最后在一张固定正则小片上取面积下界固定为正、离 \(\bar I_j\) 至多 \(Cr_j\) 的中心。若 \(\rho(I_j)/r_j\to\infty\)，令 \(u_j^*=\min(\rho(I_j)/2,u_0^*)\)，其中 \(u_0^*\) 足够小。在各中心最近的 \(\partial I_j\) 点放入半径 \(u_j^*\) 的内切球。取相隔 \(6u_j^*\) 的极大中心组，至少有 \(c/(u_j^*)^2\) 个，内切球两两不交。它们留在 \(|\nabla p_j|\ge c\) 的内盒，故
\[
                c u_j^*\le\int_{I_j}|\nabla p_j|^2\le Cr_j ,
\]
最后一步由 (3) 和 \(z_j=0\) 于 \(I_j\)，矛盾。上述任意序列均可抽出子列得到固定常数，若 (8) 无统一常数则先令违例所需常数趋于无穷即可反证。这里未对容量饱和时的共振放大给出[第 127 轮](round-127.md)的双指数结论。

## 7　留待下一轮核验的异速伸缩

可试将 (1) 的线性部分换成 \(B\operatorname{diag}(\lambda^{a_i})Q B^{-1}\)，其中正权 \(a_i\) 一致有上下界，\(Q\) 只在同权块内正交混合。取 \(D_0=B\operatorname{diag}(a_i)B^{-1}\)。设想按权取最低 Taylor 项，使极限源落在沿流 \(o+e^{sD_0}(x-o)\) 不变的代数零集。§4 需要重作，拉回方程的主系数变成 \(e^{-sD_0}e^{-sD_0^\top}\)。应核验参数求导后能否在分片弱式中只保留低阶列的一阶导数，用同一零迹消去界面项并保住阶乘界。若整解沿流为零，再考察远区入射相位的有限个实指数项能否仍将剩余源压到平面。本轮未把异速情形列入定理。
