# 第 357 轮　固定波数下两张原壁的远幅谱尾律

[夹层能量](energy-181.md) · [两行读数](energy-354.md) · [两种原件共轭](twice-356.md) · [第 32 轮的变波数谱支](../audit-20261212/round-thirty-two-spectrum.md)

## 1　以两件原始散射算子陈述

固定原题任意严格嵌套 \(I\Subset O\) 和任意 \(k>0\)。取面积元 \(dS\)，本篇用第二位线性的内积
\(\langle h,g\rangle=\int_{S^2}\bar h g\,dS\)。记
\[
 F_D a(\omega)=\int_{S^2} A_D(\omega,\theta)a(\theta)\,dS_\theta,
 \quad S_D=1+cF_D,\quad c=\frac{ik}{2\pi},\quad
 \mathcal B=F_I-F_O .
\]
取 \(\mathcal B\) 的非零奇异值按降序排列，计重，令 \(Z_j\) 为对应的接收侧单位正交奇异向量。若同一重数块跨过截断序号，块内任取正交归一基。写 \(P_M\) 为前 \(M\) 个 \(Z_j\) 的复正交投影。下面会证明有无穷多个非零奇异值。

假设仅一束实单位方向 \(d\) 的全复远幅相同，记 \(A=A_O(\cdot,d)=A_I(\cdot,d)\)，夹层 \(O\setminus\bar I\) 在 \(k^2\) 的实 Dirichlet 重数为 \(m\)。定义两个线性读数
\[
      \mathcal J g=\left(g(-d),\ g(d)-c\langle A,g\rangle\right).
\]
**每个** \(Z_j\) 都在 \(\ker\mathcal J\) 中。更进一步，对任意固定 \(s>1\)，有 \(\epsilon_M\to0\) 使
\[
    M\|(1-P_M)g\|_2^2
       \ \ge\ 4\pi|\mathcal J g|^2-\epsilon_M\|g\|_{H^s(S^2)}^2
                  \qquad(g\in H^s(S^2)).                              \tag{1}
\]
若 \(m=2\)，则右侧误差可以取双向，即
\[
   \boxed{\quad M(1-P_M)\ \longrightarrow\ 4\pi\mathcal J^*\mathcal J
                \quad\text{于 }\mathcal L(H^s(S^2),H^{-s}(S^2)).\quad} \tag{2}
\]
右端由球面面积配对解释，二次型为 \(4\pi|\mathcal J g|^2\)。不主张在 \(L^2\to L^2\) 上收敛。

特别地，令
\[
    C_*=\frac{k^2}{\pi}\big(|A(-d)|^2+|A(d)|^2\big)>0 .
\]
则任意重数下
\[
  \liminf_{M\to\infty} M\left(
        \frac{k^2}{4\pi^2}\|A\|_2^2-\sum_{j\le M}|Z_j(d)|^2
                    \right)\ \ge\ C_* .                               \tag{3}
\]
若 \(m=2\)，此为真正的极限且取等号，并有
\[
     \sum_{j>M}|Z_j(d)|^2\sim C_*/M,\qquad
     \sum_{j\le M}j|Z_j(d)|^2\sim C_*\log M,\qquad Z_j(-d)=0 .            \tag{4}
\]
§7 另给这两个点附近的角分布。这里固定两件和波数，只增加正奇异值的保留数。与第 32 轮在波数趋近内谱点时观察少数谱支不同。定理是对假设同测的必要检验，未证明这种方向一定存在，亦未排除所有方向。以下为项目内纸笔证明。

## 2　从两张壁的一个实相方程到接收侧奇异向量

