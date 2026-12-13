# 第四十一轮　互易、光学定理和相对谱同号仍允许一束波落在核中

[总报告](round-forty-one.md) · [原命题 568447b5b9dafa77](../../experiments/danus/signed-runs/round41-abstract/568447b5b9dafa77.md) · [审稿 f01653fad57eb7bc](../../experiments/danus/signed-runs/round41-abstract/verification.json) · [真实几何对照](round-forty-one-model.md)

**反驳对象。** 尝试仅凭两个远场算子的酉性、互易性、复解析性、差的奇异值衰减阶以及相对谱严格同号来证明[块证书](round-forty-one-cross.md)存在。这组前提不够，即使补充「不存在非零的平方可积 Herglotz 同测密度」和[两列导数满秩](round-forty-one-strict.md)也不够。下述第一体是真实球，第二侧仅是抽象角向算子。没有给两体构造物理拼接空间。

## 1　保留两个分布列，同时扰动每个平方可积入射

固定任意 \(k>0\) 和指定实单位方向 \(d\)，采用 \(e^{ikr}/r\) 归一，
\[
 \tau=ik/(2\pi),\quad S_i=I+\tau F_i,\qquad
 J h(\omega)=\overline{h(-\omega)} .
\]
内积对第二项线性。第一体取半径 \(1/k\) 的原点球，记 \(A=F_1\delta_d,\ W=JA\)。分离变量给 \(S_1\) 在第 \(l\) 次球谐子空间的标量
\[
 s_l=1-2j_l(1)/h_l^{(1)}(1)
    =-\overline{h_l^{(1)}(1)}/h_l^{(1)}(1).
\]
因此 \(S_1\) 酉且 \(J S_1 J=S_1^*\)。球内第一频率为 \(\pi k\)。若 \(W=cA\)，则由 Rellich 唯一性、球内非共振及单层法导跳跃，实际密度满足 \(\bar q=cq\)，总场由 Cauchy 唯一性得实相位，与沿 \(d\) 射线的入射振荡加衰减修正矛盾。因此 \(A,W\) 独立。

置 \(C=JS_1\)，这是保持各次球谐空间的反酉对合，且 \(C\delta_d=\delta_{-d}-\tau W\)。令
\[
 V_n=\{h\in\mathcal P_{\le n}(S^2):h(d)=(Ch)(d)=0\}.
\]
它恰是两个分布列 \(\delta_d,C\delta_d\) 的共同正交空间在次数不超过 \(n\) 的多项式中的截面，由 \(C\) 保持。两列的原子位置不同，故独立。光滑函数的球谐级数在每个光滑范数收敛，因而从某一阶起两约束独立，\(\dim V_n=(n+1)^2-2\)。在逐级正交差中取 \(C\) 固定的标准正交基得到 \(e_j\)，次数至多 \(\sqrt j+O(1)\)。消掉全体 \(e_j\) 的分布在多项式上经两个约束分解，再由光滑稠密性得其属于两列的张成空间。该空间不含非零 \(L^2\) 元，故 \(e_j\) 在 \(L^2\) 完备。

以 \(j=1,2,\ldots\) 编号，取充分小的 \(0<\epsilon<1\)，令
\[
 U e_j=e^{i\theta_j}e_j,\qquad
 \theta_j=\epsilon\exp[-\sqrt j\log(j+1)],\qquad S_2=S_1 U .
\]
由 \(CUC=U^*\) 得 \(JS_2J=S_2^*\)。两侧酉，故
\[
 F_i(\omega,\eta)=F_i(-\eta,-\omega),\qquad
 \Im F_i=\frac{k}{4\pi}F_i^*F_i .
\]
同时 \(\langle h,\Im(S_1^*S_2)h\rangle>0\) 对每个非零 \(L^2\) 元成立，无一致正下界。差的奇异值满足
\(\log s_j(F_2-F_1)=-\sqrt j\log j+O(\sqrt j)\)，与真包含几何的[已知主阶](round-forty-room.md)相同。

\(S_1(U-I)\) 的核是 \((e^{i\theta_j}-1)(S_1e_j)(\omega)\overline{e_j(\eta)}\) 的和。第二个多项式取共轭系数后作复延拓。在复特征球的任意紧集上，次数 \(n\) 的单位球面多项式至多增长为 \(\exp(C_K(n+1))\)，由球谐加法公式和 Legendre 三项递推即得。故级数正规收敛，在任一固定光滑范数为 \(O(\epsilon)\)，也能作用于分布。逐个用 \(S_1e_j\) 检验得
\[
  \ker_{\mathcal D'}(F_2-F_1)
       =\operatorname{span}_{\mathbb C}\{\delta_d,\delta_{-d}-\tau W\}.
\]
第二列含非零光滑部分，故恰有一个单向点质量匹配。把 \(L^2\) 严格正性直接用于点质量会漏掉它。

## 2　零成本在两张角向数据表中同时存在

在抽象二平面上取被共轭交换的基 \(u,v\)。对两侧取
\[
 Bu=A,\quad Bv=W,\qquad
 T_{ij}u=d_j A,\quad
 T_{ij}v=-d_jW-\tau F_i[(\omega_j+d_j)W] .
\]
第一侧由实际球的共轭单层内场 \(\bar p-\tau H_W\) 取导得到，其中 \(H_W\) 为 Herglotz 波。由非共振与[导数独立性](round-forty-one-strict.md)，\(A,W,T_{11}v,T_{12}v,T_{13}v\) 独立，足够小的扰动使第二侧也有此性质。两份 \(M_i\) 均正定。取 \(X=uu^*,\ Y_j=d_j X\)，箭形块矩阵半正定且非零，每侧成本均为
\[
 \sum_j\|(T_{ij}-d_jB)u\|^2=0 .
\]
所以任一侧及两侧相加均无严格证书。这里并未让第二侧从真实壁密度得到这些读数。真实两壁必须同时满足自由空间 Green 核给出的整壁 Cauchy 跳跃与拼接。下一步应找出可检验的物理限制，先验证它能排除此例，再检验能否排除一般真实零解。
