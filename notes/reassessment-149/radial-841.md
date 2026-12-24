# 第 841 轮　径向体积分、完整复压力与内件折返

[159 整室投影](dominant-159.md) · [646 三组截面](volume-646.md) · [777 径向通量](radial-777.md) · [784 一阶矩](planes-784.md) · [801 截面负范数](cap-801.md)

## 一　可直接应用的体积排除

固定任意实波数 \(k>0\)、方向 \(d\in S^2\)。取原点在一件 \(I\) 内，记 \(X=\mathbb R^3\setminus\bar I\)，法向 \(\nu\) 从 \(I\) 指向 \(X\)。除去平移产生的常相位，置
\[
 p=e^{ikd\cdot x},\qquad u=p+u^s,\qquad V=p-u=-u^s,\qquad q=\partial_\nu u.
\]
设另一件与它同测。令 \(G\) 为无界公共外域，\(H=\mathbb R^3\setminus G\subseteq\overline{B_R}\)，\(\Omega=\operatorname{int}H\setminus\overline I\)。严格嵌套取 \(I\) 为内件，则 \(H\) 是外件闭包。这里允许另一件非凸、非星形、任意折叠、与 \(I\) 相交或产生隐藏口袋。

先设 \(I\) 关于原点严格星形，径向函数 \(a(\omega)\)，记
\[
 A=\max a,\quad \tau=|\nabla_S\log a|,\qquad
 F_0(r)=3R/2-r,\quad F_1(r)=\max(R,2A)-r\qquad (r\le R).
\]
则有全频全方向必要条件
\[
 \boxed{\quad |\Omega|<
 2\min_{j=0,1}\int_{S^2} a^2 F_j(a)(1+\tau^2)\,d\omega .\quad}       \tag{1}
\]
右侧只见内件径向图及包围半径。可将 \(1+\tau^2\) 逐点替换为 \(1+\tau^2-|\nabla_S Z|^2\)，其中 \(Z\) 由内件在本次实验的完整复法导给出，见 §四。替换后只对两个完整积分取小，不对有符号被积函数逐点取小。

例如 \(R\ge2A\) 时可用 \(2(R-a)\)。若 \(H\) 填满 \(B_R\) 的比例为 \(\theta\)，则
\[
 \theta R^3<\fint_{S^2}\big[a^3+6a^2(R-a)(1+\tau^2)\big]d\omega .
\]
即使内壁曲率无界变化，只要斜率平方积分可控就有统一界。以常半径 \(a=A\) 核对归一化，\(R=3A\) 时须 \(\theta<13/27\)。球本身有更强的已知识别结果，此处只作常数检查。在 \(A\le R/3\)、\(\fint\tau^2\le1/4\) 时有 \(\theta<16/27\)，因为 \(a^2(R-a)\) 在该段递增。这一版也适用非凸内件和两侧均非凸的比较。

## 二　室内纯束下界

同测只在 \(G\) 上给出两场相等。\(u\) 在 \(\partial\Omega\) 上连续为零，沿 \(\partial H\setminus\bar I\) 用 \(G\) 的极限即可。故 \(w=u|_\Omega\in H^1_0(\Omega)\)，每个实部、虚部的正负部分可先截去高度 \(\epsilon\)，再在室内光滑逼近。不将口袋内两份场等同。弱式给
\[
 \|\nabla w\|_2^2=k^2\|w\|_2^2,\qquad
 \int_\Omega\Im(\bar w\partial_d w)=0 ,
\]
第二式用 \((d\cdot x)w\) 作测试。于是
\[
 2k\left|\int_\Omega\bar p w\right|
   =\left|\int_\Omega\bar p(\partial_d+ik)w\right|
   \le |\Omega|^{1/2}\sqrt2\,k\|w\|_2 .
\]
配方得到
\[
      \int_\Omega |V|^2\ge
      |\Omega|/2+(\|w\|_2-\sqrt{|\Omega|/2})^2 .                    \tag{2}
\]
当室非空时，横向导数不能全零，且真实总场不恒零，因此第一项单独使用必为严格下界。此处是 159 纯束投影的简化。使用其整个本征空间的 \(\tau_d=\sup\|\partial_d w\|^2/(k^2\|w\|^2)<1\) 可把 (1) 右侧的 2 换成 \(1+\tau_d\)。亦可保留 \(\|(1-\Pi)p\|^2\) 和 \(\|\Pi p-w\|^2\) 的精确分解。如果 \(\Omega\) 空，则下文的上界本身严格为正，(1) 仍成立。

