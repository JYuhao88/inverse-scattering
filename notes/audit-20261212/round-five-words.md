# 第五轮　旋转与平移组成的奇阶微分算子给出严格二分

[纯平移奇矩](round-two-challenge.md) · [双壁偶阶通量](round-two-moments.md) · [背向振幅首个非零角导数](round-five-gap.md) · [任意重数下的纯平移排除](round-five-many.md)

**结论。** 若给定的两个实模态支持一个纯指数内场，加入旋转后，全部奇阶微分词的反序平均所得矩阵张成维数只有两种可能。两列辐射独立时为三，存在不辐射的实模态时为二。即使背向振幅为零，在任意有限阶才出现第一个非零角导数，也能显式构造两个彼此独立的无迹分量。对固定的两模态，事先能给出足够的有限阶数。

这也说明一项容易误用的区别。在实方向匹配的二模态空间上，纯平移奇矩张满三维足以排除匹配。加入转动后，若辐射独立，匹配反而要求张满三维。不能把纯平移排除法直接用到这些变系数算子上。

## 1. 假设和可检验结论

取 \(k>0\)，两非空有界连通光滑声软域 \(I,O\subset\mathbb R^3\)，各自外域连通，\(\overline I\subset O\)，夹层 \(\Omega=O\setminus\overline I\) 连通。取夹层在 \(k^2\) 处两个线性独立的实 Dirichlet 模态 \(w_1,w_2\)，不要求它们张满全部模态。记 \(\Gamma=\partial O\)，\(\nu\) 指向 \(O\) 外部，
\[
 q_j=\partial_\nu w_j,\quad F_j=S^+q_j|_O,\quad
 b_j(\omega)=-\frac1{4\pi}\int_\Gamma e^{-ik\omega\cdot x}q_j(x)\,dS_x,\quad
 W_{ij}=\Re\int_{S^2}\overline{b_i}b_j .
\]
\(S^+\) 使用核 \(e^{ik|x-y|}/(4\pi |x-y|)\)。唯一的附加场假设为
\[
 \sum_j c_jF_j=p_z=e^{ikz\cdot x}\quad\text{于 }O,\qquad
 z\cdot z=1,\quad A=\sum_jc_jb_j .                         \tag{1}
\]
\(z\cdot z\) 是双线性平方。实方向的真实匹配必须在某个实二维模态平面上满足 (1)。复 \(z\) 只作辅助检查。在 [稳定线分支](round-two-moments.md) 中 (1) 自动成立。

沿用第二轮记号，令
\[
 B(f,g)=\int_\Gamma(f\partial_\nu g-g\partial_\nu f)\,dS.
\]
从六个算子 \(k^{-1}\partial_j,\ (e_j\times x)\cdot\nabla\) 中任取正奇数个依次复合成 \(L\)。记 \(L^{\rm rev}\) 为倒序复合，定义
\[
  P=(L+L^{\rm rev})/2,\qquad M_P=( B(w_i,Pw_j) )_{ij},
  \qquad \mathcal S=\operatorname{span}_{\mathbb R}\{M_P\}.
\]
以下也允许取这些 \(P\) 的实线性组合。即便转动与平移不交换，\(M_P\) 也都是实对称矩阵。第 5 节给出事先可取的最大词长。在 (1) 下有
\[
 \boxed{\quad
 \begin{array}{ll}
 W>0 &: \mathcal S=\operatorname{Sym}_2,\quad \dim\mathcal S=3,\\
 W\ \text{奇异} &: \operatorname{rank}W=1,\quad
 \mathcal S=\{M\in\operatorname{Sym}_2:\ u^TMu=0\ (u\in\ker W)\},\quad
 \dim\mathcal S=2 .
 \end{array}
 \quad}                                                        \tag{2}
\]
奇异情形还要求 \(A(-z)\ne0\)。两种情形中 \(M\mapsto c^TMc\) 在 \(\mathcal S\) 上作为实线性映射均满射到 \(\mathbb C\)。

## 2. 两种通量和投影

由 (1) 在 \(\Omega\) 中取 \(U=c^Tw\)，在 \(O\) 外取 \(U=p_z+s,\ s=-S^+(c^Tq)\)。单层的值迹连续，内减外法向导数跳跃等于密度。两解在 \(\Gamma\) 上 Cauchy 数据相同，故拼成 \(I\) 外域中的光滑解。\(A\) 是出射部分的远场，不能恒零，否则 Rellich 将迫使非零指数在 \(\Gamma\) 上取零。写
\[
 z=X+iY,\qquad X\perp Y,\quad |X|^2=1+|Y|^2,\quad
 T=[\Re c,\Im c].
\]
\(T\) 可逆。否则 \(U\) 的一个非零复数倍会在夹层实值，唯一延拓后在 \(I\) 的整个外域实值。沿 \(x=tX,\ t\to+\infty\)，入射模为一且相位振荡，出射项衰减，矛盾。实密度给 \(b_j(-\omega)=\overline{b_j(\omega)}\)，故 \(W\) 也是完整的复 Gram 矩阵。

