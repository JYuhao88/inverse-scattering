# 第五十六轮　有界公共外域的单边谱窗

[本轮总览](round-fifty-six.md) · [屏蔽势的局部唯一性](round-fifty-six-local.md) · [Lean 代数](../../InverseScattering/PocketTransfer.lean)

## 1　定理及其排除范围

取[原题](round-fifty-six.md)中不同的匹配体，沿用[几何记号](round-fifty-six-local.md)。本篇将坐标乘 \(k\)，故物理频率平方为一。记
\[
 P=K\cap X_D\cap X_O=Q_E\cap X_F,\qquad
 N(f)=\sup_x\int_{B_1(x)} f\quad(f\ge0).
\]
\(P\) 是所有有界公共外域分支的并集。谱按 \(H^1_0\) 取 Dirichlet 谱，计重数。空集无特征值。以下对任意一个非空 \(Q=Q_E\) 分别成立，不把不同侧的下界相加。

取 \(Y_J\) 在实体上为一，在外域满足 \((-\Delta+s)Y_J=0\)，无穷远衰减，\(a_J=1-Y_J\)。先取 \(s=1\)，记 \(a=a_E\)。任取全空间局部 Lipschitz 函数 \(0\le b\le a\)，使 \(b=a\) 于 \(Q\cap\overline F\)。设
\[
 H=N(b^2+|\nabla b|^2).
\]
**[窄谱窗](../../experiments/danus/signed-runs/round56-window/e6e01e2a6ec1d16e.md)**　有绝对常数 \(c,C>0\)。只要 \(H<c\)，对每个 \(\lambda_j(Q)\le1\) 均有
\[
 \lambda_j(Q)<\lambda_j(P)\le\lambda_j(Q)+CH . \tag{1}
\]
特别地，\(P\) 须至少有两个特征值在 \((1,1+CH]\)，至少三个不超过 \(1+CH\)。缩回原坐标，区间端点同乘 \(k^2\)。可取 \(b=(Y_F-Y_E)_+\)，或当 \(Q\cap\overline F\) 上 \(a\le\epsilon\) 时取 \(b=\min(a,\epsilon)\)，后者 \(H\le C\epsilon\)。测试无需几何直径、边界交角或谱重数上界。含梯度的条件有实际作用，仅有带符号球均值接近不能直接代入。

每个 \(Q\) 分支上实、虚两相线性无关。否则某个实相恒零，沿连通外域 \(X_E\) 延拓到无穷远，与入射线上单位振荡及出射修正衰减矛盾。两相都是零迹特征函数，见[峰点证明](round-fifty-six-local.md)。连通有界开集第一特征值单重，故至少还有一个严格低于一的特征值。这里只用相位独立性，不要求沿入射方向的几何对称。

**严格性。** 每个 \(Q\) 分支都与 \(F\) 有开交。否则在 \(X_E\) 内从该分支取通向无穷远的路径。首次离开分支时遇到 \(\partial K\cap X_E\)，必在 \(\partial F\)。在避开 \(\overline E\) 的小壁图里，外侧连通且与 \(G\) 相交，整个外侧属于 \(G\)。趋近该点的分支内点只能在 \(F\) 内，矛盾。由包含关系先得非严格单调。若有限的第 \(j\) 个值相等，把 \(P\) 的前 \(j\) 维谱空间补零到 \(Q\)，选取其中非零且与 \(Q\) 的严格低谱空间正交的向量。能量上下界迫使它在 \(Q\) 上是特征函数。它在每个分支的开交上为零，由唯一延拓矛盾。这个证明允许重复本征值及不规则的 \(P\)。

## 2　公用估计及无需梯度的宽窗

令 \(A=-\Delta_Q\) 为 Dirichlet 实现。若 \(w\) 为整个 \([0,1]\) 谱子空间的实单位向量，则 \(w=e^{-A}v\)，\(\|v\|_2\le e\)。正部比较给出
\[
 |w|^2\le g*|v|^2,\qquad \int b|w|^2\le C N(b)\quad(b\ge0)
\]
其中 \(g\) 为时间一的自由热核，函数补零。确切地，先取非负初值，通过热方程负部测试得正性，再以 Dirichlet 演化减自由演化的正部测试差，范数不增且初值零。该正部受 Dirichlet 解支配，用紧支撑逼近和截断可作零迹测试。最后用 Jensen 及单位立方体上的高斯上确界求和。对 \((A+1)w\) 亦同，输入范数至多 \(2e\)。故可在每个单位格 \(i\) 的半径三邻域同时给出二者的上界 \(\rho_i\)，使 \(\sum_i\rho_i^2\le C\)。这里的常数与谱空间维数无关。

**[宽窗](../../experiments/danus/signed-runs/round56-spectral/86450387e7613d4f.md)**　任取 \(s>0\)，写
\[
 \delta_E=N(1_Q(Y_F-Y_E)_+),\qquad L=\frac{s}{1+s}-C\delta_E.
\]
若 \(L>0\)，则
\[
 \#\{\lambda_j(P)\le L^{-2}+s(1/L-1)\}
 \ \ge\ \#\{\lambda_j(Q)\le1\}. \tag{2}
\]
在 \(Q\) 内用正函数 \(a_E\) 配方得到
\[
 \int|\nabla w|^2+s\int w^2\ge s\int w^2/a_E.
\]
先对紧支撑测试展开 \(|\nabla w-w\nabla\log a_E|^2\)，再由 Fatou 取极限。Cauchy 不等式给 \(\int a_Ew^2\ge s/(1+s)\)。局部热核界给 \(m=\int a_Fw^2\ge L\)。乘 \(a_F\) 后映入 \(H^1_0(P)\)，先对 \(Q\) 中紧支撑测试把 \(a_F\) 在零上方截断再传极限。记 \(q=\|a_Fw\|_2^2\ge m^2\)。分部积分，因在 \(\partial F\) 上 \(a_F=0\)，
\[
 \|\nabla(a_Fw)\|_2^2=\int a_F^2|\nabla w|^2+s(m-q)\le 1+s(m-q).
\]
乘法单射且像空间 Rayleigh 商统一受 (2) 中的阈值控制，极小极大原理给结论。

