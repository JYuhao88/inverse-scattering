# 第四十五轮　用实际壁源能量给出第 41 轮 SDP 的严格裕量

[光学抵消](round-forty-five-optical.md) · [完整拼接](round-thirty-eight-assembly.md) · [精确 SDP](round-forty-one-cross.md) · [近零提取](round-forty-one-dual.md)

[Danus 事实 d90a27e84ee1311f](../../experiments/danus/signed-runs/round45-margin/d90a27e84ee1311f.md) · [独立核验 84fcf135e5232ca2](../../experiments/danus/signed-runs/round45-margin/verification.json) · [入图回执](../../experiments/danus/signed-runs/round45-margin/receipt.json)

以下检验直接对**候选几何产生的任意复列**进行。即使没有物理匹配也能定义所有量。出射能量给出的光学定理将有误差，试探场在边界上也不再精确为零。第 2 节同时控制这两个问题。

## 1　几何、列能量与证书

固定两个不同的非空有界连通三维光滑声软域，各自外域连通。给定 \(k>0\)，按 \(kx\) 缩放，此后波数为一。检验的是同一束实单位方向入射、两体总场零迹、散射修正 Sommerfeld 出射及全观测方向复远场相等。记 \(G\) 为公共外域的无界分支，\(K=\mathbb R^3\setminus\bar G\)，\(H_f=\mathbb R^3\setminus G\)。按第 41 轮排除 \(K\) 不连通和暴露共壁开片，取完整复拼接空间 \(E\)，维数 \(m>0\)。没有在隐藏口袋上强制两场相等。