使用前驱 `120ee383b81f6623` 和 `2b841f2bb4883df0` 中的通量方法。把 \(\Gamma\) 移到夹层内的一张平行面，稍微平移或转动该面，仍在夹层中且包围 \(I\)。Green 公式保证通量不变。拉回后微分得到每个生成元 \(G\) 满足 \(B(Gf,g)=-B(f,Gg)\)。逐项移项产生倒序，故奇词与其倒序的平均对 \(B\) 反对称。由 \(B\) 交错即得 \(M_P\) 对称。对包围球外域的局部解也有同样的移项规则。

令 \(V_P=P^\infty A\)，远场作用是把每个平移替换为 \(i\omega_j\)，每个转动替换为 \(R_j=(e_j\times\omega)\cdot\nabla\)，保留顺序。由包围球外 Green 表示可对任意固定阶微分，\(Ps\) 仍出射。对振幅为 \(V\) 的出射场 \(v\)，包围球上的配对为
\[
 B_R(p_z,v)=-4\pi V(-z),\qquad B_R(\bar p_z,v)=-4\pi V(\bar z).
\]
这里先在实球面用 Green 表示，再利用全纯唯一性延拓到复二次曲面。该曲面连通，可逐渐缩小 \(Y\) 再调整 \(X\) 的长度连到实球面。含复指数的等式均在固定包围球上作。

整解之间及两个出射解之间的通量为零，\(B_R(\bar s,Ps)=2ik\int\bar A V_P\)。由 \(B(\bar U,U)=0\)，以及 \(P\) 实且对 \(B\) 反对称，得
\[
 \begin{aligned}
 4\pi\Im A(\bar z)&=k\int_{S^2}|A|^2>0,\\
 c^TM_P c&=-8\pi V_P(-z),\\
 c^*M_P c&=-8\pi\Re V_P(\bar z)+2ik\int_{S^2}\bar A V_P .
 \end{aligned}                                                   \tag{3}
\]
例如 \(B_R(s,Pp_z)=B_R(p_z,Ps)\)，而 \(B_R(\bar s,Pp_z)=\overline{B_R(\bar p_z,Ps)}\)。符号与第二轮一致，因为 \(w_i=0\) 时 \(B(w_i,Pw_j)=-\int_\Gamma q_i Pw_j\)。

对任一实对称矩阵 \(M\)，\(c^TMc\) 读出 \(T^TMT\) 的对角差加 \(2i\) 倍非对角元，\(c^*Mc\) 读出迹。因此前者的核恰为在该合同坐标中纯标量的一条直线。

## 3. 背向任意阶退化时仍有两个独立分量

取 \(A\) 在复二次曲面点 \(-z\) 的消失阶 \(n\)，函数值非零时取 \(n=0\)。连通性和 \(A\not\equiv0\) 保证 \(n\) 有限。可选实转动 \(R\in\operatorname{span}_{\mathbb R}\{R_1,R_2,R_3\}\) 使
\[
                              a=R^n A(-z)\ne0.
\]
这是因为三个转动向量的复张成是整个切空间。若首个非零齐次 Taylor 多项式在所有实系数组合上取零，则按系数多项式唯一性，在所有复系数组合上也取零，矛盾。\(n=0\) 且 \(z\) 实时，选在 \(-z\) 处非零的转动向量。

令 \(\mathcal R\) 为对应空间转动，\(h\) 为 \(\ell\) 次实齐次多项式。取
\[
 P=\tfrac12(\mathcal R^n h(\partial/k)+h(\partial/k)\mathcal R^n),
 \qquad \ell=1\ (n\text{ 偶}),\quad \ell=2\ (n\text{ 奇}).
\]
所有低阶角导数在 \(-z\) 消失，故 \(V_P(-z)=i^\ell h(-z)a\)。

