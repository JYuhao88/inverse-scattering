# 第二十五轮　两壁微分迹的阶乘间隔

[混合算子的精确秩](round-twenty-four-gap.md) · [两壁平移迹](round-four-jets.md) · [两模态辐射矩阵](round-five-words.md) · [定相整驻波](round-six-standing.md)

## 1　小奇异值能否直接排除匹配

不能只凭某一阶奇异值很小作判断。本节给出明确的归一化和两种增长尺度。给定真实双模，若其某个固定微分组合出现下文排除的中间增长，就能否定实方向匹配。证明不要求给比较壁预设解析性。

固定非空有界连通 \(C^\infty\) 声软域 \(I,O\subset\mathbb R^3\)，各自外域连通，\(\bar I\subset O\)，夹层 \(Q=O\setminus\bar I\) 连通。\(k>0\)，在 \(k^2\) 处夹层的**全部**实 Dirichlet 模态空间恰为二维，实基 \(w_1,w_2\) 任取。假设两体对同一束 \(e^{ikd\cdot x}\)，\(d\in S^2\) 实，具有相同的全观测方向复散射远场，总场零迹且散射修正 Sommerfeld 出射。下列估计均为必要条件。

记 \(T=\nabla/(ik)\)。\(\gamma\) 同时取两壁 Dirichlet 迹，范数为两壁面积 \(L^2\) 直和范数。多项式符号按球面限制识别，取面积 \(L^2(S^2)\) 范数，去常数指正交商。允许复系数。\(C\ge1\) 依赖固定几何、基和实验，在固定微分组合或固定有限维空间的估计中还可依赖该组合或空间。以下结论不提供跨几何的统一数值阈值。

**全部平移。** 对 \(N\ge1,\ \deg P_j\le N\)，
\[
 \boxed{\displaystyle
 \left\|\gamma\sum_{j=1}^2P_j(T)w_j\right\|
 \ge \frac{C^{-N}}{N!}
       \left(\sum_{j=1}^2 \operatorname{dist}(P_j,\mathbb C)^2\right)^{1/2}.} \tag{1}
\]
若存在下文意义的不辐射非零实模态，则去常数后最小奇异值也至多 \(C^N/N!\)。

**固定的混合微分组合。** 令 \(R_j=(e_j\times x)\cdot\nabla\)，算子
\[
 D=P_0(T)+\sum_{j=1}^3P_j(T)R_j
\]
先作旋转，再作平移微分。固定 \(F=D_1w_1+D_2w_2\ne0\)。取 \(\Sigma\) 为 \(Q\) 内靠近外壁的一张内平行曲面，法向指向其包围区域的外侧，定义
\[
 B_F(\omega)=\int_\Sigma\left(e^{-ik\omega\cdot y}\partial_\nu F
                  -F\partial_{\nu_y}e^{-ik\omega\cdot y}\right)dS_y .
\]
可直接在 \(\partial O\) 计算。令 \(\mathcal H_\ell\) 为恰好 \(\ell\) 阶的球谐空间，按齐次调和多项式取代表，考察
\[
 L_\ell(F)\colon\mathcal H_\ell\longrightarrow L^2(\partial Q),
 \qquad P\longmapsto\gamma P(T)F .
\]

* 若 \(B_F\ne0\)，则对所有充分大的 \(\ell\)，每个奇异值均至少为 \(\ell! C^{-\ell}\)。更精确地，给定固定阶数上限的混合组合空间 \(E\)，令 \(E_0=\ker(B|_E)\)，则对 \(F\in E,\ P\in\mathcal H_\ell\) 一致有
\[
 \boxed{\|L_\ell(F)P\|\ge \ell! C^{-\ell}
               \operatorname{dist}_{L^2(Q)}(F,E_0)\|P\|_2.}           \tag{2}
\]
  这是单个乘积的估计，多个不同 \(F\) 和 \(P\) 的乘积求和仍可能抵消。
