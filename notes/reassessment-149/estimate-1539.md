# 第 1539 轮　单件能量直接限制任意零值边界的填充容量

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [核证书](kernel-1539.md) · [应用](pair-1539.md) · [旧 0.616](pair-313.md)

## 一　一般定理

空间三维，先按波数缩放到一。取原题任一光滑声软体 I，实际入射 \(p=e^{id\cdot x}\)，\(u=p+u^s\) 在真件内补零。记 \(c=\operatorname{cap}(\bar I)\)，Newton 核用 \(1/|x|\)，球容量为其半径。定义
\[
   P(b)=c(1+bc+(bc)^2/3),\quad
   S=P(\nu),\quad \beta=\sqrt{1+\nu^2},\quad B=P(\beta),\quad
   M=\frac{S^2e^{-t}}{2\nu},\qquad t e^t=\nu S,\quad t>0.             \tag{1}
\]
给 \(\nu>0\) 和实 \(\alpha\)。设 L 是连续实径向正定核（有限 Gram 矩阵半正定），使
\[
  T(x)=\frac{e^{-\nu r}-\cos r-\alpha\sin r}{r}+L(x),
       \qquad r=|x|
\]
延拓至原点后有界、连续可微且梯度 Lipschitz，且
\[
       |T|\le A,\qquad |\nabla T|\le F,\qquad
                    \|D^2T\|_{\rm op}\le D \quad\text{几乎处处}.
\]
若
\[
     \ell=\lambda_{\max}\begin{pmatrix}
         A S& F\sqrt{SM}\\ F\sqrt{SM}&D M
                 \end{pmatrix}<1 ,
\]
则对**任意紧集 K，其拓扑边界上 \(u=0\)**，有
\[
 \boxed{\displaystyle
          \operatorname{cap}(K)\le
                \frac{\sqrt{(1+\alpha^2)B(B+c)}}{1-\ell}.}         \tag{2}
\]
K 不必包含 I，更不需要光滑。下文证明中不经过真压力的总变差，不丢掉出射核的虚部。正定核加在差核这一侧，才能给所需的不等号方向。

## 二　屏蔽静电势的两个质量

令 \(G_b=e^{-b r}/r\)，\(G_{\rm out}=e^{ir}/r\)，归一能量
\[
          \mathcal D_b(f)=\frac1{4\pi}\int_{\mathbb R^3}
                           |\nabla f|^2+b^2|f|^2 .
\]
这里 b 非负。令 \(\eta_b\) 为在 I 上等于一且能量最小的函数，正 b 取 H¹，零 b 取齐次能量空间 \(\dot H^1\subset L^6\)。严格凸性和弱闭仿射条件给唯一解。它在外域满足 \((-\Delta+b^2)\eta_b=0\)，趋向零，且 \(0<\eta_b\le\eta_0\le1\)。可先用正负部及与零频解比较，再与外球的径向解比较得到远端衰减。壁两侧分别光滑。定义
\[
 d\sigma_b=\frac{1}{4\pi}\left(b^2{\bf1}_I\,dx
               -(\partial_n\eta_b)_{\rm ext}\,dS_{\partial I}\right)
                  =\frac{(-\Delta+b^2)\eta_b}{4\pi},
\]
n 从 I 指向流体。此为正测度，**含内体积项**。由基本解和衰减唯一性，\(\eta_b=G_b*\sigma_b\)，总质量 \(s_b=\mathcal D_b(\eta_b)\)，特别 \(s_0=c\)。

