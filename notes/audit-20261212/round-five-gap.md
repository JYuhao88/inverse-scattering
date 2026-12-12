# 第五轮　用两壁压力与力矩给出四维差项的显式正下界

[第五轮报告](round-five.md) · [四维差项的原定义](round-three-gap.md) · [压力升秩](round-five-pressure.md) · [原生事实 e7a55f4ebda27f0d](../../experiments/danus/signed-runs/round5-gap/e7a55f4ebda27f0d.md)

## 1　结论

仍在严格嵌套的 \(m=2,r=1\) 分支。\(k>0\)，内外域和夹层连通性、声软迹及出射条件同[前轮](round-four.md)。取全部夹层模态的任意实基 \(w\)，外壁 \(\Gamma\) 的法向迹列为 \(q\)，法向 \(\nu\) 从外实体 \(O\) 指向外部。取定原点，在实对称二阶矩阵空间上用 Frobenius 范数，定义
\[
 B(S)=\int_\Gamma \nu q^TSq,\qquad C(S)=\int_\Gamma (x\times\nu)q^TSq .
\]
在内壁用内实体外法向得相同的两个映射。对模态及其平移、转动微分作夹层 Green 配对即可验证。它们来自同一组 Cauchy 数据，不是两次独立观测。

令 \(M,\tau,G_*\) 如[第三轮校准](round-three-gap.md)，特别是 \(G_*\) 是四维半正定型 \(\mathfrak g\) 在单位球面上的最大值。由各模态的负单层远场 \(b_i(\omega)=-(4\pi)^{-1}\int_\Gamma e^{-ik\omega\cdot y}q_i(y)\,dS_y\)，置 \(W_{ij}=\Re\int_{S^2}b_i\bar b_j\)。

**若 \(B\) 可逆，则 \(W\) 正定，且**
\[
 \boxed{\displaystyle
 G_*\ge \frac{4\lambda_{\min}(W)^2}{|\tau|}
          \frac{s_{\min}(B)^2}{\|B\|_{\rm op}^2}
          \frac{s_{\min}(M)^2}{\|M\|_F^2}>0 .}                       \tag{1}
\]
这去掉了第三轮下界中未知的 \(|\Im z|\)。可逆性本身已能排除实方向匹配，不需要先求 \(r\)。要把结论表成 \(G_*\) 的定量下界，仍要有稳定线和校准。

**含力矩的判据。** 取外壁出射层势行 \(F\)，其在 \(O\) 内的复张成空间为 \(E\)。在 \(O\) 内任一紧含开球上取复 \(L^2\) 投影 \(\Pi_E\)，定义
\[
 Da=((1-\Pi_E)\partial_j(Fa))_{j=1}^3,\quad
 \kappa=\frac{\min_{a\in\mathbb R^2,\ |a|=1}\|Da\|}
               {\max_{a\in\mathbb R^2,\ |a|=1}\|Da\|},\quad
 u=\frac{\kappa}{1+\kappa^2}.
\]
以下 \(H\) 遍历 \(\|H\|_F=1,\ H\succeq0,\ \det H\ge u^2(\operatorname{tr}H)^2\) 的实对称矩阵。\(P_H\) 为到 \(H^\perp\) 的正交投影。令
\[
 \mathcal A_d(S)=((I-dd^T)B(S),d\cdot C(S)),\quad
 \eta=\min_{d\in S^2,H}\|\mathcal A_d P_H\|_{\rm HS},\qquad
 L=\|(B,C)\|_{\rm op}.
\]
当 \(L>0\)，
\[
 \boxed{\displaystyle G_*\ge
     4|\tau|u^2(\eta/L)^2\,s_{\min}(M)^2/\|M\|_F^2.}               \tag{2}
\]
式 (2) 允许 \(B\) 奇异。没有证明它的右端总为正。

## 2　为什么可以去掉未知方向

用[第二轮](round-two-moments.md)记号，稳定线上有 \(Fc=p_z=e^{ikz\cdot x}\)，\(z=X+iY,\ X\perp Y,\ |X|^2=1+|Y|^2\)。系数 \(c=\alpha+i\beta\)，\(J=[\alpha,\beta]\)，\(\delta=\det J\ne0\)。相应外总场 \(U=p_z+s\) 壁上为零，法向迹 \(c^T q\)，散射远场 \(A=\sum c_j b_j\)。有
\[
 Dc=0,\qquad \tau=\|A\|_2^2/\delta,\qquad
 G_*\ge2|\tau|\,|X|^2|Y|^2s_{\min}(M)^2/\|M\|_F^2 .
\]
\(D\) 的核不含非零实向量，否则它与 \(c\) 复线性无关，两列的一阶导数都在 \(E\) 中，违背 \(r=1\)。此处用了解析延拓。因此 \(\kappa>0\)。用常相位将两实列正交化，\(D\) 在两列上的像等长，故较短列与较长列的长度比至少为 \(\kappa\)，得到 \(|\delta|/\|c\|^2\ge u\)。

