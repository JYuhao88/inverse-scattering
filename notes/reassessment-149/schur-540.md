# 第 540 轮　从合计有符号功率核直接读出临界值、严格余量和整列复远幅

[533 平移交换式](axial-533.md) · [536 两壁代价](joint-536.md) · [38 装配](../audit-20261212/round-thirty-eight-assembly.md)

## 1　只使用一个光滑核

固定 \(k>0,d\in S^2\)。可处理任意有限个原题体 \(D_j,\ 1\le j\le N\)，主用 \(N=2\)，也允许 \(N=1\)。用普通球面面积和第二槽线性，置
\[
 r(\omega)=1-d\cdot\omega,\quad
 C=\sum_j 2G_j(n_j\cdot d)G_j^*,\qquad \alpha=C(d,d).
\]
\(G_j\) 是外 Dirichlet 到远幅。\(C\) 即 [536](joint-536.md) 所用两个合计功率型之差，按正侧减负侧，核光滑 Hermitian。它仍含完整辅助外问题的信息，不能当成给定一束实测数据。由 533，作为算子
\[
                 Nr+C=\sum_j S_j r S_j^* .                            \tag{1}
\]
有 \(\alpha>0\)。定义
\[
 b(\omega)=\frac{C(\omega,d)/\alpha-1}{\sqrt{r(\omega)}},\qquad
 K(\omega,\theta)=
 \frac{C(\omega,\theta)-C(\omega,d)C(d,\theta)/\alpha}
 {\sqrt{r(\omega)}\sqrt{r(\theta)}} .
\]
则 \(b,K\) 本质有界，\(K\) 是自伴 Hilbert–Schmidt 核。结论为
\[
 \boxed{\quad NI+K\succeq0,\qquad
 \ker(NI+K)\ne0\ \Longleftrightarrow\
             \text{全部单束复远幅相同} .\quad}                           \tag{2}
\]
临界特征值 \(-N\) 若存在必单重，余下谱与它有正间隔。无临界值则严格强制正定。若取任一非零核向量 \(u\)，则 \(f=u/\sqrt r\) 具有光滑代表，且
\[
                   a=-\langle b,u\rangle-\int_{S^2}f\ne0,\qquad
               F_j\delta_d=\frac{2\pi}{ik}\,\frac{f}{a}
                       \quad\text{对所有 }j.                           \tag{3}
\]
故单件时只用这一个实轴的有符号响应核即可找回该方向带完整相位的复远幅，双件时在共同临界值处也能恢复。不预先求 \(S_j\) 的入射列来组装 \(K\)，不需非共振或几何正则性以外的限制。

## 2　奇点的严格处理

令 \(Z_j=S_j^*-I\) 为光滑核。由 (1) 展开后在 \((d,d)\) 代值，含一个 \(r\) 直接乘在端点的两项都消失，故
\[
                   \alpha=\sum_j\|\sqrt r\,Z_j\delta_d\|^2>0 .
\]
若其中某项零，\(S_j^*\delta_d=\delta_d\)，酉性和光滑核延拓给 \(S_j\delta_d=\delta_d\)，纯入射在整壁零，矛盾。\(K\) 分子在任一变量取 \(d\) 时为零，由两端沿测地线的混合一阶导数界，模至多为两个球面距离之积乘常数。除法后有界，无须在单点连续。

对普通 \(h\in L^2\)，置 \(m=\int h,\ u=\sqrt r\,h\)。这些对在 \(\mathbb C\oplus L^2\) 中稠密。若某对正交于全像，则其函数分量必为常数除以 \(\sqrt r\)，在二维极点不属 \(L^2\)，故两项都零。配方给
\[
 \begin{split}
  \alpha |m+\langle b,u\rangle|^2+\langle u,(NI+K)u\rangle
    &=\sum_j\|u+\sqrt r(Z_j(\cdot,d)m+L_j u)\|^2,\\
  L_j u(\omega)&=\int\frac{Z_j(\omega,\theta)-Z_j(\omega,d)}
                       {\sqrt{r(\theta)}}u(\theta)\,d\theta .
 \end{split}                                                         \tag{4}
\]
左边来自从 \(C\) 中减去秩一项，右边来自 (1)。\(L_j\) 送 \(L^2\) 到每个光滑阶，故两边连续延拓到所有 \((m,u)\)。取 \(m=-\langle b,u\rangle\) 即得正性。

若 \(u\ne0\) 在核中，取这个 \(m\)，则
\(u=\sqrt r f,\ f=-Z_j(\cdot,d)m-L_j u\)
同时成立。故 \(f\) 光滑。取 \(a=m-\int f\)，每个 \(S_j^*\) 都将 \(a\delta_d+f\) 送到 \(a\delta_d\)。若 \(a=0\)，酉性给 \(f=0\)，矛盾。故得 (3) 及单重性。反之同测时 \(S_j\delta_d=\delta_d+f\) 共同，取 \(m=1+\int f,\ u=\sqrt r f\)，(4) 右端为零，故左边两项分别为零，且 \(u\ne0\)。至此处理了从普通函数完成到原子的步骤，未将 \(\delta_d\) 当作平方可积向量。

## 3　不使用未知远幅差的有限严格证书

取任一递增到全空间的有限秩正交投影 \(P_l\)，例如球谐截断。令
\[
    \tau_l^2=\int_{S^2\times S^2}|K|^2-
             \sum_{a,b\in P_l}|\langle e_a,K e_b\rangle|^2,\qquad
    s_l=\min\{N,\lambda_{\min}(NI_{P_l}+P_l K P_l|_{P_l})\}.
\]
和式取投影像任一正交归一基。由 Hilbert–Schmidt 正交性，\(\tau_l\) 为 \(K-P_l KP_l\) 的 Hilbert–Schmidt 范数，故
\[
                (N I+K)\succeq(s_l-\tau_l)I .                          \tag{5}
\]
一旦 \(s_l>\tau_l\)，指定方向严格不同测。即使只用 \(\|K\|_{\rm HS}<N\) 也足够。对固定对，\(K_d\) 关于方向在 Hilbert–Schmidt 范数连续，因为光滑核和严格正 \(\alpha\) 在紧方向族上有统一界，(4) 前的混合导数界允许控制收敛。故若该对全方向均不同测，则有同一有限 \(l\) 及严格正的统一余量，因为 \(\tau_l\to0\) 在紧像上一致。给出判据不等于已有任意几何的可计算核误差，也没有自动停止阶。

**与 536 的关系。** (2) 使用一份有符号核，连分母里的正侧型也已消去，临界正好对应一个孤立的简单特征值，不再在连续谱阈值判断普通 \(L^2\) 核。对于一件，临界值必存在；对于不同两件，能否证明它永不出现仍是原题。这里给出审计所需的固定对目标和可独立验证的上界，未把等价式本身当成解。书面证明，未作整链 Lean 核查或同行审查。

