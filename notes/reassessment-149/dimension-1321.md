# 第 1321 轮　非零角矩迫使零密度混合支撑的 Hausdorff 维数严格大于二

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1318 极限](density-1318.md) · [1319 平坦性](flat-1319.md) · [1320 局部量](endpoint-1320.md)

## 一　结论

沿用 [1320 截断稿](endpoint-1320.md) 的无口袋临界极限。即固定 \(k,R\) 及差室总场二范数上界，严格嵌套或两侧差室在空间不交，假定每间邻接 G 的室的相位能量比 \(\gamma_W\) 一致趋零。取同样子列与记号，
\[
 \nu=LV=\sum_i c_i\mu_i,\quad S_i=\operatorname{supp}\mu_i,\quad
 S=\bigcup_i S_i,\quad D_i(x)=\limsup_{r\downarrow0}r^{-2}\mu_i(B_r(x)).
\]
记 \(i\sim j\) 表示 \(\Im(\bar c_i c_j)\ne0\)，即方向不共实直线。置
\[
 Z=\left(\bigcup_{i\sim j}(S_i\cap S_j)\right)
       \cap\{x:\ \forall l,\ D_l(x)=0\},\qquad s_0=1+2\beta,\qquad
 \beta=\pi/\theta_4-2\in(1/2,1)
\]
其中 \(\theta_4\) 见 [1317](holder-1317.md)。则
\[
               \boxed{\quad |\nu|(Z)=0,\qquad
                         \mathcal H^{s_0}(Z)>0 .\quad}               \tag{1}
\]
对任意固定紧集 K 满足 \(\mathcal H^{s_0}(\partial K)=0\)，都有 \(\delta,\epsilon>0\)，使符合所列波数、球、能量及无口袋条件的不同同测对，只要填充体 \(G^c\) 到 K 的 Hausdorff 距离小于 \(\delta\)，便有某间公开邻室
\(\gamma_W\ge\epsilon,\ \lambda_1^D(W)\le(1-\epsilon^2)k^2\)。否则同时取距离及最大比值小于 \(1/n\)。按 [1320 §二](graph-1320.md) 的证明 \(S\subset\partial K\)，与 (1) 矛盾。特别地，极限边界维数小于 \(s_0>2\) 即可，无需开图或面积界。需看整个极限边界，不能只看承担极限荷的整流子集。

## 二　局部化对称截断

令 \(e=d\) 为极限入射方向。沿用截断稿的实核 K（下文 K 仅表示核），光滑项 \(H_i\) 及
\[
 T_{i,r}(x)=\partial_{ee}H_i(x)
   -\sum_{j\sim i}\Im(\bar c_i c_j)\int_{|x-y|>2r}
                              \partial_{ee}K(x-y)\,d\mu_j(y).
\]
取紧支光滑测试 \(\varphi\)，定义
\[
 T(\varphi)=\lim_{r\downarrow0}\sum_i\int \varphi(x)T_{i,r}(x)\,d\mu_i(x).
                                                                    \tag{2}
\]
将含核项对称化，原来的 \(\varphi(x)\) 换为 \((\varphi(x)-\varphi(y))/2\)，核及有序对求和不变。由 [1320 分摊式 (2)](packing-1320.md)，对 \(i\sim j\) 每个小球均有
\[
                 \mu_i(B_a)\mu_j(B_a)\le C a^{4+2\beta}.             \tag{3}
\]
固定球内以边长 a 的网格，给各格加一层邻格，有 \(O(a^{-3})\) 个块覆盖全部距离小于 a 的点对。故在 \([a/2,a)\) 环带上，对称化积分的绝对值至多
\(C\|\nabla\varphi\|_\infty a^{2\beta-1}\)，二进可和。由此 T 存在，为至多一阶的分布，支撑包含于 S。对在 S 邻域等于一的测试有
\[
               T(\varphi)=-k^3\int_{S^2}
                      (1-(d\cdot\omega)^2)|A_\infty(\omega)|^2
                            \,d\omega <0                              \tag{4}
\]
见 [1318 §六](area-1318.md) 与 [1317](support-1317.md)。

以下取测试支于 \(B_r(z)\) 且
\(\|\varphi\|_\infty+r\|\nabla\varphi\|_\infty\le1\)。对充分小的 r 将证
\[
 |T(\varphi)|\le C r^{s_0},\qquad
 |T(\varphi)|\le C_z r^5\quad\text{若有 }l\text{ 使 }D_l(z)>0 .       \tag{5}
\]
另有 \(\operatorname{supp}T\subset\bigcup_{i\sim j}(S_i\cap S_j)\)。确实在此有限并集外的点附近，可取小球使球内出现的方向共实直线。支在更小同心球的测试，在 (2) 所有异向项都与另一变量有正距离。按 [1319 §三](flat-1319.md)，二阶系数在 \(\mu_i\) 几乎处处为零，此处可直接有界收敛。

## 三　尺度内的奇核

比较 (2) 与在同一测试下的 r 截断。对 \(a=2r,r,r/2,\ldots\)，只需覆盖 \(B_{3r}(z)\) 内距离处于 \((a/2,a]\) 的点对，至多 \(C(r/a)^3\) 个加宽的邻格块。按 (3)，每对方向的该环带乘积测度不超过 \(Cr^3 a^{1+2\beta}\)。乘 \(C r^{-1}a^{-2}\) 求和给 \(Cr^{1+2\beta}\)。

