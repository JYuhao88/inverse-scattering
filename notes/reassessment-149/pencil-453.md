# 第 453 轮　任意核重数的三个一阶矩阵与指定方向余量

[核行补全](frozen-452.md) · [公开面矩](interpolate-449.md) · [未补行时的近匹配](caps-450.md) · [一般内球多点法](hand-409.md)

## 1　只取壁上零阶和一阶

沿用 [452](frozen-452.md) 的 \(D,\Gamma,E,K\)，\(m=\dim E>0\)。构造四个方阵 \(B,A_1,A_2,A_3\)。对 \(u\in E\ominus K\) 取
\[
 B(u,q)=\langle u,\chi S q\rangle_\Gamma,\qquad
 A_j(u,q)=(ik)^{-1}\langle u,\chi\partial_j^-S q\rangle_\Gamma.
\]
光滑外壁可取 \(\chi=1\)，横交按 [449](interpolate-449.md) 在光滑开面截断趋一，使 \(B\) 在此对角块仍可逆。对 \(c\in K\) 补以下各行，**不截断**
\[
 B(c,q)=\langle c,S'_k q\rangle_\Gamma,\qquad
 A_j(c,q)=-\frac{1}{i}\langle x_j c,S q\rangle_\Gamma.              \tag{1}
\]
只求已知自由空间核对波数的一阶导数，不用实际邻频响应。由 [452 式 (1)](frozen-452.md)，\(B\) 可逆。补行还满足
\[
 B(c,q)=2k\langle h_c,S q\rangle_D,\qquad
 A_j(c,q)=\frac{2k}{ik}\langle h_c,\partial_j S q\rangle_D .
\]
验证第二式。全空间补零的 \(h_c\) 满足
\[
 (-\Delta-k^2)(x_j\tilde h_c)
        =x_j c\delta_\Gamma-2\partial_j\tilde h_c .
\]
和 \(Sq\) 配对，左边因 \(\tilde h_c\) 在壁迹零而为零。右边分部积分得到
\(2\langle h_c,\partial_j S q\rangle_D=-\langle x_j c,S q\rangle_\Gamma\)。
上式也给 \(A_j(K,K)=0\)。任意高重数均没有反入棱上的未定义高阶迹。

因而指定的真匹配须有
\[
     L_j q=d_j q,\qquad L_j=B^{-1}A_j,\qquad j=1,2,3 .                \tag{2}
\]
真实 \(q\) 非零。还须恰为 \(\widehat q(d)=B^{-1}\beta(d)\)，其中 \(\beta\) 上块取 \(\langle u,\chi p\rangle_\Gamma\)，下块取 \(2k\langle h_c,p\rangle_D=\langle c,p'_k\rangle_\Gamma\)。以下仅用 (2) 已有结论。与 449 的差别是允许多一份冻结核导数，所需空间微分阶数始终为一。与 409 的多点法不同，这里不取一般内点，只用公开面矩。没有把 (2) 宣布为充分。

## 2　每个候选方向局部的指数有总预算

令
\[
   \sigma(d)=\min_{\|q\|_E=1}\bigg(\sum_j\|(L_j-d_j)q\|_E^2\bigg)^{1/2},
\]
范数取壁 \(L^2\)。只用三个矩阵即可求零集 \(\mathcal A\)：取三个单阵谱的笛卡尔积与实单位球相交，再验公共核。无须矩阵交换。不同联合特征值的向量线性无关，可取实线性组合分开它们。因此 \(\#\mathcal A\le m\)。

更强，若 \(\mathcal A\ne\varnothing\)，存在全局常数 \(c_*>0\) 和正整数 \(e_a\) 满足
\[
      \sum_{a\in\mathcal A}e_a\le m,\qquad
      \sigma(d)\ \ge\ c_* \prod_{a\in\mathcal A}|d-a|^{e_a}.          \tag{3}
\]
取一般实 \(t\)，\(L(t)=\sum t_jL_j\)。使 \(t\cdot a\) 两两不同，每个特征值 \(t\cdot a\) 的代数重数同时最小为 \(e_a\)。这只需避开有限个非零实或复多项式的零集，看特征多项式在 \(t\cdot a\) 展开后的首个不恒零系数即可。故总数界成立。取三个这样的线性无关 \(t\)。在 \(a\) 附近，
\[
   |\det(L(t)-(t\cdot d)I)|\ge c_t |t\cdot(d-a)|^{e_a},
\]
另一方面该行列式至多 \(C_t\sigma(d)\)，因最小奇异值至多 \(|t|\sigma(d)\) 且其余有界。取三个投影的最大值，得局部下界。余下紧集上 \(\sigma\) 离零，故 (3) 成立。空集时取空积。

## 3　真实一束，先验可计算的下界

令 \(q_G(d)\) 为真实填充体的物理外法导。把四个矩阵的列输入空间扩大到壁 \(L^2\)，记 \(B_\Gamma,A_{j,\Gamma}\)。固定测试行下这些都是有界算子，上块见 [450 §2](caps-450.md)，下块直接由 (1) 得。令 \(T=B^{-1}B_\Gamma\)，则 \(T|_E=I,\ Tq_G=\widehat q(d)\)。取
\[
   C_j=\| B^{-1} A_{j,\Gamma}(I-T)\|,\qquad
                 C=(\textstyle\sum C_j^2)^{1/2}.
\]
对 \(q_G\) 已有 \(A_{j,\Gamma}q_G=d_j B_\Gamma q_G\)，故
\[
 C\,\operatorname{dist}_{L^2}(q_G(d),E)
      \ \ge\ \bigg(\sum_j\|(L_j-d_j)\widehat q(d)\|^2\bigg)^{1/2}
      \ \ge\ \sigma(d)\|\widehat q(d)\|.                             \tag{4}
\]
即使 \(d\in\mathcal A\)，第一项残差仍可能严格正，因为 \(\widehat q(d)\) 未必在联合特征线上。若 \(\widehat q(d)=0\)，匹配也不可能。式 (4) 未除以可能为零的 \(C\)。要得到全局幂次，可在单位球上用 \(\|q_G\|\) 有正下界及 \(\|q_G-\widehat q\|\le\|I-T\|\operatorname{dist}(q_G,E)\)。距离充分小时 \(\|\widehat q\|\) 一致离零，否则直接减小常数。因此真实失配也有 (3) 同样的乘积下界。不需事先假定辐射像方向的独立余量。

**限制。** 该法的共同特征方向可能包含真同测，也可能含假阳性。只要指定非零校正列通过，则 (4) 本身给零。固定壁矩的候选方向有限和量化控制不等于排除最后一束。以上为项目内纸笔推导。