* 若 \(B_F=0\)，则 \(F\) 来自整解
\[
 F=J+\mathcal H h,\qquad
 J(x)=\sum_{\sigma=\pm1}(a_\sigma+b_\sigma\cdot x)e^{i\sigma kd\cdot x},
 \qquad b_\sigma\cdot d=0,\qquad
 \mathcal H h(x)=\int_{S^2}e^{ik\omega\cdot x}h(\omega)\,dS_\omega .   \tag{3}
\]
  当 \(J\ne0\)，令 \(r=\dim_{\mathbb C}\operatorname{span}\{b_+,b_-\}\)。奇异值中恰有 \(r\) 个与 \(\ell^{3/2}\) 同阶，另一个与 \(\ell^{1/2}\) 同阶。\(J=0\) 时没有这些例外。其余奇异值均至多 \(C^\ell/\ell!\)。若 \(h\ne0\)，则所有奇异值均至少 \(C^{-\ell}/\ell!\)。若 \(h=0\)，其余奇异值恰为零。
* 若每个阶数的两壁混合算子迹核恰为常数对，按[第二十四轮的球面符号](round-twenty-four-gap.md)识别，这里称为最大秩分支。此时 \(F\ne0,\ B_F=0\) 必有 \(h\ne0\)。

例如在最大秩分支，固定 \(F\ne0\) 的最小奇异值对数除以 \(\ell\log\ell\)，极限只可能为 \(1\) 或 \(-1\)。该极限为负也不违反精确列满秩。若 \(F=w\) 是实模态，\(B_w=0\) 等于外壁法导的远场为零，这正是[第五轮辐射矩阵](round-five-words.md)奇异时存在的分支。

## 2　用同一份两壁数据分离两个相位

记内体物理总场为 \(U=e^{ikd\cdot x}+s\)，\(s\) 出射，按 \(e^{ik|x|}/|x|\) 记远场 \(A\)。[事实 a5d4149601c5a323](../../experiments/danus/signed-runs/round24-gap/a5d4149601c5a323.md)证明 \(U,\bar U\) 在夹层张满全部复本征空间，\(A\not\equiv0\)。对任意光滑 Helmholtz 解 \(W\) 取正交投影的余项
\[
 W_0=W-aU-b\bar U,\qquad W_0\perp\operatorname{span}\{U,\bar U\}.
\]
有
\[
 \|W_0\|_{L^2(Q)}+\|W_0\|_{C^1(\Sigma)}\le C\|\gamma W\|.           \tag{4}
\]
事实上，在正交余空间解零 Dirichlet 问题 \((-\Delta-k^2)v=W_0\)。固定谱隙与光滑域的 \(H^2\) 估计给 \(\|v\|_{H^2}\le C\|W_0\|_2\)。同 \(W\) 作 Green 配对，左端为 \(\|W_0\|_2^2\)，右端绝对值至多 \(\|\gamma W\|\|\partial_\nu v\|_2\)。内曲面的估计再用内点正则性。此步要求完整二重性，不能在高重数下只去掉两个模态。

取 \(\Phi^\pm(x)=e^{\pm ik|x|}/(4\pi|x|)\)，
\[
 C_\pm W(x)=\int_\Sigma\left[\Phi^\pm(x-y)\partial_\nu W(y)
                   -W(y)\partial_{\nu_y}\Phi^\pm(x-y)\right]dS_y .
\]
取 \(I\) 中固定小闭球 \(K\)，则 \(C_\pm W_0\) 在 \(K\) 上的任意固定阶导数均由 (4) 控制。正弦核公式给
\[
 C_+W-C_-W=\lambda\mathcal H B_W,\qquad \lambda=\frac{ik}{8\pi^2}.   \tag{5}
\]
Green 恒等式给同调曲面上的 \(B_W\) 相同。平移 \(\Sigma\) 后对平移参数微分，得到 \(B_{P(T)W}=P B_W\)。整解的 \(B\) 为零，\(C_\pm\) 在曲面内侧复原整解。若 \(v\) 出射，则 \(C_+v\) 在内侧为零，在外侧为 \(-v\)。入射球波对 \(C_-\) 同理。因此
\[
 B_s=-4\pi A,\qquad B_{\bar s}(\omega)=-4\pi\overline{A(-\omega)} .
\]
这里没有把共轭场当作另一束可用的出射实验。

## 3　角向乘积的两个估计

