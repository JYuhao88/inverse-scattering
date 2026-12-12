# 第五轮　固定八重谱的球壳在小开片变形下局部孤立

[任意重数下的奇阶压力定理](round-five-many.md) · [第四轮的球壳交叉](round-four-control.md) · [共振法向算子](round-five-pressure.md)

Danus 独立 AI 审稿已接受[事实 831442af63c6e3d1](../../experiments/danus/signed-runs/round5-isolation/831442af63c6e3d1.md)，见[审稿意见](../../experiments/danus/signed-runs/round5-isolation/verification.json)和[原生回执](../../experiments/danus/signed-runs/round5-isolation/receipt.json)。以下为书面论证，未做 Lean 内核验证。

**结论。** 直接删去奇阶压力定理中指定内壁开片上的 Neumann 迹乘积独立假设，局部相对稠密性会失败。下面的球壳在同一频率有完整八重特征值。固定外壁，只在足够小的内壁球冠上作法向图变形，若频率和完整重数都不变，则充分小的变形只能为零。原球壳的所有奇阶压力矩阵却都不能张满 \(\operatorname{Sym}_8\)。

这是关于**固定频率、固定重数、指定变形区域**的反例。[后续整壁证明](round-five-global-shell.md)去掉了支撑片限制，并给出定量谱偏移下界。两壁同时移动的情形仍须另行分析。该球壳没有构成单平面波等远场反例。

## 1　球壳、符号和退化关系

记 \(Q=\{a<|x|<1\}\)，\(\Sigma=\{|x|=a\}\)，\(\Gamma=\{|x|=1\}\)。两壁法向 \(n\) 均取夹层 \(Q\) 的外法向。因此 \(\Sigma\) 上 \(n=-\omega\)，速度 \(h\) 对应半径 \(a-h(\omega)\)。除非标出壁面积，以下球谐、内积和 Sobolev 范数均在单位球面。

使用[已审球壳交叉的第 1 步](../../experiments/danus/signed-runs/round4-jet-control/0cef0d56ca383c57.md)。将径向波函数乘半径，令 \(s=(|x|-a)/(1-a)\)，缩放后的特征值 \((1-a)^2\lambda\) 对应
\[
 -\partial_s^2+\frac{\ell(\ell+1)}{(s+a/(1-a))^2},\qquad 0<s<1
\]
的两端 Dirichlet 问题。零次第二级恒为 \(4\pi^2\)，三次第一级随 \(a\) 严格下降，从球的 \(j_3\) 首正根平方降至 \(\pi^2\)。首根大于 \(2\pi\)，因为三次第二根由径向比较大于 \(2\pi\)，而
\[
 xj_3(x)=(15/x^3-6/x)\sin x+(1-15/x^2)\cos x
\]
在零点右侧和 \(2\pi\) 处均为正，正根都是单根。于是存在唯一交叉半径 \(a\in(0,1)\)。固定该 \(a\) 和 \(k=2\pi/(1-a)\)。每个径向级随 \(\ell\) 严格递增，故只有 \((\ell,j)=(0,2),(3,1)\) 参与，完整重数 \(m=1+7=8\)。

取适配这两个角次数的实 \(L^2(Q)\) 标准正交模态 \(w_0,\ldots,w_7\)。把七个实三次标准正交球谐作相同缩放，得到 \(\sum_{j=1}^7Y_j^2=1\)，此式由旋转不变性和积分确定。内法向迹 \(r_i=\partial_n w_i|_\Sigma\) 满足
\[
 r_0=\rho_0,\qquad r_j=\rho_3Y_j,\quad
 S=\operatorname{diag}(-\rho_0^{-2},\rho_3^{-2},\ldots,\rho_3^{-2}),\quad r^T S r=0 .
\]
两个常数都由径向 ODE 唯一性知非零，选取基的符号使七个三次分量用同一常数。这个乘积关系在任意开片成立。

在外球面上，法向迹的反演奇偶性与原模态相同。每个奇多项式微分算子改变奇偶性。因此[奇阶压力矩阵](round-five-many.md)的两个同奇偶对角块均为零，任取多少个都只落在两个非对角块中。甚至不利用矩阵对称性，其空间维数也至多 \(2\times7=14<36\)。利用对称性则至多为七。

## 2　只有一阶约束时的精确 Hessian

令 \(L=-\Delta-k^2\)，\(V\) 为上述完整 Dirichlet 核。内值为 \(f\)、外值为零的约化抬升 \(Rf\) 由 \(Rf\perp V,\ LRf\in V\) 确定。用任意迹抬升加上正交补上的 Dirichlet 逆再减去模态投影即可构造。记 \(Nf=\partial_n Rf|_\Sigma\)。Green 公式给出
\[
 LRf=\sum_iw_i\int_\Sigma fr_i,\qquad
 \int_\Sigma g Nf=\int_Q(\nabla Rg\cdot\nabla Rf-k^2 Rg\,Rf).
\]
于是 \(N\) 对称。角向分离以及投影到完整特征空间保证它在每个球谐次数 \(\ell\) 上是实标量 \(\nu_\ell\)，包括发生共振的两级。

