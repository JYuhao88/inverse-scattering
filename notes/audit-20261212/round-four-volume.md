# 第四轮补充　共轭相位额外闭合时的体势约束

[切向 Cauchy 检验](round-four-cauchy.md) · [微分生成元](../boundary-generators.md) · [平面波互易公式](../trace-witness.md) · [第四轮报告](round-four.md)

**书面推导。** 以下专门检查一种可能的退化。它附加了关于共轭模态的等式 (1)，不能把这一等式当作匹配本身的推论。本页没有作为独立事实入图。

假定真实严格嵌套匹配。令 \(D=I,O\)，相应物理 Neumann 迹为 \(q=q_D\)，法向 \(\nu\) 从各实体指向外部。设 \(b=ikd,\ p=e^{b\cdot x}\)，\(S_D,V_D\) 分别为出射单层势和实体上的体势。记
\[
 R_0(f)=\nu\times[\Lambda(\nu f)-\nabla_\Gamma f],
 \qquad R_d(f)=R_0(f)-b\times\nu f .
\]
对一张壁，附加条件是存在常向量 \(a_D\in\mathbb C^3\) 满足
\[
 R_d(\bar q)=a_D\times\nu q.                                      \tag{1}
\]
这对应在 \(q,\bar q\) 基下切向映射的一个重特征值情形。不要求 \(m=2\)，但若从两维投影矩阵出发仍须先检查确实落在此情形。

## 1　向量的限制

置
\[
 F_D=\int_{\partial D}\nu q^2,\qquad
 P_D=\int_{\partial D}\nu |q|^2,\qquad R=\int_{\partial D}p q=-4\pi A(-d).
\]
这里 \(A\) 是同一复远场。两壁的 \(P_D=P\) 一致。对夹层内 \(U\) 和 \(\partial_j\bar U\) 用双线性 Green 恒等式，边界只剩两端 \(\nu_j|q|^2\) 的差。又有
\[
 F_D=2 b R,\qquad -d\cdot P>0.
\]
事实上 \(W=(\nabla-b)U\) 是边值 \(\nu q\) 的出射向量场，远场为 \(ik(\omega-d)A(\omega)\)。互易公式逐分量给 \(F_D=4\pi W^\infty(-d)\)。另一方面
\[
 \Lambda(\nu q)=\nabla_\Gamma q-(\operatorname{div}_\Gamma\nu)\nu q-b q .
\]
与 \(\nu\bar q\) 配对取虚部，得 \(-kd\cdot P=k\int|W^\infty|^2>0\)。严格性用到 \(A\) 在开片非零。

\(R_0\) 每个分量对无共轭的壁积分反对称。出射 DtN 的双线性对称性来自两出射解的 Green 恒等式，交叉乘积交换指标引入负号。切向微分部分则因 \(e_j\times\nu\) 的表面散度为零而反对称。用 \(q,\bar q\) 配对式 (1) 和 \(R_d q=0\)，得到
\[
 a_D\times P=0,\qquad 2b\times P+a_D\times F_D=0.               \tag{2}
\]
第一式用到 \(b\times\overline{F_D}=0\)，这依赖 \(d\) 为实方向。因 \(P\ne0\)，\(a_D\) 必为这个实向量的复倍数。若 \(P\) 不平行 \(d\)，则必有 \(R\ne0,\ a_D=P/R\)。因此这种情况下，若两壁均通过式 (1)，系数自动相同。特别是背向散射恰零且压力有横向分量时，式 (1) 已不可能。

## 2　真正读取两壁的体势条件

第一个层势 \(S_D q=p\) 在实体内成立。第二个层势 \(S_D\bar q\) 在实体内等于**同一个**整场 \(H=\bar p+\mathcal H h\)，其中 \(\mathcal H h\) 是光滑球面密度的 Herglotz 波。因为 \(S_D^+\bar q=\overline{S_D^+q}+(S_D^+-S_D^-)\bar q\)，后一个正弦核项由 \(\overline{A(-\omega)}\) 唯一确定。两壁所用远场相同。

由[切向检验末节](round-four-cauchy.md)，式 (1) 推出
\[
 H=p(C_D+a_D\cdot x)+2(a_D\cdot b)V_Dp \quad\text{在 }D.       \tag{3}
\]
也可直接检查，右侧解齐次 Helmholtz 方程，对其施 \(\nabla-b\) 得
\(a_Dp-2(a_D\cdot b)S_D(\nu p)\)。用层势生成元和切向精确核即可恢复式 (3)。由式 (2) 和 \(d\cdot P\ne0\)，若 \(a_D\cdot b=0\) 则 \(a_D=0\)。此时整场恒等式 \(H=C_Dp\) 与沿 \(d\) 的两个相反振荡频率矛盾，因为平滑 Herglotz 项沿该射线衰减。因此 \(a_D\cdot b\ne0\)。

若两壁的 \(a_D=a\) 相同，在 \(I\) 内相减即得
\[
 \boxed{\quad V_{O\setminus\bar I}p
      =\frac{C_I-C_O}{2a\cdot b}\,p \quad\text{在 }I.\quad}     \tag{4}
\]
注意 \(V_Dp\) 在 \(D\) 内的整延拓不必是其外部的出射分支，不能把式 (3) 带到实无穷远作比较。式 (4) 尚未证明不可能。若 \(P\parallel d\)，两向量只知各自平行 \(d\)，式 (2) 不保证系数相同。即使否定式 (4)，也只排除了额外闭合的一部分。一般 \(m=2,r=1\) 中共轭相位的切向残差还可以在式 (1) 的右端空间之外。
