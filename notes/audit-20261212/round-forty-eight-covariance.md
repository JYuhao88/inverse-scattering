# 第四十八轮 · 共振时可见秩不超过二的单个协方差方程

[第 41 轮单壁证书](round-forty-one-cross.md) · [完整壁拼接](round-thirty-eight-assembly.md)

## 1　输入和精确结论

固定有界连通光滑声软域 \(D\subset\mathbb R^3\)，外域连通，\(\Gamma=\partial D\) 取实体外法向 \(\nu\)。令 \(k>0\)，取复线性单射
\[
 z\in\mathbb C^m\longmapsto f_z\in C^\infty(\bar D),\qquad
 (\Delta+k^2) f_z=0,\qquad m\ge1.
\]
记 \(P_j=(ik)^{-1}\partial_j\)，\(\gamma\) 为内侧值迹。读数 \(R\) 是到一个 Hilbert 空间的复线性映射，仅要求它在
\[
 \mathcal L=\operatorname{span}\{\gamma f_z,\gamma P_j f_z:
                                  z\in\mathbb C^m,\ j=1,2,3\}
\]
上单射。设
\[
 Bz=R\gamma f_z,\qquad T_jz=R\gamma P_j f_z .
\]
允许 \(k^2\) 是任意重数的内部 Dirichlet 特征值，\(\gamma\) 可以消去非零内解。可以取 \(R\) 为恒等映射，也可用 [aa5b8f07c45e8026](../../experiments/danus/signed-runs/round41-cross/aa5b8f07c45e8026.md) 的 \(R=-G_D\)，后者将壁值送到外域出射远幅的相反数。全角或任意非空开角窗中远幅为零，均由解析性和 Rellich 唯一性推出原壁值为零。若离散化，此处需要联合分离 \(\mathcal L\)，没有沿用仅对各 \([B,T_j]\) 分别分离的取样条件。

**定理。** 设非零厄米半正定矩阵 \(X\) 满足
\[
                 \sum_{j=1}^3 T_j X T_j^* = B X B^* .               \tag{1}
\]
若 \(\ell=\operatorname{rank}(BXB^*)\le2\)，则 \(\operatorname{rank}X=\ell\)，并且
\[
 X=\sum_{a=1}^\ell z_a z_a^*,\qquad
 f_{z_a}(x)=c_a e^{ik d_a\cdot x},\qquad
 c_a\ne0,\ d_a\in S^2\subset\mathbb R^3 ,
\]
各方向互异。反过来，任何这种和都满足 (1)。

因此，若 \(\operatorname{rank}B\le2\)，尤其完整拼接维数 \(m\le2\)，则**只用一个协方差等式就能判定有无实平面波**。无需额外约束混合动量，也无需预设 \(B\) 或体解经值迹后的读数单射。对 [完整拼接空间](../../experiments/danus/signed-runs/round38-joint/d2bdc43b5f38550b.md)，取两张物理壁的任一张，有 \(f_z=S_D^+q_z|_D\)，其单射性和出现平面波等价于原两体真实同测，均由第 41 轮所引用的拼接定理保证。若 \(\operatorname{rank}B>2\)，本定理仍刻画所有 \(\operatorname{rank}(BXB^*)\le2\) 的见证，不处理更高可见秩。

## 2　消去共振产生的不可见列

先说明 \(\Gamma\) 连通。取任一连通分量 \(\Sigma\)，用给定定向定义
\[
 V(x)=\int_\Sigma \nu(y)\cdot\frac{y-x}{|y-x|^3}\,dS_y .
\]
分布意义下 \(\nabla_x V=-4\pi\nu\,\delta_\Sigma\)。事实上记 \(E=(y-x)/|y-x|^3\)，对常向量 \(a\) 有
\(\partial_{a,x}E=\operatorname{curl}_y(a\times E)-a\,\operatorname{div}_y E\)。前者的通量由 Stokes 为零，后者用 \(\operatorname{div}_y E=4\pi\delta_x\)。可先与 \(x\) 的光滑测试函数配对再作曲面积分。因此 \(V\) 在 \(D\) 和外域各为常数，且两常数不同，否则它几乎处处常值，分布梯度为零。若还有另一壁分量，\(V\) 在该分量邻域光滑，迫使两常数相同，矛盾。故壁上任意两点可用分段光滑路径相连。另有 Gauss 映射满射到 \(S^2\)，因为每个方向最大化线性高度的壁点具有该外法向。