在 \(h=0\) 的 \(C^4(S^2)\) 小邻域上，记 \(T(h)\) 为八重谱簇在解析正交框架中的实对称矩阵，\(T(0)=k^2I_8\)。具体地，用固定截断 \(\chi\) 在靠内壁取一、靠外壁取零，沿半径作 \((r,\omega)\mapsto(r-\chi(r)h(\omega),\omega)\)，乘 Jacobian 平方根作酉拉回。Dirichlet 定义域固定为 \(H^2\cap H^1_0\)，变换后系数对 \(h\) 解析，至多使用三阶导数。固定围道上预解式由椭圆估计一致有界 \(L^2\to H^2\)，Neumann 级数给出解析谱投影，投影原基再正交化即得框架。这给出关于 \(C^4\) 范数的一致 Taylor 余项。若完整重数八在同一 \(k^2\) 保留，则隔离谱簇的矩阵必为 \(k^2I_8\)。

取光滑方向 \(h\)，沿直线高度 \(th\) 变形，撇号表示物理空间固定点的导数。对这种单条光滑路径可在所需更高阶 Sobolev 范数下作预解式推导。由变动域内方程及零边值求导，
\[
 Lw_i'=\sum_jw_j T'_{ji}[h],\qquad
 w_i'|_\Sigma=-hr_i,\qquad w_i'|_\Gamma=0,\qquad
 T'[h]=-\int_\Sigma h rr^T.
\]
特别地 \(\operatorname{tr}(S T'[h])=0\) 对所有速度成立。

现在仅设 \(T'[h]=0\)，无需预设存在经过 \(h\) 的精确保谱曲线。此时 \(w_i'=-R(hr_i)\) 模去 \(V\)。再次微分得
\[
 Lw_i''=\sum_j w_j T''_{ji}[h,h],\qquad
 w_i''|_\Sigma=-2h\partial_n w_i'+(\operatorname{div}_\Sigma n)h^2r_i,
 \qquad w_i''|_\Gamma=0 .
\]
这里用到直线运动及 \(\partial_{nn}w_i=-(\operatorname{div}_\Sigma n)r_i\)。与 \(w_j\) 配对并以 \(S\) 收缩，曲率项由 \(r^TSr=0\) 消去，模态不定项由 \(\int_\Sigma hrr^T=0\) 消去。故
\[
 \boxed{\quad \operatorname{tr}(S T''[h,h])=2a^2\langle h,Kh\rangle,\qquad
 Kh=\sum_{j=1}^7Y_j N(Y_jh)-Nh .\quad} \tag{1}
\]
\(a^2\) 来自内壁面积元。由于 \(N\) 的法向取向为 \(-\partial_r\)，下一节的高阶主项为正。

## 3　高角次数的正性

对充分大的 \(\ell\)，
\[
 \nu_\ell=\frac{\ell+1}{a}-\frac{k^2a}{2\ell-1}+O(\ell^{-3}). \tag{2}
\]
为证明此式，先取静态径向抬升
\[
 f_0(r)=\frac{r^{-\ell-1}-r^\ell}{a^{-\ell-1}-a^\ell}.
\]
直接求导、平方积分得到
\(-f_0'(a)=(\ell+1)/a+O(\ell a^{2\ell})\)，
\(\int_a^1 f_0^2 r^2dr=a^3/(2\ell-1)+O(a^{2\ell})\)。
同边值的频率 \(k\) 解记为 \(f_k\)。高次数时没有共振，差 \(f_k-f_0\) 的边界零，移位径向方程右端为 \(k^2 f_0\)。径向算子下界为 \(\ell(\ell+1)-k^2\)，故在 \(r^2dr\) 范数下
\(\|f_k-f_0\|\le O(\ell^{-2})\|f_0\|\)。代入
\[
 a^2\big(\nu_\ell+f_0'(a)\big)=-k^2\int_a^1 f_0f_k r^2dr
\]
即得 (2)。

\(K\) 与旋转交换，因为七个 \(Y_j\) 在旋转下由正交矩阵混合，\(N\) 与旋转交换。对旋转作用微分后对生成元平方求和，得 \(K\) 与球面 Laplace 算子交换，所以各次数之间无交叉项。取次数 \(\ell\ge4\) 的实球谐 \(h\)，令 \(\|h\|_2=1\)，并记
\[
 W_s=\sum_{j=1}^7\|\Pi_s(Y_j h)\|_2^2 ,
\]
其中 \(\Pi_s\) 为 \(s\) 次投影。非负权重总和为一，只在 \(|s-\ell|\le3\) 支持。上界用乘积次数，下界把 \(Y_j\) 移到与之配对的 \(s\) 次球谐。由
\(\sum Y_j\nabla Y_j=0,\ \sum|\nabla Y_j|^2=12\)，
\[
 \sum_s s(s+1)W_s=\sum_j\|\nabla(Y_jh)\|_2^2=\ell(\ell+1)+12 .
\]
因而
\[
 \sum_s(s-\ell)W_s=\frac{12-\sum_s(s-\ell)^2W_s}{2\ell+1}
 \ge\frac{3}{2\ell+1}.
\]
在这七个候选次数上，(2) 给出一致差分 \(\nu_s-\nu_\ell=(s-\ell)/a+O(\ell^{-2})\)。于是
\[
 \langle h,Kh\rangle=\sum_s W_s(\nu_s-\nu_\ell)
 \ \ge\ \frac{3}{a(2\ell+1)}-O(\ell^{-2}).
\]
这一步保留了相邻角次数之间的偏移，单独知道 \(N\) 的一阶增长还不能推出符号。对于一般光滑 \(h\) 可逐次数求和，故存在固定 \(L_0,c,C>0\) 使
\[
 \langle h,Kh\rangle\ge c\|h\|_{H^{-1/2}}^2-C\sum_{\ell<L_0}\|\Pi_\ell h\|_2^2 . \tag{3}
\]
此处负半阶范数平方的权重为 \((1+\ell(\ell+1))^{-1/2}\)。

## 4　缩小开片并控制非线性余项

对支撑在角半径 \(\rho\) 的球冠中的 \(h\)，固定任一低次数球谐 \(Z\)，取截断 \(\chi_\rho\) 在该冠上一，支撑于二倍冠，梯度为 \(O(\rho^{-1})\)。则 \(\|\chi_\rho Z\|_{L^2}=O(\rho)\)，\(\|\chi_\rho Z\|_{H^1}=O(1)\)。插值和对偶性给出
\[
 |\langle h,Z\rangle|\le C\sqrt{\rho}\,\|h\|_{H^{-1/2}} .
\]
仅有有限个低次数，固定足够小的球冠 \(P\) 就能把 (3) 的误差吸收，从而
\[
 \langle h,Kh\rangle\ge c'\|h\|_{H^{-1/2}}^2
 \qquad(h\in C_c^\infty(P)). \tag{4}
\]

设 \(T(h)=T(0)\)，\(t=\|h\|_{C^4}\) 足够小。则 \(T'[h]=O(t^2)\)。只在 \(T'\) 于 \(C_c^\infty(P)\) 的**像空间**上取右逆 \(J\)，以固定基的光滑紧支原像定义。于是 \(h_0=h-J(T'[h])\) 紧支在同一球冠，且 \(T'[h_0]=0,\ \|h-h_0\|_{C^4}=O(t^2)\)。用 \(S\) 收缩二阶 Taylor 展开，一阶项恒零，二次项将 \(h\) 换成 \(h_0\) 只损失 \(O(t^3)\)。由 (1)、(4)，
\[
 \|h_0\|_{H^{-1/2}}^2\le Ct^3,\qquad \|h\|_{H^{-1/2}}^2\le C't^3.
\]
最后一步用了修正量的负半阶范数平方为 \(O(t^4)\)。在二维球面用 \(H^6\hookrightarrow C^4\) 和插值，
\[
 t^3\le C\|h\|_{H^6}^3
 \le C\|h\|_{H^{-1/2}}^2\|h\|_{H^{19}},
 \qquad 6=\tfrac23(-\tfrac12)+\tfrac13\,19.
\]
因此非零精确变形的 \(H^{19}\) 范数有统一正下界。存在 \(\epsilon>0\)，所有 \(h\in C_c^\infty(P)\) 若 \(\|h\|_{H^{19}}<\epsilon\) 且固定 \(k^2\) 保留完整八重，则 \(h=0\)。这给出光滑拓扑的局部孤立，排除了通过更高阶平坦曲线或高频小尺度变形绕开 Hessian 的可能性。

## 5　范围

原有相对稠密定理要求 Neumann 乘积独立，本文并未反驳其带假设的版本。这里一阶映射在 \(S\) 方向完全缺失，二阶响应在该方向严格单侧。单靠一阶余核上的无限秩不足以提供保谱变形，仍须检查定号性及非线性可解性。本例仅否定不加条件地删去该假设，不断言乘积独立是每个可调情形的必要条件。
