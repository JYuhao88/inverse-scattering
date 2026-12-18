# 第 599 轮　三阶实交替型的无向轴消去和全空间排除

[598](cubic-598.md) · [579 横向四次式](defect-579.md) · [521 交叉通量](commutator-521.md) · [528 有限词反查](allwords-528.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 1　直接在一张原壁上取得矩阵

按波数一的长度单位，取含待验真实列的完整原壁实光滑荷空间 \(P\)。记 \(C=C^-\) 为余弦层内值，\(J\) 为正弦层，\(\beta_a\) 及球面辐射 Gram 型 \(J_1\) 依 [593](equator-593.md)。以下不要求候选荷的内场向外延拓，也无需先选入射方向。对任意实算子 \(T\) 记
\[
                L_T(a,b)=\beta_a(T C b)-\beta_b(T C a).
\]
取空间正交标架 \(e_1,e_2,e_3\) 及实向量 \(y\)，定义
\[
 \begin{split}
 \Omega_k&=(e_k\times x)\cdot\nabla,\qquad J_k^\circ w=w\times e_k,\\
 P_y&=-\partial_y^2,\quad
 T_{k,y}=\tfrac12(P_y\Omega_k+\Omega_k P_y),\\
 r_k&=L_{\Omega_k}(a,b),\qquad
 y^tD_k y=L_{T_{k,y}}(a,b),\qquad
 M=\sum_{k=1}^3 J_k^\circ D_k .
 \end{split}                                                       \tag{1}
\]
\(D_k\) 为实对称三阶微分读数的矩阵，\(M\) 实且无迹。\(J_k^\circ\) 只表叉乘。\(M\) 与整个 \(D_k\) 组均线性依赖于 \(a\wedge b\)，原点按同一方式固定。

假定实平面能给真束，先在真基 \(C a=f+Jb,\ Cb=h-Ja\)，\(f+ih=\xi e^{id\cdot x}\) 中计算。记
\(G=J_1(a,a)+J_1(b,b)>0\)，\(r=\sum r_k e_k\)。则
\[
 \begin{split}
 D_k&=r_k dd^t+\tfrac G2\{(J_k^\circ d)d^t+d(J_k^\circ d)^t\},\\
 M&=(d\times r)d^t+\tfrac G2(I-3dd^t).                              \tag{2}
 \end{split}
\]
确实对任一实偶多项式 \(p\)，\(P_p=p(-i\nabla)\)，有
\[
 \tfrac12\{P_p,\Omega_k\}e^{id\cdot x}
  =p(d)\Omega_k e^{id\cdot x}+\tfrac12 (J_k^\circ d\cdot\nabla p(d)) e^{id\cdot x}.
\]
花括号取反交换子。因 \(\Omega_k e^{id\cdot x}\) 恰为入射参数沿 \(J_k^\circ d\) 的导数，先对该恒等式作用 \(P_p\) 即可。不对未知障碍物数据求入射导数。两边比较两实相。球密度上反交换子反自伴并保持实结构，故两项正弦层自配对分别消失。由 \(\beta_a(h)-\beta_b(f)=G\)，
\[
          L_{\{P_p,\Omega_k\}/2}=p(d)r_k+
                              \tfrac G2 J_k^\circ d\cdot\nabla p(d).
\]
取 \(p=(y\cdot\omega)^2\) 即得第一式。用
\(\sum (J_k^\circ)^2=-2I,\ \sum (J_k^\circ d)(J_k^\circ d)^t=I-dd^t\)
得第二式。

## 2　无方向、无归一化的排除式

在任一给定实基取
\[
 u=\operatorname{tr}(M^2),\qquad v=\operatorname{tr}(M^3),\qquad
                    j=\det(J_1|_{\langle a,b\rangle}).
\]
这里 \(u\) 是矩阵平方的迹，不能替换成 Frobenius 范数平方。真匹配必有
\[
 \boxed{\quad u>0,\qquad u\ge 6j,\qquad u^3=6v^2,\qquad
                       \operatorname{rank}(u M+vI)=1 .\quad}         \tag{3}
\]
任一项失败即排掉此平面上的**全部方向和全部实换基**，包括秩一辐射。证明是在物理基令 \(w=d\times r\)，则 \(M=(G/2)I+(w-3Gd/2)d^t\)，其中 \(w\perp d\)。故在 \(d^\perp\) 为标量 \(G/2\)，剩余一个特征值为 \(-G\)，于是 \(u=3G^2/2,\ v=-3G^3/4\)，且 \(G^2\ge4j\)。换基时 \(M,r,D_k\) 乘行列式，\(j\) 乘行列式平方，故 (3) 在任一实基成立。

若通过，直接用
\[
       G_{\rm or}=-2v/u,\qquad
       N=u M+vI,\qquad \Pi=N^tN/\operatorname{tr}(N^tN)
\]
回验 (2) 中 \(G\) 换为带符号的 \(G_{\rm or}\)，\(dd^t\) 换为 \(\Pi\)。第一式右端成为 \(r_k\Pi+\frac{G_{\rm or}}2(J_k^\circ\Pi-\Pi J_k^\circ)\)。无需选择轴端点即可校验全部分量。也应要求两原壁在同一装配基下给出相同 \(M\) 和 \(r\)，若两者的原点、标架一致。真束时两壁的谱与入射均相同。严格嵌套时，任何夹层列上的该两壁一致性已由补零方程及内解 Green 配对给出，不能当作独立阻断。

## 3　一次检验整个装配

取 \(\wedge^2 P\) 中一般元 \(z\)。将 (1) 的 \(M\) 按交替性线性延拓成 \(M(z)\)，将 \(j\) 延拓成由 \(J_1\) 诱导的二次型 \(j(z)\)，允许退化。以下任一条件足以排除所有方向。

* \(u(z)\le0\) 在整个外幂上成立。这里包含 \(M\) 恒零的情形。
* \(6j(z)-u(z)\) 正定。若只半正定，则任何幸存的 \(z\) 必在其核中。在此核上若 \(u\le0\) 或没有满足 (3) 的非零可分解向量，也已排除。确有等号时，物理基的辐射 Gram 必为正标量阵，由 \((J_{11}-J_{22})^2+4J_{12}^2=0\) 得到。
* 在二重实核上只须选一组基直接检验 (3) 和 §2 的返代。一般重数也能在单位可分解向量上检验这些齐次关系。

这些判据对任意固定候选空间成立。第一、二项只需一次实矩阵定号，不必逐个测试可能的 \(d\)。若选了方向或平面才成立，不能自动推到全空间。严格定号在固定维数和读数连续的条件下稳定。

**校准与失败边界。** 与 [497](flux-497.md) 共用刚体词代数。该文的伴随等式对反自伴词约束配对的实部，此处取另一实交替读数。[39](../audit-20261212/round-thirty-nine-physical.md) 已有完整二阶矩的定轴法。本篇贡献在于只取反自伴词的实交替部分，显式消去方向，并在整个外幂上定号。已经有 [528](allwords-528.md) 的任意预定有限阶反模型，取阶数至少三即能模拟此处单个物理基的全部三阶行。事实上令 \(E=C a-J b-f+i(C b+J a-h)\)，该反模型的两份实荷与所有这些词作用于 \(E\) 的配对都为零，故 §1 的计算完全保留。不能靠宣称 (3) 对一切不同体都失败来达到原题。

若第一列不辐射且第一相已精确，则对 (1) 的任意 \(T\)，\(L_T=-\beta_b(Tf)\) 已自动成立。此时 (2) 只用这一个实相与 \(\beta_b f=-G\) 即可得到。故 [598 §2](cubic-598.md) 的第二列自身校准在这一分支不可省略为另一条交替型。

**独立复核补充。** 还有 \(d\cdot r=0\)，因为绕 \(d\) 的转动消灭入射。式 (2) 另给
\[
      K_{ij}=\operatorname{tr}(D_iD_j)-r_i r_j
                  =\tfrac12 G_{\rm or}^2(\delta_{ij}-d_i d_j).
\]
这是将 \(dd^t\) 与对称混合项作迹内积，交叉项为零，且
\((J_i^\circ d)\cdot(J_j^\circ d)=\delta_{ij}-d_i d_j\)。故 \(K\) 必半正定且有两个相等正特征值，可用 \(\Pi=I-2K/\operatorname{tr}K\) 和 \(G_{\rm or}=-\operatorname{tr}(M\Pi)\) 低次返代。598 及本篇的符号、轴标架与适用边界经独立 AI 检查。

[Lean](../../InverseScattering/CubicAxis.lean) 核验轴适配标架下的判别式、平移特征值后的零元和非零元、面积差恒等式与不等式。[首次构建](../../experiments/devcloud/20261217T125511Z-7fa41097/run.log) 因实除法需不可计算标记而失败。添加标记后[重建](../../experiments/devcloud/20261217T125603Z-c4c8757c/run.log)及[五条公理核查](../../experiments/devcloud/20261217T125603Z-c4c8757c/lean-axioms.log)通过。未形式化轴的选择、矩阵微分或 PDE。
