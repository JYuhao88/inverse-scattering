# 第 1490 轮　未知外件的闭包充要条件，真实节点域的连通填充

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [移动低模及正向](end-1489.md) · [互补弧](operator-1488.md) · [内端复核](reviewop-1488.md)

**纸笔候选，待反查。** 在上一轮的辅助条件下，给出未知外件闭包的反向及完整判别。即使真实节点分区有内裂面和相切点，也可使光滑外件、外域都连通，原列和所需根一起逼近。构造还能使每一固定编号的低谱收敛。填洞可能使实体大幅扩张，证明中用真总场的极限防止它吞没应保留的开流体。全篇只判闭包，绝不从中推出存在不同合法同测件。

## 一　固定几何的判别

沿用 [1489 第一节](end-1489.md) 的 \(k,I\Subset D\Subset B,d,x,\theta,\Omega=B\setminus\bar D,Q,P,U,g_I\) 和原列 \(a_X=F_X\delta_d\)。要求 \(P>0\) 且
\[
                    R=\langle g_I,T_{\pi-\theta}(U)g_I\rangle\le0 .
\]
P 零已经由 [1489 (2)](end-1489.md) 判定。以下 \(\lambda_j\) 按 Dirichlet 型递增计重，亦可直接按指定的闭子空间在体二范数下取极小极大值。只问
\[
 \exists\ D\Subset O_n\Subset B\ \text{合法光滑},\qquad
 \|a_{O_n}-a_I\|_2\to0,\qquad
           \limsup_n\lambda_P(O_n\setminus\bar D)\le k^2 .           \tag{1}
\]

**充要条件。** 必须有 \(R=0,\ N_{\le}(\Omega)=P\)，并且以下至少一条成立。反过来这些条件也充分。

1. \(a_I=a_B,\ \lambda_P(\Omega)=k^2\)。
2. \((U-1)g_I=0\)。于是 \(r=u_D(g_I)\) 等于 \(u_I(g_I)\) 于 D 外，为非平凡实场。取 \(S\) 为 D 外 \(\{r\ne0\}\) 所有不遇 \(\mathbb R^3\setminus\bar B\) 的开分量之并。置
   \[
      Y=\mathbb R^3\setminus(\bar D\cup\bar S),\qquad
      H_S=\{h\in H^1_0(\Omega):h=0\ \text{a.e. 于 }\Omega\setminus S\}.
   \]
   还要求 S 非空，\(u_I(\delta_d)=0\) 于 \(\partial Y\)，且 \(\lambda_P(H_S)\le k^2\)。

这里 \(\partial Y\) 在真实内件 I 的解析外域中，直接使用原束的完整复零值。\(H_S\) 不应任意替换成 \(H^1_0(S)\)。两个选中分量之间的内部节点面可能支持非零的同一份一阶迹。

**附加刚性。** 每一条 (1) 的列都需
\[
                     \lambda_P(O_n\setminus\bar D)\to k^2 .          \tag{2}
\]
故对任何 \(\eta>0\)，甚至不查两条判别分支，在 \(\lambda_P(O\setminus\bar D)\le k^2-\eta\) 的全部外件上即有统一正远幅间隙。此处为固定 I、D、B、d 和辅助角。若指定 P 个低模吃满指标，不能在严格低谱内部以任意粗外件趋近指定列。

## 二　必需性与端点

[1489 第二、三节](end-1489.md) 给 \(R=0,\ N_{\le}(\Omega)=P\) 和第一种可能，或者给第二种可能的等场实相。在后者，[1489 第四节](end-1489.md) 的 E 位于 \(H_S\)，维数 P 且能量非正。全场弱极限在 D 内零、B 外等于 \(u_I(\delta_d)\)，在 \(\Omega\) 内由该文 (8) 给定。因此
\[
                     W_*=\mathbf1_Y u_I(\delta_d)
                           \quad\in H^1_{\rm loc}(\mathbb R^3) .      \tag{3}
\]
在 D 附近此记号总是在 Y 外置零。事实上 S 位于 \(\Omega\) 内，且 D 外的 \(\partial S\) 只能落在实解析函数 r 的零集上，三维体积零。若 \(\partial Y\) 某处 \(u_I(\delta_d)\ne0\)，在小球中除掉这个非零光滑因子，得到一阶的 Y 指示函数，故几乎处处常数。每个这样的球中都有 Y 的开部，亦有 \(D\cup S\) 的开部，矛盾。反过来，\(\partial Y\) 上真实零值保证 (3)，因解析场在 \(\bar Y\) 附近局部 Lipschitz，跨边界可取线段上第一次触壁的零值。