* 若 \(Y\ne0\)，\(X,Y\) 实线性独立，一次实线性函数在 \(-z\) 的取值遍历 \(\mathbb C\)。二次情形乘一个固定的非零值实线性因子即可。由此已得到两个实线性独立的 \(c^TM_Pc\)。
* 若 \(Y=0\)，先取 \(h(-z)\ne0\)。第二个词取 \(n+1\) 次转动和 \(\ell'=2\) 次平移（\(n\) 偶），或 \(\ell'=1\) 次平移（\(n\) 奇）。令新的实齐次多项式 \(g\) 满足 \(g(-z)=0,\ (Rg)(-z)\ne0\)。可取沿该转动切向量的线性函数，二次情形再乘 \(z\cdot\omega\)。乘子在最外侧的半项消失，另一半的乘积微分只有恰一次转动落在 \(g\) 上的项留下。因此
\[
                  V_{P'}(-z)=i^{\ell'}(n+1)(Rg)(-z)a/2 .
\]
两复数比值为非零纯虚数。这一步需要多用一次转动，直接把同一首阶的平移指标全部堆叠只得到一条实直线。

由 (3)，长度不超过 \(n+3\) 已足以产生两个独立无迹投影。

## 4. 第三项何时存在

### 4.1 有不辐射的实模态

若 \(W\) 奇异，由 \(A\ne0\) 知秩恰为一。取 \(0\ne u\in\ker W\) 为实向量。对应单层远场为零，Rellich 给出单层在 \(O\) 外恒零。其内部值迹为零、法向迹为 \(u^Tq\)，由跨 \(\Gamma\) 零延拓差及唯一延拓，在夹层等于 \(u^Tw\)。因此该模态延拓到整个 \(O\)，Green 公式给 \(u^TM_Pu=0\)。第 3 节的两个独立投影说明 \(\mathcal S\) 恰等于这个二维超平面。

此时 \(A\) 是一列非零实密度远场的复数倍，故存在 \(|\mu|=1\) 使 \(A(-\omega)=\mu\overline{A(\omega)}\) 在实球面成立。全纯延拓给 \(A(-z)=\mu\overline{A(\bar z)}\)，由 (3) 不为零。这里没有由零远场断言单层密度本身为零。

### 4.2 辐射独立

在实球面定义奇函数和三个偶函数
\[
 f(\omega)=|A(\omega)|^2-|A(-\omega)|^2,\qquad
 J_j(\omega)=\Im(\bar A R_j A)(\omega),\quad
 g_j(\omega)=J_j(\omega)+J_j(-\omega).
\]
若四者恒为零，在 \(A\ne0\) 的一个连通开片上，\(A(-\omega)/\overline{A(\omega)}\) 模为一。其沿 \(R_j\) 的辐角导数为
\[
     \frac{J_j(-\omega)}{|A(-\omega)|^2}
       +\frac{J_j(\omega)}{|A(\omega)|^2}=0 ,
\]
因为转动与反足映射可交换。故比值是常数 \(\mu\)，实解析延拓给全球 \(A(-\omega)=\mu\overline{A(\omega)}\)。于是
\[
              \sum_i(c_i-\mu\bar c_i)\overline{b_i(\omega)}=0 .
\]
由 \(T\) 可逆，系数向量非零，与 \(W>0\) 矛盾。故四个函数中至少有一个非零。

令 \(l(\omega)=\omega_1\)，取实偶多项式
\[
 \chi(\omega)=
 \left[(l(\omega)^2-l(z)^2)(l(\omega)^2-l(\bar z)^2)\right]^2 .
\]
它在 \(\pm z,\pm\bar z\) 均至少二阶为零，在实球面的稠密开集非零。

若 \(f\ne0\)，取实奇多项式 \(p\) 使得 \(\int p\chi f\ne0\)。令 \(h=\chi p\)，取远场算子为乘子 \(ih\)，用实奇阶平移组合实现。由 (3) 两点评价均消失，故
\[
                c^TM_P c=0,\qquad c^*M_P c=-k\int p\chi f\ne0 .
\]
若 \(f=0\)，选非零 \(g_j\)，取实偶多项式 \(p\) 使 \(\int p\chi g_j\ne0\)。以 \(h=\chi p\) 取反序平均的远场算子
\[
                       hR_j+\tfrac12(R_j h).
\]
其中括号项表示乘子。偶阶平移乘子 \(h\) 与转动的反序平均正是此式。由于 \(\chi\) 有二重零点，(3) 两点评价仍消失。球面转动无散度，分部积分给
\[
 \int\bar A[hR_j A+(R_jh)A/2]=i\int hJ_j,\qquad
 c^TM_P c=0,\quad c^*M_P c=-k\int p\chi g_j\ne0 .
\]
两种构造都补齐了非零纯标量分量。实方向且 \(A(-z)=0\) 时尤其简单，(3) 直接给 \(f(z)=|A(z)|^2>0\)。

## 5. 无需预知方向和系数的有限阶上界

### 标量分量