记 \(\Gamma=\partial O\)，取朝 \(O\) 外的法向。\(T\) 为夹层全部实 Dirichlet 核在 \(\Gamma\) 的法导空间。核限制取法导是单射，由光滑壁上零 Cauchy 数据的唯一延拓即知。夹层连通，因为从 \(I\) 外的夹层点可在 \(I\) 外走到无穷远，首次离开 \(O\) 前进入 \(\Gamma\) 的连通内领。此处使用原题单件连通且外域连通，故光滑边界连通。因此 \(\dim_\mathbb R T=m\)。令
\[
 Y=\{f\in H^{1/2}(\Gamma;\mathbb C):\int_\Gamma f\tau=0\quad(\tau\in T)\}.
\]
对 \(f\in Y\)，取内壁零、外壁为 \(f\) 的夹层解，与核正交后记外壁法导为 \(Lf\)。另记外壁迹 \(f\) 的外域出射解为 \(v_f\)，法导为 \(\Lambda f\)，远幅为 \(B_f\)。后面这个外域问题可对所有 \(H^{1/2}\) 迹使用。令
\[
                  A_0=L-\Re\Lambda,\qquad G=\Im\Lambda ,
\]
其中实虚部先在实迹上取，再作复线性延拓。两者在 \(Y\) 上给出实对称型的复化，配对时模去 \(T_\mathbb C\)。由[第 354 轮 §1](energy-354.md)的通量公式和极化，
\[
         \int_\Gamma \bar f\, Gg=k\langle B_f,B_g\rangle.             \tag{5}
\]
故 \(G\) 严格正定，且为紧型，因外球远幅映射光滑化。这里实对称性使用 \(L,\Lambda\) 的双线性对称性。

由[第 181 轮 §1](energy-181.md)的领内估计（固定 \(k\) 可先缩放，实部极化到复迹），
\[
       \int_\Gamma\bar f A_0 f
             \ge c_1\|f\|_{H^{1/2}}^2-C_1\|f\|_2^2 .
\]
存在 \(t_0>0\) 使
\(\mathfrak a(f,g)=\int\bar f(A_0+t_0G)g\)
为 \(Y\) 上与半阶范数等价的内积。否则取 \(t_j\to+\infty\) 及半阶单位向量使相应二次型至多 \(1/j\)。由上界、下界和 (5)，\(G\) 二次型趋零，取弱极限后由紧性和严格正性知极限为零，遂有 \(L^2\) 强收敛到零，与上述下界矛盾。

暂对 \(B:(Y,\mathfrak a)\to L^2(S^2),\ f\mapsto B_f\) 作奇异分解。它紧且单射，取按降序的奇异值 \(\sigma_j>0\)、实右向量 \(f_j\) 及左向量 \(B_{f_j}/\sigma_j\)。右向量可取实是因为 (5) 及 \(\mathfrak a\) 均来自实型。所对应的实相参数为
\[
 A_0 f_j=\lambda_j G f_j\ \bmod T,\qquad
           \lambda_j=\frac1{k\sigma_j^2}-t_0\longrightarrow+\infty .  \tag{6}
\]

**相位的含义。** 对实迹 \(f_j\)，外域实解 \(\Re(e^{i\theta}v_{f_j})\) 在外壁的值为 \(\cos\theta\,f_j\)，法导为
\(\cos\theta\,\Re\Lambda f_j-\sin\theta\,Gf_j\)。
它能接成在内壁为零的解，当且仅当
\((\cos\theta\, A_0+\sin\theta\,G)f_j=0\bmod T\)。
这是因为可任意补加夹层核以实现 \(T\) 中的法导差。取 \(\tan\theta=-\lambda_j\) 即可。同时 \(\Re(i v_{f_j})\) 在外壁为零。这两份方程只用来构造固定几何的谱，与入射方向无关。

