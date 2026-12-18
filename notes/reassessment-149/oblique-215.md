# 第 215 轮　只读另一张壁的值迹，排除交圈上的低阶集中

[固定双壁反模型](pocket-213.md) · [带外法导版本](strip-214.md) · [缩放证明](scale-215.md)

## 1　给定几何上的结论

沿用第 213 轮固定全横截双壁，\(Z=\Gamma_1\cap\Gamma_2\) 有限条闭交圈，\(V_{i,\delta}\) 为壁上距交圈小于 \(\delta\) 的带，\(O_{i,\delta}\) 为其余部分。固定 \(k,d\)。两个试验总场 \(U_i\) 在各自闭外域光滑，解真空 Helmholtz 方程，减去同一指定单束后出射。令 \(g_i=U_i|_{\Gamma_i}\)，并未假设此值迹为零。记
\[
 E_\delta=\sum_i\|g_i\|_{L^1(O_{i,\delta})},\qquad
 H_\delta=\sum_i\|g_i\|_{L^1(V_{i,\delta})}.
\]
沿 \(\Gamma_2\) 进入 \(X_1\) 的边与 \(\Gamma_1\) 所成法截面角为 \(\omega(s)\in(0,\pi)\)，约定见缩放稿。可取补角。假定整数 \(m\ge0\) 满足
\[
                \sin(j\omega(s))\ne0\quad
        (1\le j\le m+1,\ s\in Z).                                  \tag{1}
\]
**取 \(m=0\) 时全横截已足够。**

只要求公共外域每个邻接交圈的分支中，靠圈处 \(|U_1-U_2|\le B\)，\(B\) 及领宽固定。特别是第 213 轮给定的光滑回差和其他分支的零回差符合要求。不使用任何试验场法导上界。以 \(U_i^{\rm ph}\) 表示相同几何和入射的真实声软解。对固定外域内紧集 \(K_i\)、任意固定阶数 \(b\) 和任意充分小的常数 \(\eta>0\)，存在 \(C_\eta\) 使
\[
 \sum_i\Big(\|U_i-U_i^{\rm ph}\|_{C^b(K_i)}
          +\|A_i-A_i^{\rm ph}\|_{C^b(S^2)}\Big)
 \le \eta(1+B)+C_\eta\big(E_\delta+\delta^{m+1}H_\delta\big).        \tag{2}
\]
此处 \(A\) 为出射修正的远幅。常数允许依赖给定几何、\(k,d,K_i,b\) 及领宽。对每个固定 \(\eta\)，(2) 在一切充分小 \(\delta\) 上一致。

故带外值迹一范数趋零时，只要给定口袋差在一点与真实值的差距有正下界，或等远幅却真远幅不同，就有
\[
                       H_\delta\ge c\,\delta^{-(m+1)} .              \tag{3}
\]
这是端点幂次，包含全横截时的 \(c/\delta\)。第 214 轮在法导一范数受控时给出任意幂次。此处的额外输入是两支回差在领内有界。对于没有零迹误差的真正同测者，(2) 只会回到两件各自的真解，不能用它宣布二者已在口袋一致。

## 2　跨壁读出横向矩

只证第一侧。取壁内的正交距离坐标 \((s,u)\)，\(s\) 为圈上弧长，\(dS=J(s,u)\,ds\,du\)。另一壁进入 \(X_1\) 的片用 \((s,\rho),\rho>0\)。以下在有限条圈上同时求和。令 \(\mathcal P g\) 为以 \(g\) 作值迹的第一件外出射解。沿另一壁近圈开片，有
\[
 |\mathcal P g_1|\le |g_2|+ B +\sup|U_1^{\rm ph}|.
\]
这是先从公共外域取极限，再减去第一件真实总场。只在近圈固定领中取上确界。

设 \(a>0\) 与 \(\delta\) 暂时无关。对 \(\rho\in(a,2a)\) 取
\(\psi(s,\rho)=\sum_{\ell=0}^m b_\ell(s) f_\ell(\rho/a)\)，其中 \(f_\ell\in C_c^\infty(1,2)\)。用 \(ds\,d\rho\) 配对，记 \(T_a b\) 为 \(\mathcal P\) 在这张片上观测的转置作用于 \(\psi\)，输出对第一壁 \(dS\) 配对。于是
\[
 |\langle g_1,T_ab\rangle|
 \le C\|b\|_\infty\left((1+B)a+ E_\delta+
           {\bf1}_{a\le\delta} H_\delta\right).                     \tag{4}
\]
关键是最后一项在 \(a\le\delta\) 时也可用 \(a^{-m-1}\delta^{m+1}H_\delta\) 控制。