若 \(P=\varnothing\)，则 \(C\delta_E\ge s/(1+s)\)，特别包括严格嵌套情形。若 \(\lambda_3(P)\ge2+\gamma\)，固定 \(\gamma>0\)，取只依赖 \(\gamma\) 的充分大 \(s\)，必有 \(\delta_E\ge c_\gamma>0\)。因为在 \(\delta_E=0\) 处阈值随 \(s\to\infty\) 趋二，随后用连续性。此处只要求单侧局部积分小，未使用参考体。

## 3　窄窗上界的证明

回到 \(s=1\)，置 \(t=\lambda_j(Q)\le1\)，令 \(w\) 为前 \(j\) 个模态中任意实单位向量。对 \(x\in Q\cap i\)，在单位球比较正负两种 \(w\) 与
\[
 \rho_i(|y-x|^2+7a(y)).
\]
后者作用 \(-\Delta+1\) 至少为 \(\rho_i\)，在球面上支配两者，在 \(Q\) 边界非负。严格地，可在稍大球内用差的正部测试，外圈由二次项压住，该正部受 \(|w|\) 控制而属 \(H^1_0(Q)\)。用内部正则性在中心取值，得到 \(|w(x)|\le7\rho_i a(x)\)。

在 \(X_E\) 内由 \(-\Delta a=1-a\ge0\)，用 \(u^2/(a+\epsilon)\) 测试，再用 Cauchy 不等式和 Fatou 得
\[
 \int|\nabla\log a|^2 u^2\le4\int|\nabla u|^2 .
\]
先作光滑紧支撑测试，再以 \(H^1_0(X_E)\) 逼近。取 \(u=b\) 乘格子截断，得到
\(\int_{i\cap X_E}(b^2+a^2|\nabla(b/a)|^2)\le CH\)。
若 \(b=\min(a,\epsilon)\)，用截断乘 \(b\) 测 \(-\Delta a=1-a\)，混合项用原函数 \(\int_0^a\min(t,\epsilon)\,dt\le\epsilon\) 再分部积分，即得每单位球梯度能量 \(O(\epsilon)\)。对 \(0<\epsilon\le1\) 另有 \(b^2\le\epsilon\)，更大的 \(\epsilon\) 取一即可。

置 \(\eta=1-b/a\) 于 \(Q\)。格上求和给
\[
 e_0^2+R:=\|(1-\eta)w\|_2^2+\int_Q|\nabla\eta|^2w^2\le CH .
\]
需特别核对两项乘法的定义域。紧支撑于 \(Q\) 的 \(H^1\) 函数乘 \(\eta\) 后可把 \(\eta\) 在零上方截断，因 \(\eta=0\) 于 \(Q\cap\overline F\) 得 \(H^1_0(P)\)。一般取 \(w_n\in C_c^\infty(Q)\) 在 \(H^1\) 逼近 \(w\)，把 \(w\) 夹在 \(\pm|w_n|\) 间。所得函数紧支撑于 \(Q\)，模不超过 \(|w|\)，由格运算连续性在 \(H^1\) 收敛。对子列用 \(|w\nabla\eta|\in L^2\) 控制极限，故 \(\eta w\in H^1_0(P)\)，同理 \(\eta^2w\in H^1_0(Q)\)。不需 \(a\) 在 \(Q\) 上有正下界。

线性映射 \(w\mapsto\eta w\) 的最小模至少 \(1-C\sqrt H\)。写 \(u=(t-A)w\)，谱上 \(0\le t-\lambda\le1\) 给 \(\|u\|_2^2\le\langle u,w\rangle\)。于是
\[
\begin{aligned}
 \|\nabla(\eta w)\|_2^2-t\|\eta w\|_2^2
 &= -\langle u,\eta^2w\rangle+R\\
 &\le-\|u\|_2^2+2\|u\|_2 e_0+R\le CH .
\end{aligned}
\]
最后的负平方吸收了看似 \(O(\sqrt H)\) 的交叉项。取 \(H\) 小使像向量范数至少 \(1/2\)，极小极大给 (1)。

## 4　证明等级与缺口

[Lean 文件](../../InverseScattering/PocketTransfer.lean)核验了 (2) 的质量不等式、能量传递以及投影单射给出的维数比较，另核验 (1) 的标量误差吸收。[公理记录](../../experiments/devcloud/20261213T110157Z-234a87a1/lean-target-axioms.log)。乘法空间、热核与 Hardy 估计、唯一延拓及谱实现仍是纸面论证。

若条件不符，则对每个入射方向均排除，满足[第 51 轮证书](index.html#39ee519d51e8aeb8)的几何排除前提。困难集中在两个方向。对嵌套体，\(P\) 为空但 \(\delta_E\) 可以很大。对横交体，两侧可将各自的低频空间送入同一个 \(P\)，现有维数估计未证明两个像彼此独立。强行相加会多算重数。