若 \(\Re(e^{i\theta}v_f)\) 能从远区延拓到某件 \(D\) 的整个外域且壁迹为零，则
\[
                      S_D\Theta B_f=-e^{2i\theta}B_f,\qquad
                 \Theta b(\omega)=\overline{b(-\omega)}.             \tag{7}
\]
为核对符号，Herglotz 波 \(H_a=\int e^{ik\omega\cdot x}a(\omega)\,dS\) 的球外首项是
\(\frac{2\pi}{ikr}(e^{ikr}a(\hat x)-e^{-ikr}a(-\hat x))\)。
取 \(a=-ik e^{-i\theta}\Theta B_f/(4\pi)\) 使入射球波系数与该实解一致。减去 \(H_a\) 后只剩出射修正，比较出射系数即得 (7)。这里 \(B_f\) 球面光滑，首项与径向导数展开均可由外球 Green 表示及球面积分的端点分部积分得到，见[第 338 轮 §3](sheets-338.md)。

对 \(O,I\) 分别用 \(\theta=\pi/2\) 和 (6) 所选相位，结合幺正性得
\[
        S_I S_O^* B_{f_j}
           =\frac{\lambda_j+i}{\lambda_j-i}B_{f_j}.
\]
另一方面任意 \(L^2\) 入射密度 \(a\) 给 \(\mathcal B a=B_f\)，其中 \(f\) 是内件总场在外壁的迹。该迹属于 \(Y\)，因它实际解夹层问题。故
\[
  \overline{\operatorname{ran}\mathcal B}
        =\overline{B(Y)}.
\]
右边包含左边已证，反向因每个 \(B_{f_j}\) 的本征值不为 \(1\)，而
\(S_I S_O^*-1=c\,\mathcal B S_O^*\)。
更显式地，令 \(V=S_I S_O^*\)，则
\(\mathcal B\mathcal B^*=|c|^{-2}(V-1)(V^*-1)\)，而 \(V\) 幺正。
所以这些左向量恰给 \(\mathcal B\) 的全部非零接收侧奇异子空间，对应原件奇异值为
\[
                  \frac{4\pi}{k\sqrt{1+\lambda_j^2}} .               \tag{8}
\]
只可能有有限个 \(\lambda_j\le0\)。越过有限前段后，两种降序截断包含相同的完整低序子空间，在边界重数块亦可作相同选择。以下证明均对块内任意复正交选取成立。若仅使用 (6) 的谱，无须作这一有限重排。

## 3　纯平面波给出的两个约束

以下假设方向 \(d\) 真匹配。记 \(q\) 为该单束外件总场在 \(\Gamma\) 上的外法导。由 Rellich、夹层真实零迹和外壁法导一致，\(q,\bar q\in T_\mathbb C\)。两者复线性独立，因为若 \(a q+b\bar q=0\)，则外件总场及其共轭的对应组合有零 Cauchy 数据，在连通外域恒零。远处的两项平面波 \(a e^{ikd\cdot x}+b e^{-ikd\cdot x}\) 不可能随半径衰减，除非 \(a=b=0\)。

对任意光滑复迹 \(f\)，[第 354 轮 (1)](energy-354.md) 的两个外域 Green 配对给
\[
 \frac1{4\pi}\int_\Gamma f q=B_f(-d),\qquad
 \frac1{4\pi}\int_\Gamma f\bar q=B_f(d)-c\langle A,B_f\rangle .        \tag{9}
\]
这里第二个式子取原反线性式的共轭，已按本篇内积次序写出。两式不涉及 \(L\)，故无需预设相容性，由连续性传至全部半阶迹。因此
\[
                  f\in Y\ \Longrightarrow\ \mathcal J B_f=0 .
\]
若 \(m=2\)，两个法导已张成 \(T_\mathbb C\)，上式为充要条件。尤其 (9) 的第二行没有假设反向平面波也匹配。其平滑积分项在 (3) 的严格正常数中起作用。

## 4　从奇异值次序到球谐次数

