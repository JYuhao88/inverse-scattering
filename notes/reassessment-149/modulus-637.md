# 第 637 轮　薄球壳十二开孔给出双壁单位模的严格反例

[630 的强命题 N](strategy-630.md) · [633 的真实单束反查](reverse-633.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 1　结论

任给 \(k_*>0\)，存在光滑有界连通域 \(I,O\)，各自外域连通，\(\bar I\subset O\)，以及在 \(\mathbb R^3\setminus\bar I\) 解 \((\Delta+k_*^2)V=0\) 的出射波，使
\[
                  V|_{\partial I}=1,\qquad |V(x)|=1\quad(x\in\partial O) .
\]
这里第二式表示逐点模长为一。外件可取关于原点严格星形且边界实解析。内件是有小孔的光滑非凸薄壳。因而即使用了出射性和两张壁的完整常模数据，[630 的 N](strategy-630.md) 仍为假。

本例内壁复迹恒一。单平面波在闭壁上不可能恒一，故此构造不满足原题。下文先让波数随开孔变化，最后作一次相似变换。

## 2　光滑内件与固定球上的空间

取 \(a=\pi\)，\(S_a=\partial B_a\)。在单位球上取十二个方向 \(P\)，即下列向量除以 \(\sqrt{1+\tau^2}\)，其中 \(\tau=(1+\sqrt5)/2\)，符号独立选取，
\[
             (0,\pm1,\pm\tau),\quad
             (\pm1,\pm\tau,0),\quad
             (\pm\tau,0,\pm1).
\]
坐标循环与独立变号保持此集合，并在其上传递。取非负光滑截断 \(Q\)，在零附近为二，在 \([1,\infty)\) 为零，从二降至零的部分严格递减且过一时导数非零。对充分小的 \(\epsilon>0\)，置
\[
 q_\epsilon(\omega)=\sum_{p\in P} Q(|\omega-p|^2/\epsilon^2),
 \qquad
 s=\frac{r-a+\epsilon/2}{\epsilon/2},\qquad
 I_\epsilon=\{x=r\omega:\ r>0,\ s^2+q_\epsilon(\omega)<1\}.
\]
小帽两两分离。等式处 \(s\ne0\) 时径向导数非零，\(s=0\) 时角导数非零。壳位于 \(a-\epsilon<r<a\)，在小帽外完整占据此开区间。方向集 \(\{q_\epsilon<1\}\) 是球面去掉十二个互不相交的闭圆帽，连通，每条对应径向纤维是含中间半径的区间，故壳连通。余下的开外域可沿半径向里或向外退出壳的径向范围，内腔和无穷远经十二个孔连通。壳含一对对径点且不含球心，因此非凸。

记 \(\gamma\) 为 \(S_a\) 迹，取闭空间
\[
 H_\epsilon=\{v\in H^1(B_a):v=0\ \text{a.e. 于 }I_\epsilon\}.
\]
其迹只支于十二个小帽的并集 \(E_\epsilon\subset S_a\)，面积 \(O(\epsilon^2)\)。特别地
\[
        \|\gamma v\|_{L^1(S_a)}\le C\epsilon\|v\|_{H^1(B_a)}
                 \qquad(v\in H_\epsilon).                         \tag{1}
\]
下文所有球面积分均用实际面积测度。内积和边界配对均对第一槽线性。

## 3　球外算子与 Hankel 系数

用 \(T_k\) 表示 \(S_a\) 外部出射 Dirichlet 解在球上沿增大 \(r\) 方向的法导算子，\(T_0\) 用趋零的调和外延。对角阶 \(\ell\)，记 \(t=ka\)，\(h_\ell=h_\ell^{(1)}\) 为球 Hankel 函数。分离变量给
\[
 T_{0,\ell}=-(\ell+1)/a,\qquad
 T_{k,\ell}= k h_\ell'(t)/h_\ell(t).
\]
置 \(K_k=T_k-T_0\)，则 \(K_{k,0}=ik\)，对 \(\ell\ge1\) 由 \(h_\ell'=h_{\ell-1}-(\ell+1)h_\ell/t\) 得
\[
                    K_{k,\ell}=k h_{\ell-1}(t)/h_\ell(t).            \tag{2}
\]

为同时核对算子阶和远幅余项，令 \(L=\ell(\ell+1)\)，\(y=t h_\ell(t)\)，\(G_\ell=|y|^2\)。有
\[
 G_\ell(t)=\sum_{j=0}^\ell b_j t^{-2j},\quad b_0=1,\qquad
 \frac{b_{j+1}}{b_j}=\frac{(2j+1)(\ell-j)(\ell+j+1)}{2j+2}
                              \quad(0\le j<\ell).                 \tag{3}
\]
事实上 \(y''+(1-L/t^2)y=0\)，解为 \(e^{it}\) 乘 \(1/t\) 的 \(\ell\) 次多项式，常数项 \((-i)^{\ell+1}\)。代入方程，连续两系数之比为 \(i(L-j(j+1))/(2(j+1))\)，在 \(j=\ell\) 截断。故模方只有偶次幂。对乘积求导给
\[
          G_\ell'''+4(1-L/t^2)G_\ell'+4L G_\ell/t^3=0 ,
\]
按幂对比即得 (3)。系数全正，\(b_\ell=((2\ell-1)!!)^2\)，\(\ell\ge1\) 时 \(b_{\ell-1}/b_\ell=1/(2\ell-1)\)。由 (3) 中 \(b_{j+1}/b_j\ge\ell(\ell-j)/2\) 反向求和得
\[
 \frac{((2\ell-1)!!)^2}{t^{2\ell}}
       \left(1+\frac{t^2}{2\ell-1}\right)
 \le G_\ell(t)
 \le \frac{((2\ell-1)!!)^2}{t^{2\ell}}\exp(2t^2/\ell)
                   \qquad(\ell\ge1).                              \tag{4}
\]
于是 \(k\) 在一附近时 (2) 为 \(O((1+\ell)^{-1})\)，常数统一。球谐展开给 \(K_k:H^s\to H^{s+1}\) 对每个固定 \(s\) 一致有界，特别地
\[
              \|K_k f\|_{C^0(S_a)}\le C\|f\|_{H^{1/2}(S_a)}.
\]
在 \(H_\epsilon\) 单位球的迹上此上界可以改为趋零，
\[
        \sup_{\substack{v\in H_\epsilon\\ \|v\|_{H^1}\le1}}
                    \|K_k\gamma v\|_{C^0}=o(1).                    \tag{5}
\]
确实由 (1) 每个固定球谐系数趋零且关于 \(v\) 一致，像在 \(H^{3/2}(S_a)\) 有界，紧嵌入 \(C^0\) 即得。各角阶上算子为标量，故
\(\int (K_k f)g=\int f(K_k g)\)，这里**无共轭**，可用实正交球谐基直接检验。

## 4　静态首模及真频率处的放大

在 \(H_\epsilon\) 上用实对称形式的复化
\[
     A(v,z)=\int_{B_a}\nabla v\cdot\nabla\bar z
                  -\langle T_0\gamma v,\gamma z\rangle .
\]
加 \(L^2\) 内积后等价于 \(H^1\) 范数平方，等价常数与 \(\epsilon\) 无关。按 \(L^2(B_a)\) 取极小极大值 \(\lambda_1,\lambda_2\)，算重数。它们趋于 \(B_a\) 的前两个 Dirichlet 值。上界用 \(B_{a-\epsilon}\) 的补零试验空间，下界取前两正交归一模的弱 \(H^1\) 强 \(L^2\) 子列。迹由 (1) 在极限为零，梯度能下半连续且边界二次型非负，对每个固定线性组合作极小极大比较即得。球的首值为一且简单，故
\[
        k=k_\epsilon=\sqrt{\lambda_1}\longrightarrow1,\qquad
                       \lambda_2-k^2\ge c_0>0.                     \tag{6}
\]

首模 \(\phi\) 取实非负，\(\|\phi\|_2=1\)。理由是 \(-T_0\) 的二次型等于趋零调和外延的梯度能，取绝对值后重新作极小能量外延只会降能。这里也可直接把原外延取绝对值作试验。简单性给 \(\phi\) 在 §2 的对称群下不变，且 \(\phi\) 在 \(L^2\) 中趋于正的归一球首模。记
\[
             m=\int_{S_a}\gamma\phi\,dS,\qquad 0<m\to0.             \tag{7}
\]
趋零由 (1)。若 \(m=0\)，非负迹必零。将 \(\phi\) 在球外补零，对任意支于 \(\mathbb R^3\setminus\bar I_\epsilon\) 的光滑紧支测试函数，限制到球内可用于首模弱式。边界项消失，得整个连通外域中的弱 Helmholtz 解，因在球外为零而处处为零，矛盾。

现在令 \(V\) 为 \(I_\epsilon\) 外波数 \(k\)、Dirichlet 数据恒一的唯一出射解。置 \(u=V-1\) 于 \(B_a\setminus\bar I_\epsilon\)，并在 \(I_\epsilon\) 中补零，则 \(u\in H_\epsilon\)。写
\[
 B(v,z)=A(v,z)-k^2(v,z)_{L^2(B_a)},\quad
 D(v,z)=\langle K_k\gamma v,\gamma z\rangle .
\]
球外真实法导给
\[
      B(u,z)-D(u,z)=F(z),\qquad
      F(z)=k^2\int_{B_a}\bar z+\langle T_k1,\gamma z\rangle
                                 \quad(z\in H_\epsilon).            \tag{8}
\]
为避开壳与球相贴处的正则性问题，可将 \(z\) 跨 \(S_a\) 作紧支 \(H^1\) 延拓，在整外域测试 \(V\)。该函数在实体内为零，故在实体边界有零迹。减去球外部分的积分时，球外区域在 \(S_a\) 的外向法向为 \(-\partial_r\)，得到球内形式减 \(\langle T_k(1+\gamma u),\gamma z\rangle\)。这证明 (8)，无需求相贴处尖域的经典法导。

分解 \(u=c\phi+w\)，\(c\in\mathbb C\)，\(w\perp\phi\) 于 \(L^2\)。由 (6)，在补空间上 \(B(w,w)\ge c_1\|w\|_{H^1}^2\)，例如先用 \(k^2\|w\|_2^2\le(k^2/\lambda_2)A(w,w)\)。由 (1)、(5) 和无共轭的对称性，
\[
\begin{split}
 |D(w,w)|&=o(1)\|w\|_{H^1}^2,\\
 |D(\phi,z)|+|D(z,\phi)|&\le C m\|z\|_{H^1},\\
 |D(\phi,\phi)|&=o(m).
\end{split}                                                       \tag{9}
\]
第二行第一项把 \(K_k\) 移到 \(\gamma\bar z\) 上，随后用 \(\gamma\phi\ge0\) 和 (7)。第三行用 (5) 及 \(\|\phi\|_{H^1}=O(1)\)。

取 \(z=w\) 得
\[
                       \|w\|_{H^1}\le C(1+|c|m),                    \tag{10}
\]
因 \(F\) 一致有界。再取 \(z=\phi\)，左侧只剩 \(-cD(\phi,\phi)-D(w,\phi)\)。右侧 \(F(\phi)\) 趋于归一球首模的正积分，因为 \(T_k1=ik-1/a\)，边界项为 \(O(m)\)。故
\[
        0<c_2\le o(1)|c|m+C m(1+|c|m),\qquad
                            |c|m\longrightarrow\infty.             \tag{11}
\]
此处无需假定开孔泄漏的具体渐近阶。

## 5　十二点的极限远幅处处非零

归一化 \(W=V/(cm)\)。在 \(S_a\) 上以迹作密度，有复测度弱收敛
\[
 f_\epsilon\,dS=(\gamma W)\,dS
       =\frac{1+\gamma w}{cm}\,dS+\frac{\gamma\phi}{m}\,dS
       \ \rightharpoonup\ \mu=\frac1{12}\sum_{p\in P}\delta_{ap}.    \tag{12}
\]
第一项由 (1)、(10)、(11) 在总变差中趋零。第二项为概率测度，对称性使各帽质量相等，帽径趋零。因此总变差一致有界。

球上边界数据 \(f_\epsilon\) 的出射解远幅为
\[
  A_\epsilon(\theta)=
  \frac1{4\pi k a^2}\sum_{\ell\ge0}
      \frac{(2\ell+1)(-i)^{\ell+1}}{h_\ell(ka)}
      \int_{S_a}P_\ell(\theta\cdot y/a)\, f_\epsilon(y)\,dS_y .       \tag{13}
\]
这里 \(P_\ell\) 是 Legendre 多项式。由球谐加法公式、径向乘子 \(h_\ell(kr)/h_\ell(ka)\) 及 \(rh_\ell(kr)e^{-ikr}\to(-i)^{\ell+1}/k\) 得到各阶系数。(4) 给绝对一致收敛，因而 \(A_\epsilon\) 一致趋于以 \(k=1,\mu\) 代入的 \(A_*\)。也可先由球外 Green 公式取远幅，再逐阶投影。

十二方向的均匀测度对次数至多五的多项式与单位球均匀概率测度有相同积分。含某一奇次坐标的项由变号消去。各二次矩为 \(1/3\)，四次纯矩和混合矩分别为
\[
 \frac{1+\tau^4}{3(1+\tau^2)^2}=\frac15,\qquad
 \frac{\tau^2}{3(1+\tau^2)^2}=\frac1{15}.
\]
这也是球上的矩，由单坐标在 \([-1,1]\) 上均匀及 \(|\omega|^2=1\) 得到。因此 (13) 的极限仅余常数项 \(e^{-ia}/(4\pi a)\) 和 \(\ell\ge6\) 的偶数项。用 \(|P_\ell|\le1\) 和 (4)，余项相对于常数项的模不超过
\[
 \sum_{\substack{\ell\ge6\\ \ell\ {\rm even}}}
       \frac{2\ell+1}{\pi |h_\ell(\pi)|}
 \le \frac{13\pi^6}{11!!\sqrt{1+\pi^2/11}}
      +\sum_{\substack{\ell\ge8\\ \ell\ {\rm even}}}
                 \frac{(2\ell+1)\pi^\ell}{(2\ell-1)!!}
 <0.97 .                                                          \tag{14}
\]
具体地，由 \(3.14<\pi<22/7\) 得 \(\pi^6<965,\ \pi^8<9530\)，首项小于 \(0.88\)。尾和首项小于 \(17\cdot9530/2027025<0.08\)，相邻偶数阶的比为
\(\pi^2(2\ell+5)/((2\ell+1)^2(2\ell+3))<0.04\)。故极限远幅在全球上一致离零，充分小 \(\epsilon\) 时 \(\inf_\theta |A_\epsilon(\theta)|\ge b>0\)。

## 6　取出精确单位模外壁

还需在随 \(\epsilon\) 变大的半径上控制余项。设 \(s=1/r\)，\(J_\epsilon(s,\theta)=r e^{-ikr} W(r\theta)\)。对 \(0\le s\le1/(2a)\) 有
\[
 J_\epsilon(0,\theta)=A_\epsilon(\theta),\qquad
     \sup_{\epsilon,s,\theta}\big(|J_\epsilon|+|\partial_s J_\epsilon|\big)<\infty .
                                                                    \tag{15}
\]
事实上以 \(\Phi_k(x,y)=e^{ik|x-y|}/(4\pi|x-y|)\) 写球外 Green 公式，
\[
 W(x)=\int_{S_a}\big(\partial_{r_y}\Phi_k(x,y)
                           -(T_k)_y\Phi_k(x,y)\big) f_\epsilon(y)\,dS_y .
\]
这里已用无共轭对称性把 \(T_k\) 移到核上。乘 \(r e^{-ikr}\) 后，自由核变成
\[
 \frac{1}{4\pi|\theta-sy|}
  \exp\!\left(ik\frac{-2\theta\cdot y+s|y|^2}{|\theta-sy|+1}\right).
\]
在上述区间对 \(s,y\) 各阶一致光滑，法导也如此。由 §3，\(T_k:H^j\to H^{j-1}\) 一致有界，取 \(j=3\) 后嵌入 \(C^0\)，再用 (12) 的总变差界即得 (15)。

于是可取固定充分大的 \(R>2a\)，使在 \(r\ge R\) 有 \(|J_\epsilon|\ge b/2\)，且
\[
 \partial_r |V(r\theta)|
   =-\frac{|c|m}{r^2}\left(|J_\epsilon|+s\partial_s|J_\epsilon|\right)<0 .
\]
由 (11)，固定充分小 \(\epsilon\) 后，\(S_R\) 上处处 \(|V|>1\)，而无穷远趋零。每方向唯一给出 \(\rho(\theta)>R\) 使 \(|V(\rho(\theta)\theta)|=1\)。用 \(|V|^2-1\) 的解析隐函数定理得实解析星形外壁。其所围外件 \(O\) 含 \(\bar I_\epsilon\)，外域连通。最后把两件及场按长度比例 \(k_\epsilon/k_*\) 同时缩放即可。

## 7　与原题的差别

本例使两壁单位模逐点精确成立，亦使 [633](reverse-633.md) 的调和平均恰为零。关键的 (11) 使用了常数一在球内不满足 Helmholtz 方程。若内壁改成平面波 \(p=e^{ikd\cdot x}\)，在 (8) 中把提升函数换成 \(p\)，则首行右端恰为
\[
                  \langle T_k(\gamma p)-\partial_r p,\gamma\phi\rangle
                      =O(m),
\]
因为球内体力项由分部积分完全消失。于是正下界 \(c_2\) 丢失，无法以此证明真实单束的放大。该区别也说明单独使用双壁常模的推理必须增加别的物理输入才能判定原题。本篇为纸笔推导，未作全链形式化或外部评审。