首先
\[
                             s_b\le P(b).                           \tag{3}
\]
零频势过每一正则水平面的通量除以 \(4\pi\) 为 c，由散度定理给出。以 \(\min(1,\eta_0/s)\) 作试验，余面积公式给 \(\{\eta_0\ge s\}\) 容量至多 \(c/s\)。用三维等体积球使 Newton 容量最小的经典不等式，得
\[
        |\{\eta_0\ge s\}|\le (4\pi/3)(c/s)^3,\qquad 0<s\le1 .
\]
可以沿正则值从下逼近。此处容量体积定理也可由任意非负紧支试验作球对称递减重排得到，Dirichlet 积分不增加直接来自水平面 Cauchy 不等式与欧氏等周不等式。取
\(\varphi(s)=s\exp[-bc(1/s-1)],\ \varphi(0)=0\)。
则 \(\varphi(\eta_0)\) 的归一梯度能量为 \(c\int_0^1\varphi'(s)^2ds\)，等于半径 c 的球所给试验的相同能量。其二范数平方不超过该球情形，由逐层体积估计及 \(\varphi\) 单调得出。球外函数为 \(c e^{-b(r-c)}/r\)，恰是球的极小元，直接取外导数并加体荷即得 (3)。

令 \(\eta=\eta_\nu,\ \sigma=\sigma_\nu,\ dm=\eta^2dx/(4\pi)\)。其次
\[
                        m(\mathbb R^3)\le M.                       \tag{4}
\]
核卷积 \(G_\nu*G_\nu=(2\pi/\nu)e^{-\nu r}\) 可由对基本解方程关于 \(\nu\) 求导得到。故质量等于
\((s_\nu^2/(2\nu))\mathbb E e^{-\nu r}\)，两点按 \(\sigma/s_\nu\) 独立抽取，r 是其距离。因 \(\eta=1\) 在 \(\sigma\) 上，
\(\mathbb E(e^{-\nu r}/(\nu r))=1/(\nu s_\nu)\)，没有对角原子。作为 \(v=e^{-z}/z\) 的函数，\(e^{-z}\) 在 \(z>0\) 时递增于 v 且对 v 凹，其导数 \(z^2/(1+z)\) 随 v 递减。Jensen 给出 (4)，其中先用 \(t_\nu e^{t_\nu}=\nu s_\nu\) 得上界 \(s_\nu^2e^{-t_\nu}/(2\nu)\)。因 \(s_\nu^2e^{-t_\nu}=s_\nu t_\nu/\nu\) 递增，可换为 S。

## 三　以同一份测试荷的值和梯度展开

取 \(dq=\partial_n u\,dS/(4\pi)\)。补零后
\[
         p-u=G_{\rm out}*q,\qquad w=G_\nu*q,\qquad
      E=\mathcal D_\nu(w)=\int\bar w\,dq,\qquad z=w/\eta.
\]
首式由零延拓产生正号的 \((\Delta+1)u=4\pi q\) 及整出射解唯一性得到，包含在 I 中的值。展开梯度并以 \(\eta|f|^2\) 测试 \(\eta\) 的全空间方程，得
\[
 \mathcal D_\nu(\eta f)=\int |f|^2d\sigma+\int|\nabla f|^2dm.
\]
特别令 \(X=\|z\|_{L^2(\sigma)},\ Y=\|\nabla z\|_{L^2(m)}\)，有 \(E=X^2+Y^2\)。极化后，用 \(\eta f=f\) 于 q 的支撑，
\[
             \int f\,dq=\int fz\,d\sigma+\int\nabla f\cdot\nabla z\,dm.    \tag{5}
\]
此式双线性。可对光滑有界且一阶导数有界的 f 使用。z 连续，两侧分别光滑，紧区 \(\eta\) 有正下界。远处 w、\(\eta\) 及其一阶导模至多 \(C e^{-\nu r}/r\)，而正荷公式给 \(\eta\ge c_0 e^{-\nu r}/r\)，所以 z 和分片一阶导数有界。由外截断趋无穷可在各步用上述测试，跨壁只用 H¹。

在 \(\iint T(x-y)d\bar q(x)dq(y)\) 的两个变量各用一次 (5)。四项模之和至多
\[
 A s_\nu X^2+2 F\sqrt{s_\nu m(\mathbb R^3)}XY+
              D m(\mathbb R^3)Y^2\le\ell E .
\]
确实逐项用 Cauchy，最后一项用实对称 Hessian 在复向量上的同一算子范数。对 \(C^{1,1}\) 核先在差变量以紧支正光滑核卷积，三个界都不增。按原双积分在有限壁荷上取极限，无需第二导在奇异测度处有指定代表。

令 \(J=\int (G_{\rm out}*q)\,d\bar q\)。实对称核的配对都为实，L 的配对非负，可用有限和逼近。故
\[
        (1-\ell)E\le\Re J+\alpha\Im J
              \le\sqrt{1+\alpha^2}\,|J|,\qquad |J|\le\sqrt{E B}.   \tag{6}
\]
最后一项在壁上用 \(G_{\rm out}*q=p\)，以 \(\eta_\beta p\) 作 q 的能量对偶测试。因 \(\eta_\beta\) 实、p 为单位模纯束，
\(\mathcal D_\nu(\eta_\beta p)=\mathcal D_\beta(\eta_\beta)\le B\)。
实虚两组在 (6) 的同一个复内积中使用，未将实入射代替复入射。

## 四　以填充体平衡测度回测

非空 K 用光滑紧体 \(K_j\) 从外逼近，满足
\(K\subset\operatorname{int}K_j\subset K_j\subset\{x:\operatorname{dist}(x,K)<1/j\}\)。
可将小外邻域指示函数以半径更小的光滑核卷积后取正则超水平集闭包。此时 \(\partial K_j\) 到 \(\partial K\) 的单向距离趋零。取其归一 Newton 平衡测度 \(\lambda\)，不要求材料连通。该测度非负，支于 \(\partial K_j\)，势不超过一，质量 \(\operatorname{cap}(K_j)\)。令
\[
             H=G_{\rm out}*(\bar p\lambda).
\]
有 \(|H|\le G_0*\lambda\le1\)，\((-\Delta-1)H=4\pi\bar p\lambda\)。由对称性和 u 在 \(\partial K\) 上为零，
\[
   (1-o(1))\operatorname{cap}(K_j)
       \le\left|\int\bar p(p-u)d\lambda\right|
       =\left|\int H\,dq\right| .                                  \tag{7}
\]
Fubini 可由 \(\int (G_0*\lambda)d|q|\le|q|(\partial I)\) 核对。取 \(f=\eta_\beta\)，以 \(f^2\bar H\) 测试 H 的方程取实部，得
\[
 \begin{split}
  \mathcal D_\nu(fH)&=\frac1{4\pi}\int
          (|\nabla f|^2+\beta^2 f^2)|H|^2
             +\Re\int f^2\bar H\bar p\,d\lambda \\
                 &\le B+\int \eta_0\,d\lambda
                  =B+\int(G_0*\lambda)\,d\sigma_0\le B+c .
 \end{split}                                                       \tag{8}
\]
因 \(0\le f^2\le\eta_0\)，且 H 的源是每个固定 j 的光滑面荷，测试可由 H¹ 迹和无穷远指数截断直接进行。不对 f 在 \(\partial I\) 的梯度跨壁求导。再用 \(f=1\) 于 q 的支撑得 \(|\int H dq|\le\sqrt{E(B+c)}\)。由 (6)、(7) 和容量单调性得 (2)。

以上直接适用于没有显式对手的固定总场。若某一有界非零分支存在，取其闭包即可受 (2) 限制。