取球面实函数空间 \(\mathcal V\)，将
\[
               \bar b_i b_j,\qquad \bar b_i R_l b_j
\]
的实部、虚部分别乘至多八次的所有实单项式（包括常数）后取实张成。由于 \(b_i(-\omega)=\overline{b_i(\omega)}\) 且转动与反足映射可交换，\(\chi f,\chi g_j\) 都在 \(\mathcal V\) 中。

取 \(N\) 使对次数不超过 \(N\) 的全部单项式取积分矩，在 \(\mathcal V\) 上单射。存在这样的有限 \(N\)，因为多项式稠密，所有次数的核之交为零，且各核是有限维空间中递减的子空间。对上述生成列，比较单项式矩矩阵的秩和这些函数自身的 \(L^2\) Gram 矩阵秩，两秩相等即达到要求。选到非零矩后取奇部或偶部即可得到第 4 节所需的 \(p\)。对应微分词长度至多为 \(N+9\)。

### 背向角消失阶

令 \(E=\operatorname{span}_{\mathbb C}\{F_1,F_2\}\)，在 \(O\) 内固定紧含开球，标量与向量都取该球的 \(L^2\) 范数。令
\[
 Z=\|\nabla|_E\|_{\rm op}/k,\quad
 R_0\ge\max_{x\in\Gamma}|x|,\quad
 Q=(\|q_1\|_1^2+\|q_2\|_1^2)^{1/2},\quad
 \lambda=\lambda_{\min}^{+}(W).
\]
由 (1) 得 \(|z|\le Z\)。令 \(n_0\) 为不小于下式的任一非负整数，
\[
 \log_2\!\left[
  \frac{Q\exp(kR_0 Z \exp(2\pi+2\operatorname{arsinh}Z))}
       {\sqrt{4\pi\lambda}}\right].
\]
当 \(W\) 奇异时，\(\lambda\) 只控制最小范数代表。先将 \(c\) 正交投影到 \((\ker W)^\perp\)，保持实球面上的 \(A\) 不变，因此复二次曲面上的 \(A\) 也不变。该代表范数至多为 \(\|A\|_2/\sqrt\lambda\)，相应面密度的 \(L^1\) 范数至多为 \(Q\|A\|_2/\sqrt\lambda\)。此处仅用于估计 \(A\)，没有将投影后的代表代回 (1)。

取 \(\beta=\operatorname{arsinh}|Y|\)，令单位角速度的平面转动矩阵 \(U_1(t)\) 满足 \(U_1(i\beta)X/|X|=z\)，\(Y=0\) 时可用任意包含 \(X\) 的平面。再取实转动 \(U_2(\alpha)\) 把 \(-X/|X|\) 送到实球面上 \(|A|\) 的最大点，\(|\alpha|\le\pi\)，亦用单位角速度参数。整函数
\[
                  a(t)=A(U_2(\alpha t) U_1(-i\beta t)(-z))
\]
在零点至少 \(n\) 阶，且 \(|a(1)|\ge\|A\|_2/\sqrt{4\pi}\)。在 \(|t|=2\) 上，复方向的 Hermitian 范数至多为 \(Z\exp(2\pi+2\operatorname{arsinh}Z)\)，由矩阵指数范数界得到。代入已投影密度的面源公式，给 \(a(t)/t^n\) 用最大模原理即得 \(n\le n_0\)。

因此，取
\[
                         \boxed{\max(n_0+3,\ N+9)}
\]
以内的全部奇数长度，就足以验证 (2) 要求的矩阵张成维数。上界可能很大，依赖精确的模态、几何、频率及积分秩。它不提供浮点阈值或跨几何的统一阶数。

## 6. 能排除什么

对事先选定的两模态，若所需维数不足，或奇异情形下的二次消失方向错误，就不能有 (1)。这是对该模态平面的一项必要条件，高重数时不自动覆盖其他候选平面。若所有条件通过，仍未得到 (1)，也未得到 \(z\) 为实方向。特别地，\(\dim\mathcal S=3\) 与实方向匹配所要求的纯平移奇矩张成维数至多二可以同时成立。旋转专门提供纯平移缺失的无迹分量或标量分量。

此处未证明所有真实双壁上 \(W\) 均正定，未排除 (1) 成立且 \(z\) 为实的全部情形，也没有构造唯一性的反例。

**验证记录。** [Danus 事实 `a7bf8f97a992c45a`](../../experiments/danus/signed-runs/round5-words/a7bf8f97a992c45a.md) · [回执 `4dba992b25eae1c9`](../../experiments/danus/signed-runs/round5-words/receipt.json) · [独立审稿意见](../../experiments/danus/signed-runs/round5-words/verification.json)。直接前驱为 `120ee383b81f6623` 和 `2b841f2bb4883df0`。已通过 Danus 独立 AI 文字审查，未由 Lean 内核验证。
