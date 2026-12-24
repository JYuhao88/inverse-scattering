# 第 1164 轮　保留未知侧壁的双相传输，允许起始能量不定号

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [190 直管封口](neck-190.md) · [1161 两相秩](channel-1161.md) · [1162 平面切片](slices-1162.md)

## 一　选一个真实差室和有侧壁的通道

在任意固定不同同测对中取一个差室 Q，u 为其实际复场，\(u_1,u_2\) 为两实相。N、X 都可，只使用一侧。考虑从公开端向深处增加的一族连通子域 \(E_s\subset Q,\ 0\le s\le L\)。其边界由三部分组成。

* 固定公开片 \(\Sigma\)，包含非空相对开集。记 \(q_r=\partial_\nu u_r\) 为从 \(E_s\) 指向外侧的实际压力，可由公开侧读出。
* 真实零壁 \(\Pi_s\)，上面两列值为零，无需知道其法导。
* 切面 \(S_s\)，从 \(E_s\) 指向深端。\(E_s\) 的增加部分是某固定方向从 0 到 s 之间的平面切片通道，\(S_s\) 即它的横截面。允许横截面变化、分开或合并，侧壁为零迹。

为直接分部，取 \(E_L\) 及所用端域 Lipschitz，内部切面只需几乎处处可分部，例如果真实侧壁光滑且使用正则切值。令 \(\Sigma\) 含一个不碰棱线的光滑小片，\(S_L\) 也含非空人工开片。假设对横截面两根有
\[
       \lambda_r(S_s)-k^2\ge\kappa_r^2,\qquad
                    0<\kappa_1\le\kappa_2,\quad K_0=\kappa_1+\kappa_2 .
\]
不要求整个浅端 \(E_0\) 低于共振阈值。端间只允许实际零侧壁，不把会漏流的截面分支单独取出。

## 二　只用已截下的区域，消去实际侧壁压力

在 \(E_L\) 的 \(\Sigma\) 光滑内片选非负紧支光滑权 \(\chi\)，在一小片上严格正。置
\[
        P_{ar}=\int_\Sigma\chi q_a q_r,\qquad a,r=1,2.
\]
这是严格正定矩阵。若某实相压力在开片为零，因该实相在公开壁还取零值，零 Cauchy 数据沿相应的连通真外域给出恒零，违反单束。

在 \(E_L\) 各求一个**辅助**复解 \(H_a\)
\[
 (\Delta+k^2)H_a=0,\quad H_a|_\Sigma=\chi q_a,\qquad H_a|_{\Pi_L}=0,\qquad
            \partial_n H_a=ikH_a\quad\text{于 }S_L .
\]
这是局部测试，实际切面上没有加边界条件。唯一性由齐次能量的虚部给出 \(S_L\) 上零迹，再用任一平滑人工片的两项零数据延拓。存在性可先提升紧支数据，在 Dirichlet 部零迹的空间中用 \(-\Delta+1\) 的正型，加上体零阶项和人工片的迹型。二者由有界 Lipschitz 域内及边界的紧嵌入给紧扰动，故唯一性即够。

对定长闭子段 \(I=[a_0,b_0]\subset(0,L)\) 可取
\[
 D=\operatorname*{ess\,sup}_{s\in I}\sum_a
     \int_{S_s}(k^{-2}|\partial_s H_a|^2+|H_a|^2) .
\]
以下只用 \(D<\infty\)，例如子段闭带只碰光滑真侧壁而远离两端棱线，则由局部零迹边界正则性和截面包含在有界圆盘得到。可以把 I 取到端点，只要另行保证此界。