取 \(a\in O\)，以 \(a\) 为心的一小闭球包含在 \(O\) 中。记
\[
    \mathcal H_L=e^{-ik\omega\cdot a}
       \operatorname{span}\{Y_{\ell n}:0\le\ell\le L,\ |n|\le\ell\},
       \qquad \Pi_L=\operatorname{proj}_{\mathcal H_L}.
\]
球谐以 \(dS\) 正交归一。保留固定相位因子是为了不因移动多极中心而暗改远幅坐标。以下 \(C\) 可依赖固定几何与 \(k\)，不依赖次数、截断和所试函数。对 \(L\ge2\) 有
\[
\begin{aligned}
 \|(1-\Pi_L)B_f\|_\infty
       &\le e^{-L\log L+CL}\|f\|_{H^{1/2}},\\
 g\in\mathcal H_L:\quad B_{f(g)}=g,\qquad
 \|f(g)\|_{H^{1/2}}
       &\le e^{L\log L+CL}\|g\|_2 .                                 \tag{10}
\end{aligned}
\]
第二行在全部外迹空间中给出线性实现，未自动满足 \(Y\)。

第一行把远幅 Green 公式
\[
    B_f(\omega)=\frac1{4\pi}\int_\Gamma
             (f\partial_\nu e^{-ik\omega\cdot x}
                   -e^{-ik\omega\cdot x}\Lambda f)
\]
乘 \(e^{ik\omega\cdot a}\)。以 \(x-a\) 为变量将指数展开至 \(L\) 次，得到角次数至多 \(L\) 的球面多项式。指数余项及所需固定阶空间导数在紧壁上一致为 \(O(e^{-L\log L+CL})\)，由阶乘估计即知。配对用 \(\Lambda:H^{1/2}\to H^{-1/2}\) 有界。加法公式给 \(\|\Pi_L\|_{C\to C}\le L+1\)，吸收此因子即得。

第二行若 \(g=e^{-ik\omega\cdot a}\sum b_{\ell n}Y_{\ell n}\)，取 \(r=|x-a|\)，在 \(a\) 外构造出射解
\[
       v(x)=\sum b_{\ell n}k i^{\ell+1}h_\ell^{(1)}(kr)
                          Y_{\ell n}((x-a)/r).
\]
取 \(f(g)\) 为其外壁迹。用有限式
\[
 h_\ell^{(1)}(t)=(-i)^{\ell+1}\frac{e^{it}}t
     \sum_{p=0}^\ell \frac{i^p(\ell+p)!}{p!(\ell-p)!(2t)^p}
\]
可直接核对径向方程和远幅。壁上 \(kr\) 位于固定正紧区间。用
\((\ell+p)!/(\ell-p)!\le (2\ell)^{2p}\) 和 \(p!\ge(p/e)^p\)，且
\((\ell/p)^p\le e^{\ell/e}\) 对 \(p\ge1\) 成立，得到函数及一阶导数界 \(e^{L\log L+CL}\)。角方向由加法公式及
\(\sum_n|\nabla Y_{\ell n}|^2=\ell(\ell+1)(2\ell+1)/(4\pi)\)
仅损失多项式因子。由此控制 \(C^1\) 迹即足够。

令 \(N=\sqrt M\)。由 (10) 和极小极大原理，
\[
          e^{-N\log N-CN}\le\sigma_M\le e^{-N\log N+CN}.              \tag{11}
\]
上界取 \(L=\lfloor N\rfloor-2\)，用秩至多 \((L+1)^2<M\) 的 \(\Pi_LB\) 逼近。下界取 \(L=\lceil N\rceil+1\)，在 \(\mathcal H_L\) 上要求 \(f(g)\in Y\) 至多加 \(m\) 个复条件，故对充分大的 \(M\) 仍有至少 \(M\) 维实现，商由 (10) 第二行和范数等价控制。此时不要求同测。

取
\[
        L_\pm=\left\lfloor N\pm N/\sqrt{\log N}\right\rfloor,\qquad
        \eta_M=\exp(-c_2 N\sqrt{\log N})
\]
其中 \(c_2>0\) 足够小。令
\(\mathcal V_L=\mathcal H_L\cap\ker\mathcal J\)。由 (10)、(11) 及 §3 有以下两条。