第二种情形中 \(r_S=\mathbf1_S r\) 是 \(H_S\) 的非零临界模。确实 S 边界上 r 零，包含可能与 B 壁相遇处。以小高度截断即可得 \(r_S\in H^1_0(\Omega)\)。对 \(h\in H_S\)，梯度也在 S 外几乎处处为零，故在 r 的方程中测 h，恰给 \(r_S\) 的弱本征方程。于是
\[
                  \lambda_P(H_S)=k^2 .
\]
因为若严格小于，再加此临界模就违反 \(N_{\le}(\Omega)=P\)。第一种情形 (2) 由域单调性直接得到。第二种取 \(\lambda_P(O_n\setminus\bar D)\) 下极限的子列，重新作 1489 的提取。若此时进入第一种同样结束。否则 P 个极限模仍在 \(H_S\) 中，任一归一组合的 Rayleigh 商由弱下半连续性至多该下极限。得 (2)。

## 三　保持所有低模的光滑近似

若判别第 1 条成立，直接取 B 内平行小退缩的 \(O_n\)。远幅由固定光滑边界摄动收敛，根由固定编号的有限维紧支测试逼近和域单调性收敛。以下证第 2 条。

取 \(R_0\) 足够大使 \(\bar B\Subset L=B_{R_0}\)。用两个固定空间
\[
     \mathcal V=\{u\in H^1(L):u=0\ \text{a.e. 于 }D\cup S\},
                        \qquad H_S\subset H^1_0(\Omega).
\]
先造光滑连通开体 \(J_n\Subset B\)，\(D\Subset J_n\)，暂许 \(J_n\) 有洞。要求

* \(\mathcal V_n=\{u\in H^1(L):u=0\ \text{a.e. 于 }J_n\}\) 收敛到 \(\mathcal V\)，即有界列的弱极限在 \(\mathcal V\) 内，且每个 \(\mathcal V\) 元可由 \(\mathcal V_n\) 元强一阶逼近。
* 每个 \(H_S\) 元均可在 \(H^1_0(J_n\setminus\bar D)\) 中强一阶逼近，按零延拓比较。

在 \(H_S\) 的实部子空间取一阶单位球内序列 \(h_j\)，其张成在该实空间稠密，第一项为归一 \(r_S\)。复元的逼近再分别处理两个实分量。用
\[
                E=(2^{-j}h_j)_{j\ge1}\in H^1_0(\Omega,\ell^2).
\]
其模在 S 上正，在其余部分几乎处处零。取前 n 项的光滑紧支近似 \(G_n\)，末尾补零，使 \(\|G_n-E\|_{H^1}\le C2^{-n}\)。记 \(b_n=|G_n|\)，取 \(1/n<\tau_n<2/n\) 使 \(2\tau_n\) 为 \(b_n\) 正则值。则
\[
                     K_n=\{b_n\ge 2\tau_n\}\Subset\Omega
\]
为有限个光滑紧域之并。可略去起初的空项。几乎处处 \(b_n\to |E|\) 且 \(K_n\) 最终覆盖每个这样的 S 点。软截断
\[
                  G_n^*=(1-3\tau_n/b_n)_+G_n
\]
在零点置零，强一阶趋于 E，并且支在 \(K_n^\circ\) 的紧子集中。为证收敛，截断向量映射的导数范数至多一，在 \(E\ne0\) 处代入 \(G_n\) 后趋于恒等算子。在 \(E=0\) 处 \(\nabla E=0\) 几乎处处。以此估计导数作用于 \(\nabla E\)，其余由强一阶误差控制。可把 \(3\tau_n\) 同时取成正则值。零阶误差至多固定体积因子乘 \(3\tau_n\)。故每一固定 \(h_j\) 可由相应坐标逼近，再取有限组合及对角即可。

