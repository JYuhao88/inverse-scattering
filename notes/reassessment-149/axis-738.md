# 第 738 轮　同相解的二维例外精确给出轴向旋转场

[737](rank-737.md) · [673](mixed-673.md) · [705](../../papers/coaxial/review-705.md)

## 一　分类

任一真件的 \(U=e^{ikz}+U^s\) 若在任一外域小开球有第二份实线性独立的同相 Helmholtz 解，则 \(U\) 在远区必绕某一平行于入射的轴旋转不变，且该轴的角导数在整个外域消去 \(U\)。在任一避开该轴及零点的小球上，同相解恰为
\[
                (\alpha+\beta_0\theta_c)U,\qquad \alpha,\beta_0\in\mathbb R ,
\]
其中 \(\theta_c\) 为绕该轴的方位角的任一局部支。结论只涉及场。以下是独立 AI 给出的分类思路及重新展开，尤其检查角导系数、快相位平均与轴偏移符号。

## 二　局部商在远区的相容式

取一非恒比值 \(h\)。用相对原点的柱坐标 \((\rho,\theta,z)\)，在每个点取 \(x,y\) 方向为 \(e_\rho,e_\theta\)，使用 737 的消元。先在固定正交标架中微分，再把该点标架代入结果，不能把柱基的导数混进 737。由于
\[
 h_\theta=\rho h_y,\qquad h_{\theta\theta}=\rho^2h_{yy}-\rho h_x ,
\]
比值
\[
        E=h_\rho/h_\theta,\qquad J=h_z/h_\theta,\qquad M=h_{\theta\theta}/h_\theta
\]
都是由 \(U,\bar U\) 及有限阶导算出的实解析商，允许幂次 \(\rho\)。事实上局部消元在一点若可逆而 \(h_y=0\)，用该点固定标架在小球内按 737 末步知 \(h\) 恒定。故非恒时在好球上可除。去轴的连通外域仍连通，好点稠密由下述远区估计保证。

\(h_\theta\) 的对数导数为 \((E_\theta+EM,M,J_\theta+JM)\)。混合导数相等及 737 的两个方程给
\[
\begin{aligned}
 E_z-J_\rho&=E_\theta J-J_\theta E ,\\
 M_\rho&=\partial_\theta(E_\theta+EM),\qquad M_z=\partial_\theta(J_\theta+JM),\\
 J&=-a_\rho E-a_\theta/\rho,\\
 0&=E_\rho+E(E_\theta+EM)+E/\rho+J_z+J(J_\theta+JM)+M/\rho^2\\
   &\hspace{14mm}+B_\rho E+B_z J+B_\theta/\rho .
\end{aligned}                                                        \tag{1}
\]
\(a,B\) 的下标为单位标架分量，\(E,J,M\) 的下标为偏导。清分母后 (1) 在去轴外域实解析，故在远处任一好锥成立，无需远处有 \(h\)。

## 三　振荡与慢变量

令 \(t=z/\rho,\ R=\sqrt{1+t^2},\ s=1/R,\ b=t/R-1\)，取非极且 \(A(n)\ne0\) 的小方向矩形，其中 \(n=s(e_\rho+t e_z)\)。写
\[
     \phi=k\rho(R-t),\qquad A_0=s e^{i\phi}A(n).
\]
在该矩形内 \(\phi_\rho=ks,\ \phi_z=kb\)（偏导时另一柱坐标固定）。出射核对 \(\rho^{-1}\) 的展开在任意固定阶都可微，\(e^{-ikz}U=1+\rho^{-1}A_0+\cdots\)。由 737 的两次求逆，每个阶的系数是 \(\phi\) 的有限三角多项式，慢系数解析依赖 \(t,\theta\)。这是因为乘幂归一后的两枚行列式首项均与 \(\phi\) 无关且不为零。可等价地把 \(e^{i\phi}\) 暂当独立单位圆变量做一致 Taylor 展开，再代回。系数逐阶唯一，因固定 \(t,\theta\) 时令 \(\rho\) 趋无穷可取到每个相角。