复方向也满足
\[
 B(cc^T)\parallel_\mathbb C z,\qquad z\cdot C(cc^T)=0.            \tag{3}
\]
第一式允许零向量。取与 \(z\) 复双线性正交的平移或转轴为 \(z\) 的转动生成元 \(Z\)。它们消去 \(p_z\)，故 \(ZU=Zs\) 出射。在固定包围球上，\(U,ZU\) 的 Green 配对为零。两项出射部分的配对为零，混合项由对 \(p_z,s\) 同时平移或旋转后求导得到。该步在有限球上作，不把复平面波当作有界入射。移回壁面得到 (3)。

令 \(d=X/|X|\)。由 (3)，力的横向分量和力矩的轴向分量满足
\[
 \|\mathcal A_d(cc^T)\|\le\frac{|Y|}{|X|}\,L\|c\|^2 .
\]
在允许的矩阵中选 \(H\) 为 \((JJ^T)^{-1}\) 的正归一化。因 \(\det H/(\operatorname{tr}H)^2=\delta^2/\|c\|^4\)，选取合法。矩阵 \(\Re(cc^T),\Im(cc^T)\) 张成 \(H^\perp\)。这两列的任意实单位组合都是 \(\left(\begin{smallmatrix}a&b\\b&-a\end{smallmatrix}\right)\) 经 \(J\) 作合同变换，行列式为 \(-\delta^2\)，故范数至少为 \(\sqrt2|\delta|\)。于是
\[
 \sqrt2|\delta|\eta\le\sqrt2|\delta|\|\mathcal A_dP_H\|_{\rm HS}
               \le\|\mathcal A_d(cc^T)\|.
\]
联立上式和第三轮下界就得到 (2)。

若 \(B\) 可逆，非零实向量 \(a\) 不会有 \(a^T W a=0\)。否则相应层势远场零，外部为零，在 \(O\) 内为零迹解且法向迹为 \(a^Tq\)。在整个 \(O\) 中与三个平移微分配对得 \(B(aa^T)=0\)，矛盾。由 \(b_j(-\omega)=\bar b_j(\omega)\)，积分 Gram 矩阵实，故 \(|\delta|/\|c\|^2\ge\lambda_{\min}(W)/|\tau|\)。丢去力矩项，任意两平面 \(H^\perp\) 内都有一个单位矩阵使其 \(B\) 像垂直于 \(d\)，从而横向算子的 Hilbert–Schmidt 范数至少是 \(s_{\min}(B)\)。这给 (1)。

以上有[独立审稿与回执](../../experiments/danus/signed-runs/round5-gap/receipt.json)。以下三节为书面加强，未独立提交 Danus。

## 3　直接计算，不必联合搜索方向和矩阵

令 \(G_D=\Re(D^*D)\) 为实 Gram 矩阵。\(D\alpha=-iD\beta\) 给出
\[
 J^T G_DJ=\|D\alpha\|^2 I_2,\qquad
 H_*=G_D/\|G_D\|_F,\qquad
 |\delta|/\|c\|^2=\kappa/(1+\kappa^2).
\]
因此证明里用的那个 \(H\) 可以直接取为 \(H_*\)。令 \(P=P_{H_*}\)。将 (2) 中的 \(\eta^2\) 换成更大的或相等的
\[
 \eta_*^2=\|BP\|_{\rm HS}^2+
       \lambda_{\min}\big(CPC^*-BPB^*\big)
\]
仍成立，因为固定 \(H_*\) 后关于 \(d\) 的二次项就是这个实对称矩阵的 Rayleigh 商。此处星号指实伴随。若 \(s=\sqrt2u\eta_*/L\)，则 \(s\le |Y|/|X|<1\)。故还可在换用 \(\eta_*\) 后将 (2) 右端除以 \((1-s^2)^2\)。

## 4　背向振幅恰零时如何读取方向亏损

若 (3) 的力恰为零，一阶压力会失去信息。以下用旋转微分把背向零点的首个非零角导数读出。它提供交叉核查，对已知稳定线的判定能力与既有判据等价。

