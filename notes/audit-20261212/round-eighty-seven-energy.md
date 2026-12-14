# 第 87 轮　特征方向的严格能量差

[本轮结论和物理转接](round-eighty-seven.md) · [第 86 轮](round-eighty-six.md) · [能量审稿](../../experiments/danus/signed-runs/round87-vertical/0a63784a5eb2cfb2.md) · [主层及比较审稿](../../experiments/danus/signed-runs/round87-forcing/00083ca91a682ae1.md) · [Lean 代码](../../InverseScattering/VerticalReturnEnergy.lean)

## 1　所要证明的符号

使用 \(T=\rho,\ H=iz,\ x=T-H,\ y=T+H,\ \lambda=k/2>0\)，令
\[
 c(x,y)=\lambda^2+\frac{1}{4(x+y)^2},\qquad
 P=\sqrt{(x+y)/2}\,e^{\lambda(y-x)} .
\]
考虑固定 \(x_0\ge1\) 以上的图
\[
 y=G(x)=x+2L(x),\qquad L\ge0,\qquad
 D(x)=\sqrt{x+L(x)}\,e^{2\lambda L(x)} .
\]
只要求 \(L\) 局部绝对连续、非降。这里 \(L(x)\) 是横坐标 \(F(h)-h=x\) 的返回高度，**不是**第 86 轮以 \(T=F(h)\) 为自变量的反函数。端点可有限或无限。以下只取规范化场的实部，导数 \(V_y\) 在固定 \(x\) 下计算。

在 \(x\ge x_0,\ y\ge G(x_0)\) 设 \(V_{xy}=-cV,\ V(x,G(x))=0\)。要求 \(V,V_y,V_{yy}\) 连续，后两者有方程给出的连续 \(x\) 导数。不要求 \(V_x\) 存在。上方 \(y\ge G(x)\) 的主支为 \(P+B\)，解同一方程。\(B\) 是有限复测度对下列核积分的实部
\[
 \sqrt{(x+y)/2}\ \frac{e^{ik\sqrt Z}}{\sqrt Z},\qquad
 Z=xy-A(x+y)+C+i(y-x)J,
\]
\(A,C,J\) 为一致有界的实参数，取主根。增大起始横坐标使 \(\Re Z\ge xy/2\)。记 \(M=V-P-B\)，要求在 \(x=x_0,\ y\ge G(x_0)\) 上 \(M_y,M_{yy}\) 平方可积。物理输入的证明见主稿第 3 节。

**严格下界为**
\[
 \boxed{\displaystyle
 \liminf_{x\to\infty}\frac{V_y(x,G(x))}{D(x)}
 \ \ge\ (2-\sqrt2)\lambda>0 .}                                      \tag{1}
\]
在某个 \(x_1\) 后的整个象限 \(x\ge x_1,\ y\ge G(x_1)\)，\(V\) 的符号就是 \(y-G(x)\) 的符号。此结果不要求速度极限、曲率界、导数平方可积或两条图有正间距。

## 2　反射指数及截断

