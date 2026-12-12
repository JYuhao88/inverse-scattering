# 第三十三轮　有限入射孔径如何辨别纯平面波和解析补偿

[本轮总报告](round-thirty-three.md) · [上一轮边界型](round-thirty-two-spectrum.md) · [上一轮任意内球的恢复](round-thirty-two-local.md) · [临界常数附录](round-thirty-three-step.md) · [真正的匹配点重数](round-thirty-three-length.md)

这里的孔径是候选几何上合成入射的辅助计算。所有关于真实匹配的推论只假设指定 \(k_0,d\) 上整张观测球的复远场相等一次。改变试验波数、角度、密度时均不假定相等。全程使用球面面积元，三维光滑有界非空连通声软体，外域各自连通，总场零迹，修正 Sommerfeld 出射。

## 1　固定球冠的恢复代价

令 \(\Gamma=\{\omega:e\cdot\omega\ge c\}\)，\(-1<c<1\)，记
\[
 y=(1+c-2x)/(1-c),\quad
 \tau(x)=\operatorname{arcosh}\max(1,y),\quad \tau_*=\tau(-1).
\]
令 \(K_L(a)\) 为球面分布 \(a\) 作用在次数不超过 \(L\) 的球面多项式上的对偶范数，试验多项式取球冠 \(L^2\) 范数。它等于在 \(\Gamma\) 上重现这些矩所需的最小密度范数。固定有限方向集和有限维复值实解析角密度空间时，
\[
 a=\sum b_u\delta_u+h\,dS,\qquad
 K_L(a)\asymp_{\rm poly}
 \sum |b_u|e^{L\tau(e\cdot u)}+\|h\|_2 e^{L\tau_*}.                 \tag{1}
\]
记号表示上下各允许乘固定的 \(C(L+1)^M\) 或其倒数。对随 \(L\) 改变的系数也一致。特别地 \(K_L(\delta_e)=(L+1)/\sqrt{|\Gamma|}\)。若只有两极原子和解析补偿，总代价仍至少为 \((1-o(1))|b_e|(L+1)/\sqrt{|\Gamma|}\)。

**证明要点。** 对球冠范数为一的多项式 \(p\)，\(|p|^2\) 的方位平均是次数至多 \(2L\) 的纬度多项式。在 \([c,1]\) 用 Legendre 核控制上确界，再用 Chebyshev 展开传至全区间，方位角上作有限 Fourier 求和，得
\[
 |p(\omega)|\le C(L+1)^2 e^{L\tau(e\cdot\omega)} .
\]
下界要防止解析补偿恰在最贵的南极高度消失。有限维解析空间在南极的某个固定 \(r\) 阶 Taylor 截断已经单射。归一 \(h\) 在横坐标 \(L^{-1/2}\le|z|\le2L^{-1/2}\) 上的平方质量至少 \(c_1 L^{-r-1}\)，这是缩放到固定环带的多项式范数等价和余项估计。令 \(q=\prod_u(1-u\cdot\omega)\)，该环带上 \(q\ge c_2/L\)。以 \(P\) 为 \(\bar h\) 的充分高阶局部 Taylor 多项式，测试 \(qP T_{L-\deg(qP)}(y)\)，角变量 \(x=e\cdot\omega\)。该试验精确杀掉全部原子，南极外侧 \(x<c\) 上 Chebyshev 因子为正，南极附近相对 \(e^{L\tau_*}\) 有高斯型上界，环带上有固定倍数下界。把 \(hP\) 换为 \(|h|^2\) 的误差由提高 Taylor 阶数压小，故读数至少为 \(c_3 e^{L\tau_*} L^{-r-2}\)。先控制补偿，再用有限插值逐个隔离原子即得 (1)。北极精确值来自方位平均和移位 Legendre 核；存在同阶上界时用低 \(\lfloor\sqrt L\rfloor\) 阶的北极最优试验，可使其他两项的贡献为 \(o(|b_e|)\)。