写 \(X=CC^*\)，其中 \(C\) 满列秩 \(r\)。记内场行向量
\[
 F=(f_{C_1},\ldots,f_{C_r}),\qquad h=\gamma F .
\]
内场各列线性独立。由 (1) 在 \(\operatorname{ran}(BC)^\perp\) 上测试平方和，得
\(\operatorname{ran}(T_j C)\subseteq\operatorname{ran}(BC)\)。
若 \(\ell=0\)，则内场所有值迹及梯度迹都为零，Cauchy 唯一性已给矛盾。这里和后文的局部 Cauchy 唯一性均可由跨开片补零、弱方程和内点唯一延拓得到。

对 \(C\) 作右酉变换，使 \(h\) 前 \(\ell\) 列独立，余列为零。若有不可见列 \(f\)，由像包含和 \(R\) 在联合迹空间的单射性，
\[
             \gamma\nabla f=\sum_{a=1}^\ell h_a v_a,\qquad
                   v_a\in\mathbb C^3\ \text{为常向量}.
\]
由于 \(\gamma f=0\)，该梯度必须平行于 \(\nu\)。而 \(\operatorname{span}_{\mathbb C}\{v_a\}\) 是 \(\mathbb C^3\) 的真子空间，故必有非空开壁片的法向不在其中。在此片梯度迹为零，连同值迹由 Cauchy 唯一性得 \(f=0\)，与列独立矛盾。故 \(r=\ell\)。

## 3　切向相容性迫使矩阵对易

现在有唯一常矩阵 \(A_j\in\mathbb C^{r\times r}\) 使
\[
       T_j C=BC A_j,\qquad \gamma P_j F=h A_j,\qquad
                      \sum_j A_j A_j^*=I .                        \tag{2}
\]
最后一式由 (1) 和 \(BC\) 满列秩得到，因子顺序不能颠倒。沿壁曲线 \(x(t)\)，
\[
                h'=ik h\sum_j x'_j A_j .                           \tag{3}
\]
因此 \(h\) 作为一行在任何点都不为零，否则沿壁运用 ODE 唯一性将使所有值迹恒零。在局部壁图上交换两坐标导数，图的二阶项相消，两个坐标切向量的叉积为法向的非零倍数，故
\[
 h(x)\big(\nu_1[A_2,A_3]+\nu_2[A_3,A_1]+\nu_3[A_1,A_2]\big)=0 .      \tag{4}
\]

若 \(r=1\) 对易显然。若 \(r=2\)，上述矩阵铅笔的每个实单位法向取值均奇异，因 Gauss 映射满射及 \(h(x)\ne0\)。行列式是齐次多项式，先对所有实三元组为零，继而对所有复三元组为零。三个对易子的复张成空间至多一维。事实上无迹矩阵
\(\left(\begin{smallmatrix}a&b\\c&-a\end{smallmatrix}\right)\)
的行列式 \(-a^2-bc\) 是三维非退化二次型，恒零子空间包含于自己的极化正交补，故维数至多一。

若有非零对易子，铅笔可写成 \((\lambda\cdot\nu)N\)，其中 \(\lambda\ne0\)，\(N\) 是固定非零奇异矩阵。可取 \(\lambda\cdot\nu\ne0\) 且有两不平行法向的一个开片。为看清这一点，取内部一点为原点，最远壁点的外切包围球迫使该点两主曲率严格正，局部上图与球上图相切且不超过它。故该处 Gauss 映射的像含开集，不可能全在 \(\lambda\cdot\nu=0\) 中。缩片即得所需法向变化。

在此片上，\(h(x)\) 处处张成同一条行直线 \(\ker_{\rm left}N\)。由 (3) 每个切向 \(t\) 对应的 \(\sum t_jA_j\) 右作用保持该线。两个不同的切平面张满 \(\mathbb R^3\)，所以每个 \(A_j\) 都保持此线。再由 (3) 沿任意路径传播，整壁 \(h\) 均在该线上，违反两个迹列独立。可见矩阵两两对易。这个论证只使用一小片的法向变化，允许壁上另有平片。