\(G_D\) 决定 \(J\) 至共同比例和右正交变换，故可取 \(G_D^{-1/2}\) 的两列组成复向量 \(c_0\)，它必与 \(c\) 或 \(\bar c\) 成复比例。记 \(U_0=c_0^Tw\)，\(q_0=c_0^Tq\)。取长度为 \(n\) 的坐标转动生成元有序词，若 \(n\) 偶则再附一个坐标平移微分，若 \(n\) 奇则附两个。将完整词与其反序词取平均，记为 \(P\)。总长度奇数，故对双线性 Green 配对反对称。这仅用生成元的逐项反对称性，不交换两个不同的生成元。

先按真正的 \(c\) 归一化。由于 \(Pp_z\) 为整解，\(Ps\) 出射，反对称性给
\[
 \int_\Gamma (c^T q)\,P U=8\pi(P^\infty A)(-z).
\]
确实，\(\Omega(U,P U)=2\Omega(p_z,P s)\)，在球面上用 Green 公式的全纯延拓。\(\partial_j^\infty=ik\omega_j\)，旋转的远场作用为球面对应转动。\(A\) 在光滑复二次曲面上全纯且不恒零。坐标转动张成该曲面每一点的复切空间，故在 \(-z\) 存在首个非零转动导数阶 \(n\)。较低阶的全部平移块都为零。在首阶，转动落到平移符号上产生的项均含低阶的 \(A\) 导数，反序的首阶角导数相同，因为交换子只给更低阶。于是**固定同一个非零转动词**，对附加平移的所有指标形成的块为
\[
 V=\lambda z^{\otimes l},\quad l=1\ (n\text{ 偶}),\quad l=2\ (n\text{ 奇}),\quad \lambda\ne0.
\]
换 \(c_0\) 只引入共同比例或另加共轭，因 \(P\) 实。逐阶找第一个非零块后，用有序坐标计重，得
\[
 \gamma=|X|^2+|Y|^2=\left(\frac{\sum |V_j|^2}{|\sum V_j^2|}\right)^{1/l}.
\]
分母非零来自 \(z\cdot z=1\)。一个块的实虚列秩二当且仅当 \(\gamma>1\)。不同转动词的复系数可能相位不同，拼起来取秩会误判。

亦可预先给出粗阶界。记 \(A_0=\sum(c_0)_j b_j\)，取 \(R\) 使 \(\Gamma\subset B(0,R)\)，令 \(Z=\|\nabla|_E\|_{\rm op}/k\)（同一内球的 \(L^2\) 范数），则 \(|z|\le Z\)。在 \(X,Y\) 的实平面内取转动 \(R_1\)，使 \(R_1(i\beta)X/|X|=z\)，其中 \(\beta=\operatorname{arsinh}|Y|\)。\(Y=0\) 时取任一包含 \(X\) 的平面。另取转动 \(R_2(\alpha)\) 把 \(-X/|X|\) 送到 \(|A|\) 的最大点，\(|\alpha|\le\pi\)。整函数
\(A(R_2(\alpha t)R_1(-i\beta t)(-z))\)
在零点至少 \(n\) 阶，在 \(1\) 的模至少 \(\|A\|_2/\sqrt{4\pi}\)。在 \(|t|=2\) 用面源公式和矩阵指数范数界，再对除以 \(t^n\) 的函数用最大模原理，即得
\[
 2^n\le
 \frac{\|q_0\|_{1}\exp(k R Z e^{2\pi+2\operatorname{arsinh} Z})}
 {\sqrt{4\pi}\,\|A_0\|_2}.
\]
右侧对系数缩放与共轭不变。这个上界很大，不是数值稳定性保证。已知 \(D\) 时它本身就包含稳定线信息，本节没有排除新的普遍几何类别。

## 5　只给模态的有限个壁面积分时

以下给出一个不同的输入方案。先验仍为 \(m=2,r=1\)。判别是否 \(G_*>0\) 只需模态在一张壁上的 Cauchy 数据和有限个微分后积分，**检验时**不用层势内场、模态辐射列或 \(D\)。所需阶数可以随几何而变，精确算术下停止。这里的“一张壁”仍须用实际双壁问题的全部模态。该补充未另送 Danus。