[完整估计 aea1a34d177d6cdb](../../experiments/danus/signed-runs/round33-cap/aea1a34d177d6cdb.md) · [审稿](../../experiments/danus/signed-runs/round33-cap/verification.json)

## 2　无需先假设输入是测度

取任一单体外域内闭包紧含于外域的球 \(B\)。固定 \(k>0\)，令 \(Ha\) 是对 \(e^{ik\omega\cdot x}\) 按 \(a\) 合成入射所得总场在 \(B\) 上的限制。定义
\[
 R_{\Gamma,t}(v)=\min_{g\in L^2(\Gamma)}
 (\|g\|^2+t^{-1}\|Hg-v\|^2_{L^2(B)}),\qquad 2N\log N=\log(1/t),\quad N>1 .
\]
对任意非零分布 \(a\)，
\[
 \limsup_{t\downarrow0}\frac{\log R_{\Gamma,t}(Ha)}{2N}
   =\max_{\omega\in\operatorname{supp}a}\tau(e\cdot\omega).          \tag{2}
\]
(1) 的类中是极限。任意 \(v\ne0\) 为指定 \(H\delta_d\) 的倍数，当且仅当全球面代价为 \(O(N^2)\)，并且以 \(d\) 为中心任一给定序列 \(c_j\uparrow1\) 的每个固定球冠在 (2) 左边均为零。

**证明。** 先对 \(L^{-1}\log K_L\) 证明同一上极限。上界从纬度估计在支撑稍大邻域逐次取旋转导数即可，每次只损失多项式因子。下界若不成立，在假设的上极限与右边之间选 \(s>0\)。对任意固定多项式 \(P\)，将 \(Pa\) 经 \(y\) 推前为 \(u\)，则 \(u(T_j)=O_P(e^{sj})\)。在 \(w=(z+z^{-1})/2\) 下其 Cauchy 变换为
\[
 u((w-y)^{-1})=\frac{2z}{1-z^2}
 \left(u(1)+2\sum_{j\ge1}z^j u(T_j)\right).
\]
取无穷远趋零的支，右边在 \(|z|<e^{-s}\) 收敛，于是上下半平面延拓过 \((\cosh s,\infty)\) 时同值。对光滑紧支试验函数，跳跃是 Poisson 核逼近恒等得到的 \(u\) 的非零常数倍。故 \(u\) 在该段为零。让 \(P\) 取遍多项式并用球谐的光滑稠密性，排除 \(\tau>s\) 的支撑。

用上一轮内球逆估计和球谐阶乘尾界，取 \(L_\pm=\lfloor N\pm N/\sqrt{\log N}\rfloor\) 得
\[
 K_{L_-}(a)-o(1)\le \sqrt{R_{\Gamma,t}(Ha)}\le K_{L_+}(a)+o(1).
\]
右边用矩重现，左边先截到 \(\lceil 2N\rceil\)，低阶反演误差为 \(\exp(-c_4 N\sqrt{\log N})\)，足以抵消球冠多项式的全球面指数放大。\(L_-\) 经过所有大整数。最后，全角代价给唯一延拓分布且球谐部分和范数为 \(O(1+L)\)，故在 \(H^{-3/2}\) 内。缩小支撑给单点，正阶点导数在二维局部 Fourier 变量中不属于该空间。余下只能是指定原子。此处没有将两次极限互换。

[完整证明 c494c43047eabd9b](../../experiments/danus/signed-runs/round33-support/c494c43047eabd9b.md) · [审稿](../../experiments/danus/signed-runs/round33-support/verification.json)

## 3　两壁上的可测谱支