为核对 \(1+\tau_d\) 版的严格号，对非空室取 \(t=\tau_d>0\)。紧支非零函数不可能沿固定方向的弱导数为零。从
\[
 ik(1+t)\int_\Omega\bar p w=\int_\Omega\bar p(\partial_d+ikt)w,
 \qquad
 \|(\partial_d+ikt)w\|^2\le k^2(t+t^2)\|w\|^2
\]
得 \(\int_\Omega|V|^2\ge|\Omega|/(1+t)\)。若取等，Cauchy 等号要求 \((\partial_d+ikt)u=c_0p\) 在室内成立，故延拓到连通外域 \(X\)。远区展开给 \(c_0=ik(1+t)\)，于是 \((\partial_d+ikt)V=0\)。沿远端平行 \(d\) 的半射线，模恒定且趋零，这与 \(V|_{\partial I}=p\) 矛盾。

## 三　射线原函数和第一条权

写 \(r=|x|,\ n=x/r\)，\(\nabla_S\) 是固定半径时单位球梯度，\(\nabla_T=r^{-1}\nabla_S\)。对出射的 \(V\) 置复切向量
\[
 L(r,\omega)=-\int_r^\infty e^{ik(s-r)}
                     \nabla_S V(s,\omega)\frac{ds}{s} .
\]
严格星形使每条外域射线的上段全在外域。远区展开及角导数的衰减保证绝对收敛，且振荡分部给 \(L=O(r^{-2})\)。角导数和壁上单侧极限可直接用光滑性与远区展开。由径向方程
\(\Delta_S V=-s[(sV)''+k^2sV]\)
有
\[
 (\partial_r+ik)L=\nabla_TV,\qquad
 \operatorname{div} L=(ik-1/r-\partial_r)V .
\]
第二式用
\( [e^{iks}((sV)'-ik s V)]'=e^{iks}[(sV)''+k^2sV]\)，上端为零。取
\[
 J=(|V|^2-|L|^2)n+2\Re(\bar V L).
\]
由于 \(L\perp n\)，对实径向权 \(F\) 有
\[
 \operatorname{div}(FJ)=F'|V|^2-(F'+2F/r)|L|^2 .                    \tag{3}
\]
这也从 777 的 \(Q=0\) 得到。对于 \(F_0\)，在 \(r\ge R\) 接 \(R^3/(2r^2)\)。令
\[
 M_R=\int_{X\cap B_R}|V|^2\,dx ,
\]
在外域积分 (3)，注意内边界方向是 \(-\nu\)，无穷远通量为零，得精确恒等式
\[
 M_R+3\int_{X\cap B_R}(R/r-1)|L|^2\,dx
   +\int_{r>R}R^3r^{-3}|V|^2\,dx
  =\int_{\partial I}F_0\,J\cdot\nu\,dS .                          \tag{4}
\]
最后的外尾严格正，由出射场唯一延拓和 \(V|_{\partial I}=p\) 即知。令 \(\nu_r=n\cdot\nu>0\)。有
\[
  J\cdot\nu/\nu_r=1+\tau^2-|L(a)+p(a)\nabla_S\log a|^2,\qquad
  \nu_r dS=a^2d\omega .                                              \tag{5}
\]
结合 (2) 得第一条权的结论。

## 四　同一完整压力的负范数

置 \(c=d\cdot\omega,\ v=e^{ika(1+c)}\)，定义 \(Z\) 为以下方程的零平均解
\[
 -\Delta_S Z=g,\qquad
 g= e^{ika}\frac{a q(a\omega)}{\nu_r}+
 v\Big[\Delta_S\log a-1+ik\Big(a(1-c)+2\nabla_S c\cdot\nabla_S a
                    +(1+c)|\nabla_S a|^2/a\Big)\Big].               \tag{6}
\]
其中 \(g\) 平均为零，且
\[
 |\nabla_S Z|^2=|L(a)+p(a)\nabla_S\log a|^2 .
\]
故 (5) 的扣除项就是同一列完整复压力产生的加权球面负范数平方。不能将两实列分别换代表。这个定义在 \(\omega=-d\) 也光滑。

证明取
\[
 Z_0(\omega)=\int_{a(\omega)}^\infty e^{iks}V(s,\omega)\frac{ds}{s}.
\]
则 \(\nabla_S Z_0=-e^{ika}(L(a)+p(a)\nabla_S\log a)\)。再取散度，固定半径的角梯度记作 \(\nabla_S^{\rm fix}\)，有
\[
 \Delta_S Z_0=e^{ika}
  [a V_r+(1-ika)V-(\nabla_S^{\rm fix}V)\cdot\nabla_S\log a]_{r=a}
     -\operatorname{div}_S(v\nabla_S\log a).
\]
代入 \(\nabla V=ikdp-\nu q\)，\(\nu_T=-\nu_r\nabla_S\log a\) 即得 \(-\Delta_S Z_0=g\)。此式也证明零平均相容性。只差常数的 \(Z_0,Z\) 梯度一致。若将候选压力代入，必须先检验平均相容性。

## 五　用球面正系数减小外包半径的代价

这里只用 §三的一阶通量，不需高阶矩。对于 \(s>A\) 置
\[
 m(s)=\int_{\partial B_s}|V|^2,\qquad
 D(s)=\int_{\partial B_s}J\cdot n .
\]
由 (3) 取 \(F=1\) 得
\[
 D'(s)=-2(m(s)-D(s))/s,\qquad
 D(s)=2s^2\int_s^\infty m(\rho)\rho^{-3}\,d\rho .                     \tag{7}
\]
第二式用了 \(D(s)=O(1)\) 的远尾。由 [642 §二](scale-642.md) 的球谐展开与 [640](angles-640.md) 的球 Hankel 模平方公式，有
\(m(s)=\sum_{j\ge0} b_j s^{-2j}\)，所有 \(b_j\ge0\)。具体地，\(x^2|h_\ell^{(1)}(x)|^2\) 是 \(x^{-2}\) 的多项式，常数一，系数由
\[
 b_{\ell,j+1}/b_{\ell,j}=
 \frac{(2j+1)(\ell-j)(\ell+j+1)}{2(j+1)}
 \qquad(0\le j<\ell)
\]
递推。正交求模后，逐阶乘 \(k^{-2j}\) 和对应远幅投影的模平方再求和。由非负性，
\[
 D(s)=\sum_{j\ge0}\frac{b_j}{j+1}s^{-2j}.
\]
两式向 \(A\) 取单侧极限，星形情形由光滑性可直接代入。设
\[
 C=C(R,A)=\max\left\{\frac A2,\ R-A,\quad
       \sup_{j\ge1}\frac{A(j+1)}{2j-1}
                  \left(1-(A/R)^{2j-1}\right)\right\}.
\]
逐项积分即有
\[
                  \int_A^R m(s)\,ds\le C D(A).
\]
若 \(R\ge2A\)，则 \(C=R-A\)。其中 \(j=1\) 的条件正是 \(2A(1-A/R)\le R-A\)，其余由 \(j+1\le2j-1\) 得出。在 \(A\le R\le2A\) 有 \(C\le A\)。各 \(j\ge N\ge1\) 的上界为 \(A(N+1)/(2N-1)\)，所以不需求无限项就能给严谨上界。取 \(C\) 增大到 \(\max(R,2A)-A\) 也可。

在 \(r\le A\) 取 \(F=A+C-r\)，则 \(2F/r-1\ge0\)。在 \(X\cap B_A\) 积分 (3) 给
\[
 M_A+\int_{X\cap B_A}(2F/r-1)|L|^2 + C D(A)
       = \int_{\partial I} F(a)J\cdot\nu\,dS .                     \tag{8}
\]
如与球面接触，先在半径 \(A+\epsilon\) 积分相同的线性权再取极限。由此 \(M_R\le\int_{\partial I} F(a)J\cdot\nu\,dS\)。代入 (2) 和 (5)，即得第二条权的结论，且允许换用较小的 \(F_*(a)=A+C-a\)。当 \(\Omega\) 空且 \(I\ne B_A\) 时有 \(M_A>0\)。若 \(I=B_A\) 则 \(D(A)>0\)，因为远幅不恒零，且 \(C>0\)。两种情况下右侧严格为正。

对于这个给定的球面读数 \(D(A)\)，\(R>A\) 时上述 \(C\) 也是一般球外出射场的最小全频常数。取唯一角阶 \(j\) 的纯出射模，令 \(kA\downarrow0\)，最高负幂主导，积分之比趋于第 \(j\) 项。零阶给 \(R-A\)，\(j\to\infty\) 给 \(A/2\)。这只是球外函数类的核查，未主张这些模都能由声软平面波产生。

## 六　非星形时的精确折返项

现撤掉内件的星形假设，保留 \(0\in I\)，改记 \(A=\max_{\bar I}|x|\)。将 \(u\) 补零到实体内，故 \(V=p\) 于 \(I\)，全空间局部 Lipschitz，分布式为
\[
 (\Delta+k^2)V=-q\,dS_{\partial I}.
\]
仍取 §三的 \(L\)，沿全部射线从 \(r\) 积到无穷。对于径向投影的几乎处处正则值 \(\omega\)，射线与壁横截且只交有限次。此时另以 \(D_{\rm ret}\) 记折返测度
\[
 D_{\rm ret}(r,\omega)=\sum_{s>r,\ s\omega\in\partial I}
            \frac{e^{iks}s q(s\omega)}{|\omega\cdot\nu(s\omega)|}.
\]
若壁上径向投影存在正面积临界集，仅靠这个函数会丢掉奇异质量。无条件的定义是按测度写
\[
 \int_{S^2}D_{\rm ret}(r,d\omega)\psi(\omega)
    =\int_{\partial I\cap\{|y|>r\}}
           \frac{e^{ik|y|}}{|y|} q(y)\psi(\hat y)\,dS_y .
\]
由径向原函数分部，\(\operatorname{div} L\) 比 §三多出 \(e^{-ikr}D_{\rm ret}/r\)，(3) 相应多出 \(2F\Re(\bar V e^{-ikr}D_{\rm ret})/r\)。为避免在壁上直接处理不连续的 \(L\)，整空间积分使用下面的等式。置
\[
 B_j=2\Re\int_{\partial I}\frac{e^{iks}q(y)}s
       \int_0^s F_j(r)r e^{-ikr}\overline{V(r\hat y)}\,dr\,dS_y ,
       \qquad s=|y| .                                                 \tag{9}
\]
则对于 \(j=0\) 有
\[
 B_0=|I|+M_R+3\int_{B_R}(R/r-1)|L|^2\,dx
                  +\int_{r>R}R^3r^{-3}|V|^2\,dx .                    \tag{10}
\]
对于 \(j=1\) 由 §五在远球环使用 (7) 的正系数，有 \(B_1\ge |I|+M_R\)。特别地，任一非空同测差室必须有
\[
                |I|+|\Omega|/2<\min(B_0,B_1).
\]
还可从右侧扣掉 \(I\) 内的已知非负平方项，\(j=1\) 时令 \(T=\max(R,2A)\)，扣去 \(\int_I(2T/r-3)|L|^2\)。这些式子不要求最后出口函数连续。

严谨化可将 \(V\) 用欧氏光滑紧支核卷积。源变为光滑体源，远区展开可微且一致有界。在每个固定球上 \(V_\epsilon\to V\) 一致，球内 \(\nabla_S V_\epsilon/s\) 一致有界且几乎处处收敛。因而 \(L_\epsilon\) 在有界区一致有界且几乎处处收敛，因子 \(1/r\) 可积。内球边界通量趋零。将光滑源项先交换积分次序，结果是 (9) 的体源版。其中对源位置的测试函数在壁的固定邻域一致收敛到连续函数，故弱极限正是 (9)。第二条权先在 \(s>A\) 固定球上积分，然后令 \(s\downarrow A\)。因外侧射线没有折返，\(m(s)\) 和 \(D(s)\) 都有连续极限。式 (8) 的整体版本取相应的权，右侧换成 (9)，左侧另加 \(|I|\) 及实体内的平方项。

显式地，将 (9) 中的 \(\bar V\) 写为 \(\bar p-\bar u\)，完整行波项只含 \(q,p\) 与几何。新增项恰为
\[
 -2\Re\int_{\partial I}\frac{e^{iks}q(y)}s
    \int_{\{0<r<s:\ r\hat y\in X\}}
          F_j(r)r e^{-ikr}\overline{u(r\hat y)}\,dr\,dS_y .          \tag{11}
\]
它只来自射线在撞壁前已经遇到的外域段，含所有折返。真星形时这些段为空。对一般几何可用 \(u=p-S_k q\) 直接代入，或以上述段上 \(|u|\) 的上界、\(F_jr\) 积分及 \(|q|/s\) 取绝对值控制。此式保留真实壁的切向临界部分，未将最外出口的跳跃忽略成零测集。它没有把折返项控制成普遍有利的符号。

## 七　范围和复核边界

159 已给室内投影，646 已用球外三组截面给 \(8000 b^2D\) 的填充体积界，\(D\) 是大件直径，\(b\) 对一般小件含形状常数。这里用 777 的径向通量和两条体积权直接从内件真实壁起算，星形条件下无需外件斜率、夹层谱隙、压力先验或充分远球。两条权都只用一阶，第二条权另用 642 的球 Hankel 正系数。784 已有一阶矩散度式，801 为平面帽负范数。这里的扣除量是整张内壁的球面权，含完整纯束相位。非星形时保留 (11) 及其需要的真实压力。所有结论均为必要条件。近尺度或折返代价大的同测假设仍可能通过。未给出全称排除或真实反例。以上是纸笔推导，无计算或 Lean 核验。


## 八　不加星形条件，把纯束两端放在一起

在第六节记号下令
\[
 T_0=3R/2,\quad T_1=\max(R,2A),\quad
 P_j=\int_I(2T_j/r-3)|L|^2,\quad
 \mathcal R_j=B_j-|I|-P_j .
\]
令 \(F_j(r)=T_j-r\) 只用于 \(r\le A\)。若 \(\Omega\ne\varnothing\)，则同测必有
\[
 \boxed{\quad |\Omega|+C_d(\Omega)<2\min_{j=0,1}\mathcal R_j .\quad} \tag{12a}
\]
确实上节给 \(M_R\le\mathcal R_j\)；[840 (2)](cost-840.md) 给 \(2M_R\ge2\int_\Omega|V|^2>|\Omega|+C_d\)。此处只需一个真实件的压力，\(\Omega\) 不需要是严格夹层。\(C_d\) 可代入 840 (3) 的逐线值。严格星形时可把 \(\mathcal R_j\) 换成第一节的相应球面积分，保留 \(|\nabla_S Z|^2\) 的扣除。也可按[径向包附证](hull-841.md) 另算一份上界，将其中 (12) 的左侧同样增大 \(C_d/2\)。

为判断这个条件究竟缺哪一步，(12a) 在 \(j=0\) 的全部松弛量为
\[
\begin{split}
2\mathcal R_0-|\Omega|-C_d={}&
 k^{-2}\|\nabla(\Psi-h)\|^2
 +2\int_{(X\cap B_R)\setminus\Omega}|V|^2\\
 &+6\int_{X\cap B_R}(R/r-1)|L|^2
 +2\int_{r>R}R^3r^{-3}|V|^2 .
\end{split}
\]
这里 \(\Psi,h\) 均来自 840。右侧在同测假设下全为有利于必要条件的符号，故若只从这个等式删项，不能做到全称排除。必须独立控制 \(B_j\)，尤其 (11) 的折返和内壁压力，或用额外物理关系消掉它们。

本轮前七节与附证由独立 AI 起草，另一份独立 AI 反查了远端、严格号及奇异投影。主线复算了 (3)、(6) 的符号、(7) 的积分因子、(9) 的径向雅可比以及上述松弛式。(12a) 为本轮合并。