对固定有限维 \(B_W\) 空间中的函数 \(u\)，有
\[
 \inf_{\deg q\le m}\|u-q\|_\infty\le (C^m/m!)\|u\|_2,\qquad m\ge1.  \tag{6}
\]
直接展开矩积分的指数，法向微分的多项式损失吸收进 \(C^m\)，在固定基上相加。乘固定多项式或 \(e^{ik\omega\cdot x_0}\) 后仍成立，后者只改变有界源坐标。对 \(B_{W_0}\) 直接用 (4)，右端换成 \((C^m/m!)\|\gamma W\|\)。

第一，若 \(p\) 的次数至多 \(n\ge1\)，则存在固定 \(c,M>0\) 使
\[
 \|pu\|_2\ge c n^{-M}\|p\|_2\|u\|_2.                                \tag{7}
\]
两函数先取单位范数。解析性使 \(u\) 在每点的一个实分量某阶方向导数非零，可含零阶。有限维单位球与球面的乘积紧，取有限个乘积邻域，在各自的矩形图内有相应导数的正下界。若某条平行线上的 \(|u|\le\varepsilon\) 集合长 \(a>0\)，导数阶为 \(j\ge1\)，逐次删去短区间可选 \(j+1\) 个相距至少 \(a/(3j)\) 的点。对应差商至多 \(C_j\varepsilon a^{-j}\)，且等于中间点导数除以 \(j!\)。零阶直接处理。沿线积分并有限求和，得子水平集面积至多 \(C\varepsilon^\delta\)。球谐加法公式给 \(\|p\|_\infty\le(n+1)/\sqrt{4\pi}\)，故取 \(\varepsilon\) 为足够小的 \(n\) 的负幂即可。

令 \(s_n=\lceil\log(n+2)\rceil\)。充分大的 \(n\) 下，(7) 在只保留次数 \(\le n+s_n\) 后仍成立，常数可以缩小。若 \(p\in\mathcal H_n\)，只需保留 \([n-s_n,n+s_n]\)。用 (6) 把 \(u\) 换成次数 \(s_n\) 的逼近，误差小于任意固定负幂。与 \(\mathcal H_n\) 相乘时低端截断由正交性保证。

第二，对固定小球 \(K\subset I\)，有
\[
 \|\mathcal H(pu)\|_{L^2(K)}
 \ge \frac{C^{-n}}{n!}\|p\|_2\|u\|_2.                                \tag{8}
\]
设 \(x_0\) 是球心，对 \(p u e^{ik\omega\cdot x_0}\) 用上述低阶投影。球心附近半径 \(r\) 处，第 \(j\) 阶球谐乘子为 \(4\pi i^j j_j(kr)\)，其中 \(j_j\) 是球 Bessel 函数。在 \(0<kr\le1\) 内交错级数给
\(|j_j(kr)|\ge(kr)^j/[2(2j+1)!!]\)。固定正半径子区间上积分，利用
\((2m+1)!!\le(2m+1)2^m m!\) 和 \((n+s_n)!/n!=\exp(O(\log^2(n+2)))\) 即得 (8)。有限多个小阶数用紧性和球谐展开单射性覆盖。

## 4　双平移下界和非零辐射分支

固定可逆换基后，取 \(W=p(T)U+q(T)\bar U\)。于是 \(W_0\) 的两个多项式是 \(p-a,q-b\)。记 \(E_\pm=e^{\pm ikd\cdot x}\)，由 (5) 在 \(K\) 内有
\[
 \begin{aligned}
 C_+W_0&=(p(d)-a)E_++(q(-d)-b)E_- +\lambda\mathcal H[(q-b)B_{\bar s}],\\
 C_-W_0&=(p(d)-a)E_++(q(-d)-b)E_- -\lambda\mathcal H[(p-a)B_s].
 \end{aligned}
\]
应用 \(\chi(T)\)，其中 \(\chi(\omega)=1-(d\cdot\omega)^2\)，消去两束入射项。左端由 (4) 控制，右端分别对两个非零固定因子 \(\chi B_{\bar s},\chi B_s\) 用 (8)。两个任意减去的常数只能使所取范数大于等于常数商范数，得 (1)。