以下取 \(I\Subset O\)，夹层连通，\(\lambda_0=k_0^2\) 是完整重数 \(m\) 的夹层 Dirichlet 特征值。沿用[边界因子分解](round-thirty-two-spectrum.md)，在 \(\lambda=k^2=\lambda_0-t\)，远场取 \(e^{ikr}/r\) 的系数，
\[
 S_o=1+ikF_o/(2\pi),\quad B=S_o^*(F_i-F_o),\quad
 C_\sigma=\operatorname{Re} B+\sigma\operatorname{Im} B .
\]
取 Hermitian 部分，固定充分大正 \(\sigma\)。对**入射变量**先球冠延零再限制。每个非空开球冠仍有恰 \(m\) 个负特征值，其模降序为 \(\mu_j\)。这是因为外体总场法导映射 \(Q_t\) 的对偶读数对方向解析，限制后像仍稠密。令 \(T\) 为夹层模态的外壁 Neumann 迹，\(P\) 是到 \(T\) 的正交投影，\(v_p\) 是迹 \(p\) 的模态。负空间上 \(x=Q_tg\) 满足
\[
 \operatorname{dist}(x,T)\le C\sqrt t\|x\|,\qquad
 -4\pi(C_\sigma g,g)\le t(\|v_{Px}\|^2+O(\sqrt t)\|x\|^2).
\]
反向若 \(x=p+o(\sqrt t)\) 且 \(p\in T\) 归一，边界展开给首项等号。

先假设全部模态能用 (1) 中的入射表示。将模态 \(v\) 的原子系数赋权 \(\tau(e\cdot u)\)，解析补偿赋权 \(\tau_*\)。记 \(s_j\) 为仅允许权重不超过 \(s\) 的分量时，模态子空间维数首次达到 \(j\) 的 \(s\)。则
\[
 \lim_{t\downarrow0}\frac{-\log(\mu_j/t)}{2N}=s_j .
\]
在 \(L_+\) 阶重现矩构造试验子空间，反向对负空间用 \(L_-\) 阶恢复，再剔除权重严格低于 \(s_j\) 的子空间，应用 (1) 及极小极大原理。对 \(m=2\) 的真实匹配该延拓假设自动成立，\(w,\bar w\) 对应 \(\delta_d,\delta_{-d}+h\,dS\)。时间反演中的 \(h\) 为解析远场修正且非零，否则 Rellich 将使纯平面波在壁上为零。因此两指数为 \(\tau(e\cdot d),\tau_*\)。正向 \(e=d\) 有 \(N^2\mu_1/t\to|\Gamma|\|w\|^2/(4\pi)\)，反向 \(e=-d\) 两条均为最大指数。所有固定球冠的结果均不允许把全角分析的酉等价随意穿过截断。

[完整证明 871592bd3e25502f](../../experiments/danus/signed-runs/round33-tilt/871592bd3e25502f.md) · [审稿](../../experiments/danus/signed-runs/round33-tilt/verification.json)

## 4　缩小球冠，分辨任意阶角导数

