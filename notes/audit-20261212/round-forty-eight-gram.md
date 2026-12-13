# 第四十八轮　从物理读数直接构造第 41 轮的正定证书

[本轮报告](round-forty-eight.md) · [半正定等价定理](round-forty-one-cross.md) · [独立反驳式审查](round-forty-one-audit.md) · [秩二协方差检验](round-forty-eight-covariance.md)

## 1　证书的两个入口

仍取任意固定 \(k>0\)、两个不同的非空有界连通光滑三维声软域，各自外域连通。匹配指存在同一束实单位方向平面波，零总场 Dirichlet 迹、散射修正 Sommerfeld 出射、全方向复散射远场相等。先执行[完整双壁拼接](round-thirty-eight-assembly.md)，其中 \(K\) 不连通、共同暴露开片、拼接维数 \(m=0\) 的情形已排除。对剩余 \(m>0\) 在任一张原壁取
\[
 P=\frac{\nabla}{ik},\quad
 Bz=\mathcal R\gamma f_z,\quad T_jz=\mathcal R\gamma P_j f_z,\quad
 M=B^*B+\sum_jT_j^*T_j,\qquad K_j=B^*T_j+T_j^*B .
\]
\(\mathcal U=\{f_z\}\) 是该实体 \(D\) 内来自完整拼接的场，\(\gamma\) 为内值迹，\(\mathcal R\) 取带负号的外 Dirichlet 数据至远幅映射。可只在所有列的联合像空间上工作。该映射在迹上单射来自出射性和 Rellich。它不保证值迹在内部场空间上单射。

本轮直接计算 \(4m\) 阶矩阵，目标为
\[
 Z\succ0,\qquad \sum_{i=0}^3 Z_{ii}=M,\qquad
             Z_{0j}+Z_{j0}=-K_j.                                      \tag{1}
\]
一份 (1) 排除该几何、该频率下全部实方向。若无 (1)，第 41 轮给出至少一个匹配方向。对指定 \(d\)，仍需核对该方向的三条 \(T_j z=d_j Bz\)，不能从其他方向匹配直接推出指定方向可行。

| 读数条件 | 构造所需输入 | 涵盖范围 |
|---|---|---|
| \(\mathcal R\gamma\) 在 \(\mathcal U+\sum P_j\mathcal U\) 上单射 | 逐层投影、三角化和标量缩放 | 任意 \(m\)，不用求解额外 SDP |
| \(B\) 单射或 \(\operatorname{rank}B\le3\) | 一个厄米权和三个厄米修正的线性严格不等式 | 包括全部 \(m\le4\)，允许内部共振 |
| \(\operatorname{rank}B\le2\) | 一个允许不定的厄米权 | 无需三个修正，详见[独立证明](round-forty-eight-covariance.md) |

这些构造利用了拼接以后的读数。它们不会凭空保证任意两张壁都排除了真实平面波。

## 2　沿微分链反向加权

[事实 c23a3c67f45fddbb](../../experiments/danus/signed-runs/round48-gram/c23a3c67f45fddbb.md) · [核验 95253d76a19a9b4e](../../experiments/danus/signed-runs/round48-gram/verification.json)

取 \(\mathcal U_0=\mathcal U\) 并迭代
\[
 \mathcal U_{n+1}=\{f\in\mathcal U_n:P_j f\in\mathcal U_n,\ 1\le j\le3\}.
\]
至多 \(m\) 次降维后稳定。稳定空间上三算子对易，共同上三角化，且 \(\sum P_j^2=I\)。每个对角三元组 \(\lambda\) 均为共同特征值。可先取区分所有不同三元组的线性组合，在各广义特征空间求共同特征向量。由最后一个非零坐标辨认其三元组。

若某 \(\lambda\) 实，则 \(\sum\lambda_j^2=1\)，共同特征场是平面波常数倍，由完整拼接得到实际匹配。若全不实，逐个有
\[
               \sum_j|\lambda_j|^2=1+2\sum_j(\Im\lambda_j)^2>1.
\]
把第 \(l\) 个三角基向量乘 \(\delta^l\) 并定义新基正交归一。严格上三角项随 \(\delta\to0\) 消失，故有严格正增长的内积。经 \(\mathcal R\gamma\) 运到读数空间，在正交补扩零，得到 \(H\succeq0\)。稳定空间为零时从 \(H=0\) 开始。

