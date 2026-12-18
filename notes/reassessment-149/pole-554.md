# 第 554 轮　零阶与六个刚体一阶都精确，方向值仍可发散

[553 的上侧行](upper-553.md) · [451 的两种压力](work-451.md) · [547 两壁模型](twowall-547.md)

## 1　所否决的估计

删去 553 的上侧不等式。即使对固定解析球壁，在同一紧正频带和同一方向，自配对等式、光学定理及两种全部刚体压力都不能控制远谱二范数和入射点值。变的是频率和候选。也可缩放为固定频率和光滑收敛的球族。

取单位球，\(d=e_3,\ p=e^{ikd\cdot x}\)，出射核 \(e^{ik|x-y|}/(4\pi |x-y|)\)，单层 \(S=C+iJ\)，候选 \(q=i b\)，\(b\) 实。记
\[
 g(\theta)=\frac1{4\pi}\int_{\partial B} e^{-ik\theta\cdot x}b(x)\,dS,
 \qquad \mathbb E f=\frac1{4\pi}\int_{S^2} f .
\]
散射项取 \(-S q\)，其远场为 \(-i g\)。对任意 \(X=(v+\Omega x)\cdot\nabla\)，\(\Omega^t=-\Omega\)，记 \(R=Sq-p\)。同时要求
\[
 \int b R=0,\qquad \int b (XR)^-=0,                                 \tag{1}
\]
其中从内侧微分取迹，积分均用实际面积。故用 \(q,\bar q\) 作行都成立。按 451，双线性平方压力和绝对值平方压力都成立。这里只对候选实列张成空间作行，不能把它当成给定夹层的全临界空间。

## 2　归一化和符号

取 \(Y_l=\sqrt{2l+1}P_l(d\cdot x)\)，在概率面积下正交归一，\(A_l=Y_l(d)\)。对轴对称列，下标表示相应系数。球 Bessel 函数在 \(k\) 取值，满足
\[
 g_l=(-i)^l j_l b_l,\quad (S b)_l=ik j_l(j_l+i y_l)b_l,\quad
 \alpha_l=\mathbb E[(d\cdot x)Y_lY_{l+1}]
            =\frac{l+1}{\sqrt{(2l+1)(2l+3)}} .
\]
第一式由平面波展开，第二式将内部正则径向解和外部出射解连续匹配，内减外法导为 \(b_l\)，第三式由 Legendre 递推。故
\[
 \int b C b=4\pi k\sum K_l |g_l|^2,\quad K_l=-y_l/j_l,\qquad
 \int b J b=4\pi k\mathbb E |g|^2,                                  \tag{2}
\]
首式只在所用阶 \(j_l\ne0\) 时写。任意紧正频带上一致有
\[
 j_l=\frac{k^l}{(2l+1)!!}(1+O(l^{-1})),\qquad
 y_l=-\frac{(2l-1)!!}{k^{l+1}}(1+O(l^{-1})).
\]
确实半整数阶 \(J_{\pm(l+1/2)}\) 级数第 \(m\) 项与前项的绝对比为 \(k^2/(4m|m\pm(l+1/2)|)\)，分母在整数 \(m\ge1\) 至少为常数乘 \(l\)。于是 \(K_l\to+\infty\)，且 \(j_l^2 K_l\sim1/(k(2l+1))\)。基础公式参见 NIST DLMF [展开](https://dlmf.nist.gov/10.60#E7)、[Wronskian](https://dlmf.nist.gov/10.50#E1)、[级数](https://dlmf.nist.gov/10.53)。以下构造独立推导。

## 3　先满足光学和压力

令 \(\pi/2\le k<\pi,\ t=-1/(2\pi)\)，取趋于无穷的偶数 \(L\ge4\)，设
\[
 \begin{split}
 g&=t+aY_L+i uY_{L+1}+i v'Y_{L+3},\\
 b&=t/j_0+i^L(aY_L/j_L-uY_{L+1}/j_{L+1}+v'Y_{L+3}/j_{L+3}).
 \end{split}
\]
参数 \(t,a,u,v'\) 实。置 \(G=t+aA_L,\ v'=-u A_{L+1}/A_{L+3}\)。故 \(g(d)=G\) 实，球面一阶导在极点为零。只有相邻两阶贡献轴向压力，
\[
       \int \nu b^2=-\frac{8\pi a u\alpha_L}{j_L j_{L+1}}\,d .
\]
取 \(u=-kG j_L j_{L+1}/(a\alpha_L)\)，压力即 \(8\pi kGd\)。旋转向量场在球壁切向。由 451 的核反对称性和正半跳，
\[
 \int b X(S b)^-=\tfrac12\int ((v+\Omega x)\cdot\nu)b^2,\qquad
 \int b Xp=i4\pi k(v\cdot d)G .
\]
后一式的旋转项为切向角导数，故为零。这样 (1) 的一阶部分全部成立。

还需 \(G+k(t^2+a^2+u^2+v'^2)=0\)。取 \(a=-w A_L/k\)，除以 \(A_L^2/k\)，左端在 \(3/4\le w\le5/4\) 一致 \(C^1_w\) 趋于 \(w^2-w\)，因 \(u,v'\) 及其导数至多是 \(j_Lj_{L+1}\) 乘多项式量。故充分大 \(L\) 时有唯一连续支 \(w(k)\to1\)，可延至 \(k=\pi\)。这正给出光学关系 \(\Im(-i g(d))=k\mathbb E|g|^2\)。

## 4　余弦能量精确配平和缺失行

将 (2) 的实能量置零。\(k=\pi/2\) 时 \(y_0=0\)，其余所用阶均给正项。在 \(k\uparrow\pi\) 时 \(K_0=\cot k\to-\infty\)，固定 \(L\) 的其他项连续有界。故有精确的根 \(k_L\)。在任何不含右端的闭子区间，\(K_L a^2\) 一致趋于正无穷，故 \(k_L\to\pi^-\)。此时
\[
         \int b S b=-4\pi i G,\qquad \int b p=4\pi G .
\]
(1) 全部成立，\(|g(d)|\sim A_L^2/k_L\)，\(\|g\|_{L^2(\mathbb E)}\sim A_L/k_L\)，都发散。

上侧窗只含球首根，其法导为常数，\(q_>=it/j_0\)。于是
\[
 \Re\langle q_>,S q-p\rangle=4\pi k K_0t^2\longrightarrow-\infty,
\]
因常数阶的入射分量实。恰好违反 553 的第二行，甚至不能允许固定负误差。整壁复零迹也失败，\(S q\) 缺一阶，而 \(p\) 的一阶非零。这个构造没有真壳像、两壁或另一相的结论，不是原题反例。下一步检查排除实列相关后估计能否恢复。
