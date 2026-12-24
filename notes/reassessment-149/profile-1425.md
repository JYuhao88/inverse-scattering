# 第 1425 轮　固定对上的开片误差与最佳辅助代价

[早期角带代价](cost-1419.md) · [有限半径的阶乘尾](cost-1422.md) · [扩球极限](aperture-1423.md)

## 一　假设与主项

固定 \(k>0,\ d\in S^2\)，用归一球面积 \(d\sigma\)，令
\[
       p_d(X)=e^{ikd\cdot X},\qquad
       \mathcal H\nu(X)=\int_{S^2}e^{ik\omega\cdot X}\,d\nu(\omega).
\]
记 \(\mathcal H g=\mathcal H(g\,d\sigma)\)。固定实球
\(B_r\subset B_R\) 和线性观测 T。应用中，T 把入射送到内件真实总场在外壁开片的值。以下只假设对 \(B_R\) 上所有平方可积的正则 Helmholtz 解 u，有
\[
 \|Tu\|_Y\le C\|u\|_{B_R},\qquad
 \|u\|_{B_r}\le C\|u\|_{B_R}^{1-\alpha}\|Tu\|_Y^\alpha,
                       \qquad 0<\alpha\le1.                         \tag{1}
\]
球上用体积二范数。两球不必同心。常数和球均固定，不依赖精度与入射。尤其此假设不允许另有不可观测的非零有限维核。

取 \(\epsilon\downarrow0\)，写
\[
    L=\log(1/\epsilon),\qquad D=\log L-\log\log L,\qquad N_*=L/D.
\]
则全角辅助密度的最小二范数满足
\[
 \boxed{\displaystyle
  \mathfrak m_2(\epsilon)=
  \min_{\|T(p_d+\mathcal H g)\|_Y\le\epsilon}\|g\|_{L^2(d\sigma)}
     =N_*+O(L/D^2)=\frac{L}{\log L-\log\log L+O(1)}.}              \tag{2}
\]
首项系数为一，与插值指数 \(\alpha\) 无关。若用平方二范数作代价，主项相应为 \(N_*^2\)。

另取纬度轴 \(e\in S^2\)，\(s_0=e\cdot d\)，
\(J=(a,b),\ -1\le a<b\le1\)，
\(\mathcal J=\{\omega:\omega\cdot e\in J\}\)。允许任意复有限测度，不预设轴对称。若 \(s_0\notin[a,b]\)，记
\[
             \theta=\operatorname{arcosh}
                       \left|\frac{2s_0-a-b}{b-a}\right|>0 .
\]
则
\[
 \boxed{\displaystyle
 \mathfrak m_J(\epsilon)=
   \inf_{\substack{\operatorname{supp}\nu\subset\mathcal J\\
                  \|T(p_d+\mathcal H\nu)\|_Y\le\epsilon}}
               \|\nu\|_{\rm TV},\qquad
        \log\mathfrak m_J(\epsilon)=\theta N_*+O(L/D^2).}           \tag{3}
\]
特别 \(e=d\) 时系数为 \(\operatorname{arcosh}((2-a-b)/(b-a))\)，并可仅用有限个均匀纬圈取得上界。若 \(s_0\in[a,b]\)，则 \(\mathfrak m_J(\epsilon)=1+o(1)\)。开带用下确界，不假定最小测度支在开带内部。

以下会同时得到两件事。全角二范数近优的辅助谱在归一后二次质量集中于 d。固定正角隙下，在 \(\log(1+\|\nu\|_{\rm TV})=O(N_*)\) 的任何合格序列中，不同纬度数至少为 \(N_*-O(L/D^2)\)；与 (3) 的上界可同时给出 \(N_*+O(L/D^2)\) 个不同纬度。

## 二　插值损失只需付指数阶