* 任意重数时，若 \(v\in\operatorname{ran}P_M\)，则
\[
           \|(1-\Pi_{L_+})v\|_\infty\le \eta_M\|v\|_2 .                \tag{12}
\]
  事实上由前 \(M\) 个奇异向量展开可取 \(v=B_f\)，其中 \(f\in Y\)，\(\|f\|_{\mathfrak a}\le\sigma_M^{-1}\|v\|_2\)。将此代入 (10) 第一行，\(L_+\log L_+-N\log N=(1+o(1))N\sqrt{\log N}\)。
* 若 \(m=2\)，则对每个 \(h\in\mathcal V_{L_-}\) 有
\[
             \|(1-P_M)h\|_2\le \eta_M\|h\|_2 .                        \tag{13}
\]
  用 (10) 第二行，§3 的反向蕴含保证 \(f(h)\in Y\)。于是左边至多 \(\sigma_{M+1}\|f(h)\|_{\mathfrak a}\)，再用 (11) 及 \(N\log N-L_-\log L_-=(1+o(1))N\sqrt{\log N}\)。有多余夹层核时，不能从这两个读数反推其余相容条件。

## 5　两条读数的 Gram 与算子范数

记 \(\mathcal J_L\) 为 \(\mathcal J\) 在 \(\mathcal H_L\) 上的限制，\(D_L=(L+1)^2/(4\pi)\)。在此有限维空间用 \(L^2\) 内积取伴随。则
\[
           \mathcal J_L\mathcal J_L^*=D_L\,1_2+O(L).                 \tag{14}
\]
两点值的表示元平方范数都为 \(D_L\)，交叉项的模为
\(\left|\sum_{\ell=0}^L(2\ell+1)(-1)^\ell\right|/(4\pi)
=(L+1)/(4\pi)\)，因为两点反足且平移因子模一。第二行另减的表示元为 \(\bar c\Pi_L A\)，其范数一致有界，故额外交叉项至多 \(O(L)\)。特别充分大 \(L\) 时两行独立，\(\mathcal J_L\) 有范数为 \(O(1/L)\) 的右逆
\(\mathcal J_L^*(\mathcal J_L\mathcal J_L^*)^{-1}\)。

对 \(v\in\operatorname{ran}P_M\)，\(\mathcal J v=0\)，故由 (12) 可对 \(\Pi_{L_+}v\) 用上述右逆校正两个读数。得 \(v_+\in\mathcal V_{L_+}\) 使
\[
                 \|v-v_+\|_\infty+\|v-v_+\|_2
                        \le C\eta_M\|v\|_2 .                         \tag{15}
\]
校正项的 \(L^2\) 范数至多 \(C\eta_M\|v\|_2/L_+\)，在球谐空间内转到一致范数只乘 \(\sqrt{D_{L_+}}\)。

对任意 \(s>1\)，在 \(\|g\|_{H^s}\le1\) 上一致有
\[
      \|(1-\Pi_L)g\|_2=O(L^{-s}),\qquad
      \|(1-\Pi_L)g\|_\infty=O(L^{1-s}).
\]
先乘以固定光滑相位 \(e^{ik\omega\cdot a}\)，再用球谐定义的 Sobolev 范数。第二式由加法公式和
\(\sum_{\ell>L}(2\ell+1)(1+\ell(\ell+1))^{-s}=O(L^{2-2s})\)
即得。对 \(L=L_+\) 或 \(L_-\)，正交分解给出
\[
\begin{aligned}
 M\operatorname{dist}_2(g,\mathcal V_L)^2
   &= M\|(1-\Pi_L)g\|_2^2\\
   &\quad+M(\mathcal J\Pi_L g)^*
         (\mathcal J_L\mathcal J_L^*)^{-1}(\mathcal J\Pi_L g)\\
   &=4\pi|\mathcal J g|^2+o(1).                                     \tag{16}
\end{aligned}
\]
余量在该单位球上一致，因为 \(M/D_L\to4\pi,\ ML^{-2s}\to0\) 且两个读数误差都趋零。