令 \(D_s=\{\operatorname{dist}(X,\bar D)<s\}\)，选 \(\sigma_n\downarrow0\) 使 \(\overline{D_{2\sigma_n}}\Subset B\) 且为光滑平行体。在 B 中用有限条紧折线连接 \(K_n\) 各块和 \(\overline{D_{\sigma_n}}\)，折线并记 \(\Gamma_n\)。有 \(0\le\zeta_n\le1\)，在 \(\Gamma_n\) 的开邻域 \(T_n\) 为一，支于 B，且 \(\|\zeta_n\|_{H^1(L)}<1/n\)。确实每一固定线段在距离 \(\epsilon^2,\epsilon\) 之间按对数距离截断，梯度平方积分至多 \(C\,\mathrm{length}/|\log\epsilon|+O(\epsilon)\)，二范数也趋零。对每个 n 单独选 \(\epsilon\) 并对有限段取最大值。无需总长界。取 \(\bar T_n\Subset B\)。令
\[
   \overline{D_{\sigma_n}}\cup K_n\cup\Gamma_n
       \ \subset\ J_n\ \Subset\
         D_{2\sigma_n}\cup\{b_n>3\tau_n/2\}\cup T_n .                \tag{4}
\]
在右端开集用紧支光滑函数罩住左边连通紧集，取正则超水平集的相应分量即可。第二项逼近要求因保住了 \(K_n\) 已经成立。

第一项的弱极限由一阶有界列强二范数子列和 S 的逐点最终覆盖给出。反向取 \(u\in\mathcal V\)，先按幅值截断，故可假设有界。可再令 u 在 D 邻域为零，误差任意小，且仍在 S 零。确实 u 在 D 外零内迹，沿正常线的一维 Hardy 不等式给 \(|u|/\operatorname{dist}(\cdot,D)\) 在外领二次可积，用固定薄领切断后取极限。置
\[
             \xi_n=\min(1,(2b_n/\tau_n-2)_+).
\]
在 \(L\setminus S\) 上它及其梯度二范数均为 \(O(2^{-n}/\tau_n)\)，用 E 和它的梯度在该处为零。故
\[
                         u(1-\xi_n)(1-\zeta_n)\to u
                                          \quad\text{强一阶}.
\]
乘子导数项用 u 有界，乘 \(\nabla u\) 的项用有界乘子依测度消失与积分绝对连续。在 S 上 u 及其梯度本来就为零。按 (4) 这些测试最终属于 \(\mathcal V_n\)。取对角即得全部要求。

## 四　填洞后的实际全场

记 \(O_n\) 为 \(J_n\) 填掉所有有界外分支所得开体，即取无界外分支的闭包之补。光滑连通紧体每张边界面外侧在同一分支，故填后仍光滑连通，外域连通且 \(J_n\subset O_n\)。B 的外域连通，B 壁有避开 \(\bar J_n\) 的整圈外通领，所以 \(\bar O_n\Subset B\)。两件严格内含条件保留。

用 L 外球出射 DtN \(\Lambda_L\)，定义
\[
   a(h,u)=\int_L(\nabla\bar h\cdot\nabla u-k^2\bar h u)
                   -\langle h|_{\partial L},\Lambda_L u|_{\partial L}\rangle .
\]
此型为强制加紧型。对入射 p 的右侧为
\(\ell_p(h)=\langle h|_{\partial L},(\partial_\nu-\Lambda_L)p\rangle\)。
令 \(U_n\) 为**填洞后** \(O_n\) 的真总场，在整个 \(O_n\) 置零。仍然有
\[
        U_n\in\mathcal V_n,\qquad
                    a(h,U_n)=\ell_p(h)\quad(h\in\mathcal V_n).         \tag{5}
\]
因为测试在 \(J_n\) 内为零，故沿 \(\partial O_n\subset\partial J_n\) 有零迹，在吞掉的口袋中 \(U_n\) 及其梯度均为零。无须声称填洞前每个内袋的 Dirichlet 问题可逆。式 (5) 保留了填洞前较大的测试空间。