在 \(E_s\) 用 u 与 \(H_a\) 的 Green 双线性公式得
\[
   \int_{S_s}(u_r\partial_s H_a-H_a\partial_s u_r)=P_{ar}.           \tag{1}
\]
公开片的有向项为 \(-\chi q_a q_r\)，在 \(\Pi_s\) **两者取值都为零**，实际侧壁压力项已逐点消去。可先在 \(E_L\) 用轴向光滑阶跃做弱分部再对 s 取几乎处处值。记 \(Z(s)\) 为两列截面值，\(Y(s)\) 为轴导两列，内积在实际横截面上。由 (1)
\[
   k^2 Z^*Z+Y^*Y\succeq P^2/D .
\]
不取复压力的模代替两个实方向。这个 Gram 就是 1161 第五节的复 Gram，因为 \(E_s\) 两列间自流为零。两列右乘实矩阵 \(P^{-1}\) 后，以下仍记作 Z,Y，体内场也按同样常数换列。记原来的体 Gram 为 \(M=(\int_Q u_r u_l)\)，换列后为 \(\widetilde M=P^{-1}MP^{-1}\)。

## 三　不定能量穿过零点的估计

对换列后的真实场，置 \(W=Z^*Y\)，有
\[
 W=W^{\mathsf T},\qquad -k^2\widetilde M\preceq W\preceq k^2\widetilde M,\qquad
 W'=B=Y^*Y+(\nabla_\perp Z)^*(\nabla_\perp Z)-k^2 Z^*Z
                         \succeq c I_2,\quad
 c=D^{-1}\min(1,\kappa_1^2/k^2).
\]
下界 \(B\succeq cI_2\) 仅在 I 上使用。前两项因 W 恰为 \(E_s\) 的 Dirichlet 能量减去波数平方乘质量，整个 Q 上该差为零，从余部也得另一侧界。第三项用切片积分求导和第二节末的下界，W 取绝对连续代表。

在 W 可逆处有
\[
                    \operatorname{tr}(|W|^{-1}B)\ge 2K_0 .          \tag{2}
\]
为核对，临时再将 Z,Y 右乘 \(|W|^{-1/2}\)，只在这一截面换基。新交叉矩阵为正交矩阵 \(\operatorname{sign}W\)。新值 Gram 记为 A，必正定。将新法导正交投影至两条值列所张空间，得其总平方范数至少 \(\operatorname{tr}(A^{-1})\)。以新值列乘 \(A^{-1/2}\) 作正交规范化，横向能量减 \(k^2\) 的压缩矩阵记 T，由极小极大原理，其两根分别至少 \(\kappa_1^2,\kappa_2^2\)。于是左侧至少
\[
 \operatorname{tr}(A^{-1}+AT)\ge 2\operatorname{tr}\sqrt T\ge 2K_0 ,
\]
中间差为 \(\|A^{-1/2}-A^{1/2}\sqrt T\|_{\rm HS}^2\)。不需要 A 与 T 对易。