取 \(v=P_M g\)，由 (15) 得
\(\operatorname{dist}_2(g,\mathcal V_{L_+})\le\|(1-P_M)g\|_2+C\eta_M\)。
结合 (16) 得 (1)。若 \(m=2\)，令 \(h\) 为 \(g\) 到 \(\mathcal V_{L_-}\) 的正交投影，(13) 给
\(\|(1-P_M)g\|_2\le\operatorname{dist}_2(g,\mathcal V_{L_-})+\eta_M\)。
平方后乘 \(M\) 的误差仍一致为 \(o(1)\)。两个方向合并后，对自伴差型作复极化，即得 (2) 的算子范数结论。

若不限制 \(m\)，(1) 也可反过来检验。若对一指定方向和外件远幅有此式，取任意 \(f\in Y\)，则 \(B_f\) 光滑且
\(\|(1-P_M)B_f\|_2\le\sigma_{M+1}\|f\|_{\mathfrak a}\) 对充分大 \(M\) 成立。因此 \(\mathcal J B_f=0\)，尤其 \(B_f(-d)=0\)。由 (9) 第一行及 \(Y\) 的定义得 \(q\in T_\mathbb C\)，把相应夹层模与外件总场作完整 Cauchy 拼接即得同测。故对全部测试函数使用 (1) 时保留了原问题；只取少数测试函数则是必要条件。

## 6　固定方向的求和公式

取 \(g=A\)。因每个 \(Z_j\) 满足第二个读数，正交性给出精确式
\[
    \frac{k^2}{4\pi^2}\|A\|_2^2-\sum_{j\le M}|Z_j(d)|^2
       =|c|^2\|(1-P_M)A\|_2^2.                                    \tag{17}
\]
光学定理 \(2i\Im A(d)=c\|A\|_2^2\) 给
\(\mathcal J A=(A(-d),\overline{A(d)})\)。这里 \(A\ne0\)，否则 Rellich 迫使纯平面波在整壁上为零，故 \(\Im A(d)>0\)。于是 (1)、(2) 给 (3) 及二重时等号，常数为
\(4\pi |c|^2|\mathcal J A|^2=C_*\)。

在任意重数下，(17) 的差额含有
\(|c|^2\|\operatorname{proj}_{\overline{B(Y)}^\perp}A\|_2^2\)，
故不能无条件把它写成正奇异向量的尾和。若 \(m=2\)，(2) 先对光滑 \(g\) 给 \(\|(1-P_M)g\|_2\to0\)，再由稠密性对全部 \(L^2\) 成立。此时 (17) 恰为
\(R_M=\sum_{j>M}|Z_j(d)|^2\)，且 \(R_M\sim C_*/M\)。由
\[
    \sum_{j=1}^M j|Z_j(d)|^2=\sum_{j=0}^{M-1}R_j-MR_M
\]
即得 (4)。特别 \(d\) 点有无限多个非零读数，而 \(-d\) 点每项精确为零。此区别依赖 (9) 中的平滑校正，若把两行同时替换成点值消失，会丢失 (17)。

## 7　两个方向附近的局部角分布

记
\[
     H_M(e)=\frac{4\pi}{M}\sum_{j=1}^M |Z_j(e)|^2,\qquad e\in S^2.
\]
若实方向 \(e_M\) 满足
\(\sqrt M\,\angle(e_M,u)\to r\in[0,\infty)\)，其中 \(u=d\) 或 \(-d\)，则
\[
       \limsup_{M\to\infty}H_M(e_M)
             \le 1-\left(\frac{2J_1(r)}r\right)^2 .                  \tag{18}
\]
\(J_1\) 为一阶第一类 Bessel 函数，括号在零处取值 \(1\)。若两个角度都一致远离零，上界为 \(1\)。若 \(m=2\)，两种情形均有极限且等于相应上界。这里 \(H_M\) 含除以 \(M\) 的归一，故两点在 (18) 中同为零并不与 (4) 的非对称性冲突。