再取 \(W=P(T)F,\ P\in\mathcal H_\ell,\ \|P\|_2=1\)，写 \(g=\|\gamma W\|\)。有
\[
 P B_F=B_{W_0}+aB_U+bB_{\bar U}.
\]
后两项之和的范数至多 \(C(\|B_F\|_2+g)\)，这是先估左端和首项得到的，未分开估计 \(a,b\)。将两边投到 \([\ell-s_\ell,\ell+s_\ell]\)。左端由 (7) 至少 \(c\ell^{-M}\|B_F\|_2\)，右端用 (6) 和 (4)，总共至多
\[
 \frac{C^\ell}{\ell!}(\|B_F\|_2+g).
\]
差 \(s_\ell+1\) 个阶数的阶乘比已被指数因子吸收。移项后由有限维线性映射在其核的正交余空间有下界，得 (2)。

## 5　不辐射分支中的三个可能例外

令 \(B_F=0\)。固定换基，写
\[
 F=D U+D'\bar U=J+v_++v_-,\qquad v_+=D s,\quad v_-=D'\bar s.
\]
两修正分别出射和入射。一次旋转作用在平面波上给垂直于 \(d\) 的线性系数，随后任意常系数微分仍给 (3) 的 \(J\)。\(C_+F\) 在 \(\Sigma\) 外侧出射且远场为零，故由 Rellich 及延拓在外侧为零。再取靠外的另一张平行面，两面之间用 Green 公式，外面和内面上的 \(C_+\) 之差等于 \(F\)。内面项已为零，外面项在其内侧由 (5) 等于 \(J+\lambda\mathcal H B_{v_-}\)。于是 (3) 在整个 \(Q\) 上成立，且 \(h=\lambda B_{v_-}\)。

