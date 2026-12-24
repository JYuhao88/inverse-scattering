# 第 1426 轮　已有单带精确混束根的换带最优代价

[分带试验](separate-1426.md) · [完整远差的双程衰减](half-1425.md) · [球内矩与纬圈插值](profile-1425.md) · [固定对的正型](n-1381.md) · [真实联合控制根](fold-1419.md)

## 一　固定对上的结论

固定 \(k>0\) 和两件合法严格嵌套障碍物 \(I\Subset O\)，夹层 \(W=O\setminus\bar I\) 连通。写 \(d\) 为指定实单位入射方向，\(t=\omega\cdot d\)，\(\mathcal F=F_I-F_O\)。球面用概率面积 \(d\sigma=dS/(4\pi)\)。有限复测度 \(\lambda\) 对应入射
\[
                  \mathcal H\lambda(x)=\int e^{ik\omega\cdot x}\,d\lambda(\omega).
\]
密度默认相对 \(d\sigma\)。取两个不交的非退化闭区间 \(J_1,J_2\Subset(0,1)\)，下文的带指 \(t\) 落在相应区间的所有方向。设已有真根
\[
        g_*=\delta_d+\mu_*,\qquad \mathcal Fg_*=0,\qquad
        0\ne\mu_*,\quad \operatorname{supp}\mu_*\subset\{t\in J_1\}.
                                                               \tag{1}
\]
允许以下两种重数假设。

* 两件共轴，d 沿轴，\(\mu_*\) 为均匀纬圈的叠加，轴对称夹层 Dirichlet 核复维数恰为二。此时选轴上原点，全篇可限制到轴对称子空间。第二带仍可用任意方位权，因为绕轴平均保留指定原子，且不增 TV 和远差。
* 三维夹层 Dirichlet 核复维数恰为二。此时无需任何旋转对称，\(\mu_*\) 也可有任意方位权。

令 \(J_2=[a,b]\)，在第二带外定义
\[
 X(t)=\frac{2t-a-b}{b-a},\qquad
 \theta(t)=\operatorname{arcosh}|X(t)|,\qquad
 \theta_*=\max_{\omega\in\operatorname{supp}\mu_*}\theta(\omega\cdot d),
 \qquad \theta_+=\theta(1).
\]
记
\[
 m_2(\epsilon)=
 \inf\{\|\mu\|_{\rm TV}:\operatorname{supp}\mu\subset\{t\in J_2\},
                       \ \|\mathcal F(\delta_d+\mu)\|_2\le\epsilon\},\quad
 L=\log(1/\epsilon),\quad D=\log L-\log\log L,\quad h=\frac L{2D}.
\]
则有
\[
             \boxed{\ \log m_2(\epsilon)=\min(\theta_+,\theta_*)h+o(h).\ } \tag{2}
\]
若 \(\mu_*\) 只用有限个纬度，余项为 \(O(h/D)\)。上界只需 \(h+O(h/D)\) 个不同纬度。开带取下确界也相同。常数按固定几何、固定真根和固定角带取。

由于 (2) 的首项严格为正，在已有非零单带根的同一对几何上，另一个带必达不到分带试验所需的 \(\log(1+\|\mu\|_{\rm TV})=o(L/\log L)\)。以下给出最优常数，并处理无限多复权可能在高阶矩中抵消的问题。

## 二　真实反演列与球心移回