取测地半径 \(\rho=t^a,\ a>0\)，面积 \(A\)。记 \(n_j\) 为支在中心 \(e\)、阶数至多 \(j\) 的所有匹配角分布的复维数，\(n_{-1}=0\)。此时不用假设所有夹层模态都能延拓。
\[
 n_\infty=\sup_j n_j\le\lfloor m/2\rfloor,\quad
 \mu_l\asymp t A\rho^{2j}\ \ (n_{j-1}<l\le n_j),\quad
 \mu_l=o(t A\rho^M)\ \ (l>n_\infty,\ \forall M>0).
\]
点导数的 \(Q_0\) 像单射，像落在 \(T\) 等价于可按零迹和法导粘合内外总场。共轭通道在反极有独立奇异支撑，再加解析补偿，故有维数界。令 \(U_j\) 为全部 \(j\) 阶以内 Taylor 列的像。在负空间上加 \(x\perp T\cap U_j\) 的 \(n_j\) 个条件。若 \(h\) 是对应的角矩向量，Taylor 映射为 \(D_t\)，则
\[
 \|x-D_t h\|\le C\sqrt A\rho^{j+1}\|g\|,\qquad
 \|D_t-D_0\|\le C t.
\]
在剔除交空间后，\((h,p)\mapsto D_0 h-p\) 对 \(p\in T\ominus(T\cap U_j)\) 有有界左逆。配合负空间估计并吸收小项，得 \(\|x\|\le C'\sqrt A\rho^{j+1}\|g\|\)。下界在缩放至单位盘的坐标中重现到 \(L\) 阶矩，\(a(L+1-j)>1/2\)，Gram 矩阵一致可逆，输入范数 \(O(A^{-1/2}\rho^{-j})\)。有限阶矩重现和边界型给出反向估计。

二重匹配时，纯原子与有非零补偿的反向原子已占满两维。因此只有 \(d\) 处的一条零阶谱支，其余在固定中心都快于任意幂次消失。这里远离 \(d\) 的一致性仅指与 \(d\) 正距离的紧集。精确常数随 \(a\) 有阶梯变化，见[临界极限](round-thirty-three-step.md)。

[完整证明 8a5f708be33764ae](../../experiments/danus/signed-runs/round33-scale/8a5f708be33764ae.md) · [审稿](../../experiments/danus/signed-runs/round33-scale/verification.json)

## 5　球冠中心移动时的两个极限

仍取二重且真实匹配，记 \(M=\|w\|^2\)。先使中心偏到 \(\exp_d(h\xi)\)，\(\xi\) 是实单位切向量，\(h=t^b,\ 0<b<a,\ 1/(2b)\notin\mathbb N\)。令 \(j=\lfloor1/(2b)\rfloor,\ R=h/\rho\)。若 \(K_j^{\rm disk}\) 为均匀概率单位盘上全次数至多 \(j\) 的再生核，则
\[
 \lim\frac{4\pi R^{2j}\mu_1}{tA}=\frac M{\kappa_j},\qquad
 \kappa_j=\lim_{R\to\infty}R^{-2j}K_j^{\rm disk}(R\xi,R\xi)>0 .
\]
允许中心以 \(\sqrt t\) 的尺度移动时，若 \(a>1/2\)，中心为 \(\exp_d(\sqrt t Z)\)，则
\[
 \lim\frac{4\pi\mu_1}{tA}=(M-L_0[D Z])_+ .
\]
这里 \(D\) 是 \(Q_0\) 在 \(d\) 的方向导数，\(L_0\) 为共振处的边界型，核为 \(T\)。因没有正阶匹配点导数，这个切平面二次型正定。后一极限对紧集中的 \(Z\) 一致。

**关键估计。** 令 \(\|g\|=A^{-1/2}\)，\(\beta=\int g\)，\(y=\exp_d^{-1}(\omega)\)，\(u=(y-h\xi)/\rho\)。取 \(K\) 使 \(h^{K+1}=o(\sqrt t R^{-j})\)。用 \(d\) 处全部正阶 Taylor 列模 \(T\) 独立，负空间上至 \(K\) 阶的非平凡 \(y\) 矩均为 \(O(\sqrt t|\beta|+h^{K+1})\)。换为 \(u\) 矩时，\(l\le j\) 阶误差至多 \(O(R^lh^{-l}(\sqrt t|\beta|+h^{K+1}))\)。先在 \((\xi\cdot u)^j\) 上得 \(|\beta|R^j=O(1)\)，再得全部误差 \(o(1)\)。极限 Gram 矩阵即单位盘矩阵。反向用重现 \(-R\xi\) 处到 \(j\) 阶的最小范数多项式，次阶余项为 \(O(h^{j+1}|\beta|)=o(\sqrt t|\beta|)\)。第二个极限则直接用 \(Q_tg=\beta(p+\sqrt t DZ)+o(\sqrt t)\)，其中 \(p=Q_0\delta_d\)，常密度和零均值密度分别实现 \(|\beta|=1,0\)。

[完整证明 efce7d71019a1915](../../experiments/danus/signed-runs/round33-offset/efce7d71019a1915.md) · [审稿](../../experiments/danus/signed-runs/round33-offset/verification.json)

**限制。** 这些谱律辨别了全角首项看不见的解析补偿，给出可证伪的匹配必要条件。尚无理由使任意真实两壁违反这些谱律。缩帽仅看一个中心的匹配角分布，判定完整匹配点的代数重数还要求其全部坐标倍数也匹配。
