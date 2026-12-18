# 第 331 轮　单件实秩一的有向障碍和频率横截

[第 170 轮 §3](polarized-170.md) · [时间反演](../time-reversal.md) · [单原子投影与循环](../opposed-atomic-projection.md) · [界面预算](../interface-spectral-budget.md) · [双体喷射](../antipodal-incidence-jet-budget.md)

## 1　任意真件，至多一个朝向

用物理坐标，\(D\) 为原题任一真体，\(F\) 为其远场算子，\(A_d=F\delta_d\)，\(\Theta h(\omega)=\overline{h(-\omega)}\)，\(S=1+i k F/(2\pi)\)。核光滑，点质量和任意有限阶角导数均可用。实辐射秩 \(b_*\) 指实虚法导经远场投影后的实秩。单平面波不能零散射，所以 \(A_d\ne0\)。按[实列公式](../measured-radiation-rank.md)，
\[
 b_*=1\quad\Longleftrightarrow\quad
 B(k,d)=\min_{|\mu|=1}\|\Theta A_d-\mu A_d\|_{L^2(S^2)}=0 .
\]
这是一个实相可延成全空间 Helmholtz 场的充要条件。充分性见[实层公式](polarized-170.md)，必要性可由整场的出入球波系数配对得到，见[第 122 轮](../audit-20261212/round-122.md)。

**结论。** 每一对 \(d,-d\) 至少有一个实秩为二，对每个真件每个频率成立。定量地有
\[
 B(k,d)+B(k,-d)\ \ge\
 \min_{|\xi|=1}\|(S^2-\xi)A_d\|_2>0 .                           \tag{1}
\]
证明。由互易和幺正 \(F^*=\Theta F\Theta,\ SF^*=F\)，特别
\[
              A_{-d}=S\Theta A_d,\qquad A_d=S\Theta A_{-d}.
\]
分别用最优相位 \(\mu,\nu\) 把右侧逼近为 \(\mu S A_d,\nu S A_{-d}\)。幺正和三角不等式给 (1) 的弱不等式。若右端为零，\(S^2 A_d=\xi A_d\)，则从 \(A_d\) 开始的 \(F\) 循环维数至多二。

有限维循环空间 \(W\) 在 \((\ker F)^\perp\) 内。第一列用光滑核和 \(\ker F^*=\ker F\) 直接检验，后列同理。故 \(F|_W\) 单射且满射，存在光滑 \(h\) 使 \(Fh=A_d\)。于是单行波减去光滑 Herglotz 波将整壁为零，违反[复平面上的反向原子投影定理](../opposed-atomic-projection.md)。这里没有用一般单测唯一性。

## 2　新计数与固定对上的排除

设 \(m=m_D(k^2)\) 为内重数，\(n=\dim_{\mathbb C}\ker_{L^2}F\)。任一降秩方向满足
\[
       g=\delta_{-d}-\mu S\delta_d,\qquad
       F^*g=\Theta A_d-\mu A_d=0,\qquad Fg=0.                       \tag{2}
\]
因此 \(H_g\) 在整壁零迹，限制入 \(D\) 得非零本征函数。对任意有限阶角分布，球面嵌入后的 Fourier 单射及整延拓保证这种限制单射。不同有向降秩方向的原子支撑由 (1) 两两不交，且模所有 \(L^2\) 密度仍独立。于是
\[
              \#\{d:b_*=1\}\le m-n .                             \tag{3}
\]
原先第 170 轮只数无向轴。若 \(D\) 有刚体对称群，方向轨道上实秩相同。平移相位在 \(\Theta\) 下只改变单位常数，正交变换与反足交换。轨道含反向或超过 \(m-n\) 即排除降秩。特别地，中心对称光滑体任意正频率、任意方向均为二，反转指定方向的任一刚体对称也足够。由连续性，在任一紧正频带，中心对称体有一致的光滑邻域，允许扰动后全部对称消失。