采用[第二轮奇矩](round-two-challenge.md)的符号，\(\Omega\) 与上节相同，实奇多项式 \(h\) 给出
\[
 P_h=i h(\partial/(ik)),\qquad M_h=(\Omega(w_i,P_h w_j))_{ij}.
\]
此处 \(M_h\) 与[任意重数笔记](round-five-many.md)中的矩阵相差一个总负号。取 \(t=\|A\|_2^2>0\)。由同一有限球 Green 公式，
\[
 c^T M_h c=8\pi i h(z) A(-z),\qquad
 c^* M_h c=8\pi\Im(h(\bar z)A(\bar z))-2k\int h|A|^2 .          \tag{4}
\]
两个混合项相加给第二式第一项，出射通量给余项。因 \(4\pi\Im A(\bar z)=kt\)，沿 \(h(\omega)=X\cdot\omega\) 的第二式等于 \(2k(t|X|^2-\int (X\cdot\omega)|A|^2)>0\)。即使 \(|X|=1\)，非零连续振幅也不可能只支撑在一点。因此三个一次矩总有一个非零。

取 \(\mathcal P\) 为次数至多三的实奇多项式空间，记 \(\mathcal W=\{h\mapsto\ell(M_h):\ell\in\operatorname{Sym}_2^*\}\subset\mathcal P^*\)，\(b=\dim\mathcal W\)。

* **若 \(b\ge2\)**，则 \(A(-z)\ne0\)。否则全部 \(J^TM_hJ\) 由 (4) 都是标量阵。实 \(z\) 时，按[实方向奇矩公式](round-two-challenge.md)，\(b\le2\)，并且 \(\mathcal W\) 含实点评价 \(h\mapsto h(z)\)，后者也直接由 (4) 得到。因此 \(b=3\) 排实。\(b=2\) 时只需解有限多项式方程，检查有无 \(e\in S^2\) 满足 \(\operatorname{ev}_e\in\mathcal W\)。有解当且仅当 \(z\) 实。确实，非实 \(z\) 时 \(\Re\operatorname{ev}_z,\Im\operatorname{ev}_z\) 在一次矩上已独立，由 (4) 张成 \(\mathcal W\)。对每个实单位 \(e\)，多项式
\[
 h_e(\omega)=((\omega\cdot X)^2-|X|^4)(\omega\cdot e)
\]
在 \(z\) 为零，在 \(e\) 严格负，排除实点评价。
* **若 \(b=1\)**，取非零一次矩 \(T\)。若 \(T\) 不定号或奇异，则 \(z\) 必实。事实上 \(A(-z)=0\) 将迫使 \(T\) 定号，而 \(A(-z)\ne0\) 和非实 \(z\) 将迫使 \(b\ge2\)。
* **若 \(b=1\) 且 \(T\) 定号**，由一次矩取单位轴 \(e\) 使 \(M_{\omega_j}=e_j M_{\omega\cdot e}\)。自三次开始依次比较每阶的奇单项式与
\[
                       M_h=h(e)M_{\omega\cdot e}.             \tag{5}
\]
首个违反者若与 \(T\) 不共线，则 \(A(-z)\ne0\)，故 \(z\) 实。若仍共线，则 \(A(-z)=0\)。否则 \(z\) 实且由一次矩和 (4) 得 \(z=\pm e\)，对该 \(h\) 用 (4) 就得到 (5)。遇到 \(A(-z)=0\) 时，\(J^TTJ\) 是非零标量阵，把第 4 节中的 \(G_D^{-1/2}\) 换为 \((\pm T)^{-1/2}\)，选择正定的符号。首个非零转动块即给出 \(\gamma\)，从而得到结论。

**停止性。** 若全部奇多项式都满足 (5)，非实 \(z\) 下必有 \(A(-z)=0\)，对奇数 \(N\) 取 \(h=(\omega\cdot X/|X|)^N\)。由 (4)，\(c^*M_h c\ge 2kt(|X|^N-1)\)，与 (5) 的有界性冲突。实 \(z=d\) 时，旧公式给出
\(M_h=h(d)M_*-k\rho[h]H^{-1}\)，其中 \(M_*\ne0\)，\(\rho\) 为连续奇密度。奇多项式在连续奇函数中稠密，对应奇测度的原子和连续部分必须分别相等。故 \(d=\pm e,\ \rho=0,\ M_*=\pm M_{\omega\cdot e}\)。但 \(\rho=0\) 意味着 \(|A(-d)|=|A(d)|\ge kt/(4\pi)\)，而 \(J^TM_*J\) 的两个本征值为 \(kt\pm4\pi|A(-d)|\)。这与定号矛盾。

这一检验能给**存在某实方向**的判定。它未承诺只从上述积分恢复指定方向的正负，也未证明所有真实夹层都走向排除分支。