按[缩放稿](scale-215.md)，固定 \(f_\ell\) 可使
\[
 \big(a^j\partial_u^j T_a b(s,0)\big)_{j=0}^m=(D+R_a)b,\qquad
 \|R_a b\|_{C^p}\le C_p\sqrt a\,\|b\|_{C^{p+1}} ,                   \tag{5}
\]
其中 \(D(s)\) 光滑逐点可逆，并有
\[
 \|T_a b\|_\infty+a^{m+1}\|\partial_u^{m+1} T_ab\|_{\infty,\rm collar}
                  \le C\|b\|_{C^{m+1}} .                           \tag{6}
\]
式 (5) 的导数代价为固定一阶，对下文取决于频率的尺度很重要。

## 3　按弧长频率选尺度，保留端点幂次

令
\[
 \mu_j(s)=\int_{-\delta}^{\delta}g_1(s,u)J(s,u)\frac{u^j}{j!}\,du,
 \quad
 Y=E_\delta+\delta^{m+1}H_\delta,\quad
 M_P=\max_{j,\mathrm{圈}}\sup_{n\in\mathbb Z}
                  \langle n\rangle^{-P}|\widehat\mu_j(n)| ,
\]
这里 \(0\le j\le m,\ \langle n\rangle=1+|n|\)，每圈用自身长度归一频率。\(M_P\) 对单个试验场有限，但不能预设有一致界。Fourier 级数给
\(|\langle\mu,v\rangle|\le C_P M_P\|v\|_{C^{P+2}}\)。在 \(V_{1,\delta}\) 将 \(T_ab\) 沿 \(u\) 作 \(m\) 阶 Taylor 展开，用 (4)–(6) 得
\[
 \left|\sum_j\langle \mu_j,a^{-j}[(D+R_a)b]_j\rangle\right|
       \le C\|b\|_{C^{m+1}}\{(1+B)a+a^{-m-1}Y\}.                    \tag{7}
\]
即使 \(a<\delta\) 也成立，因为整个固定领上都有 (6)，Taylor 余项上界虽大，仍保留 \(\delta^{m+1}H_\delta\)。

对单个圈、一个行指标和频率 \(n\)，令 \(v_n\) 为取该 Fourier 系数用的指数向量。记 \(A_a=\operatorname{diag}(a^j)\)。取整数 \(L>2m\) 并置
\[
 b=D^{-1}\sum_{\ell=0}^{L-1}(-R_aD^{-1})^\ell A_av_n,\qquad
 \sigma=L/2-m>0.
\]
由 (5) 有
\[
 \|b\|_{C^{m+1}}\le C\langle n\rangle^{m+1+L},\quad
 \|A_a^{-1}(D+R_a)b-v_n\|_{C^{P+2}}
       \le C_P a^\sigma\langle n\rangle^{P+2+L}.
\]
这里先做固定次合成，再取 \(P\)，单次导数损失不随 \(P\) 增长。

取 \(Q\sigma>2+L\)，整数 \(P\ge m+1+L+Q(m+1)\)，令
\(a=\lambda\langle n\rangle^{-Q}\)。把 (7) 和上式合并，除以 \(\langle n\rangle^P\) 取上确界得
\[
 M_P\le C_P\{\lambda(1+B)+\lambda^{-m-1}Y+\lambda^\sigma M_P\}.
\]
取 \(\lambda>0\) 充分小，最后一项可吸收。再将固定光滑测试沿 \(u\) 在带内展开，带外用一致界，得
\[
 |\langle g_1,h\rangle|\le C\|h\|_{C^{P+m+2}}
            \{\lambda(1+B)+\lambda^{-m-1}Y\}.
\]
另一件同理。按第 214 轮 §4 用出射 Green 法导及远球测试，减小 \(\lambda\) 即得 (2)。固定一个有差距的读数，先选 \(\eta\)，再令 \(E_\delta\) 足够小即得 (3)。

**为何需要按频率选尺度。** 若只在 \(a=\delta^\beta\) 上做有限次逐阶校正，余项是 \((\delta/a)^{m+1}H_\delta\)，通常会丢一个小的幂。这里将横向各矩视作未知的一维分布，以频率负权吸收误差，才可在 (3) 保留完整指数。若任一交圈达到 (1) 的低阶共振，以上矩阵不能在该阶直接求逆，仍可降低 \(m\)。