任意原题对的共同幅度若降秩，(2) 的同一 \(g\) 在两件上均无散射，故任一件的排除都够用。严格嵌套 \(D_i\Subset D_o\) 时，假如
\[
              r_o\le r_i+r_s+m_i+1
\]
（\(r\) 数严格低于 \(k^2\) 的 Dirichlet 值，\(s\) 为夹层），且 **任一件** 的方向轨道满足上述排除，原题结论对该对成立。否则真实两列给夹层辐射秩至少二，违反[界面预算](../interface-spectral-budget.md)。两件无须共同对称。更一般地，若只剩一个辐射维数，所有可能同测的有向方向两两不反足，总数至多 \(\min_j(m_j-n_j)\)，且可再扣除任一件上别的降秩方向占用。不能据此排除唯一一个指定方向。

## 3　单件秩缺陷的零点不能沿频率移动

设 \(B(k_0,d_0)=0\)，固定 \(\lambda_0=k_0^2\)。在该点附近使范数最小的 \(\mu\) 唯一且光滑，因两列内积非零。此处 \(S,F,g\) 都随 \(\lambda=k^2,d\) 更新。记
\[
                   L=Fg=S(\Theta A_d-\mu A_d),\qquad \|L\|_2=B .
\]
用 \(g_0\) 表示 (2) 在参考点取值，外场入射 \(I=H_{g_0}\) 在该点无散射。冻结连续泛函 \(l(h)=4\pi\int h\,d\overline{g_0}\)，则
\[
 l(L(\lambda_0,d))=0,\qquad
      l(\partial_\lambda L(\lambda_0,d_0))=-\int_D|I|^2<0 .          \tag{4}
\]
首项和 \(F\partial_\lambda g\) 由 \(F^*g_0=0\) 消掉。对固定密度 \(g_0\) 求导，散射场在参考点恒零，故导数为出射齐次解，迹为 \(-\partial_\lambda H_{g_0}\)。对它及 \(\bar I\) 用外域 Green 公式得 \(l(F'g_0)=-\int_{\partial D}(\partial_\lambda I)\overline{\partial_\nu I}\)，再由 \((\Delta+\lambda)\partial_\lambda I=-I\) 得 (4)。[球面积分常数核查](../frequency-jet-mismatch.md) 中的散射校正项在此为零。这里 \(l\) 只对连续函数使用，未对 \(L^2\) 作点取值。

更精确地，记固定频率降秩方向数为 \(p\)，令 \(N=m-n-p+1\ge1\)。则在该点邻域
\[
 B(k,d)\ \ge\ c\big(|k-k_0|+\operatorname{dist}(d,d_0)^N\big).         \tag{5}
\]
先在 \(\lambda_0\) 展开局部两维实坐标 \(x\) 下的 \(N\) 阶 Taylor 多项式 \(P(x)\)（远场值）。若其 \(L^2\) 范数没有 \(c|x|^N\) 下界，对半代数集 \(x\ne0,\ y|x|^{2N}=\|P(x)\|^2\) 在原点用[解析弧选择引理 2.6](https://wrap.warwick.ac.uk/id/eprint/59560/1/WRAP_thesis_Trotman_1977.pdf#page=30)，得实解析弧 \(x(t)=a t^h+\cdots,\ a\ne0\)，使 \(L(\lambda_0,d(x(t)))=o(t^{hN})\)。于是 \(g\) 沿弧的 \(jh\) 阶导数，\(0\le j\le N\)，全部无散射。模 \(L^2\) 后，仅看 \(-d_0\) 附近分布的主阶即得独立性，其 \(j\) 阶项为沿非零切向的 \(j\) 次方向导数乘非零系数。加上别处 \(p-1\) 个和 \(n\) 个正则向量共 \(m+1\) 个，矛盾。

最后在 \(P\) 的有限个系数与 \(v=\partial_\lambda L(\lambda_0,d_0)\) 张成的空间上由 (4) 得 \(\|P(x)+s v\|_2\ge c'(\|P(x)\|_2+|s|)\)。令 \(s=\lambda-\lambda_0\)，余项 \(O(|x|^{N+1})+o(|s|)\) 可吸收。证明完毕。

这是对真实单件列的限制。没有证明秩一根存在，秩二时仍须检验两件不同几何的完整复迹。证明为纸笔推导，反向排除有项目内交叉复核。
