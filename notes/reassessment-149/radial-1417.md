# 第 1417 轮　双球壁构造中的径向传递与临界指数权

[球壳及线性化](sphere-1417.md) · [球壳的三维估计](rigid-1417.md)

## 一　空间和结论

取球壳稿的 \(a,b\)，\(\ell_0=\log(b/a)>0\)。以 \(s\in[0,2]\) 表示对数半径，令
\[
      r=a e^{\ell s},\qquad \sigma(s)=\min(s,2-s),\qquad
      \rho_\ell(s)=\gamma+\ell\sigma(s),\qquad \gamma>0.
\]
球面测度归一为一，轴对称基为 \(Y_n=\sqrt{2n+1}P_n(\omega_3)\)。记
\[
 \mathcal X_j=\left\{u=(u_n)_{n\ge0}:
       u_n\in C[0,2],\quad
       \sum_{n\ge0}(1+n)^j\|u_n\|_\infty<\infty\right\},
 \qquad
 \mathcal Y_j=\ell^1((1+n)^j).
\]
用 \(E_\ell W=(e^{n\rho_\ell(s)}W_n(s))_n\)，\(E_\partial h=(e^{n\gamma}h_n)_n\) 表示输入输出的权。对于实 \(\ell\) 和 \(q\ge1\)，给定
\[
 \begin{split}
     \big[\partial_s^2+\ell\partial_s+\ell^2\Delta_{S^2}
                       +\ell^2 r^2+V\big]W&=G,\\
              W(0)=0,\qquad(\partial_s+i)W(2)&=h .
 \end{split}                                                       \tag{1}
\]
当 \(\ell\) 充分接近 \(\ell_0\)，且 \(\widehat V=E_\ell V\) 在 \(\mathcal X_{q-1}\) 的范数充分小时，对所有 \((E_\ell G,E_\partial h)\in\mathcal X_{q-1}\times\mathcal Y_{q-1}\)，(1) 有唯一解且一致满足
\[
 \boxed{
 \sum_{j=0}^2\|E_\ell\partial_s^j W\|_{\mathcal X_{q-j}}
           \le C\big(\|E_\ell G\|_{\mathcal X_{q-1}}
                         +\|E_\partial h\|_{\mathcal Y_{q-1}}\big).} \tag{2}
\]
唯一性取在 \(E_\ell W\in\mathcal X_q\)、逐阶 \(C^2\) 的解中。若将微分算子本身视为有界同构，定义域取 \(W(0)=0\)、(2) 左侧有限、且体算子值在加权 \(q-1\) 空间内的图范数域。仅有左侧范数一般不会让二阶体算子自动取值到 \(q-1\)。

在固定的加权后空间中，从右侧两份输入到左侧三份输出的算子，对 \(\ell\) 在 \(\ell_0\) 的复邻域、\(\widehat V\) 在零的小复球内**联合全纯且有界**。这也允许将 a 在正基点附近复解析变化。这里复化的是 \(e^{n\rho_\ell}\)，不能先对 \(\ell\) 取实部再称解析。各导数估计是对真实 W 求导以后再加权。权在 \(s=1\) 折角，不在加权函数上强行取两次普通微分。

特别在 \(s=1\) 的读数满足
\[
        \big\|(e^{(\gamma+\ell)n} W_n(1))_n\big\|_{\mathcal Y_q}
                   \le C(\|E_\ell G\|_{\mathcal X_{q-1}}
                                      +\|E_\partial h\|_{\mathcal Y_{q-1}}).
                                                                    \tag{3}
\]
若 \(\tau_\ell=e^{-\ell}\)，去掉零阶并除以 \(\tau_\ell^{n+1}\) 后，在 \(e^{\gamma n}\) 权下仍是解析有界读数，只多一个 \(e^\ell\) 因子。若改除以固定 \(\tau_{\ell_0}^{n+1}\)，则在两侧参数邻域内须相应缩小剩余的 \(\gamma\)。这两个断言的量词不同。

## 二　先去掉整个零阶势

