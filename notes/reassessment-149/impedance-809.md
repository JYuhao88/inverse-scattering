# 第 809 轮　任意重共振和低根下的通量双边估计

[808](modes-808.md) · [662](twophase-662.md) · [805](response-805.md) · [641](gap-641.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　试验与结果

固定任一光滑 \(K\)，\(I\subsetneq K\) 任意合法件，可接触。仍用 805 的 \(F,q_d,J_d\)，后两字母表示 \(K\) 的真实压力与相对通量，\(k\) 在紧正频带。设 \(V=\{z\in H^1(K):z=0\ {\rm a.e.\ on}\ I\}\)，\(Y=\operatorname{Tr}_{\partial K} V\)，赋与商范数，即唯一最小 \(H^1(K)\) 提升 \(r_f\) 的范数。令
\[
 m=\sup_{f\in Y,\ f\ne0}
      \frac{|\int_{\partial K} f|^2}{\|r_f\|_{H^1(K)}^2}.
\]
它与 805 的球上 \(m\) 相差固定倍数，由固定 \(K\) 的有界延拓与限制即得。真正使用的是
\(\|f\|_1\le\sqrt m\|r_f\|_{H^1}\)，对提升取模即可。\(I\) 可以有几乎整个 \(K\) 那么大的空腔，外壁开口也可以是整个 \(\partial K\)。例如光滑内缩实心件的开口为整壁，而 \(m\to0\)。

在 \(\Omega=K\setminus\bar I\) 取全部实 Dirichlet 正交归一模 \(\phi_j\) 与特征值 \(\lambda_j\)。定义
\[
 b_j(f)=(1+k^2)\int_\Omega r_f\phi_j,\qquad
 Y_0=\{f\in Y:\ b_j(f)=0\ \text{若 }\lambda_j=k^2\}.
\]
设
\[
 \|f\|_*^2=\|r_f\|_{H^1}^2+
                 \sum_{\lambda_j<k^2}\frac{|b_j(f)|^2}{k^2-\lambda_j},\quad
 Q_d=\sup_{f\in Y_0,\ f\ne0}
                  \frac{|\int_{\partial K}q_d\bar f|^2}{\|f\|_*^2},
\]
零空间上的上确界约定为零。该数由真实单件 \(K\) 的法导、正移位问题以及**全部低根和等号模**决定。

存在固定 \(M,c,C>0\)，只依赖 \(K\) 和频带，使得当 \(m\) 充分小，且实际夹层无根落在
\[
                          k^2<\lambda_j<k^2+M m,                     \tag{1}
\]
则
\[
 \boxed{\quad c Q_d\le\Re J_d\le C Q_d,\qquad
      0\le \Im J_d=k\|F(\cdot,d)\|_2^2\le C m\,\Re J_d,\qquad
      \|F(\cdot,d)\|_\infty\le C\sqrt{m Q_d}.\quad}                   \tag{2}
\]
下方根可无限逼近，等号模可有任意重数。若 \(e\) 为 \(\partial K\setminus\bar I\) 面积，则 \(m\le Ce^{3/2}\)，由迹 \(L^4\) 即知。故相对 662 的上窗尺度可以更小，且 (2) 包含对当前入射的带符号下界。

## 二　保留完整实相的消元

下文复配对第一变量线性。记 \(T\) 为固定件外域的出射 DtN，方向从 \(K\) 向外，\(f=U_I|_{\partial K}\)。物理弱式对每个 \(z\in V\) 都有
\[
 \int_K (\nabla U_I\cdot\nabla\bar z-k^2 U_I\bar z)
     =\int_{\partial K} q_d\bar g+\langle T f,g\rangle,\quad g=z|_{\partial K}.
\]
可由补零分布源在固定球上分部，\(z\) 延拓到球上仍在 \(I\) 内零。对接触壁，\(V\) 的迹核就是 \(H^1_0(\Omega)\) 的补零。具体地从 \(H^1_0(K)\) 中在 \(I\) 内零的函数出发，先沿固定 \(K\) 壁用 Hardy 截去一层，再沿每件自己的光滑 \(I\) 壁截断。依次取极限，无需交界正则。由 808 §二，
\(U_I=r_f+\sum h_j\phi_j\)，
\((\lambda_j-k^2)h_j=b_j(f)\)，所以 \(f\in Y_0\)。对 \(g\in Y_0\) 取 \(z=r_g\)，得到
\[
 \begin{aligned}
 A(f,g)={}&(r_f,r_g)_{H^1}-(1+k^2)(r_f,r_g)_2-\langle T f,g\rangle\\
          &-\sum_{\lambda_j\ne k^2}\frac{b_j(f)\overline{b_j(g)}}{\lambda_j-k^2}
          =\int_{\partial K}q_d\bar g .                              \tag{3}
 \end{aligned}
\]
每个等号项由测试正交性消失。没有对这些项除零。低根和正移位主项共同给 \(\|\cdot\|_*^2\)。

## 三　控制严格上根的损失

对任意 \(g\in Y\)，置 \(H=\|r_g\|_{H^1}\)。固定壁的迹和插值给
\[
       \|g\|_{4/3}\le C m^{1/3}H,\qquad
       \|r_g\|_2\le C m^{1/3}H,\qquad
       \|r_g\|_1\le C\sqrt m H .
\]
后两式用 808 的正提升比较，分别用固定内域的 \(L^2\) 对偶和常数一的光滑对偶解。对外域出射解在固定截断球内同样有体积二范数 \(\le C\|g\|_{4/3}\)，见 805 英文稿引理 3。故由外球的 DtN 实部非正，
\(\Re\langle T g,g\rangle\le C m^{2/3}H^2\)，另有全配对有界性 \(|\langle T g,g'\rangle|\le C H H'\)。

所有 \(\lambda_j\le k_1^2+1\) 的数目由 \(K\) 的谱计数控制，且 \(\|\phi_j\|_\infty\le C\) 一致。例如补零后比较 \(|\phi_j|\) 与 \(\lambda_j(4\pi|x|)^{-1}*|\phi_j|\)，以超出的正部在 \(H^1_0(\Omega)\) 中测试并用三维核局部平方可积即可。因此此段 \(|b_j(g)|\le C\sqrt m H\)。在 (1) 下，
\[
 \sum_{\lambda_j>k^2}\frac{|b_j(g)|^2}{\lambda_j-k^2}
       \le C(M^{-1}+m^{2/3})H^2 .
\]
这里远尾直接用 Parseval。取 \(M\) 大，再取 \(m\) 小，得 \(A\) 在 \(Y_0\) 上相对 \(\|\cdot\|_*\) 统一有界且实部下界至少范数平方的一半。于是
\[
      Q_d\asymp\|f\|_*^2\asymp\Re A(f,f)=\Re J_d .
\]
最后一个等号由 \(J_d=\int f\bar q_d\)。又由固定外域互易 \(\|F\|_\infty\le C\|f\|_1\le C\sqrt m\,\|f\|_*\)，光学定理即给 (2)。所有符号对应 \(A(f,f)=\bar J_d\)。

## 四　为什么这仍会在目标点退化

\(Q_d=0\) 精确表示 \(q_d\) 的迹载荷在有限个等号泛函的复线性张成内。因 \(Y_0\) 是它们的公共核，有限维商的线性代数即可验证。对严格嵌套，\(Y=H^{1/2}(\partial K)\)，等号泛函恰为对应模的负外法导配对，由正提升的正交性和分部直接得出。这正是完整夹层条件。低根可以改变接近时的尺度，不能把等号项的公共核删掉。即使在 (1) 下，取任意等号泛函的组合代替真实压力仍使 \(Q=0\)。因此没有得到同测点上的矛盾，下一轮停止单独改进该估计。

此推导整合第 662 轮的严格上侧排除、805 的正测度质量和 808 的移位分解。新增含低根代价的**双边比较**，以任一侧上根小隙和真实压力联系的方式量化。没有假定 \(K\) 的真压一定通过下一步分离。