## 4　共等距约束和实方向

在 \(r=2\) 时取共同单位左特征向量，完成为酉基。共同左特征向量可由依次限制到不变特征子空间得到。更换 \(C\) 的右酉基后
\[
 A_j=\begin{pmatrix}\lambda_j&0\\t_j&\mu_j\end{pmatrix},\qquad
 |\lambda|^2=1,\quad \lambda\cdot\bar t=0,\quad
                  |\mu|^2+|t|^2=1.
\]
最后三式来自 (2)。若 \(\lambda=\mu\)，则 \(t=0\)。否则对易关系给 \(t\) 正比于 \(\lambda-\mu\)，若 \(t\ne0\)，则 \(\lambda\cdot\bar\mu=1\)，与 \(|\mu|<1\) 矛盾。因此三矩阵同时酉对角。包括 \(r=1\) 在内，每个新列 \(f\) 满足
\[
     \gamma\nabla f=ik\lambda\,\gamma f,\qquad
     \sum_j|\lambda_j|^2=1,\qquad
     \gamma f=c e^{ik\lambda\cdot x},\quad c\ne0 ,
\]
最后一式由 (3) 和壁连通得到。

还须排除复方向，不能把厄米范数一当成 \(\lambda\cdot\lambda=1\)。用实应力张量
\[
 S_{ij}=2\Re(\partial_i f\,\overline{\partial_j f})
                       -\delta_{ij}(|\nabla f|^2-k^2|f|^2).
\]
由 Helmholtz 方程直接求导得它无散度。壁上标量对角修正因厄米范数一而消失。写 \(\lambda=a+ib\)，以 \(2k^2|c|^2\) 除去常数，积分 \(S\nu\) 即得
\[
 0=(aa^T+bb^T)\int_\Gamma\nu e^{-2kb\cdot x}\,dS
   =-2k(aa^T+bb^T)b\int_D e^{-2kb\cdot x}\,dx .
\]
点乘 \(b\) 得 \((a\cdot b)^2+|b|^4=0\)，故 \(\lambda\) 实且为单位向量。此时真平面波是 Helmholtz 解，和该列有相同 Cauchy 数据，因此二者在 \(D\) 内相同。列独立保证方向互异。各次酉变换均保持 \(CC^*=X\)。反向代入 \(T_jz_a=(d_a)_j Bz_a\) 直接验证 (1)。

## 5　不要求权算子为正的严格证书

现在假定 \(\operatorname{rank}B\le2\)。在所有读数的有限维张成空间上，有如下等价关系
\[
 \text{无实单位方向的平面波}
 \quad\Longleftrightarrow\quad
 \exists H=H^*,\qquad
             Q_H=\sum_{j=1}^3 T_j^* H T_j-B^*H B\succ0.            \tag{5}
\]
由定理，无平面波时紧凸集
\(\{\sum_j T_j X T_j^*-BXB^*:X\succeq0,\ \operatorname{Tr}X=1\}\)
不含零。取距零最近的元素 \(H\)，它与该集每个元素的 Hilbert–Schmidt 配对都至少为 \(\|H\|_{\rm HS}^2>0\)，给 (5)。反方向直接代入平面波列。

允许 \(H\) 有负谱。只要 \(s>0\) 足够小，\(W=I+sH\succ0\)，并且
\[
 \begin{split}
 M&=B^*B+\sum_jT_j^*T_j,\qquad K_j=B^*T_j+T_j^*B,\\
 R_s&=M-B^*WB-\sum_j T_j^*W^{-1}T_j=s Q_H+O(s^2)\succ0 .
 \end{split}
\]
故
\[
 Z=\operatorname{Gram}[W^{1/2}B,-W^{-1/2}T_1,-W^{-1/2}T_2,-W^{-1/2}T_3]
                 +\tfrac14\operatorname{diag}(R_s,R_s,R_s,R_s)
\]
严格正定，\(\sum_{i=0}^3Z_{ii}=M,\ Z_{0j}+Z_{j0}=-K_j\)，正是第 41 轮的严格证书。