若增长式已在 \(\mathcal U_{n+1}\) 严格为正，则给 \(H\) 加上 \(C\Pi_{(\mathcal R\gamma\mathcal U_n)^\perp}\)。在 \(\mathcal U_n\) 中增量除以 \(C\) 为
\[
                  \sum_j\|\Pi_{(\mathcal R\gamma\mathcal U_n)^\perp}
                                    \mathcal R\gamma P_j f\|^2 .
\]
联合单射性使其核恰为 \(\mathcal U_{n+1}\)。在核上和正交补上分块，用 Schur 补取有限大 \(C\) 即可。降到零层得
\[
                   S_0=\sum_j T_j^* H T_j-B^*H B\succ0.
\]
取 \(W=I+sH\)，则
\[
 R_s=M-B^*WB-\sum_j T_j^*W^{-1}T_j
              \succeq sS_0-s^2\sum_j T_j^*H^2 T_j.
\]
以右侧正定为准选 \(s>0\)，将下一节公式中的 \(G_j\) 全设为零即得 (1)。所有矩阵在候选几何确定后计算。

**落实到物理排除。** 对[无容量限制的曲管与弱星形体](round-forty-eight-focus.md)取管壁。板宽 \(w/k\) 使管内 Dirichlet 谱底至少为 \(k^2\pi^2/w^2>k^2\)，故联合单射成立。远源投影和局部衰减已经排除实方向，该算法遂给出严格证书。只用板宽不能排除外部匹配，第二张壁的条件用在非局部排除中。

## 3　允许共振的协方差和通量约束

[事实 70f0a8c1c9bcfd53](../../experiments/danus/signed-runs/round48-tilt/70f0a8c1c9bcfd53.md) · [核验 8fcad58859a227a3](../../experiments/danus/signed-runs/round48-tilt/verification.json)

令 \(H,G_1,G_2,G_3\) 为读数空间上的厄米矩阵，允许不定。检验
\[
 S=\sum_j T_j^* H T_j-B^*H B
       +i\sum_j(B^*G_j T_j-T_j^*G_j B)\succ0.                          \tag{2}
\]
这次 \(B\) 本身可以有核。取 \(s>0\) 足够小，
\[
 \begin{split}
 W&=I+sH,\qquad A=W^{1/2} B,\qquad
 C_j=W^{-1/2}(T_j+i sG_j B),\\
 Z&=\operatorname{Gram}[A,-C_1,-C_2,-C_3]
     +\tfrac14\operatorname{diag}_4\left(M-A^*A-\sum C_j^*C_j\right).
 \end{split}                                                         \tag{3}
\]
括号内为 \(sS+O(s^2)\)，故严格正定。交叉项里 \(i s B^*G_j B\) 的厄米部分为零，保留 (1)。这个充分方向对任意秩成立。

反过来，若 (2) 不可行，对实线性像与开正锥作分离，逐个配对四个权，得到非零 \(X\succeq0\) 满足
\[
       \sum_j T_j X T_j^*=B X B^*,\qquad
                         T_j X B^*=B X T_j^*.                          \tag{4}
\]
分解 \(X=CC^*\)，\(r=\operatorname{rank}X\)。在右侧酉换基得 \(BC=[U,0]\)，\(U\) 有 \(\ell=\operatorname{rank}(BXB^*)\) 个独立列。由 (4)
\[
 T_j C=[U D_j,U E_j],\qquad D_j=D_j^*,\qquad
                        \sum_j(D_j^2+E_j E_j^*)=I_\ell.
\]
因 \(M\succ0\)，\(\ell\ne0\)。当 \(\ell=r\)，取 \(Y_j=C D_j C^*\) 即得第 41 轮零成本解，归一化后可分解成真实匹配方向。此处没有预设 \(D_j\) 对易。

**显式步长，书面补充。** 不需要通过反复试探来理解 (3) 的余项。置 \(L_j=H T_j-iG_j B\)，则 \(T_j+i sG_j B=W T_j-sL_j\)。逐项展开得到
\[
 M-A^*A-\sum_j C_j^* C_j=sS-s^2\sum_j L_j^* W^{-1}L_j.
\]
取 \(s>0\) 满足 \(2s\|H\|\le1\) 和 \(4s\sum_j\|L_j\|^2\le\lambda_{\min}(S)\)，便有 \(W\succeq I/2\) 和 \(Z\succeq s\lambda_{\min}(S)I/8\)。这只使用已求得的权和固定坐标中的读数，没有一般几何的一致裕量。

### 不可见列强迫的法向导数关系

若 \(r>\ell\)，取任意一个零值迹列 \(h\)。记 \(F\) 为前 \(\ell\) 列的值迹行向量，\(e_j\) 取 \(E_j\) 对应列，\(N=[e_1,e_2,e_3]\)。从读数还原实际迹，得
\[
 FN=g\nu^\top,\quad g=\partial_\nu h/(ik),\qquad
                 \partial_v F=ik F D_v,\quad D_v=\sum v_jD_j
\]
对任意切向 \(v\) 成立。若 \(g\) 在开片消失，则 \(h\) 的 Cauchy 数据为零，违反内部单射。故 \(N\) 的行空间包含全体法向，\(\ell\ge3\)。