取 \(a=c/(2K_0)\)，令 g 为奇函数，\(g'(x)=1/\max(a,|x|)\)。则
\[
                (\operatorname{tr} g(W))'\ge 2K_0\quad\text{几乎处处}.
\]
确实导数为 \(\operatorname{tr}(g'(W)B)\)，可在实际谱的紧区间以多项式一致逼近导数再积分，迹循环即给链式公式。两根都在小区间外时用 (2)，至少有一根在内时，仅该方向由 \(B\succeq cI_2\) 就贡献 \(c/a\)。此步不需要沿轴追踪旋转或交换的本征向量。

记 \(\ell=b_0-a_0\)。由端点序界及 \(W'\succeq cI_2\) 知
\(k^2\widetilde M\succeq c\ell I_2/2\)。当 \(K_0\ell\ge1\) 时其两根均至少 a，故可以使用 \(g(x)=1+\log(x/a)\) 的正大值公式。利用特征值单调性（只对迹，不要求 g 算子单调）有
\[
 2K_0\ell\le 2\operatorname{tr}g(k^2\widetilde M)
      =4+2\log\!\left(\frac{k^4\det M}{a^2(\det P)^2}\right),
\]
即
\[
 \boxed{\displaystyle
    k^2\sqrt{\det M}\ge\frac{c\,\det P}{2eK_0}\exp(K_0\ell/2) .}      \tag{3}
\]
若 \(W(a_0)\succeq0\)，例如该处浅部的其余边界零迹、切面自由时首根至少为 \(k^2\)，则 \(W(a_0+\tau)\succeq c\tau I_2\)。由 (2) 直接积分 \((\log\det W)'\) 得更强的
\[
            k^2\sqrt{\det M}\ge c\tau\det P\,e^{K_0(\ell-\tau)}
                   \qquad(0<\tau<\ell).                              \tag{4}
\]
特别在浅部不定号时不能直接使用 (4)。

## 四　从另一端独立给上界，保留反向受力

先取一个真实差室 Q，允许取 \(Q_i\) 全部。记 \(\Gamma_E,\Gamma_A\) 为其全部公开端及隐藏端，后者在本件真壁上。下式只需这些端可用 Rellich 分部，原题的公开棱按 [1141 §一](transfer-1141.md) 处理，梯度有界时棱管面积趋零。两端记实法导向量为 \(q=(q_1,q_2)^{\mathsf T}\)，符号对平方矩阵无影响。令
\[
     X(x)=x-o+Rx,\quad R^{\mathsf T}=-R,\qquad
       B_E=\int_{\Gamma_E}(X\cdot\nu_Q)qq^{\mathsf T},\quad
       B_A^-=\int_{\Gamma_A}(-X\cdot\nu_i)_+qq^{\mathsf T}.
\]
\(\nu_i\) 从本件实体指向流体，所以隐藏端 \(\nu_Q=-\nu_i\)。对任意实组合 w，在 Q 积分
\[
 \operatorname{div}\!\left(2(X\cdot\nabla w)\nabla w
                         -X(|\nabla w|^2-k^2w^2)\right)
                             =-|\nabla w|^2+3k^2w^2 .
\]
由零迹及能量恒等式得
\[
        2k^2 M=B_E-\int_{\Gamma_A}(X\cdot\nu_i)qq^{\mathsf T}
                                     \preceq B_E+B_A^- .              \tag{5}
\]
(3) 与 (5) 迫右侧正定，且
\[
            \sqrt{\det(B_E+B_A^-)}
                   \ge \frac{c\det P}{e K_0}\exp(K_0\ell/2).
\]
若隐藏端满足 \(X\cdot\nu_i\ge0\)，则只须查公开端的完整压力和所截区域的辅助问题。这包括隐藏端相对 o 星形的情形，不要求深室没有高重数。一般几何也可保留 \(B_A^-\)，得每个平移和旋转选择都必须满足的反向压力条件。

对 (5) 不便分部的区域还有较粗的上界。若 \(R_Q=(3|Q|/(4\pi))^{1/3}\)，按实际单层表示，
\[
   \sqrt{\det M}\le\tfrac12\operatorname{tr}M
     \le\tfrac12\left(\sqrt{|Q|}+
         \sqrt{R_Q/(4\pi)}\int_{\partial D_i}|q_i^{\rm phys}|\,dS\right)^2 .
\]
用的是单个点核的平方模在同体积球内积分最大，再用 Minkowski。此处 \(q_i^{\rm phys}\) 表示该件全部复压力，包含未参加切面的隐藏壁。

**范围。** (1) 可以只用一个公开小片激励，不依赖深腔满足哪一种共振条件。可是辅助场的 D 可能随通道长度一起放大，尤其浅区有本征俘获时。(3) 的指数不能在丢掉 D 后当成统一增长率。一般深墙上 \(B_A^-\) 也未有统一上界。两项都保留才是对固定孤立几何可检验的条件。

独立反查已复算压力矩阵的平方、过零处的导数下界、两个指数系数及 (5) 的符号。另见 [1162](slices-1162.md) 的两列法，供切片终端确实封闭时使用。