对 \(0\ne z\in E\)，有共同内场 \(F_z=W_i+S_i^+q_i\) 于 \(K\)。固定任一实体 \(D\)，令 \(f_z=F_z|_D\)，\(q=q_D(z)\)，\(P=\nabla/i\)。\(f_z\) 为单层势的内场，映射单射。以 \(dS\) 为壁面面积元，定义
\[
 n_z=\|f_z\|_{L^2(D)}/\sqrt{|D|},\quad S_z=\int_{\partial D}|q|\,dS/(4\pi),
 \quad d\nu_z=|q|\,dS/(4\pi S_z),\qquad
 e_z=\iint\frac{d\nu_z(y)d\nu_z(y')}{|y-y'|}.
\]
给定 \(0<\epsilon<1/2\)，记
\[
 s_z=\frac1{(1-\epsilon)\max\{\mathrm{cap}(H_f),S_z/n_z\}}.
\]
这里 \(s_z,e_z\) 都与 \(z\) 的非零复数倍无关。对每个 \(z\) 可单独选择[径向测试](round-forty-five-optical.md#3径向核与单体排除)的核 \(\eta\)，参数 \(a,m_0,C_\eta\) 分别为该文的 \(a,m,C\)。若对每个 \(z\ne0\) 至少有一项成立
\[
\begin{split}
 e_z &> C_\eta+(2a-1)\epsilon s_z+
             \sqrt{a\bigl(a s_z^2+m_0 s_z(1+\epsilon)\bigr)}
                      \qquad (W\ge0),\\
 e_z &> C_\eta+(2a-1)\epsilon s_z+
                a\bigl(s_z+\sqrt{s_z(1+\epsilon)}\bigr)
                      \qquad (\text{无需 }W\text{ 定号}),
\end{split}                                                            \tag{1}
\]
则有
\[
 \mu_*=\min_{z\ne0,\ d\in S^2}
     \frac{\|(P-d)f_z\|_{L^2(D)}}{\|f_z\|_{L^2(D)}}\ \ge u=\frac{\epsilon}{2L},
 \qquad
 Z\succ\frac18 H^{-4}\left(\frac{u}{(1+A)C_*}\right)^{8m}
                       \operatorname{diag}_4(M).                          \tag{2}
\]
第二式表示存在第 41 轮式 (4) 的证书。\(A,H,C_*\) 取[近零提取第 2、4 节](round-forty-one-dual.md)的 \(A,H,C\)，与本篇径向核分开。允许物理辐射映射奇异。式 (2) 的第二步引用[原提取定理](../../experiments/danus/signed-runs/round41-dual/a377b5bb929136e1.md)，不要求在数值上求出 \(Z\) 的条目。

例如取 \(\epsilon=10^{-4}\)，当 \(\mathrm{cap}(\bar D)\le0.585,\ \mathrm{cap}(H_f)\ge3.958\) 时，\(e_z\ge1/0.585,\ s_z<0.253\)。第一组核使第一行右端至多
\[
 1.047+2.22\cdot10^{-4}\cdot0.253+
 \sqrt{1.61(1.61\cdot0.253^2+0.667\cdot0.253\cdot1.0001)}
 <1/0.585 .
\]
若填充体容量小于 \(3.958\)，[单体证明第 2 节](round-forty-five-optical.md)直接排除匹配，未声称这一小填充体情形总有如上的定量裕量。大的实体也可直接检验实际 \(e_z\)，以避免换成弱得多的裸容量下界。

## 2　近零残差怎样转化成光学误差

固定 \(x_0\in D\)，在 \(K\) 内取一条折线连到另一体内部一点。由光滑边界有限图和内部连通，存在 \(R\ge1\) 一致控制从 \(x_0\) 经这条折线及两个实体内部到它们闭包上各点的路径长度，端点可以取单侧极限。在所有 \(F_z\) 和一阶导数的复线性张成上取 \(B\ge1\)，使折线及两闭体上的最大分量 \(C^2\) 范数至多为在 \(D\) 上均方根的 \(B\) 倍。这是有限维范数比较，依赖 \(K\) 连通、解析唯一延拓和每个单层势在自身闭体上的单侧正则性。

取紧支 \(C^2\) 延拓算子，将闭体 \(D\) 上的函数 \(h\) 延为 \(\psi\)，使
\[
 \max(\|\psi\|_\infty,\|(\Delta+1)\psi\|_\infty)\le J\|h\|_{C^2(\bar D)},\quad J\ge1 .
\]
例如在外法向小领内用内侧深度 \(t,2t,3t\) 的值，以常数系数 \(6,-8,3\) 相加匹配零至二阶法导，再在远端平滑截断。取 \(L=20JRB\)。这些常数只用给定的函数空间、几何、路径和延拓。

反设 (2) 第一式的商有一个值 \(r<\epsilon/(2L)\)。先归一 \(n_z=1\)，写 \(p=e^{id\cdot x}\)。沿路径积分 \(\nabla(F_z/p)\) 得
\[
 \|F_z-bp\|_\infty\le3RBr,\qquad
 b=F_z(x_0)/p(x_0),\quad ||b|-1|\le3RBr .
\]
再用 \(\partial_j(F_z-bp)=i d_j(F_z-bp)+i(P_j-d_j)F_z\) 及其一次导数，得到 \(D\) 内 \(C^2\) 范数至多 \(5RBr\)。把 \(z\) 除以 \(b\) 后重用记号，两个闭体上 \(\|F_z-p\|_\infty\le\epsilon\)，\(n_z\ge1-\epsilon\)。将 \(f_z-p\) 延为 \(\psi\)，上述两个上确界均不超过 \(\epsilon\)。

在 \(\partial H_f\) 上，两单层势相等。由完整拼接的全空间方程，两势之差恰好被 \(W_1-W_2\) 抵消，所以在 \(G\) 相等，再取连续极限。每个边界点至少在一壁上，该壁单层迹等于对应实体内侧 \(F_z\) 的迹。因此 \(N*(S_z\nu_z)\ge1-\epsilon\) 在整个填充体成立，平衡势配对给 \(S_z\ge(1-\epsilon)\mathrm{cap}(H_f)\)。所以此时 \(s=1/S_z\le s_z\)。

按[光学抵消第 2 节](round-forty-five-optical.md)用 \(\nu_z\) 和 \(\alpha=q/|q|\) 定义 \(v,H_v,c_y,b_y\)，令 \(x=S_z\|v\|_2^2\)。试探列没有已知的物理入射。直接展开单层势的正弦核得
\[
 \Im\int_{\partial D}\overline{f_z}q\,\frac{dS}{4\pi}
            =-S_z^2\|v\|_2^2 .
\]
由 \(f_z\) 的误差得 \(|\Im\mathbb E c_y+x|\le\epsilon,\ x\le1+\epsilon\)。因此中心化估计只需把 \(m_0(1-x)/2\) 改成 \(m_0(1-x+\epsilon)/2\)。

令 \(Y=p+\psi-S_D^+q\)。它在 \(D\) 内恒零，外侧迹为零，外侧法导精确为 \(q\)。外域体源为 \((\Delta+1)\psi\)。对模光滑化并取外侧领圈极限，得到全空间
\[
                 (\Delta+1)|Y|\ge4\pi S_z\nu_z-\epsilon .
\]
与 \(g\) 卷积，由 \(\int g=4\pi(a-1)\) 得体源成本 \((a-1)\epsilon s\)。右边 \(\eta*|Y|\) 中 \(\psi\) 再产生 \(a\epsilon s\)。其余步骤都在同一列自己的 \(\nu_z\) 上平均。在角核非负时由中心化平方得上界
\(\sqrt{a(a s^2+m_0 s(1+\epsilon))}\)，一般用三角不等式得 \(a(s+\sqrt{s(1+\epsilon)})\)。在两式中增大到 \(s_z\) 后均与 (1) 矛盾。

**尚缺的定理。** 要把这个证书用于所有不同几何，需要对可能的物理相位平面克服壁源分散时 \(e_z\) 太小的问题。上述径向上界本身没有证明任意两壁都满足 (1)。这里的几何常数也未作统一估计，不能据此承诺有限精度数据上的稳定性。
