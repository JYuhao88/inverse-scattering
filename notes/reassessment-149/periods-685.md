# 第 685 轮　两相周期行列式迫使极限系数位于填充内部

[680 分歧阶](branches-680.md) · [684 一般真实分量](projection-684.md)

## 1　结论

固定 684 §4 的任一一般偏置分支，或 680 中同样的偶分歧分支。则
\[
          c\in\operatorname{int}\widehat S,\qquad
          s-c^2/2\in\operatorname{int}\widehat{n\cdot\operatorname{supp}\mu}.
\]
其中 \(S=\{b_y:y\in\operatorname{supp}\mu\}\)。第二式由 \(b\mapsto s-b^2/2\) 是开映射且将填充映入填充得到，后一点可对任意多项式复合后用最大模。特别地，在填充内部为空的真实连续根像上，任何一个这样的分支都不存在。一般三维真体的投影通常有内部，不能据此断言没有该端。

**抽象形式。** 设 \(\kappa=ik,\ k>0\)，\(m\ge1\)，\(P\) 是次数小于 \(m\) 的多项式。对 \(\sigma=\pm1\) 在完整外环有
\[
 e^{\sigma\kappa(c\tau^m+P(\tau))}
 =\int e^{\sigma\kappa b_y\tau^m} A_{\sigma,y}(\tau)\,d\mu_\sigma(y),\qquad
 |A_{\sigma,y}|\le C|\tau|^{-m}.                                      \tag{1}
\]
有限测度、紧支集、\(b_y\) 连续、振幅关于源点可测且关于 \(\tau\) 单值全纯。两个符号用同一 \(c,P\) 及同一根像 \(S\)，可共用两支撑之并。则 \(c\in\operatorname{int}\widehat S\)。在物理应用中，先从两边消去 \(d\cdot X\) 的有界余项指数，684 §4 的 \(r_y-b_y\tau^m=O(1)\) 与 \(1/r_y=O(|\tau|^{-m})\) 一致给 (1)。若 \(m=1\)，代 \(\tau\leftarrow\tau^2\)，故以下只证 \(m\ge2\)。

## 2　相邻两条衰减射线

记 \(O=\mathbb C\setminus\widehat S\)。若结论不成立，可从 \(O\setminus\{c\}\) 取 \(p\to c\)，无需一条路径收敛到 \(c\)。从模足够大的 \(p_0\) 出发，逐点选到 \(p\) 的分段光滑路，避开 \(c\) 并留在 \(O\)。对每个符号，起初取 \(m\) 条等角射线，使 \(-\sigma\kappa p_0\tau^m\) 为负实。令 \(\Gamma_j\) 沿第 \(j\) 条从无穷走到固定外环半径 \(R\)，正向转 \(2\pi/m\)，再沿下一条向外，\(0\le j\le m-2\)。将 (1) 乘以 \(\tau^l e^{-\sigma\kappa p\tau^m}\) 积分，\(0\le l\le m-2\)。左侧产生矩阵
\[
 I_{\sigma,jl}(p,\xi)=\int_{\Gamma_j}\tau^l
 e^{\sigma\kappa[(c-p)\tau^m+\xi P(\tau)]}\,d\tau,\qquad \xi=1.             \tag{2}
\]
左边可过原点。由衰减，初始绝对收敛可换积分。

沿选定路径，左端按 \(p-c\) 连续辐角移动，右端按各 \(p-b_y\) 移动，使相应最高次项在射线上为负实。起始先在同一衰减扇区内调到中心。紧路径有正距离，辐角可取初始值加 \(\Im\int dp/(p-b_y)\)，连续依赖源点。每一步在小 \(p\) 邻域冻结轮廓，得全纯函数。相邻步用 Cauchy 定理同时转动两射线及连接弧，外端小弧指数衰减。因此两式延拓后相等。即使辐角很大，两射线之间的弧仍只转 \(2\pi/m\)，单值性保证无需补任何长弧。