以 \(B_r\) 球心 c 为球谐展开中心，取 S 固定使 \(B_R\subset B_S(c)\)。对 \(\lambda=\delta_d+\nu\)，记
\[
      d\tilde\lambda(\omega)=e^{ik(\omega-d)\cdot c}d\lambda(\omega),
        \qquad A=\|\lambda\|_{\rm TV}\le1+\|\nu\|_{\rm TV}.
\]
平移附带的相位不改质量和支集，d 处系数不变。取对 \(d\sigma\) 实正交归一的球谐 \(Y_{nj}\)，\(1\le j\le2n+1\)。记
\[
  a_{nj}=\tilde\lambda(Y_{nj}),\qquad
       w_n(B)=\int_0^B j_n(kr)^2r^2\,dr,\qquad D_n=(2n+1)!! .
\]
这里 \(j_n\) 为球 Bessel 函数。平面波展开及加法定理给
\[
 e^{-ikd\cdot c}\mathcal H\lambda(c+X)
      =\sum_{n,j} a_{nj} i^n j_n(k|X|)Y_{nj}(\hat X),
 \quad \sum_j |a_{nj}|^2\le(2n+1)A^2,\quad
               \sum_j Y_{nj}(d)^2=2n+1.                           \tag{4}
\]
体积二范数平方为 \(4\pi\sum_{n,j}w_n(B)|a_{nj}|^2\)。对每个固定 \(B>0\)，
\[
       w_n(B)=\frac{k^{2n}B^{2n+3}}{(2n+3)D_n^2}
                                   (1+O_B(1/n)).
\]
由 \(j_n(x)=x^n D_n^{-1}(1+O_B(1/n))\) 在固定区间上一致成立即得，这一估计从幂级数余项第一项及以后项的比值直接推出。低阶 \(w_n(B)>0\) 可逐个并入常数。于是对任意次数至 N 的正则球谐波 v，
\[
 \|v\|_{B_R}\le\|v\|_{B_S(c)}\le e^{C(N+1)}\|v\|_{B_r}.
\]
与 (1) 联用，除去非零的 \(\|v\|_{B_R}^{1-\alpha}\) 再取 \(1/\alpha\) 次方，得
\[
                         \|v\|_{B_R}\le e^{C'(N+1)}\|Tv\|_Y .       \tag{5}
\]
所以 (1) 的第二式实际上只需在各有限球谐波空间上成立，甚至直接有 (5) 即可。若对未截断的完整场直接用 (1)，误差会先变成 \(\epsilon^\alpha\)，会丢掉 (2)、(3) 的主系数。

现在写 \(u=\mathcal H\lambda=u_N+u_{>N}\)，按 (4) 截断。用 \(D_n\) 的阶乘增长，任意 \(N\ge2,\ 2\le n\le N\) 有
\[
 \begin{split}
 \|u_{>N}\|_{B_R}&\le A\exp(-N\log N+C N),\\
 \left(\sum_{l\le n,j}|a_{lj}|^2\right)^{1/2}
       &\le \exp(n\log n+C n)\|u_N\|_{B_r}.
 \end{split}                                                       \tag{6}
\]
若 \(\|Tu\|_Y\le\epsilon\)，对 \(u_N\) 使用 (5)，对余尾使用 (1) 的连续性，得
\[
 \left(\sum_{l\le n,j}|a_{lj}|^2\right)^{1/2}
 \le e^{n\log n+C_1 N}
            \big(\epsilon+A e^{-N\log N+C_1 N}\big).               \tag{7}
\]
全部常数只依赖固定问题。

**两个截断的顺序。** 给定任意固定 \(B_0,B_1>0\)，若 \(A\le e^{B_0N_*}\)，可取固定 \(C_+,C_->0\) 使
\[
     N=\left\lceil\frac L{D-C_+}\right\rceil,\qquad
     n=\left\lfloor\frac L{D+C_-}\right\rfloor
\]
时有
\[
          \left(\sum_{l\le n,j}|a_{lj}|^2\right)^{1/2}
                                   \le e^{-B_1N_*}.                \tag{8}
\]
事实上 \(\log N=D+o(1),\log n=D+o(1)\)，
\(N\log N=L+(C_++o(1))N_*\)，
\(n\log n=L-(C_-+o(1))N_*\)。先选 \(C_+>C_1+B_0+2\)，再选 \(C_->C_1+B_1+2\) 即得。两个次数均为 \(N_*+O(L/D^2)\)。特别对球面次数至多 n 的任一复多项式 Q，
\[
                        |\tilde\lambda(Q)|
                     \le e^{-B_1 N_*}\|Q\|_{L^2(d\sigma)} .         \tag{9}
\]

## 三　全角二范数与近优辅助谱

取 \(B_0=1\) 即足以覆盖 \(\|g\|_2\le 2N_*\) 的候选，较大的已满足下界。记 \(d\tilde\nu=\tilde g\,d\sigma\)，\(|\tilde g|=|g|\)。置
\[
 K_n(\omega,d)=\sum_{l=0}^n\sum_{j=1}^{2l+1}Y_{lj}(\omega)Y_{lj}(d)
               =\sum_{l=0}^n(2l+1)P_l(\omega\cdot d),
\]
其中 \(P_l\) 是 Legendre 多项式。由 (4)，\(\|K_n\|_2=n+1\)。式 (8) 给
\[
                 \|\Pi_{\le n}\tilde g+K_n(\cdot,d)\|_2
                         \le e^{-B_1N_*},                           \tag{10}
\]
所以 \(\|g\|_2\ge n+1-e^{-B_1N_*}\)。上界取 \(g=-K_N(\cdot,d)\)，此时在**原点**展开至 N 阶的所有矩都恰为零。用包住 \(B_R\) 的原点球及 (6) 第一式，取 \(C_+\) 足够大使 \(\|Tu\|\le\epsilon\)。这给 (2)。可行集在 Hilbert 空间中闭凸非空，故对每个 \(\epsilon>0\) 存在唯一最小范数密度。

若 \(\|g\|_2/N_*\to1\)，正交分解和 (10) 还给
\[
        \|\tilde g+K_{\lfloor N_*\rfloor}(\cdot,d)\|_2=o(N_*).
\]
因 \(\int(\omega\cdot d)|K_m|^2\,d\sigma=m(m+1)\)，有
\(\int|\omega-d|^2|K_m|^2\,d\sigma=2(m+1)\)。前一公式由
\((2l+1)tP_l=(l+1)P_{l+1}+lP_{l-1}\)
逐项正交积分得到。因此平移的相位也可以去掉，
\[
        \|g+K_{\lfloor N_*\rfloor}(\cdot,d)\|_2=o(N_*),\qquad
                 |g|^2d\sigma/\|g\|_2^2\rightharpoonup\delta_d .     \tag{11}
\]
对于精确最小者，(2)、(10) 还给第一式的误差
\(O(N_*/\sqrt D)\)。这些断言针对优化中的辅助密度，未把归一二次质量收敛当作辅助测度在 TV 中收敛。

## 四　开纬带的任意有限测度

先设 \(s_0\notin[a,b]\)，令
\[
    X(t)=\frac{2t-a-b}{b-a},\qquad
    \Theta=\max_{t=\pm1}\operatorname{arcosh}|X(t)|.
\]
取 \(B_0>\theta+2\)，若 \(A>e^{B_0 N_*}\)，由三角不等式已得所需下界。其余候选取 \(B_1>\Theta+2\)。用第一类 Chebyshev 多项式
\[
                  Q(\omega)=T_n(X(\omega\cdot e)).
\]
在角带上 \(|Q|\le1\)，在全球面上 \(|Q|\le e^{n\Theta}\)，且 \(|Q(d)|=\cosh(n\theta)\)。把它代入 (9)，得到
\[
                  \|\nu\|_{\rm TV}\ge\cosh(n\theta)-e^{-N_*}.       \tag{12}
\]
平移相位在 d 处为一，在角带上模为一，因此此处无须对 \(\nu\) 的方位角分布作任何假设。

另设有一列符合误差要求的测度，\(\log(1+\|\nu\|_{\rm TV})\le B_0N_*\)，这里 \(B_0>0\) 可任意固定。设 \(\Delta=\operatorname{dist}(s_0,[a,b])\)，取 \(B_1>\log(2/\Delta)+2\)。若支集只用了 \(m\le n\) 个不同纬度 \(t_j\)，则取
\[
         Q(\omega)=\prod_{j=1}^m\frac{\omega\cdot e-t_j}{s_0-t_j}.
\]
此时 \(Q(d)=1\)，\(Q|_{\operatorname{supp}\nu}=0\)，全球 \(|Q|\le (2/\Delta)^n\)，与 (9) 矛盾。因此在此预算下不同纬度数至少为 \(N_*-O(L/D^2)\)。这一结论也允许纬度任意密集成簇。

**上界构造。** 取 \(N=\lceil L/(D-C_+)\rceil\)，常数 \(C_+\) 下定。为使支集严格落在开带，置 \(a_N=a+N^{-2},\ b_N=b-N^{-2}\)，用它们替换 \(a,b\) 来定义 \(X_N\) 和 \(\theta_N=\operatorname{arcosh}|X_N(s_0)|=\theta+O(N^{-2})\)。在 \([a_N,b_N]\) 取 \(N+1\) 个不同节点
\[
           t_j=X_N^{-1}(\cos(j\pi/N)),\quad 0\le j\le N ,
\]
记 \(\ell_j\) 为相应的 Lagrange 基多项式。因 \(s_0\) 位于区间外，\(\ell_j(s_0)\) 的符号随 j 交替，而 \(T_N(X_N(t_j))=(-1)^j\)。插值给
\[
                 \sum_j|\ell_j(s_0)|=\cosh(N\theta_N)
                                               \le C e^{N\theta}.  \tag{13}
\]
若 \(d=\pm e\)，令 \(\nu_N=-\sum_j\ell_j(s_0)\sigma_{t_j}\)，其中 \(\sigma_{t_j}\) 为该纬度圈上的均匀概率测度。任一次数至 N 的球面多项式，作纬圈平均后都是次数至 N 的 t 多项式，延伸到极点后仍取原值。故 \(\delta_d+\nu_N\) 的前 N 阶矩全消，且其辅助代价正是 (13) 的左端。

若 d 不是极点，写 \(d=s_0e+\rho_*\xi\)，其中 \(\rho_*=\sqrt{1-s_0^2}\)，\(\xi\perp e\) 为单位向量。令 \(\rho(t)=\sqrt{1-t^2}\)， \(\omega_\pm(t)=te\pm\rho(t)\xi\)。同一个球面多项式在两条子午线上的限制必为
\[
            Q(\omega_\pm(t))=F(t)\pm\rho(t)G(t),\qquad
                         \deg F\le N,\quad\deg G\le N-1.
\]
这是把横向分量的偶次项和奇次项分开，并用 \(\rho^2=1-t^2\) 降次所得。取
\[
 \nu_N=-\sum_{j=0}^N\ell_j(s_0)
       \left(\frac{1+\rho_*/\rho(t_j)}2\delta_{\omega_+(t_j)}
             +\frac{1-\rho_*/\rho(t_j)}2\delta_{\omega_-(t_j)}\right).
                                                                     \tag{14}
\]
对 F、G 分别插值即得 \(\nu_N(Q)=-Q(d)\)。由于 \(\rho(t_j)\ge c/N\)，由 (13) 得
\(\|\nu_N\|_{\rm TV}\le C N e^{N\theta}\)。

两种构造均只用 \(N+1\) 个不同纬度。由原点球上的 (6) 及 (1) 第一式，得到
\[
 \|T(p_d+\mathcal H\nu_N)\|_Y
                 \le C(1+CN e^{N\theta}) e^{-N\log N+CN}.
\]
只要 \(C_+\) 比尾项的指数常数加 \(\theta\) 再大两单位，右端就不超过 \(\epsilon\)。结合 (12) 证明了 (3)。

**零角隙情形。** 若 \(s_0\in[a,b]\)，可在开带内取 \(\omega_i\to d\)，由 (1) 第一式对 \(-\delta_{\omega_i}\) 得 \(\mathfrak m_J(\epsilon)\le1\)。当 d 为极点时也可用趋近该极点的均匀纬圈。下界只需考虑 \(\|\nu\|_{\rm TV}\le1\)。对任意固定 \(B_1>0\)，在 (9) 取 \(Q=1\)，得到 \(\|\nu\|_{\rm TV}\ge1-e^{-B_1N_*}\)。这个论证不要求 d 真在开带内。

## 五　角带二范数与判据的适用范围

若改求支在 \(\mathcal J\) 内的二范数密度，正角隙下其最小代价的下确界 \(\mathfrak m_{2,J}\) 也满足
\[
                  \log \mathfrak m_{2,J}=\theta N_*+O(L/D^2).      \tag{15}
\]
下界由 (3) 及 \(\|g\|_1\le\|g\|_2\)。证明上界只需把离散插值替换为内缩带 \(\mathcal J_N=\{a_N\le\omega\cdot e\le b_N\}\) 上的多项式泛函。对每个固定 t，方位角限制是次数至 N 的三角多项式，任一点值不超过其方位角概率二范数的 \(\sqrt{2N+1}\) 倍。选过 d 的子午线，若 d 为极点则任选。沿上一节的两条半线取半和与半差，再用 \(\rho(t)\ge c/N\)，有
\[
 \|F\|_{L^2([a_N,b_N])}+\|G\|_{L^2([a_N,b_N])}
            \le C N^{3/2}\|Q\|_{L^2(\mathcal J_N,d\sigma)} .
\]
由仿射归一化的 Legendre 正交展开，区间上次数至 N 的多项式最大模不超过其区间二范数的 \(C(N+1)\) 倍。将 (13) 分别用于 F、G，得到
\[
        |Q(d)|\le C N^{5/2}e^{N\theta}\|Q\|_{L^2(\mathcal J_N,d\sigma)}.
\]
对限制到内缩带的球面多项式空间使用 Riesz 表示，取代表元的负共轭并在带外延零，给出所有前 N 阶矩精确抵消的密度，且二范数至多 \(C N^{5/2} e^{N\theta}\)。同一阶乘尾界给出 (15)。

本稿的下界只需连续性和 (5)，上界只需连续性。精度是给定 T 所测的开片误差，若要换成外域远场差，需要另证相应的 (5) 和连续性，不能直接代换。对具体固定障碍物对，还必须独立验证 (1) 或 (5)。单凭全域观测的单射性，不能推出任何预设的有限阶指数下界。尤其若存在非零正则入射使 T 为零，(1) 已因内球唯一延拓而失败。这些代价公式不判定原题的一般唯一性。

## 六　近优谱在角尺度 \(1/N_*\) 的极限

式 (11) 还能识别主瓣外的全部归一质量。在 d 的切平面上用指数映射，\(\eta\in T_dS^2\simeq\mathbb R^2\)，\(r=|\eta|\)，写 \(m=\lfloor N_*\rfloor\)。对任意全角二范数近优序列，
\[
 F_m(\eta)=\mathbf1_{r<\pi m}
       \left(\frac{\sin(r/m)}{r/m}\right)^{1/2}
                     \frac{g(\exp_d(\eta/m))}{m^2}
 \quad\longrightarrow\quad -\frac{2J_1(r)}r
                    \quad\text{强收敛于 } L^2(\mathbb R^2,d\eta/(4\pi)).
                                                                     \tag{16}
\]
原点按连续值解释，\(J_1\) 是第一类普通 Bessel 函数。确实，此变换的二范数等于原球面二范数除以 m，故只须对 \(-K_m\) 验证。对有界 r，利用
\[
 P_l(\cos(r/m))=\frac1\pi\int_0^\pi
       \big(\cos(r/m)+i\sin(r/m)\cos\phi\big)^l\,d\phi
                  =J_0(rl/m)+O(1/m)
\]
对 \(0\le l\le m\) 一致，得 \(m^{-2}K_m\) 局部一致趋于
\(\int_0^1 2tJ_0(rt)\,dt=2J_1(r)/r\)。这里积分表达也可由对 l 求幂级数并积分得到 Legendre 生成函数。极限函数是平面单位圆盘归一面积的 Fourier 变换，按核 \(e^{i\eta\cdot x}\) 的 Plancherel 公式，其在 \(d\eta/(4\pi)\) 下二范数恰为一。变换后的核范数为 \((m+1)/m\to1\)，局部一致收敛与总范数收敛给出全平面强收敛。

以上估计在 (1) 两球与常数可统一选取时也对观测族统一。特别可接到[实壁开片的三维反向估计](patch-1425.md)。角带和指定方向保持固定。