对有限维光滑子空间 \(V\)，以 \(E_V(e)\) 表示单位球上点值模的上确界。它的平方为任一正交归一基的点值模方和。由 (15)，
\[
 E_{\operatorname{ran}P_M}(e)
       \le (1+C\eta_M)E_{\mathcal V_{L_+}}(e)+C\eta_M.
\]
反向在 \(m=2\) 时，对 \(\mathcal V_{L_-}\) 中任一单位向量 \(h\)，由 (13) 及 (12)
\[
 \|h-P_Mh\|_\infty
    \le\sqrt{D_{L_+}}\|h-P_Mh\|_2+\|(1-\Pi_{L_+})P_Mh\|_\infty
    \le C N\eta_M ,
\]
因为 \(h\in\mathcal H_{L_+}\)。故
\(E_{\operatorname{ran}P_M}\ge E_{\mathcal V_{L_-}}-CN\eta_M\)。

用球谐加法公式写 \(\mathcal H_L\) 的再生核
\[
 K_L(x,e)=e^{-ik(x-e)\cdot a}
       \sum_{\ell=0}^L\frac{2\ell+1}{4\pi}\,\mathrm P_\ell(x\cdot e),
\]
其中 \(\mathrm P_\ell\) 为 Legendre 多项式。向 \(\ker\mathcal J_L\) 正交投影给
\[
\begin{aligned}
 E_{\mathcal V_L}(e)^2
     &=D_L-(\mathcal J K_L(\cdot,e))^*
                  (\mathcal J_L\mathcal J_L^*)^{-1}\mathcal J K_L(\cdot,e),\\
 \frac{E_{\mathcal V_L}(e)^2}{D_L}
     &=1-\sum_{u=\pm d}\left|\frac{K_L(u,e)}{D_L}\right|^2+O(1/L).
\end{aligned}
\]
第二行用 (14)、\(|K_L(u,e)|\le D_L\) 和读数中平滑项至多
\(|c|\,\|A\|_2\sqrt{D_L}\)。误差对 \(e\) 一致。

当 \(t=u\cdot e\) 远离 \(1\)，用三项递推望远相消得
\[
   \sum_{\ell=0}^L(2\ell+1)\mathrm P_\ell(t)
        =(L+1)\frac{\mathrm P_{L+1}(t)-\mathrm P_L(t)}{t-1}.
\]
由加法公式 \(|\mathrm P_\ell(t)|\le1\)，故此项除以 \((L+1)^2\) 趋零。若 \(L=L_\pm\)，\(\alpha=\angle(u,e_M)\) 满足 \(L\alpha\to r\)，则
\[
 \mathrm P_\ell(\cos\alpha)=\sum_{j=0}^{\ell}
     \frac{(-1)^j(\ell+j)!}{(\ell-j)!(j!)^2}\sin^{2j}(\alpha/2).
\]
此式由 Rodrigues 公式在 \(1\) 展开得到。对 \(\ell\le L\)，各项绝对值有统一可和上界 \(C^{2j}/(j!)^2\)。若 \(\ell/L\to x\in[0,1]\)，逐项极限之和为 \(J_0(rx)\)，包括 \(x=0\)。由紧性，\(\mathrm P_\ell(\cos\alpha)-J_0(r\ell/L)\) 对 \(\ell\le L\) 一致趋零。故归一化球谐和趋向
\[
         2\int_0^1 x J_0(rx)\,dx=2J_1(r)/r ,
\]
最后等式可逐项积分幂级数。相位模一，另一反足点远离，且 \(4\pi D_{L_\pm}/M\to1\)。代回点值上、下界即证 (18)。

这一角分布只检验固定对的高序奇异子空间。单次测量本身不提供两个完整散射算子。上述论证没有把谱尾条件化为任意固定几何上都能违反的不等式，也没有给出满足它们的真实同测对。