若 \(D_l(z)>0\)，每对不共线方向中至少一个异于 l。[1319 式 (1)](flat-1319.md) 给出同一乘积测度的另一上界 \(C_{z,N} r^N\)，对任意 N。固定 \(2/(1+2\beta)<\lambda<1\)，两界按权 \(\lambda,1-\lambda\) 取几何平均。乘上述核界后，a 的幂为 \(\lambda(1+2\beta)-2>0\)，故可和。选 N 足够大，所得界至多 \(C_zr^5\)。

## 四　尺度外的系数

记 \(\theta(x,r)=|B_r(x)\cap\{V=0\}|/|B_r|\)，以截断稿的 \(P_i,P_j\) 表示为这对方向选择投影后的两相乘积四次根。取固定小 \(R_0>0\)。对 \(r\le R\le R_0\)，
\[
 \begin{split}
 A_i&=\int_{B_r(z)}\theta(x,r)^{-7}\,d\mu_i(x)
                         \le C R^2 P_i(64R,z),\\
 A_i\,\mu_j(B_{5R}(z))&\le C R^{4+2\beta}. 
 \end{split}                                                        \tag{6}
\]
第一式将球内 \(t/2<\theta\le t\) 的部分用常数个以其中点为心的 \(r/16\) 球覆盖。按 [1320 截断式 (4)](endpoint-1320.md) 各球的质量至多 \(C_p t^p R^2P_i(64R,z)\)，取 \(p>7\) 后按二进 t 求和。第二式用该稿式 (2) 和 \(P_iP_j\le C R^{2\beta}\)。每个 i 均有相应 j，因为所有方向共线的情形已由 1319 排除。

截断稿式 (6) 的六阶插值估计给出
\[
 \left|\sum_i\int\varphi T_{i,r}\,d\mu_i\right|
 \le C r^5\sum_i A_i+
 C\sum_{i\sim j}\sum_{R=2^m r\le R_0,\ m\ge0}
             (r/R)^5 R^{-3} A_i\,\mu_j(B_{5R}(z)).                  \tag{7}
\]
由 (6) 得上界 \(C r^{1+2\beta}\)。若 \(D_l(z)>0\)，上述各乘积又有上界 \(C_{z,N} R^N\)，对任意 N。确实当 \(j\ne l\) 时直接用 1319 和 \(A_i\le C R^2\)。当 \(i\ne l\) 时，对 \(A_i\) 用 Cauchy 不等式，第一个因子为 \(\mu_i(B_r(z))^{1/2}\)，第二个将 (6) 中 7 换成 14 后再开平方。取 \(N>8\) 即使 (7) 为 \(O_z(r^5)\)。结合第三节得 (5)。

## 五　用不同大小的球覆盖

由 [1318 密度稿](density-1318.md) 的正密度结论，\(|\nu|(Z)=0\)。若 \(\mathcal H^{s_0}(Z)=0\)，则可用充分小的开球覆盖 Z，使 \(\sum r_j^{s_0}\) 任意小。对其余支撑点按 (5) 第二式分成可数层，第 n 层要求常数至多 n，且对 \(0<r<1/n\) 有效。这些点均位于固定有界集，对每层用以层内点为中心、半径 \(r_n\) 的球覆盖，数目至多 \(C r_n^{-3}\)，取 \(10r_n<1/n\) 并使 \(\sum n r_n^2\) 任意小。由第二节已覆盖整个紧支撑，可先取有限子覆盖。

按半径递减贪心取不交子族，三倍球仍覆盖支撑。选光滑 \(\chi_j\in[0,1]\)，在三倍球等于一、支于四倍球、梯度界 \(C/r_j\)，依次置
\[
                  \varphi_j=\chi_j\prod_{l<j}(1-\chi_l).
\]
总和在支撑邻域等于一。且 \(\|\nabla\varphi_j\|_\infty\le C/r_j\)，因为每一倍频程内，四倍球经过任何给定点的数目由原球不交性一致控制，较大半径的倒数可求和。用 (5) 于四倍球，得
\[
        \left|T\left(\sum_j\varphi_j\right)\right|
           \le C\left(\sum_{j\ \text{来自 } Z}r_j^{s_0}
                            +\sum_n n r_n^2\right).
\]
左侧等于任意在 S 邻域为一的测试的读数，因为二者之差在 T 的支撑邻域为零。与 (4) 矛盾。证毕。

**限制。** 本结论不给支撑本身的维数上界。T 只证明为分布，未假定为测度，更未从 \(|\nu|(Z)=0\) 推出它在 Z 上消失。高维的无荷部分仍是可能的缺口。四相控制要求无口袋。即使对所有极限成立，也不处理一般固定对的非小相位能量。

**复核。** 覆盖、支撑、加权插值已分开内部复算。变半径截断只需 \(\lambda(1+2\beta)>2\)，未用 T 的零阶总变差。

[三维直接积分补稿](physical-1321.md) 把指数提高到超过 2.54。径向中心改变时对正源和梯度测试用同一个中心。