第 n 阶的常系数算子和两个端点基本解取
\[
 \begin{split}
 P_n^\ell&=\partial_s^2+\ell\partial_s-\ell^2 n(n+1),\\
 L_n(s)&=e^{\ell n s}-e^{-\ell(n+1)s},\\
 R_n(s)&=\frac{B_n e^{\ell n(s-2)}
                       +A_n e^{-\ell(n+1)(s-2)}}{\ell(2n+1)},\\
 A_n&=\ell n+i,\qquad B_n=\ell(n+1)-i,\qquad
 d_n=A_n+B_n e^{-2\ell(2n+1)} .
 \end{split}
\]
有 \(R_n(2)=1,\ R_n'(2)=-i\)，\(L_n(0)=0\) 和
\[
       L_n'(2)+iL_n(2)=e^{2\ell n}d_n.
\]
对正实 \(\ell\)，\(d_n\) 的虚部为 \(1-e^{-2\ell(2n+1)}>0\)，包括 n 为零。取固定小复邻域有
\[
              \Re\ell\ge c_0>0,\qquad |d_n|\ge c_1(1+n).           \tag{4}
\]
确实远尾用首项线性增长、次项一致指数小，有限阶用连续性。此处 \(R_n\) 只表示右端基本解，与球壳稿的归一 Hankel 函数分别使用。

记 \(s_< =\min(s,t)\), \(s_> =\max(s,t)\)。无势时从源到解、从端点到解的核分别是
\[
 \begin{split}
   K_n^\ell(s,t)&=-\frac{e^{\ell(t-2)-2\ell n}}{d_n}
                                  L_n(s_<)R_n(s_>),\\
   H_n^\ell(s)&=\frac{e^{-2\ell n}}{d_n}L_n(s),\\
   W_n(s)&=\int_0^2 K_n^\ell(s,t)G_n(t)\,dt+H_n^\ell(s)h_n .
 \end{split}                                                       \tag{5}
\]
因为 \(L_n R_n'-L_n'R_n=-e^{2\ell n}d_n e^{-\ell(t-2)}\) 在 t 处成立，第一式的 s 导数从左到右跳一。这里算子有一阶项，不能把 Wronskian 固定为在 2 处的值。

记 \(\lambda=\Re\ell\)。由 (4) 对 \(j=0,1\) 得
\[
 \begin{split}
 |\partial_s^j K_n^\ell(s,t)|
       &\le C (1+n)^{j-1}e^{-\lambda n|s-t|},\\
 |\partial_s^j H_n^\ell(s)|
       &\le C(1+n)^{j-1} e^{-\lambda n(2-s)} .
 \end{split}                                                       \tag{6}
\]
第一式在对角线取两份单侧导数的界即可。把 \(L_n(s_<)\) 估成 \(2e^{\lambda n s_<}\)，\(R_n(s_>)\) 估成 \(C e^{\lambda(n+1)(2-s_>)}\)，总指数正好是
\[
                 -\lambda n |s-t|+\lambda(t-s_>)\le-\lambda n|s-t|.
\]
加权后第一式还乘 \(e^{n\ell(\sigma(s)-\sigma(t))}\)，第二式乘 \(e^{n\ell\sigma(s)}\)。由
\[
               \sigma(s)-\sigma(t)\le |s-t|,\qquad
                           \sigma(s)\le2-s
\]
两式仍有 \(C(1+n)^{j-1}\) 的一致上界。故对加权源取上确界再按 t 的实际长度 2 积分即得 (2) 的前两项，无需在临界斜率上假设额外指数衰减。对角处核连续，分开两侧求一次导数没有附加项。第二导数用
\[
           W_n''=G_n-\ell W_n'+\ell^2 n(n+1)W_n
\]
得到，右侧连续，包括 \(s=1\)。这些无势估计对任意实 q 均成立。

记固定空间中的 (5) 加权解算子为 \(\mathcal K_\ell,\mathcal H_\ell\)，分别作用于加权体源和端点。其导数输出同样先取物理解导数。对单个固定 n，核在固定复邻域全纯，分开两三角区即可对上确界算子作 Cauchy 估计。对加权后的每阶算子，前述一致界及小一圈的 Cauchy 估计给出的算子 Taylor 余项，在乘上对应的输入输出多项式权比后与 n 无关。逐阶直和的算子范数由各块范数的上确界控制，故全纯性在算子范数成立。只逐项形式微分未共轭的 \(e^{\ell n s}\) 并不提供这个结论。

## 三　装回球对称基准势

记 \(V_0(s)=\ell^2a^2 e^{2\ell s}\)。它只在零次球谐，加权前后乘法相同。先令 \(V=0\)，方程写成
\[
          (1+\mathcal K_\ell V_0)\widehat W
                =\mathcal K_\ell\widehat G+\mathcal H_\ell\widehat h
                              \quad\text{于 }\mathcal X_q,         \tag{7}
\]
其中帽表示已经加权。紧的是 \(\mathcal K_\ell V_0:\mathcal X_q\to\mathcal X_q\)。确实 n 大于 N 的块范数至多 \(C/(1+N)\)，这是 (6) 中的一阶增益，因为此时源本来在 q 空间。有限阶块各自紧，(5) 及一次导数控制将有界集送到等度连续集，乘固定该阶的折角权不影响等度连续性。不能只因球面次数嵌入就略去径向紧性。

对实基点任何齐次解，每阶用 \(e^{\ell s}\bar W_n\) 乘方程分部。体积分与内端项均实，外端给
\[
                  \Im(e^{2\ell}\bar W_n(2) W_n'(2))
                                      =-e^{2\ell}|W_n(2)|^2=0 .
\]
于是 \(W_n(2)=W'_n(2)=0\)，常微分方程唯一性给零。注意这里外端为 2 的复 Robin 条件，球壳内 \(s=1\) 处恰有两列零迹不引起任何核。由紧扰动的 Fredholm 选择，(7) 的逆存在有界。由第二节算子全纯性及有界逆的小扰动级数，逆保持在固定基点的复邻域内全纯有界。对 \(a,\ell\) 的实基点也可在正紧盒中取统一邻域，逐点用同一论证再有限覆盖即可。

## 四　非径向势

写 \(C_{ijk}=\int_{S^2}Y_iY_jY_k\,d\sigma\)，用归一球面积。对已加权的 \(v,w\)，乘法的共轭式为
\[
    [\mathcal M_\ell(v,w)]_k(s)=
       \sum_{i,j} C_{ijk}\,
          e^{-(i+j-k)\rho_\ell(s)}v_i(s)w_j(s).                    \tag{8}
\]
式中指标 i 为非负整数。只需 \(|i-j|\le k\le i+j\) 的项。由球谐乘法估计有
\[
       \|\mathcal M_\ell(v,w)\|_{\mathcal X_{q-1}}
                      \le C_q\|v\|_{\mathcal X_{q-1}}\|w\|_{\mathcal X_q}.
                                                                    \tag{9}
\]
为了明确与此处径向上确界的接口，给一个粗证明。对固定 i,j，各个 \(C_{ijk}\) 为常数，其绝对值之和至多 \(2\min(i,j)+1\)。确实只有这么多个候选 k，二范数由 Parseval 和较低阶球谐的上确界 \(\sqrt{2\min(i,j)+1}\) 控制。再用 \(q\ge1\)，有
\[
      (1+k)^{q-1}(1+\min(i,j))
          \le C_q(1+i)^{q-1}(1+j)^q .
\]
分 \(i\ge j\) 和 \(j>i\) 直接看出。指数模至多一，故先取径向上确界并求和仍得 (9)。固定三指标时 (8) 中的系数在复邻域全纯。用同一模上界和 Cauchy 估计在小一圈作级数，得到双线性算子范数下全纯。此处保留的是 \(i+j-k\ge0\) 的指数差，不产生额外角向微分损失。

因而 \(V\) 非径向时，
\[
   (1+\mathcal K_\ell V_0+\mathcal K_\ell\mathcal M_\ell(\widehat V,\cdot))
                       \widehat W
                 =\mathcal K_\ell\widehat G+\mathcal H_\ell\widehat h .
\]
由 (7) 的逆及 (9)，在 \(\widehat V\) 的小球中按 Neumann 级数求逆，解析性和解的第零阶界随之成立。将
\(\widehat G-V_0\widehat W-\mathcal M_\ell(\widehat V,\widehat W)\)
作为第二节无势方程的体源得到其余两项。对实参数下的实势允许任意小的轴对称非径向依赖，复化后不需正负号条件。若势由参数给出，所需前提是加权后的势在 \(\mathcal X_{q-1}\) 中解析依赖这些参数。只知每个物理点上的势对参数解析，未必给同一临界权内的算子解析性。

## 五　另一个可供匹配的外端条件

若外端是固定球上的精确出射条件而非 (1) 的辅助 Robin，也有同一结论。具体在第 n 阶用
\[
       W_n'(2)-\beta_n W_n(2)=h_n,\qquad
       \beta_n=\ell r(2)\,\frac{(h_n^{(1)})'(r(2))}{h_n^{(1)}(r(2))},
\]
其中 \(h_n^{(1)}\) 是球 Hankel 函数，与右侧数据 \(h_n\) 区分。此处要求外半径是 \(r(2)=a e^{2\ell}\) 的真球。只需在 (5) 把 \(A_n,B_n\) 换成 \(\ell n-\beta_n,\ \ell(n+1)+\beta_n\)。在正实基点由 Wronskian 得 \(\Im\beta_n>0\)，故新 \(d_n\) 的虚部为 \(-(1-e^{-2\ell(2n+1)})\Im\beta_n\ne0\)，第三节的齐次能量式也仍强迫外端值零。

复邻域中的统一远尾界不需要以 \(\Im\beta_n\) 作下界。令 \(Z_n(x)=i h_n^{(1)}(x)x^{n+1}/(2n-1)!!\)。球 Hankel 的有限和式按降序重排给
\[
       Z_n(x)=e^{ix}\sum_{j=0}^n
            \frac{(-ix)^j}{j!}\prod_{p=0}^{j-1}\frac{2(n-p)}{2n-p}.
\]
此式亦可由 [球壳稿 (6)](sphere-1417.md) 的递推归纳。各积介于零和一之间，对每个固定 j 趋于一，故 \(Z_n\to1,\ Z_n'\to0\) 在复紧集上一致。固定小复邻域内所有分母离零，有限阶靠实轴非零和连续性。于是 \(\beta_n=-\ell(n+1)+O(1)\)，新 \(A_n=\ell(2n+1)+O(1)\)，新 \(B_n=O(1)\)。从而 (4)–(9) 均照旧成立。若额外增加从 \(E_\partial W(2)\in\mathcal Y_q\) 到 \(\mathcal Y_{q-1}\) 的小解析有界边界算子，移到 h 一侧并用 (2) 再作一次小扰动即可。

上述两种外端模型只解决径向传递。几何拉回若在体内额外引入含二阶导数的非球对称项，仍须单独证明它落在允许的 \(q-1\) 源空间。不能由零阶势的小扰动结果推出此点。

## 六　中间读数只增益一阶

给出远尾的反查。固定实 \(\ell>0\)，令 \(\chi\ge0\) 为非零连续函数，支在 \((1/4,3/4)\)。取零外端数据，体源只在 n 阶有
\[
                  G_n(t)=(1+n)^{1-q} e^{-n\rho_\ell(t)}\chi(t).
\]
加权 \(q-1\) 范数与 n 无关。由 (5)，在 \(\chi\) 的支撑上有一致极限
\[
      n e^{\ell n(1-t)} K_n^\ell(1,t)
                  \longrightarrow-\frac{e^{\ell(t-1)}}{2\ell}.
\]
这是左基本解取增长项，右基本解取反向增长项，余项均比主项小指数因子。于是无势解的 \((1+n)^q e^{n(\gamma+\ell)} W_n(1)\) 趋于非零极限。装回径向基准势也保持这一极限，因为第三节中第 n 阶 \(\mathcal K_\ell V_0\) 的同阶算子范数是 \(O(1/n)\)，不会耦合别阶。因此在该临界指数权上，(3) 对一般体源连任意小的额外正阶都没有，不能推断通常的两阶椭圆增益。
