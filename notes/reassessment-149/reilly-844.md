# 第 844 轮　双壁 Reilly 恒等式、完整复迹和调和张量投影

[旧法导一阶检验](../reilly-neumann-derivative-test.md) · [474](hole-474.md) · [840](cost-840.md) · [842](lift-842.md) · [843](cancel-843.md)

## 一　文献边界与约定

[Reilly 原文](https://iumj.org/article/2652/) 的经典积分公式也列于 [Qiu–Xia 第 1 页 (1) 及定理 1.1 (4)](https://arxiv.org/pdf/1405.4518#page=1)。后者在光滑紧带边 Riemann 流形上引进权和实常数 \(K\)。这里只取欧氏度量、\(K=0\)、光滑权。该文用平均主曲率，以下的 \(H\) 为两主曲率之和，故要乘二。该文引述的 Heintze–Karcher 不等式需要正平均曲率等条件，一般双壁环不满足。另对照 [Hassell–Tao 的 Rellich 型边界导数估计](https://arxiv.org/pdf/math/0202140)，不能借用需非俘获前提的下界。以下用欧氏散度直接证明。旧稿把 Reilly 用在 \(\nabla v\) 的每个分量，包含切向导数和三阶体导数。这里首先对标量施用，再投影无迹二阶导数。

取原题 \(I\Subset O\)，\(\Omega=O\setminus\bar I\)。实体外法向为 \(\nu_j\)，壳外法向 \(N\) 在外壁为 \(\nu_O\)，在内壁为 \(-\nu_I\)。令 \(h\) 为内零外一的调和函数，\(w=|\nabla h|\)。由 Hopf 引理，两壁上 \(\nabla h=w\nu_j\)。不要求壳内无临界点。取任意复零迹 Helmholtz 模 \(v\)，\(q_j=\partial_{\nu_j}v,\ q_N=\partial_Nv\)。同测时两列来自同一个物理场。

## 二　两条待核式均成立

临界点处也有 \(\Delta|\nabla h|^2/2=|D^2h|^2\)。壁上 \(\partial_{NN}h=-H_N\partial_Nh\)，故
\[
 \boxed{\quad \int_{\partial I} H_I w^2-\int_{\partial O} H_O w^2
                 =\int_\Omega |D^2h|^2=:\mathcal G>0 .\quad}           \tag{1}
\]
若等于零则 \(h\) 仿射，不能在两张有界闭壁取不同常值。另令 \(T=2\Re(\nabla v\otimes\nabla\bar v)+(k^2|v|^2-|\nabla v|^2)\mathrm{Id}\)，逐项求导给 \(\operatorname{div}T=0\)。因 \(TN=|q_N|^2 N\)，
\[
 \boxed{\quad D:=\int_{\partial O}w|q_O|^2-\int_{\partial I}w|q_I|^2
 =2\Re\int_\Omega D^2h(\nabla v,\nabla\bar v).\quad}                   \tag{2}
\]
用 \(\operatorname{div}(T\nabla h)\) 且 \(\Delta h=0\)。复式等于两实部件恒等式相加，Hermitian 极化亦成立。原题光滑环上弱 \(H^1_0\) 模由 Dirichlet 正则性光滑至壁，\(h\) 同理。未声称任意交棱上的 \(L^2\) Hessian 或压力迹可用。作为常数检查，同心半径 \(a<b\) 时 \(h'=c/r^2,\ c=ab/(b-a)\)，(1) 两边均为 \(8\pi c^2(a^{-3}-b^{-3})\)。

## 三　把不定项精确移到边界

记 \(M=\int|v|^2,\ M_h=\int h|v|^2,\ J_j=\int_{\partial j} H_j|q_j|^2\)（\(j=I,O\)），\(B_f=D^2 f+(k^2/3)f\,\mathrm{Id}\) 对 Helmholtz 解无迹。则
\[
 \begin{aligned}
 \int h|B_v|^2&=\tfrac23 k^4 M_h-J_O-D/2,\\
 \int(1-h)|B_v|^2&=\tfrac23 k^4(M-M_h)+J_I+D/2.                      \tag{3}
 \end{aligned}
\]
验证时用任意解的 \(S_f=|\nabla f|^2+k^2|f|^2\)，
\(\Delta S_f/2=|B_f|^2-2k^4|f|^2/3\)。于两壁 \(S_v=|q_N|^2,\ \partial_N S_v=-2H_N|q_N|^2\)，与 \(h,1-h\) 作 Green 配对即得。与加权 Reilly 公式及 (2) 一致。对非零解两行左边均严格正，因 \(B_f=0\) 给 \(\operatorname{div} B_f=-2k^2\nabla f/3=0\)，迫零。这里 \(M=(P_O-P_I)/(2k^2)\)，所以两式相加后 \(D\) 恰好消失。分别保留可限制 \(M_h\)，但这是**每个**壳模的限制。对任何 \(v\) 换全局实相、取任意实线性组合亦不能改变这一点。

## 四　使用指定平面波，得一个可与出射上界比较的严格检验

固定 \(p=e^{ikd\cdot x},\ V=p-v\)。置
\[
  L=\int_{\partial\Omega}p(d\cdot N)^2\bar q_N,\qquad
  b_H=\int_{\partial\Omega} (D^2H\,N)\cdot(ikdp-Nq_N)
\]
其中 \(H\) 为任意实光滑调和函数。取有限个 \(H_\ell\)，令矩阵 \(G_{\ell m}=\int D^2H_\ell:D^2H_m\)，\(b=(b_{H_\ell})\)。选 Hessian 线性独立。则
\[
 \boxed{\quad
 J_O-J_I-2k^2\Re L + b^*G^{-1}b
                       <\tfrac23 k^4 \int_\Omega |V|^2 .\quad}        \tag{4}
\]
取 \(H=h\) 时分母恰是 (1) 的几何平方。证明从
\[
 \int |B_V|^2=\tfrac23 k^4 \|V\|^2-J_O+J_I+2k^2\Re L
\]
开始。对交叉项将 \(\int D^2p:D^2\bar v\) 分部两次，结果为 \(k^4\int p\bar v-k^2L\)，由 \(\nabla v=N q_N\) 和零迹决定符号。纯 \(p\) 没有额外边界项。再利用 \(D^2H\) 无迹、散度零，\(\int D^2H:B_V=b_H\)。投影后的残量平方严格正，因各 \(D^2H\) 都调和，\(B_V\) 却解正波数 Helmholtz 方程，若兼有两性则为零，迫 \(V=0\)，与壁值 \(p\) 矛盾。即使投到所有这类 Hessian 的 \(L^2\) 闭包，分布调和性仍保留，故严格性不丢。

若为真匹配，用 (4) 左端乘 \(3/(2k^4)\) 与 840 的 \((|\Omega|+C_d)/2\) 取大，必须严格小于 842 (9) 对全部参数的下确界。这里用 843 的同一中间量。所有输入均可由几何和**同一实际双壁**复压力计算。也可不做上界优化，用 \(\int |V|^2=|\Omega|+M-2\Re\int\bar p v\)，其中
\[
 2ik\int\bar p v=\int_{\partial\Omega}(d\cdot x)\bar p\,q_N
\]
由 \((\Delta+k^2)((d\cdot x)\bar p)=-2ik\bar p\) 与零迹推出。后一个等式仍允许任意壳模，故这样代回不足以识别出射。

## 五　反查与停止线

若把 \(v\) 换为 [838](obstruction-838.md) 任何一份非零双环面模，(1)–(4) 照旧成立。若换为 [427](rooms-427.md) 任意高重数的壳模，也同样成立。一个直接的错误推论是令两种相反权下的未知质量各自取最有利端点，或令投影余项为零。另一错误是仅因同时用了 \(d\) 和完整复法导就称为真实匹配。事实上任取 \(d\) 并定义 \(V=p-v\)，这些等式都通过。真正有额外内容的是要**同一份** \(V\) 作为内件真实出射解通过独立上界；未证明 (4) 比 840 普遍更强或存在普遍冲突。[446](false-446.md) 指定的假压力不能当成壳模实际法导，[576](coupling-576.md) 过第一实相不影响这里第二相仍须对应真实出射。故不继续增加多项式阶数来寻求普遍符号。

本轮是欧氏纸笔推导。未由形式化或同行评审认证。