取 \(\chi=\chi_0(y/G(x))\)，光滑函数 \(\chi_0\) 在 \(5/4\) 以下为一，在 2 以上为零。令 \(s=y-G(x)\)，在上侧定义
\[
 P_r=\sqrt{(x+y)/2}\,e^{2kL(x)-\lambda(y-x)}
     =D e^{-\lambda s}\sqrt{1+\frac{s}{2(x+L)}} ,\qquad
 w=M+P_r+\chi B .
\]
在下端 \(w=0,\ w_y=V_y-2\lambda D\)。初始两阶竖直导数能量有限。固定 \(L\) 时 \(P_r\) 是齐次解，故几乎处处
\[
 w_{xy}+cw
 =2kL'(P_r)_y+\chi_{xy}B+\chi_y B_x+\chi_x B_y
 = f_0+r,\qquad f_0=-4\lambda^2 L'De^{-\lambda s}.                     \tag{2}
\]
这一步只对 \(x\) 微分一次。每一有限区间上 \(w_y,w_{yy}\) 关于 \(x\) 绝对连续，导数在紧片上一致受 \(C(1+L')\) 控制。以下范数在 \(G(x)\le y<\infty\) 上计算。需证
\[
 R=\|r\|_2+\|r_y\|_2,\qquad \int_{x_0}^X R(x)\,dx=o(D(X)).              \tag{3}
\]

反射部分减去 \(f_0\)，余项及一次 \(y\) 导数的范数之和为 \(O(L'D/(x+L))\)。根号减一的模至多 \(s/[4(x+L)]\)，前两次 \(y\) 导数都是 \(O(1/(x+L))\)，剩余幂由固定衰减指数吸收。因 \(D'\ge2\lambda L'D\)，分固定首段和任意晚的尾段即得 (3) 的这一部分。

截断变化区 \(y\asymp G\) 内，令 \(K=C_1 x^{-1/2}\exp(C_1\sqrt{G/x})\)。由 \(\Re Z\ge xy/2\) 和 \(|\Im Z|\le C_2 y\)，有 \(|\Im\sqrt Z|\le C_3\sqrt{y/x}\)。根的 \(x,y,yy\) 导数分别为 \(O(\sqrt{y/x}), O(\sqrt{x/y}), O(\sqrt{x}/y^{3/2})\)。规范化除根因子的对数导数受 \(C_4/x,C_4/y\) 控制。对有限总变差积分并用混合方程，得到
\[
 |B|,\ |B_x|,\ |B_y|,\ |B_{yy}|,\ |B_{xy}|
 \quad\text{分别不超过}\quad
 C K\big(1,\sqrt{G/x},\sqrt{x/G},x/G,1\big).
\]
对 \(j=0,1,2\)，\(|\partial_y^j\chi|\le C G^{-j}\)，再求一次 \(x\) 导数的上界为 \(C G' G^{-j-1}\)。因变化区宽度不超过 \(2G\)，(2) 中三项截断误差及其 \(y\) 导数的范数之和至多
\[
 C(1/x+G'/G)\exp(C\sqrt{G/x}).
\]
\(G/x=1+2L/x,\ x\ge1\)，所以指数项至多 \(C'e^{kL}\)。由 \(L\) 非降，积分至 \(X\) 仅为 \(O(e^{kL(X)}(1+\log G(X)))=o(D(X))\)。这里容许 \(G/x\) 无界。

## 3　有限顶高上先取粗界

令 \(u=w_y,\ F_0=f_0+r\)。固定 \(X\) 及 \(Y\ge G(X)+1\)，在 \(x_0\le x\le X\) 计算
\[
 E_Y(x)=\int_{G(x)}^Y(\lambda^2u^2+u_y^2)\,dy .
\]
两端均有 \(|u|\le C_\lambda\sqrt{E_Y}\)，在各自长度一的相邻区间中取不超过均方根的一点再积分即可。由 (2) 和 \(y\) 导式得
\[
\begin{split}
 E_Y'={}&-G'(\lambda^2u_G^2+u_y(G)^2)
       +[-c(\lambda^2w^2+u^2)]_G^Y\\
 &+\int_G^Y c_y(\lambda^2w^2+u^2)\,dy-2\int_G^Y c_y w u_y\,dy\\
 &+2\int_G^Y(\lambda^2u F_0+u_y\partial_y F_0)\,dy,                  \tag{4}
\end{split}
\]
下标 \(G\) 表示下端取值。有限条带上可先对共同竖段用绝对连续性与 Fubini，再对移动端小段用连续性。也可按 \(x+G(x)\) 重新参数化，使两个端点均为 Lipschitz。没有在驻点除以 \(x'(h)\)。

由 \(c_y<0,\ w(G)=0,\ |w(y)|\le\sqrt{y-G}\|u\|_{L^2(G,Y)}\)，有 \(\|c_yw\|_{L^2(G,Y)}\le Cx^{-2}\sqrt{E_Y}\)。舍去有利项，用 \(G'=1+2L'\) 得
\[
 E_Y'\le Cx^{-2} E_Y-2\lambda^2 L' u_G^2+C R\sqrt{E_Y}
          +2\int_G^Y(\lambda^2u f_0+u_y\partial_y f_0)\,dy .          \tag{5}
\]
最后一项的绝对值至多 \(C L'D\sqrt{E_Y}\)。除以 \(2\sqrt{1+E_Y}\)，用 \(x^{-2}\) 可积、(3) 及 \(D'\ge2\lambda L'D\)，得 \(\sqrt{E_Y(x)}\le C D(x)\)，常数不依赖 \(X,Y\)。因而无穷顶高的能量 \(E(x)\) 也有限。

## 4　保留主项，得到严格余量

\((f_0)_{yy}=\lambda^2f_0\)，故 (5) 末项分部积分后只剩
\[
 8\lambda^3 L'D\big(e^{-\lambda(Y-G)}u(Y)-u_G\big).
\]
与下端项合并有精确恒等式
\[
 -2\lambda^2 L'u_G^2-8\lambda^3 L'Du_G
 =-2\lambda^2L'(u_G+2\lambda D)^2+8\lambda^4 L'D^2 .                 \tag{6}
\]
在固定 \([x_0,X]\) 上积分后令 \(Y\to\infty\)。上端余项由粗估和单位区间迹界受 \(C L'D^2\) 控制，逐点趋零，故积分趋零。**不能在这一步将 \(L'\) 平方**。由单调收敛，
\[
 E(X)\le E(x_0)+\int_{x_0}^X
   \big(Cx^{-2}D^2+C R D+8\lambda^4L'D^2\big)\,dx .
\]
首个积分是 \(o(D(X)^2)\)，由固定首段和 \(x^{-2}\) 的可积尾部得到。第二个由 (3) 同样成立。因 \((D^2)'\ge4\lambda L'D^2\)，得
\[
 \limsup E(X)/D(X)^2\le 2\lambda^3.
\]
若 \(L\) 有限极限，\(L'\in L^1\)，末项也可用首尾分割，极限为零。对每个 \(x\)，沿 \(u(Y)\to0\) 的顶高序列在 \(\int_G^Y(u_y+\lambda u)^2\ge0\) 中取极限，得
\(\lambda u_G^2\le E(x)\)。因此 (1) 成立。粗估单独只给 \(O(D)\)，不够判号。

## 5　从下端导数到两侧唯一零图

在 \(x\ge x_1\) 取 \(g(x)=V_y(x,G(x))>0\)，令 \(A=G^{-1}\)。只对 \(V_y\) 作水平积分。在 \(y\ge G(x)\) 有
\[
 V(x,y)=\int_{G(x)}^y\left[g(A(t))+\int_x^{A(t)} c(z,t)V(z,t)\,dz\right]dt .
\]
在 \(G(x_1)\le y<G(x)\) 有
\[
 V(x,y)=-\int_y^{G(x)}g(A(t))\,dt+
             \int_y^{G(x)}\int_{A(t)}^x c(z,t)V(z,t)\,dz\,dt .
\]
每个点和图确定一个紧的有序积分域，内部迭代留在该域。内层长度有界、外层高度有序，\(j\) 阶余项上界为 \(\sup|V|\) 乘 \((\sup c\cdot\text{宽}\cdot\text{高})^j/j!\)。由正核和两式首项的严格符号即得结论。两次比较都在同一参考解上实施，所以另一条零曲线不必是图。

## 6　核验边界

[第一份 Danus 记录](../../experiments/danus/signed-runs/round87-vertical/verification.json)核对给定方程和余项后能量严格余量的证明。[第二份](../../experiments/danus/signed-runs/round87-forcing/verification.json)核对主支形式、截断、反射误差和两侧比较。它们都不证明物理双壁一定有共同的延拓。[Lean](../../InverseScattering/VerticalReturnEnergy.lean)形式化有限区间的分部积分与平方上界、保留顶端项的迹估计，以及能量低于抵消阈值时的严格符号。移动端能量等式、极限、层势和整条物理证明仍属纸笔工作。