**证据。** 第 1 至 5 节所述定理已获 Danus 独立 AI 文本核查。对应[事实 efb17719da113982](../../experiments/danus/signed-runs/round48-covariance-two/efb17719da113982.md)、[核验 226554931cc3ce84](../../experiments/danus/signed-runs/round48-covariance-two/verification.json)、[原生回执](../../experiments/danus/signed-runs/round48-covariance-two/receipt.json)与[哈希清单](../../experiments/danus/signed-runs/round48-covariance-two/SHA256SUMS)。未就 PDE 推导做 Lean 内核验证。

## 6　为何保留负谱，以及怎样直接构造

本节为书面补注，未随上面提案另行核查。

### 6.1　强加 \(H\succeq0\) 的真实反例

[第 41 轮第 6.2 节](round-forty-one-cross.md#62不能任意删去最后一个平方项)的同心球对已足够。取 \(k=1\)，\(\tan b=b,\ \pi<b<3\pi/2\)，\(a=b-\pi\)。夹层正首模 \(w(r)=\sin(r-a)/r\) 单重。在外球中拼接产生非零倍数的 \(f=j_0(r)=\sin(r)/r\)，它在 \(r=b\) 处值非零而梯度为零。故 \(B\ne0\)，所有 \(T_j=0\)。该例不含实平面波，仍有
\(\sum_jT_j^*H T_j-B^*HB\preceq0\)
对一切 \(H\succeq0\) 成立。沿壁再对零梯度值迹取切向导数，或对读数换正定耗散权，都不会改变这个障碍。此处 \(P_j f\) 给出了内部共振不可见解。例子只反驳要求 \(H\) 非负的额外限制，对 (5) 并无冲突。

### 6.2　可见秩至多二时的有限构造

不必先求出紧凸集的最近点。设 \(U_0=\mathbb C^m\)，按读数定义
\[
 U_{n+1}=\{z\in U_n:T_j z\in B U_n\ \text{对全部 }j\}.
\]
至多 \(m\) 次严格降维后取稳定空间 \(U_\infty\)。这里仅使用迹读数上的返回，尚未假设任何体内导数返回。在 \(\operatorname{rank}B\le2\) 时，\(B|_{U_\infty}\) 单射。事实上若 \(Bz=0\)，则 \(\gamma\nabla f_z\) 的三个分量皆落在至多两维的迹函数空间，按第 2 节法向真子空间论证即得 \(z=0\)。

若稳定空间非零，限制其上写 \(T_j=B A_j\)。第 3 节从 (3) 至 (4) 的论证只需要三个读数都返回同一空间以及迹列独立，不需要 \(\sum A_jA_j^*=I\)，故 \(A_j\) 对易。在一维或二维取共同上三角基。若某个对角三元组 \(\lambda\) 有 \(|\lambda|=1\)，它必有共同右特征向量。第一组取首基向量即可，若两组不同，则取一张对角元不同的矩阵，其两个特征线都被其余两张保持。沿该特征向量取列，第 4 节的应力论证给出实平面波。

若所有对角三元组模均不等于一，把第 \(a\) 个基向量乘 \(\delta^a\)，使严格上三角项在 \(\delta\downarrow0\) 时趋零。在对应的 \(B U_\infty\) 读数基中令厄米形式 \(H\) 的矩阵为
\(\operatorname{diag}_a\operatorname{sign}(|\lambda^{(a)}|^2-1)\)。
在该缩放基下 \(Q_H\) 趋于对角元为
\(\big||\lambda^{(a)}|^2-1\big|\) 的正定矩阵，故小的固定 \(\delta\) 就足够。将该形式在 \(B U_\infty\) 的正交补上扩零。若稳定空间为零则直接从 \(H=0\) 开始。

从深到浅，若已有 \(Q_H\) 在 \(U_{n+1}\) 上严格正，给 \(H\) 加上 \(C\Pi_{(BU_n)^\perp}\)，则在 \(U_n\) 上给 \(Q_H\) 增加的二次型是
\(C\sum_j\|\Pi_{(BU_n)^\perp}T_jz\|^2\)，恰以 \(U_{n+1}\) 为核。按核及其正交补取 Schur 补，取充分大的有限 \(C\) 即能升到 \(U_n\)。如此得 (5) 的严格证书。这个构造也只判定给定候选，尚未说明一般几何的返回空间为何不会含实单位方向。