737 给 \(h_x/h_y,h_{yy}/h_y=O(\rho^{-1})\)。故
\[
    E=\rho^{-2}e_2+\rho^{-3}e_3+\cdots,\quad
    J=\rho^{-3}j_3+\cdots,\quad M=m_0+\rho^{-1}m_1+\cdots .
\]
这里 \(a_\rho=\rho^{-1}s\Re A_0+O(\rho^{-2})\)，\(a_\theta=\rho^{-2}\Im\partial_\theta A_0/k+O(\rho^{-3})\)，故
\[
               j_3=-s e_2\Re A_0-\Im\partial_\theta A_0/k .            \tag{2}
\]


## 四　读出轴心

对系数使用
\[
 \partial_z=kb\partial_\phi+\rho^{-1}\partial_t,\qquad
 \partial_\rho=ks\partial_\phi+\partial_{\rho,\mathrm{slow}}-t\rho^{-1}\partial_t .
\]
(1) 首式在 \(-2\) 阶给 \(\partial_\phi e_2=0\)，在 \(-3\) 阶平均与取振荡部分分别给
\[
         \partial_t e_2=0,\qquad b\partial_\phi e_3=s\partial_\phi j_3.
\]
末式在 \(-2\) 阶遂给 \(m_0=0\)。\(M_z\) 方程在 \(-1\) 阶及 \(-2\) 阶平均后分别给 \(\partial_\phi m_1=\partial_t m_1=0\)。\(M_\rho\) 方程在 \(-2\) 阶平均得 \(-m_1=e_2''(\theta)\)。末式在 \(-3\) 阶为
\[
 -e_2+m_1+k(s^2/b+b)\partial_\phi j_3
          -2ks e_2\Im A_0+2\Re\partial_\theta A_0=0 .
\]
最后两项来自 \(B_\rho E,B_\theta/\rho\)，角导没有相位因子求导的贡献。取平均得 \(e_2=m_1\)，故 \(e_2''+e_2=0\)。余项用 \(s^2/b+b=-2\) 和 (2) 化为
\[
     4\Re\partial_\theta A_0-4ks e_2\Im A_0=0 .
\]
因对所有快相角成立，得 \(\partial_\theta A=-ik s e_2 A\)。实函数 \(e_2=c\cdot e_\theta\)，其中 \(c\) 为某固定水平向量。故
\[
              \partial_\theta\big(e^{ik n\cdot c} A(n)\big)=0 .
\]
角导是全球解析向量场，所得等式在整个球面成立。将原点移到 \(c\) 后的入射不变，新远幅恰为括号内的量。Rellich 和旋转比较给出远区对称。角导 \(X_c\) 与 Helmholtz 算子可交换，故 \(X_c U=0\) 传到连通外域。于是 \(U,\theta_c U\) 都是局部同相解，737 给出分类。

## 五　穿壁推论及边界

若有一非零的环境 Helmholtz 解 \(H\) 解析穿过某壁点，且与 \(U\) 在邻接实外侧的非空开集同相模 \(\pi\)，则 \(U\) 也解析穿过。确实在一个好小球上 \(H=\alpha U\) 或 \(X_c H=\beta_0 U,\ \beta_0\ne0\)。按解析唯一性在邻近的连通外侧同样成立，右边的 \(U\) 由左边解析表达恢复。此法也覆盖轴上壁点及高阶零点。结合 [解析壁判据](../analytic-boundary.md)，等价于该点真壁解析。

若另一份同相解本身是真总场且开集位于无界公共外域，则远区固定同一入射时比值趋于 1，故只能恒等。不能把它当成同测矛盾，原始同测本就给出这个恒等。一般夹层中的第二份实本征函数只给实振幅，乘物理相位后不一定还解方程。缺少一份**独立**同相解的来源。