若 \(h=0\)，则 \(B_{v_-}=B_{v_+}=0\)，辐射性及 Rellich 分别消去两项。在最大秩分支，左乘 \(\chi(T)\) 还会消去 \(J\) 的两项，因 \(\chi\) 在 \(\pm d\) 的值和球切导数均为零。故 \(\chi(T)D,\chi(T)D'\) 各自杀掉自己的总场。最大秩迫其为常数符号，而杀掉非零场的常数必为零。左乘 \(\chi(T)\) 在球面符号上单射，遂有 \(F=0\)，矛盾。

对单位 \(P\in\mathcal H_\ell\)，在紧壁上将 \(h e^{ik\omega\cdot x}\) 逼近到 \(\ell-1\) 阶，正交性给
\(\|\gamma\mathcal H[P h]\|\le C^\ell/\ell!\)。特别地，若 \(F=w\) 为不辐射实模态，(3) 中 \(b_\pm=0\)。取单位 \(N\) 阶球谐在 \(d\) 消失，也在 \(-d\) 消失。将其作用于 \(w\)，便得到 (1) 对应最小奇异值的上界。

对 (3) 的平面波部分，令 \(\epsilon=(-1)^\ell\)，直接有
\[
 \begin{split}
 P(T)J={}&P(d)\big[(a_++b_+\cdot x)E_+
                     +\epsilon(a_-+b_-\cdot x)E_-\big]\\
 &+(ik)^{-1}\nabla_{S^2}P(d)\cdot
                 [b_+ E_+-\epsilon b_- E_-].
 \end{split}
\]
对所有这类平面喷射，取两壁迹是单射。若迹为零，完整二重性使该组合等于 \(aU+b\bar U\)，从夹层延至无穷远。沿一般射线先分离一次项，再分离常数项，线性系数必为零，两常数恰是 \(a,b\)。留下 \(a s+b\bar s=0\)，由出入球波分离和非零远场得 \(a=b=0\)。故喷射系数与双迹的范数等价。

每个奇偶类的两个微分列合计秩为 \(r\)。若 \(J\ne0\)，取值列再给一个独立方向，因有线性项时它含非零线性部分，无线性项时则仅余取值列。由球谐加法公式，点值与两个正交单位切向导数在 \(\mathcal H_\ell\) 上是互相正交的泛函，范数平方分别为
\[
 \frac{2\ell+1}{4\pi},\qquad
 \frac{\ell(\ell+1)(2\ell+1)}{8\pi},\qquad
 \frac{\ell(\ell+1)(2\ell+1)}{8\pi}.
\]
由有限维范数等价得到三种可能的例外列，阶乘小扰动不改变这些阶数。其余列的奇异值上界也由该扰动给出。

最后令 \(h\ne0\)。由 (3)，\(W=P(T)F\) 在 \(Q\) 的范数至多 \(C(1+\ell)^{3/2}\)，故 (4) 的投影系数 \(a,b\) 有同样的界。整解在内球由 \(C_+W\) 恢复。对 \(C_+W_0\) 作 \(\chi(T)\)，得
\[
 \|\mathcal H[\chi(P h-b\lambda B_{\bar s})]\|_{L^2(K)}
 \le C\|\gamma W\|.
\]
将球心移到 \(x_0\) 后的角密度投到 \([\ell-s_\ell,\ell+s_\ell]\)。第一项由 (7) 及固定非零因子 \(\chi h e^{ik\omega\cdot x_0}\) 给出 \(c\ell^{-M}\) 的下界。第二项的固定密度尾部阶乘衰减，乘上多项式界的 \(b\) 仍可忽略。再用 (8) 中的球 Bessel 估计，即得所有奇异值的阶乘倒数下界。

## 6　把全部平移奇异值逐个排序

令 \(V_N\) 为球面次数至多 \(N\) 的多项式去常数后的空间，以下取球面均值零的代表。记
\[
 D_N=(N+1)^2-1,\qquad
 \mathcal L_N(p,q)=\gamma[p(T)w_1+q(T)w_2],\qquad (p,q)\in V_N^2.
\]
取有限维定义域 Gram 算子 \(\mathcal L_N^*\mathcal L_N\) 的特征值平方根，按降序记 \(s_1,\ldots,s_{2D_N}\)，保留零值。陪域的正交余空间不参与计数。将 \(1,\ldots,N\) 中每个 \(t\) 各重复 \(2t+1\) 次后降排为 \(m_1,\ldots,m_{D_N}\)。

若为真实匹配对，则 \(1\le j\le D_N\) 时
\[
 \boxed{\displaystyle
 s_j\ge e^{-CN}m_j!,\qquad s_{2D_N+1-j}\ge \frac{e^{-CN}}{m_j!}.}    \tag{9}
\]
特别地
\(\det(\mathcal L_N^*\mathcal L_N)\ge e^{-C'N^3}\)，因为配对相乘后阶乘相消。若另有非零不辐射实模态，把 (9) 中的 \(e^{-CN}\) 换成 \(e^{CN}\) 即给出对应的两项上界。这一分支有
\[
 \boxed{\begin{aligned}
 \frac1{2D_N}\sum_{j=1}^{2D_N}\delta_{\log s_j/(N\log N)}
       &\rightharpoonup |t|{\bf1}_{[-1,1]}(t)\,dt,\\
 \log(s_1/s_{2D_N})&=2N\log N+O(N).
 \end{aligned}}                                                    \tag{10}
\]
因此在这条假想的真实匹配分支里，恰有渐近一半的奇异值处于对数负侧。单凭高阶病态排除匹配会误伤这一分支。没有证明该分支实际存在。

### 6.1　较小的一半

每次固定可逆换基只在定义域预合成同一个二维矩阵，按极小极大原理，全部奇异值至多改变与 \(N\) 无关的常数倍。用 \(U,\bar U\) 作基。记 \(W=p(T)U+q(T)\bar U,\ g=\|\gamma W\|\)，沿用 \(a,b,W_0\) 的投影记号。由第 4 节，
\[
 \|(p-a)B_U+(q-b)B_{\bar U}\|_2\le Cg,\qquad
 \|p-a\|_2\le C^{t+1}t! g\quad(\deg p\le t).                        \tag{11}
\]
第二项来自 \(C_-\) 独立分离第一列，不论 \(q\) 多高阶都成立。对 \(q-b\) 有同样的单独估计，\(t=0\) 时用固定非零球密度对应的非零整解即可。

只让 \(p\) 的次数至多 \(t\)，\(q\) 可到 \(N\)。由 (7) 和 (11)，
\[
 \|q-b\|_2\le C N^M(g+\|p-a\|_2),\qquad
 \|p\|_2+\|q\|_2\le e^{CN}t!\,g .
\]
此子空间维数为 \(D_N+D_t\)，故 \(s_{D_N+D_t}\ge e^{-CN}/t!\)。写
\[
 H(t)=D_N-D_{t-1}\quad(1\le t\le N),\qquad H(N+1)=0.
\]
当 \(m_j=t\)，有 \(H(t+1)<j\le H(t)\)，因而 \(2D_N+1-j\le D_N+D_t\)，得 (9) 第二项。反过来若取 \(q=0\)，则 \(|b|\le Cg\)，再由 (7)、(11) 得整块第一列都有 \(g\ge cN^{-M}\|p\|_2\)。

### 6.2　较大的一半

取 \(q=0,\ \|p\|_2=1\)，只用 \(t,\ldots,N\) 阶球谐。若 \(t\le\sqrt N\)，前述整块第一列的多项式下界即保证 \(g\ge e^{-CN}t!\)。若 \(t>\sqrt N\)，记 \(l=\lceil\log(N+2)\rceil\)。由 (6) 把 \(B_U\) 逼近到 \(l\) 阶，其误差为 \(o(N^{-M})\)，与 \(p\) 相乘后逼近项在 \(t-l\) 阶以下没有分量。于是
\[
 c'N^{-M}\le \|\Pi_{\ge t-l}(p B_U)\|_2
       \le \frac{C^t}{(t-l-1)!}(1+g).
\]
右侧同第 4 节，先用 \(p B_U=B_{W_0}+aB_U+bB_{\bar U}\)，把后两项当作整体，再用有限维的 (6)。充分大 \(N\) 时 \(t-l-1\ge t/2\)，故末项前因子一致为 \(o(N^{-M})\)。移项并用 \(t!/(t-l-1)!\le N^{l+1}\)，得 \(g\ge e^{-CN}t!\)。有限小阶由 (1) 覆盖。此子空间维数为 \(H(t)\)，所以 \(s_{H(t)}\ge e^{-CN}t!\)，得 (9) 第一项。

### 6.3　最大奇异值与双壁解析性

这一判据只需要给定夹层模态及其全部空间，无需物理匹配。
\[
 \boxed{s_1(\mathcal L_N)\le C^N N!\ \text{对每个 }N\ge1
        \quad\Longleftrightarrow\quad
        \partial I,\partial O\ \text{均实解析}.}                    \tag{12}
\]
若双壁解析，则局部解析 Dirichlet 正则性使各模态在真壁邻域按实解析函数延拓，可用[上一轮的四维调和提升](../../experiments/danus/signed-runs/round24-uniform/bf3ab66644517b6c.md)的局部正则性步骤。紧性给壁上 \(t\) 阶导数的上界 \(C^{t+1}t!\)。\(t\) 阶球谐的齐次调和代表的系数绝对值和至多为 \(C^{t+1}\) 乘球面 \(L^2\) 范数。确实，多线性极化公式在单位坐标向量上给对称张量每一项至多为 \(t^t/t!\) 乘球面上确界，按 \(3^t\) 项求和再用加法公式即可。把 \(k^{-t}\) 及逐阶叠加吸收进指数，得到左边。

反向对任一基模态 \(w\)，用 \(\omega^\alpha\) 减均值作单列测试。若 \(n=|\alpha|\ge1\)，则 \(W=\partial^\alpha w\) 满足 \(\|\gamma W\|\le C^{n+1}n!\)。用 (4) 投掉**全部夹层本征空间**，余项壳内 \(L^2\) 有同样的界，该投影估计未用到物理匹配。固定内球上 \(W\) 由内解析性已经满足阶乘界。故投影部分在该球也有此界，且内球范数在有限维本征空间上由唯一延拓确为范数，控制其全壳范数。由此所有偏导在全壳 \(L^2\) 中有阶乘界。再取高两阶作 \(H^2\) 到连续函数的嵌入，得到闭壳上的一致上确界阶乘界。每个边界点的 Taylor 级数沿一小内锥收敛到 \(w\)，在小球内给出延拓。单侧壁图内由连通性继续相等。非平凡实解析延拓的零集包含光滑壁，局部实维数恰为二，故由[光滑图解析性论证](../../experiments/danus/signed-runs/generic-pocket-splitting-all-bands/d25916aaab82a66b.md)壁面实解析。

### 6.4　不辐射分支上的反向界

取非零不辐射实模态 \(w\)，配成实基 \(w,v\)。由 (3)，\(w\) 来自整解，平面项只有常数系数。两壁均在这一非平凡整解的零集上，应用上一小节相同的光滑图定理，得两壁实解析。对至多 \(N\) 阶的 \(p\)，点值泛函和 (3) 给
\(\|\gamma p(T)w\|\le C(N+1)\|p\|_2\)。对至多 \(t\) 阶的 \(q\)，由 (12) 有 \(\|\gamma q(T)v\|\le C^{t+1}t!\|q\|_2\)。子空间维数 \(D_N+D_t\)，故 \(s_{H(t+1)+1}\le e^{CN}t!\)。

另一端取 \(q=0\)。当 \(t\ge2\)，让 \(p\) 只含 \(t-1,\ldots,N\) 阶，且 \(p(d)=p(-d)=0\)。比起从 \(t\) 阶开始，多出的 \(2t-1\) 维足以支付两点条件，余下维数至少 \(H(t)\)。平面项消失，\(h(\omega)e^{ik\omega\cdot x}\) 在两壁上一致截断到 \(t-2\) 阶的误差至多 \(C^t/(t-1)!\)。由正交性，输出范数至多 \(e^{CN}\|p\|_2/t!\)。\(t=1\) 直接用整块 \(p\) 空间的 \(C(N+1)\) 界。由此 \(s_{2D_N+1-H(t)}\le e^{CN}/t!\)，排序后即得所称的两端上界。

最后，\(\log(t!)=t\log N+O(N)\) 对 \(1\le t\le N\) 一致，因 \(x\log x\) 在 \((0,1]\) 有界。归一对数奇异值的两列分别在 \(\pm m_j/N\) 的 \(O(1/\log N)\) 内。各正负点的权重为 \((2t+1)/(2D_N)\)，Riemann 和给 (10)，条件数取首尾两项即可。

## 7　证据与适用范围

第 1 至 5 节的[Danus 事实 d5caf61756e49900](../../experiments/danus/signed-runs/round25-mixed/d5caf61756e49900.md)经[独立文字核验 b93a49de24dffbe5](../../experiments/danus/signed-runs/round25-mixed/verification.json)通过。首次[审稿给出 correct](../../experiments/danus/signed-runs/round25-mixed/gateway-error/verification.json)后，[网关 HTTP 500](../../experiments/danus/signed-runs/round25-mixed/gateway-error/receipt.json)导致该次未入图。有效事实及核验号均来自之后的成功回执。

第 6 节的[Danus 事实 977bd8cbecc2dcbd](../../experiments/danus/signed-runs/round25-envelope/977bd8cbecc2dcbd.md)经[独立文字核验 69d90ba581ef8cf4](../../experiments/danus/signed-runs/round25-envelope/verification.json)通过。第 8 节另列书面推论。

本篇没有用有限精度的小奇异值认定列相关，也没有由无限阶的增长规律推出可执行的有限阶阈值。两壁的全部计算使用同一组实模态。每个固定阶的壁上微分迹均可由该组的零值和法导数据按 [Helmholtz 边界递推](round-four-jets.md)计算。这些 PDE 与奇异值估计尚未在 Lean 内核验证。

## 8　同焦正四次族的辐射矩阵必在物理轨道上正定

本节是[混合微分迹事实 d5caf61756e49900](../../experiments/danus/signed-runs/round25-mixed/d5caf61756e49900.md)的 Green 层论证与[同焦交点事实 8a4c59fb964e81d6](../../experiments/danus/signed-runs/round25-branch/8a4c59fb964e81d6.md)的**书面合用推论**，未单独送审。这里不再假设全重数二。[第二十三轮的字符计数](round-twenty-three-disk.md)已在这个几何类排除全重数二。

取 \(a>0,\ 0<\beta_1<\beta_2,\ 4a/\beta_1<\lambda<\mu\)，
\[
 D_r(Y)=a(Y\cdot Y)^2-1+
           \sum_{j=1}^2\frac{\beta_jr-4a}{\beta_j+r}Y_j^2+rY_3^2,
 \qquad O=\{D_\lambda<0\},\quad I=\{D_\mu<0\}.
\]
记完整实夹层模态空间为 \(E\)，维数 \(m\)。令 \(E_{\rm out}\subset E\) 由可以作为同一个 Helmholtz 解延到整个 \(X=\mathbb R^3\setminus\bar I\) 的模态构成，不要求额外的辐射条件。令 \(E_{\rm in}=\ker(B|_E)\)。在实基上取
\[
 W_{ij}=\frac{1}{(4\pi)^2}\Re\int_{S^2}\overline{B_{w_i}}B_{w_j}\,dS .
\]
则
\[
  \boxed{E_{\rm in}\cap E_{\rm out}=\{0\},\qquad
         W|_{E_{\rm out}}>0.}                                      \tag{13}
\]
若真实匹配，令 \(s\) 为 \(d\) 在上述标架的非零分量数，进一步有
\[
       \boxed{m\ge \dim_{\mathbb R}\ker W+2^{s+1}.}                 \tag{14}
\]

**内外延拓。** \(B_w=0\) 恰好表示 \(w\) 在整个 \(O\) 有正则 Helmholtz 延拓。一个方向由 Green 公式立即成立。反向取第 5 节的两张内平行面，内面的 \(C_+w\) 在其外侧远场为零，故恒零。外面的 \(C_+w\) 因此在两面之间就是 \(w\)，可与靠外壁的 \(w\) 粘合为 \(O\) 上的正则解，在整个连通夹层上由唯一延拓与原解相等。若 \(w\in E_{\rm out}\) 又满足 \(B_w=0\)，两份延拓便给出全空间解。它可整延拓至 \(\mathbb C^3\)。事实上，用原点附近任意大的实球作内部 Green 表示，在任意给定的有界复球上，只要实球半径足够大，核的距离平方就有正实部，可从正实距离选根。各次延拓在实开集相同，故彼此兼容。

**同一个芽。** 该整函数在两张正则实壁上为零，于是分别在局部复壁芽上为零。用[同焦交点证明第 5 节](round-twenty-five-branch.md)的 \(Z=(x,0,iv),\ x>v>0\)。外壁可从正第一轴截距沿其复壁正斜率根抵达 \(Z\)。内壁在同一截面上，记 \(H=x+v,\ B=x-v\)，其关于 \(H\) 的判别式为
\[
 \left(\mu-\frac{\beta_1\mu-4a}{\beta_1+\mu}\right)
                  (aB^4+\beta_1 B^2-1).
\]
由内壁正第一轴截距沿正斜率根走到正分歧值 \(B=p\)，再沿负斜率根走到 \(Z\)。两段的存在与有限性见上述同焦交点证明。在 \(p\) 处二次项系数为负，判别式有简单零点，所以 \(D_{\mu,H}=0\) 时 \(D_{\mu,B}\ne0\)，复壁仍正则。这里可以沿壁换参数继续零迹，因为**全空间整解**在折叠处已有同一个全纯芽。无从据此推定原物理外场也有这一性质。到 \(Z\) 时同一个芽在两壁上同时为零，与事实 8a4c59fb964e81d6 的局部排除矛盾，除非 \(w=0\)。这就证明 (13)。

**反射轨道。** 若有真实匹配，分别反射 \(s\) 个活跃坐标，得到同一解的 \(2^s\) 个反射像。两壁共同的几何对称保证这些像均有双零迹，没有引入额外测量。按反射群的每个实字符投影，入射项是各活跃坐标的正弦或余弦的乘积乘非零常数。它不能在整张严格凸壁上为零，因在有界集中的零集包含于有限个平面。故该字符下的出射修正非零。

如果该投影总场的实虚部在 \(Q\) 相关，旋转相位后可在整个 \(X\) 取实值。这将使入射项的虚部在无穷远趋零。其为有限实方向平面波之和，沿一般射线分离不同频率即知虚部恒零。于是出射修正也为实值，由出射性与 Rellich 引理必为零，矛盾。各字符给出两个独立实模态，属于 \(E_{\rm out}\)，多个字符为直和。由 (13) 即得 (14)。更细地，\(B\) 在反射下按对应角变量变换，故 \(\ker W\) 也被反射保持，每个活跃群字符都有 \(m_\chi\ge\dim(\ker W)_\chi+2\)。

式 (13) 不保证 \(W\) 在**全部**高重数空间上正定。即便 \(\ker W=0\)，(14) 仍允许满足原字符下界的高重数。第五轮的混合奇词结论在 \(W>0\) 时给出三维张成，与纯平移奇矩的限制相容。二次同焦椭球的共同角算子也没有自动推广到 \(a>0\)。因此这项加强尚未排除高重数的严格嵌套同焦对。
