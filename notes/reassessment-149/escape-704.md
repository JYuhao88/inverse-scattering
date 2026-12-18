# 第 704 轮　单侧角增长的下级，含轴向入射

[673 混合界](mixed-673.md) · [703 单投影](../../papers/coaxial/review-703.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 1　改进的判据

任意固定入射和候选轴。按 673 平移原点并旋转坐标，\(d=(a,0,b)\)，这次允许 \(a=0\)。记远幅球谐系数为 \(A_{\ell m}\)。对某个足够大且固定的 \(D\) 置
\[
 b_m=\sup_{\ell\ge |m|}\ell! |A_{\ell m}|/D^{\ell+1},
 \qquad E_\pm(T)=e+\sum_{j\ge1} b_{\pm j} T^j,\qquad
 \sigma_\pm=\liminf_{T\to\infty}\frac{\log\log E_\pm(T)}{\log T}.
\]
要求 \(b_0<\infty\)，两个级数整，且
\[
       \min(\sigma_+,\sigma_-)\le1\quad(a>0),\qquad
       \min(\sigma_+,\sigma_-)=0\quad(a=0).                         \tag{1}
\]
则障碍物绕这条轴旋转不变。反过来旋转不变时总存在这样的 \(D\)。可删任意有限个方位阶（通常的次数估计吸收它们）。斜入射的旧混合界因此自动恢复。轴向得到的是对称性，未排除两个不同共轴体同测。

**增量。** 只看任一侧的下极限，允许另一侧任意整增长。一侧 \((m!)^{-1+o(1)}\) 与另一侧 \(e^{-m\sqrt{\log m}}\) 的上界在斜入射时已经足够。这是检验条件的放宽，满足者被迫有更快实际衰减。证明不再使用纤维计数、全纯迹或局部角增长阶的传播。

## 2　共同零曲线必须在每个大圆上有适中大小的根

反设不旋转。沿用 673 的 Hankel 有限展开、首次三圆传播和从横截点到 \(\lambda e_1+P(1/\lambda)\) 的路径。对每个辅助半径 \(h\ge h_0\)，\(h\le|\lambda|/2\)，有
\[
 |e^{-ik\lambda}H-e^{-ikw}|
       \le C|\lambda|^{-1} e^{Ch} E_+(C|z|/h),\qquad |z|\ge1,           \tag{2}
\]
其中 \(w=\lambda-d\cdot R_\theta(\lambda e_1+P(1/\lambda)),\ z=e^{i\theta}\)。
事实上 703 式 (2.2) 中取 \(R=h\)。令 \(\ell\) 阶球谐在归一化复方向上的界为 \(C_0^{\ell+1}\)，则第 \((\ell,m)\) 项乘 \(e^{-ik\lambda}\) 后由
\(C|\lambda|^{-1}e^{Ch} b_m(C_1/h)^\ell |z|^m\) 控制。先对 \(\ell\ge |m|\) 求几何和，负阶只需整性。对 \(|z|\le1\) 交换端点。故固定大 \(h\) 得远处全角整性和任一紧角环上的 \(O(1/|\lambda|)\) 误差。必要性由 673 得到，轴向旋转体则只有 \(m=0\)。

置 \(J(\lambda,z)=\overline{H(\bar\lambda,1/\bar z)}\)。只删 \(H(\lambda,1)=J(\lambda,1)=0\) 的离散参数。任一固定紧角环在 \(|\lambda|\) 充分大时没有共同根，因为反射后两主项模互逆，两误差均趋零。因此连通参数域包含**整个**大外环。与 673 相同，真实边界接触给出非空约化公共曲线 \(Y\)，没有竖分量。

在离散纤维上取连续、分支次调和函数的上确界。若函数在两端局部一致趋负无穷，则空纤维赋负无穷所得包络次调和。先以常数 \(-M\) 从下截断并将该常数也列入上确界，局部只需紧环上的有限投影。取避开本纤维的两条边圈，缩底盘，在分支正规参数上取值。离开临界与奇异值时是有限个次调和函数的最大，参数化保证连续越过异常值。最后令 \(M\to\infty\) 取递减极限。若两端为统一常数且将其列入上确界，第一步已足够。

取权 \(\log|z/(z-1)^2|\)，得投影稠密，否则包络在开集恒负无穷。反射交换两端，所以大外环上有 \(|z|>1\) 的根。以下不妨检验正端，若负端较好则把 \(z\) 改为 \(1/z\)。外环上
\[
 u(\lambda)=\sup_{Y_\lambda,\ |z|>1} -\log|z|
\]
为负次调和函数，因为单位圈附近已经无根。圆周最大值 \(M(t)=\max_{|\lambda|=\exp t}u(\lambda)\) 有限且凸。若某圆恒负无穷，在与另一圆之间用任意负常数作该圆上界即矛盾。凸性由同一调和比较得到。故存在有限 \(\alpha\ge0\) 使
\(M(t)=-\alpha t+o(t)\)。每个充分大的 \(|\lambda|=R\) 上所有正端根都有 \(|z|\ge R^{\alpha-o(1)}\)，且某根满足 \(|z|=R^{\alpha+o(1)}\)。

## 3　只用正端的一行误差

若 \(\sigma=\sigma_+<\infty\)，则
\[
 \alpha\ge1,\qquad
 (\alpha-1)\sigma\ge
 \begin{cases}1+\alpha,&a>0,\\1,&a=0.\end{cases}                  \tag{3}
\]
反设违反其中之一。取 \(0<\delta<\epsilon\) 充分小，\(S=R^{\alpha+\epsilon}, h=R^{1-2\delta}\)。在
\[
      R^{1-\delta}\le|\lambda|\le R^{1+\delta},
                      \qquad 1<|z|\le S
\]
用 (2)。若 \(\alpha<1\) 则让 \(S/h\to0\)。否则取 \(\sigma'>\sigma\) 及上述参数使
\[
             (\alpha-1+\epsilon+2\delta)\sigma'
                     <(1-\delta)\begin{cases}1+\alpha,&a>0,\\1,&a=0.\end{cases}
\]
沿一列 \(R\to\infty\) 有 \(\log E_+(CS/h)\le(CS/h)^{\sigma'}\)，因自变量是固定正幂乘常数，可精确反解 \(R\)。在根上
\(k\Im w\le O(1)+Ch+\log E_+(CS/h)\)。

**斜入射。** \(|w|\asymp |\lambda||z|\) 一致成立，因为正端根一致逃离紧环且 \(a>0\)。由最小根下界，\(\Im w\le o(1)|w|\)（只给单侧上界）。所以 \(iw\) 避开负实轴且主平方根满足 \(\Re\sqrt{iw}\ge c\sqrt{|w|}\)。取充分小的固定 \(c_0>0\)，在环上作包络
\[
 v_R=\max\left\{-c_0 R^{(1-\delta+\alpha+\epsilon)/2},
   \sup_{Y_\lambda,\ 1<|z|\le S} -\Re\sqrt{iw}\right\}.
\]
截断面 \(|z|=S\) 附近常数严格较大，分支进出不破坏次调和性。比较边界时可把参数环略扩常数倍，所有严格指数余量保持。在外圆，\(|z|\ge R^{(1+\delta)(\alpha-o(1))}\)。故 \(v_R\le-c_1R^{(1+\alpha+\eta)/2}\)，其中 \(0<\eta<\min(\epsilon-\delta,\delta(1+\alpha))\)。内圆 \(v_R\le0\)。对数半径中点 \(R\) 上以径向调和函数比较，得到外圆负上界的一半。但适中根给 \(v_R\ge-C R^{(1+\alpha+o(1))/2}\)，矛盾。

**轴向。** \(w=\lambda+O(1)\)。在 \(|\lambda-iR|<R/8\) 上 \(\Im w\ge cR\)，上界却为 \(o(R)\)。故此盘内正端所有根都越过 \(S\)。在固定环 \(1/3<|\xi|<3\) 上 \(u(R\xi)/\log R\le-\alpha+o(1)\)，而在 \(|\xi-i|<1/8\) 内至多 \(-\alpha-\epsilon\)。挖去同心半径 \(1/16\) 的闭盘，取该盘边界为一、环的两圆边界为零的调和函数。它在余下的单位圆部分有正下界。比较得整个单位圆最大值严格低于 \(-\alpha\) 一个不随 \(R\) 变的量，与 \(M\) 矛盾。由此得 (3)，从而 (1) 两分案均成立。


## 4　指数门槛的抽象反查

任取整数 \(M>1\)，记 \(Z=z+z^{-1},\ w=\lambda(1-aZ/2)\)，
\[
 -\lambda e^{-ik\lambda(1-a\lambda^M/2)}
        =\sum_{n\ge1} c_n\lambda^n,\qquad
 B=\sum_{n\ge1} c_n\lambda^{n-Mj_n} Z^{j_n},\qquad
 j_n=\lceil n/(M-1)\rceil .
\]
令 \(H=e^{ik\lambda}(e^{-ikw}+\lambda^{-1}B)\)，\(J\) 取反射。两者在 \(Z=\lambda^M\) 上同时为零，含实参数的单位圆接触段。因为 \(n-Mj_n\le-j_n\)，对 \(|\lambda|\ge1\) 记 \(T=\max(1,|Z|/|\lambda|)\)，则
\[
 |B|\le T\sum |c_n|(T^{1/(M-1)})^n
       \le C\exp(C T^{p/(M-1)}),\quad p=M+1\ (a>0),\quad p=1\ (a=0).
\]
最后一步展开多项式指数逐项取绝对值，亦得 \(\lambda z\ne0\) 上局部正规收敛。对应角增长上界满足 (2)，任取辅助半径都可，因为 \(h\le|\lambda|/2\)。该公共曲线自身的逃逸指数正是 \(M\)，给出 (3) 的临界幂。只凭两相和增长不能统一把 1 或 0 的门槛再抬高一常数。没有验证物理 Helmholtz 递推或真实壁，这些函数不构成散射反例。

**复核边界。** 双行误差仅用于紧角环排除，弱侧的任意整增长不进入 (3)。独立 AI 推导单侧与临界模型，项目内重核了截断面、最小根与下级的量词。待逐行反查，非同行评审。