在终点，右端两个射线的绝对值积分各由 \(C\int_R^\infty t^{l-m}dt<\infty\) 控制。定半径圆弧的界仅需 \(p,S\) 有界。故 (2) 在 \(\xi=1\) 全部元素一致有界，界与到 \(S\) 的距离、路径长度、绕数无关。

## 3　两个行列式不能同时有界

固定终点 \(p\ne c\) 和已选的左端轮廓。写 \(D=(c-p)\tau^m+\xi P\)。因最高次项衰减，(2) 对 \(\xi\) 整。以 \(D'=\partial_\tau D\) 作多项式除法
\[
       P\tau^l=D' U_l+V_l,\qquad \deg U_l\le l,\quad\deg V_l\le m-2 .
\]
对 \(\xi\) 求导再分部积分，矩阵第 \(l\) 列的导数，等于把原列的单项式替换为 \(\sigma\kappa V_l-U_l'\)。无端点项。故 \(\partial_\xi I_\sigma=I_\sigma M_\sigma\)，其中 \(M_\sigma\) 的第 \(l\) 列为这个多项式的系数。因 \(\deg U_l'<l\)，两矩阵相应对角元之和为零。由行列式的列多线性，
\[
 \partial_\xi\det I_\sigma=\operatorname{tr} M_\sigma\det I_\sigma,\qquad
 \partial_\xi(\det I_+\det I_-)=0 .
\]
无需可逆性。

取 \(\xi=0\)，将两射线接到原点。记 \(\eta=e^{2\pi i/m}\)，第一条射线辐角 \(\theta_\sigma\)。第 \(l\) 列为 \((\eta^{j(l+1)})_j\) 乘
\[
  (\eta^{l+1}-1)e^{i(l+1)\theta_\sigma}
   \frac{\Gamma((l+1)/m)}{m(k|p-c|)^{(l+1)/m}} .
\]
这是非奇异 Vandermonde 矩阵的列缩放。因此两行列式的积的模在 \(\xi=1\) 为 \(C_{m,k}|p-c|^{-(m-1)}\)，\(C_{m,k}>0\)。这与 §2 一致界相矛盾。没有预设填充边界有支撑线、锥或可达弧。

## 4　包括例外偏置及联合极限

在 684 中再令 \(v=\lambda^2,\ h=\lambda w\)，则 \(w\) 局部一致有界。取大于界的固定 \(w\) 圆盘。在任一偏置 \(s_0\) 附近，按已选的 \(b_y\) 符号分别写 \(r_y=\lambda^{-1}(b_y(s)+O(\lambda))\)，在各自整图全纯，存在性由实际点处根及近 1 的商保证。每一图分别拉回 \(A\)，在 \(\lambda\ne0\) 仍是纯二维闭解析集或空集。按 684 §2 适当有限投影，取首一约化式，延过 \(\lambda=0\)。任何联合极限 \((0,c,s_0)\) 均使相应符号的首一式为零。

固定 \(s=s_0\)，在关于 \(\lambda\) 的亚纯芽域取平方自由部分。它仍首一，根有界，系数可去，判别式非恒零。根集连续性和穿孔盘分支给经过 \(c\) 的某个循环 \(\lambda=u^m,\ w=c+O(u)\)。它保持原符号。于是设 \(\tau=1/u\)，有 \(d\cdot X=\tau^m w,\ r_y=b_y\tau^m+O(1)\)，依然得到 (1)。故两个严格内点结论涵盖全部联合极限。此处没有声称原 \(v\) 的特殊切片循环必为偶数。

**复核范围。** 独立检查了 684 的面选择和适当性，未发现缺项。[Lean 模块](../../InverseScattering/PeriodProduct.lean) 从每项导数满足列方程、对角元互消出发证明两行列式乘积不变，见[回执](../../experiments/devcloud/README.md)。轮廓、积分、解析集及 Helmholtz 部分仍是纸笔论证。