令 \(\mathcal A\) 为 [1381 第二节](n-1381.md) 在 O 中的局部同测入射空间，轴对称情形取其轴对称部分。它与相应夹层 Dirichlet 核同构。共轭真实总场得到第二份同测入射
\[
          g_\#=\delta_{-d}+C\mu_*+q\,d\sigma,\qquad
          (C\mu_*)(B)=\overline{\mu_*(-B)},\qquad q\in C^\infty(S^2).
                                                               \tag{3}
\]
确实把内件出射单层的密度共轭而保留出射核，所得出射解与原散射场的共轭之差是光滑角谱的整波，因为入射、出射基本解之差为常数乘 \(\sin(kr)/r\)。将此差以相应符号并入新入射即可恢复共轭总场，两壁仍为零。见 [1422 第一节](cost-1422.md)。两列在北、南极的原子分别为一，另一列在相应极点无原子，故由整波唯一延拓及傅里叶单射，\(\mathcal Hg_*,\mathcal Hg_\#\) 在 O 上独立。由恰二重，它们张成 \(\mathcal A\)。

设 \(g=\delta_d+\mu\) 达到误差要求，\(T=1+\|\mu\|_{\rm TV}\)。下界只需考虑 \(T\le e^{B_0h}\)，其中 \(B_0>\max(\theta_+,\theta_*)+1\) 固定。由 [1425 双程稿第三节 (5)](half-1425.md)，
\[
     \operatorname{dist}_{H^1(O)}(\mathcal Hg,\mathcal A)
                         \le e^{-L/2+C_0 h}.
\]
轴对称情形此处可将最近向量作绕轴平均。选该投影的系数 \(\alpha,\beta\)，记
\[
             \eta=g-\alpha g_*-\beta g_\# .
\]
因基底固定，\(|\alpha|+|\beta|+\|\eta\|_{\rm TV}\le C T\)，且
\(\|\mathcal H\eta\|_{H^1(O)}\le e^{-L/2+C_0 h}\)。

对任意预定的 \(B>0\)，取 \(C_-\) 充分大并置
\[
                    n=\left\lfloor\frac L{2(D+C_-)}\right\rfloor .
\]
则以原坐标的谱计算有
\[
                         \|\Pi_n\eta\|_2\le e^{-Bh},               \tag{4}
\]
其中 \(\Pi_n\) 投影到次数至 n 的球谐，作用在测度上按矩理解。这里原点不要求在 O 中。为说明此点，取 \(B_r(c)\Subset O\)，取固定 R 使 \(B_R(c)\) 覆盖原点的一张固定正半径球。在内球中心 c 展开时，准确的归一相位为
\[
 d\eta_c(\omega)=e^{ik(\omega-d)\cdot c}\,d\eta(\omega),\qquad
 \mathcal H\eta_c(x)=e^{-ikd\cdot c}\mathcal H\eta(c+x).
\]
此变换保持 TV 及北极系数，南极系数乘 \(e^{-2ikd\cdot c}\)。c 不在轴上时 \(\eta_c\) 可以不轴对称，所以此步用全球谐展开。截到 \(M=\lceil2h\rceil\)，在两张同心球上尾项二范数均不超过
\[
              CT e^{-M\log M+C_R M}\le e^{-L+C' h}.
\]
有限和从 \(B_r(c)\) 到 \(B_R(c)\) 的二范数放大至多 \(e^{C_{r,R}M}\)。由正交性只需逐阶比较
\(\int_0^R j_l(ks)^2s^2\,ds\) 与半径 r 的同一积分，见 [1425 壁面稿第二节](profile-1425.md)。故 \(\mathcal H\eta\) 在原点的小球上二范数至多 \(e^{-L/2+C''h}\)。在这个球重新展开原场，逐阶逆权至多 \(e^{n\log n+Cn}\)。因
\[
               n\log n=L/2-(C_-+\log 2+o(1))h ,
\]
可得 (4)。下文均回到原坐标，特别 (3) 的南极系数恰为一。

## 三　复测度的连续一段高阶矩

以下事实用于从有符号甚至复数权重中识别最远支撑。若 \(\nu\) 为 \([0,1]\) 上固定有限复测度且 \(1\in\operatorname{supp}\nu\)，不存在 \(0<u<v,\ c_0>0\) 和趋于无穷的整数子列 n，使沿该列
\[
        \left|\int y^m\,d\nu(y)\right|\le e^{-c_0n}
                  \qquad\hbox{对所有整数 }un\le m\le vn .          \tag{5}
\]

取 \(s<1\) 足够靠近一，使 \(sv>u\)，s 不是测度原子，且
\[
 v[H(s)+(1-s)\log 2]<c_0/2,\qquad
 H(s)=-s\log s-(1-s)\log(1-s).
\]
由于 \(\nu|_{(s,1]}\ne0\)，存在固定多项式 P 使 \(\int_{y>s}P\,d\nu\ne0\)。令 \(p=\lfloor vn\rfloor-\deg P\)。多项式
\[
                    P(y)\sum_{j\ge sp}\binom pj y^j(1-y)^{p-j}
\]
所有次数在 (5) 的范围内。其幂系数绝对值和至多
\(C_P(p+1)\exp(p[H(s)+(1-s)\log 2])\)，由展开各项及 \(s>1/2\) 即得。因此 (5) 迫使积分趋零。二项分布大数律和支配收敛却给非零极限 \(\int_{y>s}P\,d\nu\)，矛盾。

## 四　下界及最远纬度的辨识

令 \(r=e^{\theta_*},\ r_+=e^{\theta_+},\ R=e^{\theta(-1)}\)。因两带都在北半球，
\[
                           R>\max(r,r_+)>1 .
\]
在第二带外写 \(z(t)=\operatorname{sgn}X(t)e^{\theta(t)}\)，则第一类 Chebyshev 多项式满足 \(2T_m(X(t))=z(t)^m+z(t)^{-m}\)。取 (4) 中 \(B>\log R+2\)，使以下总次数至 n 的检验多项式所产生的配对误差趋零。对任一固定球面多项式 Q，令
\[
 \begin{split}
 F_m(Q)&=\int (1-t)Q(\omega)z(t)^m\,d\mu_*(\omega),\\
 G_m(Q)&=\int (1-t)Q(\omega)2T_m(X(t))\,dg_\#(\omega).
 \end{split}
\]
用 \((1-t)Q\,2T_m(X)\) 检验 (4)，因第二带内 \(|T_m|\le1\)，第一带的 \(z^{-m}\) 项有界，而北极项恰消去，得到
\[
           |\alpha F_m(Q)+\beta G_m(Q)|\le C_Q T ,
                     \qquad 0\le m\le n-1-\deg Q .                 \tag{6}
\]
全球面有 \(|G_m(Q)|\le C_Q R^m\)，且
\[
                          G_m(1)/(-R)^m\longrightarrow2 .
\]
这由支配收敛成立，唯一最大增长点是南极，其原子质量一。故在 (6) 取 \(Q=1,m=n-1\) 即得
\[
                        |\beta|R^n\le C(T+|\alpha|r^n).           \tag{7}
\]

现证 \(|\alpha|r^n\le e^{o(n)}T\)，即对任意固定 \(c>0\)，最终 \(|\alpha|r^n<e^{cn}T\)。否则沿子列反向成立。取充分小而固定的 \(\delta>0\)，使 \(\delta\log r<c/2\)。将 (7) 代入 (6)，对整段
\((1-\delta)n\le m\le(1-\delta/2)n\) 及任意固定 Q 都有
\[
    |F_m(Q)|/r^m\le
       C_Q\bigl(e^{-cn+\delta n\log r}+(r/R)^{n-m}\bigr)
                      \le C_Q e^{-c_1 n},                          \tag{8}
\]
其中 \(c_1>0\) 不依赖 Q。

轴对称均匀纬圈情形取 \(Q=1\)，把 \((1-t)d\mu_*\) 经 \(y=|z(t)|/r\) 推至 \([0,1]\)。由于 \(|z|\) 在整个第一带单调单射，且 \(1-t\) 有正下界，所得复测度的支集含一。又因 z 在第一带符号恒定，(8) 即与第三节矛盾。

任意方位权情形，先取固定 \(0<\xi<c_1/2\)。存在固定球面多项式 Q，使 \((1-t)Q\,d\mu_*\) 经 \(|z(t)|\) 推出的测度在 \((re^{-\xi},r]\) 上非零。确实原测度限制到这一带的原像上非零，乘以 \(1-t\) 后仍非零，球面多项式在连续函数中稠密，故可令该区间上的积分非零。设此推前测度的支集最大点为 \(r_Q>re^{-\xi}\)。用 \(r_Q\) 代替 r 缩放到 \([0,1]\)，其支集含一，(8) 的右侧至多再损失 \(e^{\xi n}\)，仍与第三节矛盾。这步避免将方位积分恰为零的非零纬圈权误作没有质量。

由 (7) 遂有 \(|\beta|R^n\le e^{o(n)}T\)。最后直接用 \(2T_n(X)\) 检验 (4)，得
\[
                  |1-\alpha|r_+^n
                      \le C(T+|\alpha|r^n+|\beta|R^n)
                      \le e^{o(n)}T .
\]
因 \(|1-\alpha|+|\alpha|\ge1\)，可得 \(\log T\ge n\min(\theta_+,\theta_*)-o(n)\)。首项为正，故换回 \(\log\|\mu\|_{\rm TV}\) 不影响余项。

若 \(\mu_*\) 只用有限个纬度，最远纬度唯一，可选固定 Q 使该纬度上 \((1-t)Q\) 的积分非零。于是 \(|F_m(Q)|\ge c_2 r^m\) 对所有充分大 m 成立。取固定 \(j\ge1+\deg Q\) 在 (6) 用 \(m=n-j\)，再用 (7)，得到
\[
              c_2|\alpha|r^n
                \le C_Q r^j T+C'_Q(r/R)^j(T+|\alpha|r^n).
\]
先取 j 充分大吸收末项，可将全部 \(e^{o(n)}\) 换成固定常数。因 \(n=h+O(h/D)\)，这给所述更强余项。

## 五　换带插值与全远差上界

取 \(N=\lceil L/(2(D-C_+))\rceil\)，\(C_+\) 充分大。按 [1425 壁面稿 (13)、(14)](profile-1425.md)，在第二带内缩 \(N^{-2}\) 后的 \(N+1\) 个 Chebyshev 极值纬度上作点值插值，记对应的矩保持测度算子为 \(R_N\)。它满足 \(\Pi_N R_N\gamma=\Pi_N\gamma\)。在北极取均匀圈，在非极点以两条相反的子午线复现球面多项式的偶部和奇部。第二带与两极有正距，奇部插值所需的 \(1/\sqrt{1-t_j^2}\) 一致有界。第一带与第二带有正距，内缩使 \(\theta\) 在第一带及北极至多变 \(O(N^{-2})\)。由外推时基多项式的交替符号，逐方向插值再积分，给出
\[
       \|R_N\delta_d\|_{\rm TV}\le C e^{N\theta_+},\qquad
       \|R_N\mu_*\|_{\rm TV}\le C e^{N\theta_*}.
\]
对一般二范数密度 w，仍有 \(\|R_Nw\|_{\rm TV}\le e^{C_1N}\|w\|_2\)。轴对称情形可始终作绕轴平均。

按较小指数取下列两种初值之一，表中 \(\lambda_0\) 是用作误差估计的谱，\(\lambda_{\rm phys}\) 是尚未作最后校正的真实谱。

| \(\lambda_0\) | \(\lambda_{\rm phys}\) |
|---|---|
| \(\delta_d-R_N\delta_d\) | \(\lambda_0\) |
| \(R_N\mu_*-\mu_*\) | \(\lambda_0+g_*=\delta_d+R_N\mu_*\) |

两种情形都满足 \(\Pi_N\lambda_0=0,\ \mathcal F\lambda_{\rm phys}=\mathcal F\lambda_0\)。给出最后校正以明确双程指数。沿用 [1425 双程稿第二节](half-1425.md) 的 \(M=S_I^*\mathcal F,\ S_I=1+2ikF_I\)，以及 \(P=\mathbf 1_{[\epsilon,\infty)}(|M|)\)。由该稿 (2)–(4)，
\[
   \|(PR_N-1)|_{\operatorname{ran}P}\|+\|P\lambda_0\|_2
               \le C e^{L/2-N\log N+C_2N}.
\]
常数 \(C_2\) 已包含 \(\|\lambda_0\|_{\rm TV}\) 的指数增长率，不依赖 \(C_+\)。选 \(C_+\) 足够大，使右侧小于 \(e^{-(C_1+2)N}\)。在 \(\operatorname{ran}P\) 上解 \(PR_Nw=-P\lambda_0\)，则 \(\|R_Nw\|_{\rm TV}\le e^{-N}\)。因 \(P(\lambda_0+R_N w)=0\) 且 \((1-P)w=0\)，
\[
 \begin{split}
 \|\mathcal F(\lambda_{\rm phys}+R_Nw)\|_2
  &=\|M(1-P)(\lambda_0+(R_N-1)w)\|_2\\
  &\le C\sqrt\epsilon\,e^{-N\log N+C_2N}(1+\|w\|_2)\le\epsilon .
 \end{split}
\]
这里 \(\lambda_0\) 和 \((R_N-1)w\) 均消去至 N 阶矩。新增谱只用同一组第二带纬度。由 \(N=h+O(h/D)\) 得 (2) 的上界。

## 六　对联合控制的含义

当 \(\theta_*<\theta_+\)，复现第一带真根的辅助谱比直接抵消北极原子节省了首项代价。即便如此，固定非零真根的最优对数代价仍为 h 的严格正倍数。已有恰二重单带根不能直接充当第二带次指数逼近所需的固定几何。证明没有给出沿几何退化、角带相接或首带谱随精度变化的统一常数，也没有排除尚无此类混束根的几何上存在纯束精确同测。