若 \(\ell=3\)，\(N\) 可逆。在 \(g\ne0\) 上切向微分，右乘切平面投影后消去 \(g\)，由稠密性延到整壁，
\[
 (d\nu_x(v))^\top=ik\nu^\top N^{-1}D_v N(I-\nu\nu^\top).              \tag{5}
\]
同一线性切平面上，右侧换反法向时变号。取以任一内点为心的最小包围球的切点，记该处法向为 \(n\)。从距离平方极大知 \(d\nu\) 在该点至少为 \(I/R\)。取法向 \(-n\) 的支撑点，沿高度极大处 \(d\nu\) 半正定，与 (5) 矛盾。此步无需两域凸，也无需给出统一曲率界。

因此若 \(B\) 单射或 \(\operatorname{rank}B\le3\)，(4) 的每个非零解都分解成真实匹配列，(2) 与无实方向匹配等价。尤其包含全部 \(m\le4\)。更一般时，任何未被此证明分解的解都必须满足
\(r>\ell\ge4\)。这只限制了 (4) 中可能额外出现的解。真实匹配本身始终可以产生 \(r=\ell=1\) 的解，不能据此宣布低重数唯一性。

## 4　反驳与尚未解决的条件

[真实共振球例](round-forty-one-cross.md#62不能任意删去最后一个平方项)在外球壁有 \(B\ne0,\ T_j=0\)，且没有实际匹配方向。于是强制 \(H\succeq0\) 时 (2) 失败，即使允许三个 \(G_j\) 也无补救。任意共振时不能照搬第 2 节的正权构造。独立代理给出的[秩至多二证明](round-forty-eight-covariance.md)允许不定 \(H\)，甚至可删去三个 \(G_j\)。

下一步分别检查两件事。对 \(\ell\ge4\) 的不可见列，\(N\) 不再是方阵，需排除切向微分中来自其左核的项，或找出满足 (4) 的实际反模型。对真实秩一列，即使只在 \(m=2,r_{\rm st}=1\)，仍需利用两壁关系证明不可能有 \(T_j z=d_j Bz\) 的非零解，或者构造真实几何。第一件事单独解决仍不能代替第二件事。

## 5　四维可见像上的球面反模型

[事实 632bb06a58bf9cba](../../experiments/danus/signed-runs/round48-sphere/632bb06a58bf9cba.md) · [核验 1733f3d7f499d434](../../experiments/danus/signed-runs/round48-sphere/verification.json)

这检验第 3 节最后的秩界。只保留真实光滑壁、相容的一阶切向迹以及一个完整 Dirichlet 本征模。没有强加其余各列的内部 Helmholtz 可实现性。

取 \(k=1\)，半径 \(\pi\) 的球面，\(\nu=x/\pi\)，
\[
 t=1/\sqrt3,\quad a=\sqrt3/\pi,\quad \beta=\sqrt{2/3},\quad
 F=(\nu_1,\nu_2,\nu_3,a),\quad B=[F,0].
\]
在这四个值迹生成的空间上规定它们正交归一。用四维标准列定义
\[
 D_j=i t(e_j e_4^*-e_4 e_j^*),\qquad E_j=\beta e_j,\qquad T_j=F[D_j,E_j].
\]
各 \(D_j\) 厄米，\(\sum(D_j^2+E_j E_j^*)=I\)，故 \(X=I_5\) 满足 (4)。对每个切向 \(v\)，\(i\sum v_j T_j=(v^\top/\pi,0,0)=\partial_v B\)。第五列零值迹与梯度 \(i\beta\nu\) 来自真实的 \(h=-i\beta\pi\sin(r)/r\)。

然而原检验 (1) 已有严格证书。记 \(z=(u,y,s)\in\mathbb C^3\oplus\mathbb C^2\)，\(w=(2it,\beta)\)，取 \(Az=w(y,s)^\top,\ C_j z=u_j\)。有 \(A^*C_j+C_j^*A=K_j\)，而
\[
 M-A^*A-\sum C_j^*C_j
 =\tfrac13 I_3\oplus
 \begin{pmatrix}2/3&-i\sqrt2/3\\ i\sqrt2/3&4/3\end{pmatrix}\succ0 .
\]
直接代 (3) 的第二行即可。因而这组数据有 (4) 的非零解，却没有任何真实单位方向列。

具体缺失的是第四列的内部 Green 相容性。若它有正则 Helmholtz 延拓，与球内 Dirichlet 模 \(\sin r/r\) 作 Green 配对，会要求常数 \(a\) 乘常数法导 \(-1/\pi\) 的面积积分为零。该积分非零。结论只否定上述局部条件的充分性。下一轮可先给 (4) 加入全部共振模的这种配对，再检验其法导数据能否由同一内部解同时实现。