在 \(\mathcal V\) 上齐次问题只有零解。取自身作测试由虚部得外球零迹，故在外环为零。在 Y 内方程齐次，且 Y 连通。事实上 Y 中每点附近都可取 r 非零点，该点的整个非零分量避开 \(\bar S\)，且按定义能够在 D 外走到 B 外。B 外域连通并在 Y 中，故所言成立。截到 L 不改连通性。唯一延拓后只可能在 \((L\setminus Y)\setminus(D\cup S)\) 残留，这里三维零测。故齐次解为零，由 Fredholm 得可逆。

由此 (5) 有一致一阶解界，且强一阶趋于 \(\mathcal V\) 上相应解。若界失败则除以发散范数，第三节的两种收敛给弱极限在 \(\mathcal V\) 且对每个 \(\mathcal V\) 测试满足齐次方程。它只能为零，取自身测试及强制加紧性与单位范数矛盾。有界时任一子列的弱极限均为唯一极限解，由 \(a(U_n,U_n)=\ell_p(U_n)\) 及紧项收敛得强一阶。这对右侧在对偶范数收敛的变动列同样成立。

对原束 \(p=e^{ikd\cdot X}\)，极限解正是 (3)。在 \(h\in\mathcal V\) 上，h 和梯度于 \(D\cup S\) 几乎处处为零。故体积分可在 \(L\setminus\bar D\) 把 \(W_*\) 换回 \(u_I(\delta_d)\)，外球亦相同，D 壁测试有零迹。真方程即给 \(a(h,W_*)=\ell_p(h)\)。因此 \(U_n\to W_*\) 强一阶，远幅列在全部固定阶趋于 \(a_I\)，由固定外球表示得到。甚至对所有入射方向及其任意固定阶方向导数，外球右侧形成紧族，同一论证给出双角光滑核趋于极限空间的核。只在指定原列证明该极限核复现 I 的数据。

## 五　填洞与低模的双向检查

扩容不会破坏试验向量。第 3 节的 \(H_S\) 强逼近函数本来在 \(H^1_0(J_n\setminus\bar D)\)，当然也在 \(H^1_0(O_n\setminus\bar D)\)。故任意固定编号 j 的 Dirichlet 根上极限不超过 \(\lambda_j(H_S)\)。还需反查填入大量口袋是否会平添低模。

取 \(v_n\in H^1_0(O_n\setminus\bar D)\) 有界，向 \(\Omega\) 补零。任一弱极限 v 仍有双壁零迹。因 \(v_nU_n=0\)，由二范数收敛得 \(vW_*=0\)。在 Y 内 \(W_*=u_I(\delta_d)\) 是非平凡解析场，故几乎处处非零。因此 \(v\in H_S\)。用前 j 个归一模的强二范数收敛及能量弱下半连续性得反向极小极大界。总之
\[
              \lambda_j(O_n\setminus\bar D)\to\lambda_j(H_S)
                                    \qquad(j\ge1\ \text{固定}).
\]
尤其给 (1) 所需的第 P 根。也可直接看出 \(|O_n\cap Y|\to0\)，在 \(\{|W_*|>\eta\}\) 由二范数收敛，在 Y 内其余部分由零集零测再送 \(\eta\) 下降。连桥与填洞都不能让新增的正体积吞没外通区。

**范围。** 这里只在 \(P>0\)、指定方向的辅助实压缩非正、且要求第 P 根至多在极限到达指定波数平方时给出判别。它未排除该判别的中间件分支，也没有从收敛的光滑列中选出一件精确同测体。
