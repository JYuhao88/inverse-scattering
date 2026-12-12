# 第十三轮　共振球两极的外侧射线证书

[小孔响应圆](round-thirteen-window.md) · [无零路径判据](round-thirteen-shield.md) · [整数核验脚本](../../experiments/certify_window_axis_integer.py) · [DevCloud 输出](../../experiments/devcloud/20261212T102640Z-b57f9dfc/run.log)

取单位球，\(k=\pi\)，小孔中心 \(y\in S^2\)，指定入射 \(d=\sigma y,\ \sigma=\pm1\)。以 \(r\) 为半径，\(\eta=\widehat x\cdot y\)，\(F(r,\eta)\) 为球的声软总场，\(P(r,\eta)\) 为球面 \(y\) 处单位点质量的外域出射 Dirichlet 提升。按 \(e^{ikr}/r\) 归一化远场，记
\[
 q=F_r(1,1),\qquad M=\int_{S^2}|P^\infty|^2,\qquad
 S(r)=kM|F(r,1)|^2-\operatorname{Im}(\overline{F(r,1)}P(r,1)q).
\]
在响应圆 \(kM|c|^2=\operatorname{Im}(c\overline q)\) 上，\(F+cP=0\) 必须满足相应的 \(S=0\)。这一步没有除以 \(F\) 或 \(P\)。

## 1　结论与绕行

外段实际可直接控制雅可比行列式。置 \(x=1/r\)，偏导数用相应下标。对整个 \(r\ge23/20\)，在 \(\eta=1\) 上有
\[
      \boxed{\sigma W>0},\qquad
 W=\operatorname{Im}\big[
   (F_xP-FP_x)\overline{(F_\eta P-FP_\eta)}\big].
 \tag{J}
\]
因此 \(F,P\) 不会同时为零。对任意复数 \(c\)，若轴上确有 \(F+cP=0\)，则 \(P\ne0\) 且
\[
 \operatorname{Im}\left[\partial_r(F/P)
           \overline{\partial_\eta(F/P)}\right]=-\frac{x^2 W}{|P|^4}\ne0 .
\]
轴对称且空间变量解析，横向半径的局部级数只含偶次项，故场对 \(\eta\) 解析到端点且可延拓过端点。实逆函数定理使 \(F/P=-c\) 在 \((r,\eta)\) 中的该解孤立。任一有限闭径段上的零点只有有限个，否则会有聚点。逐个取 \(\eta\le1\) 一侧的小半圆即可绕行。这里只处理 \(r\ge23/20\)，近壁段用 \(S\) 另行核验。这次外段证明不需统计 \(S\) 的零点或证明单调性。

## 2　有限多项式与归一化

以 \(j_\ell,h_\ell\) 分别记球贝塞尔和第一类出射球 Hankel 函数。令
\[
 C_\ell=\frac{(2\ell-1)!!}{k^\ell},\quad C_0=1,\qquad
 Z_\ell(x)=\sum_{m=0}^{\ell} z_m x^m,\quad
 z_\ell=1,\quad z_{m-1}=\frac{-2imk}{(\ell+m)(\ell-m+1)}z_m .
\]
由有限公式
\[
 h_\ell(t)=\frac{(-i)^{\ell+1} e^{it}}t
     \sum_{m=0}^\ell\frac{(\ell+m)!}{2^m m!(\ell-m)!}(i/t)^m
\]
及 \(e^{ik}=-1\) 可得
\[
 h_\ell(k)=i C_\ell Z_\ell(1)/k,\qquad
 j_\ell(k)=-C_\ell\operatorname{Im}Z_\ell(1)/k,\qquad
 \frac{h_\ell(kr)}{h_\ell(k)}
       =e^{ik(r-1)}x\frac{Z_\ell(x)}{Z_\ell(1)}.
 \tag{1}
\]
平面波的 Legendre 展开系数为 \((2\ell+1)(i\sigma)^\ell j_\ell(kr)\)。从中减去边界系数乘 (1) 的出射比值得 \(F\)。点质量由球谐加法定理的系数为 \((2\ell+1)/(4\pi)\)，乘同一出射比值得 \(P\)。Legendre 多项式在 \(1\) 的取值为一，导数为 \(m_\ell=\ell(\ell+1)/2\)。球贝塞尔 Wronskian 和远场正交性分别给
\[
 q=\sum_{\ell\ge0}(2\ell+1)(i\sigma)^\ell\frac{-i}{k h_\ell(k)},\qquad
 kM=\sum_{\ell\ge0}\frac{2\ell+1}{4\pi k |h_\ell(k)|^2}.
\]

令 \(w_\ell=(2\ell+1)/Z_\ell(1)\)，第一省略次数 \(N=510,\ L=31\)。实际形成四个多项式和两个常数
\[
\begin{aligned}
 A(x)&=\sum_{\ell<N}w_\ell Z_\ell(x), &
 A_e(x)&=\sum_{\ell<N}m_\ell w_\ell Z_\ell(x),\\
 B(x)&=\sum_{\ell<L}(i\sigma)^\ell w_\ell j_\ell(k) Z_\ell(x),&
 B_e(x)&=\sum_{\ell<L}m_\ell(i\sigma)^\ell w_\ell j_\ell(k) Z_\ell(x),\\
 q_0&=-\sum_{\ell<L}(i\sigma)^\ell w_\ell/C_\ell,&
 K_0&=\sum_{\ell<L}\frac{2\ell+1}{4 C_\ell^2 |Z_\ell(1)|^2}.
\end{aligned}
\]
最后一式已代入 \(k=\pi\)。各和从 \(\ell=0\) 开始，\(C_{\ell+1}=(2\ell+1)C_\ell/k\)。

## 3　省略项的统一控制

有 \(|Z_\ell(1)|\ge1\)。事实上 \(\rho=|t h_\ell(t)|^2=\sum_{m=0}^\ell c_m t^{-2m}\) 的常数项为一。由径向方程
\[
 \rho'''+4(1-\ell(\ell+1)/t^2)\rho'
       +4\ell(\ell+1)\rho/t^3=0,\quad
 c_{m+1}=\frac{(2m+1)(\ell(\ell+1)-m(m+1))}{2(m+1)}c_m
\]
知各项非负。最高次项系数为 \(((2\ell-1)!!)^2\)，在 \(t=k\) 即给上述不等式。

取 \(b=20/23\)。由降阶系数递推中的 \(2m/(\ell+m)\le1\) 得
\[
 |z_{\ell-j}|\le k^j/j!,\qquad
 |Z_\ell(x)|\le b^\ell e^{k/b},\qquad
 |Z_\ell'(x)|\le \ell b^{\ell-1}e^{k/b}
          \quad(0\le x\le b).
\]
由第 5 节的有理数估计 \(e^{k/b}<38\)。故 \(A,A_e,A'\) 中每个省略项均不超过 \(130(\ell+1)^3 b^\ell\)，三者分别用同一个余量
\[
 E_P=\frac{130(N+1)^3 b^N}{1-b((N+2)/(N+1))^3}
                <1.54\cdot10^{-20}.
\]
对平面波系数，由 Legendre 积分公式分部积分 \(\ell\) 次，取指数模为一，得到 \(|j_\ell(k)|\le k^\ell/(2\ell+1)!!\)。于是 \(B,B_e,B',q_0,K_0\) 的每个省略项均不超过 \(100(\ell+1)^3/C_\ell\)。这里 \(C_L>1\) 且
\[
 4((L+2)/(L+1))^3/(2L+1)<1/8 .
\]
相邻项界的比值小于 \(1/8\)，取每一项级数的统一余量
\[
                  E_F=120(L+1)^3/C_L<5.70\cdot10^{-21}.
\]
所有角导数在 \(r>1\) 的紧区间上由球谐系数指数衰减及 Legendre 导数的多项式增长保证逐项可导。

## 4　消去快速振荡的径向相位

以下先暂以 \(A,A_e,B,B_e\) 表示第 2 节定义的**不截断**级数。把 \(F,P\) 同时除以 \(e^{ik(r-1)}\)，再将 \(P\) 乘 \(4k\)。这把 (J) 中的 \(W\) 乘以 \((4k)^2\)，因为反对称积会抵消公共相位的导数。变换后的场在轴上的值与导数为
\[
       F=a-xB,\quad F_\eta=i\sigma k a/x-xB_e,\qquad
       P=xA,\quad P_\eta=xA_e ,
\]
其中正极 \(a=-1\)，负极 \(a=-e^{-2ik/x}\)。令正极 \(\delta=0\)，负极 \(\delta=1\)。用一撇表示 \(d/dx\)，定义
\[
 \begin{aligned}
 U&=-A-xA', & V&=i\sigma k A-x A_e,\\
 U_0&=x^2(BA'-AB'),& T_0&=BA_e-AB_e,\qquad V_0=x^2 T_0.
 \end{aligned}
\]
两个反对称积分别成为
\[
             a(U+2i\delta k A/x)+U_0,\qquad aV+V_0.
\]
第一个乘以第二个的共轭后，唯一的 \(1/x\) 奇异项是实数，不影响虚部。完整结果为
\[
 \begin{aligned}
 (4k)^2 W &= Q+\operatorname{Im}(a R),\\
 Q&=\operatorname{Im}\big(U\overline V+U_0\overline{V_0}
                                  -2i\delta k A\overline{A_e}\big),\\
 R&=U\overline{V_0}-V\overline{U_0}
                                  +2i\delta k x A\overline{T_0}.
 \end{aligned}
 \tag{2}
\]
正极只需 \(Q-\operatorname{Im}R>0\)。负极只需 \(-Q>|R|\)，无须再计算振荡因子 \(a\)。

## 5　用精确有理数构造三个多项式

令 \(h=10^{100}\)，取整数

~~~text
K=31415926535897932384626433832795028841971693993751058209749445923078164062862089986280348253421170679
~~~

则 \(K<h\pi<K+1\)。可用 \(n=5,239\) 的交错和
\[
 a_n=\sum_{j=0}^{80}\frac{(-1)^j}{(2j+1)n^{2j+1}},
 \quad a_n-\frac1{163n^{163}}<\arctan(1/n)<a_n
\]
代入 \(16\arctan(1/5)-4\arctan(1/239)\) 直接比较整数。第 3 节用的 \(e^{k/b}<38\) 也可用 \(t=(22/7)/b\) 代入 \(\sum_{j=0}^{30}t^j/j!+2t^{31}/31!<38\) 核对。以下全用有理数，取 \(k_0=K/h\)。

第 2 节的 \(Z_\ell\) 改用
\[
 t_\ell=h,\qquad
 t_{m-1}=\left\lfloor
 \frac{2mK t_m}{h(\ell+m)(\ell-m+1)}\right\rfloor,\qquad
 \widetilde Z_\ell(x)=\sum_{m=0}^\ell i^{m-\ell}t_m x^m/h.
\]
记 \(\lfloor\cdot\rfloor_h\) 对各系数的实部和虚部分别向下取到 \(1/h\) 的整数倍，负数也向下。先形成以下两组系数，分别用 510 和 31 个模态
\[
 \begin{aligned}
 \widetilde A_\ell&=\left\lfloor(2\ell+1)\widetilde Z_\ell(x)/
                                    \widetilde Z_\ell(1)\right\rfloor_h,\\
 \widetilde j_\ell&=-(2\ell-1)!!\,\operatorname{Im}\widetilde Z_\ell(1)/
                                    k_0^{\ell+1},\\
 \widetilde B_\ell&=\left\lfloor(i\sigma)^\ell(2\ell+1)\widetilde j_\ell
                       \widetilde Z_\ell(x)/\widetilde Z_\ell(1)\right\rfloor_h .
 \end{aligned}
\]
特别地，\(\widetilde B_\ell\) 由取整前的商计算。依次求和、乘 \(m_\ell\) 求和、形式求导，得到对应的六个有理多项式。后续代数运算不再取整。

为控制误差，第 \(j\) 次降阶乘子的模不超过 \(4/j\)，以 \(k_0\) 替代 \(k\) 的局部绝对误差不超过 \(55/h\)，因为 \(|z_m|\le e^4<55\)。另加一步向下取整的 \(1/h\)，连续 \(p\) 步的乘子积不超过 \(4^p/p!\)。故各系数误差小于 \(4000/h\)，\(Z_\ell(1)\) 的误差小于 \(3\cdot10^6/h\)，近似分母模大于 \(1/2\)。在 \(\ell\le30\) 时，\(C_\ell\le20^{30}<10^{40}\)，\((k/k_0)^{\ell+1}\) 与一之差小于 \(20/h\)，故 \(|\widetilde j_\ell-j_\ell(k)|<10^{-51}\)。由 \(|j_\ell(k)|\le1\)，取整后的每一个模态、每个多项式系数误差都小于 \(10^{-44}\)。将这些误差至多 \(510^2\) 项相加，再计入不超过 \(130000\) 的导数或角乘子，误差小于 \(10^{-32}\)。连同第 3 节尾项，六个量各自的误差均小于 \(e=2\cdot10^{-20}\)。

为给 (2) 传播误差，可对级数及其近似统一取
\[
 |A|,|A'|,|A_e|<10^6,\qquad |B|,|B'|,|B_e|<30000 .
\]
前面三个上界分别将 \(38(2\ell+1)b^\ell\) 乘以 \(1,\ell/b,m_\ell\) 后求和，最后一个和是 \(38\cdot3b(1+b)/(1-b)^4\)。后面三个分别将 \(38k^\ell b^\ell/\ell!\) 乘以同样因子求和，用到 \((2\ell-1)!!\ge\ell!\)。由此 \(U,V\) 的模界分别是 \(2\cdot10^6,5\cdot10^6\)，误差界为 \(2e,6e\)。\(U_0,V_0,T_0\) 的模界为 \(6\cdot10^{10}\)，误差均小于 \(5\cdot10^{-14}\)。由两项乘积差公式，\(U_0\overline V_0\) 的误差小于 \(0.006\)，其余各项连同显示的倍数误差各小于 \(10^{-5}\)。所以对应的有理多项式满足
\[
              |Q-\widetilde Q|<1/100,\qquad
              |R-\widetilde R|<1/100 .
 \tag{3}
\]

## 6　覆盖整条半射线的整数表

正极构造 \(D_+=\widetilde Q-\operatorname{Im}\widetilde R\)，负极构造
\[
 D_-=-\widetilde Q,\qquad T=(D_--1)^2-(\operatorname{Re}\widetilde R)^2-
                         (\operatorname{Im}\widetilde R)^2.
\]
对每一个 \(p=\sum p_m x^m\) 定义 \(s_j=\sum_{m=0}^j p_m b^m\)。下表列出**每一段包括端点的全部 \(j\)** 对应的 \(\lfloor s_j\rfloor\) 最小、最大值。可直接用以下整数递推复核。对 \(D_+,D_-\) 取 \(H_0=h^4\)，对 \(T\) 取 \(H_0=h^8\)，则 \(a_j=H_0p_j\) 是整数，多项式乘积按系数卷积。
\[
 n_0=a_0,\quad d_0=H_0,\qquad
 n_j=23 n_{j-1}+20^j a_j,\quad d_j=23d_{j-1},\qquad
 \lfloor s_j\rfloor=\lfloor n_j/d_j\rfloor.
\]
例如首项为 \(D_+(0)=k_0|\widetilde A(0)|^2\) 和
\(D_-(0)=k_0(|\widetilde A(0)|^2+2\operatorname{Re}(\widetilde A(0)
\overline{\widetilde A_e(0)}))\)，此时 \(\widetilde R(0)=0\)。

~~~text
D+ degree 1080
D+ 0 0 146 146
D+ 1 4 700 3158
D+ 5 9 4063 8290
D+ 10 19 9527 21229
D+ 20 39 22407 35465
D+ 40 59 35758 38223
D+ 60 79 38264 38574
D+ 80 99 38579 38611
D+ 100 119 38611 38614
D+ 120 149 38614 38615
D+ 150 199 38615 38615
D+ 200 249 38615 38615
D+ 250 299 38615 38615
D+ 300 399 38615 38615
D+ 400 509 38615 38615
D+ 510 799 38615 38615
D+ 800 999 38615 38615
D+ 1000 1080 38615 38615
D- degree 1080
D- 0 0 368 368
D- 1 4 1705 19285
D- 5 9 32452 141587
D- 10 19 185641 893116
D- 20 39 999428 3016607
D- 40 59 3095802 3973513
D- 60 79 3994806 4187694
D- 80 99 4191335 4221022
D- 100 119 4221502 4225167
D- 120 149 4225221 4225641
D- 150 199 4225643 4225654
D- 200 249 4225654 4225654
D- 250 299 4225654 4225654
D- 300 399 4225654 4225654
D- 400 509 4225654 4225654
D- 510 799 4225654 4225654
D- 800 999 4225654 4225654
D- 1000 1080 4225654 4225654
T degree 2160
T 0 0 134736 134736
T 1 4 1116884 45410673
T 5 9 106130236 1323209149
T 10 19 2158406362 49450523953
T 20 39 63776305353 1364560259122
T 40 59 1505497922559 5064494569680
T 60 79 5259647916806 8025104086449
T 80 99 8110790178186 8835698238406
T 100 119 8712131348786 8844083777342
T 120 149 8480689704981 8701194478279
T 150 199 8421482949354 8476927241193
T 200 249 8420095774055 8421369245090
T 250 299 8420080742736 8420094389901
T 300 399 8420080639574 8420080732611
T 400 509 8420080639572 8420080639574
T 510 799 8420080639572 8420080639572
T 800 999 8420080639572 8420080639572
T 1000 1499 8420080639572 8420080639572
T 1500 2160 8420080639572 8420080639572
~~~

最后令 \(u=x/b\in[0,1]\)，对次数 \(n\) 的任一上述多项式，Abel 求和给出
\[
            p(x)=(1-u)\sum_{j=0}^{n-1}s_j u^j+s_n u^n .
\]
右端是所有前缀和的凸组合。于是整段同时有 \(D_+\ge146,\ D_-\ge368,\ T\ge134736\)。第二、三个不等式迫使 \(D_->1+|\widetilde R|\)。计入 (3) 后，正极 \(Q-\operatorname{Im}R>0\)，负极 \(-Q>|R|\)。这就证明了 (J)。

## 7　证据与复跑

主证书在 DevCloud 运行 `20261212T102640Z-b57f9dfc` 通过，退出码为零。[整数核验程序](../../experiments/certify_window_axis_integer.py)按上述整数递推，使用 Python 整数、分数和 FLINT 整数多项式，不调用浮点数学函数。[完整输出](../../experiments/devcloud/20261212T102640Z-b57f9dfc/run.log)与[源码哈希](../../experiments/devcloud/20261212T102640Z-b57f9dfc/source-sha256)均已取回，[校验清单](../../experiments/devcloud/20261212T102640Z-b57f9dfc/SHA256SUMS)覆盖输出、退出码和源码哈希。

~~~sh
python3 experiments/run_remote.py python experiments/certify_window_axis_integer.py
~~~

较早的 [Arb 外向舍入检验](../../experiments/certify_window_axis.py)分别求 \(S\) 与局部雅可比的符号，运行 `20261212T103339Z-6d85aa89` [通过](../../experiments/devcloud/20261212T103339Z-6d85aa89/run.log)。本节整数证书独立覆盖整条半射线，无须调用前一版的根位置、区间数或单调性。

**两次 Danus 文字审稿均退回，均未成为已接受事实。** [第一次审稿](../../experiments/danus/signed-runs/round13-axis/original/verification.json)（验证 `8ae000aae4aa1fbb`）认为 Arb 稿只列通过区间数，没有给出能在文字中核算的逐段界。[第二次审稿](../../experiments/danus/signed-runs/round13-axis/verification.json)（验证 `eb25b1c7de6134b0`）认可球谐展开、余项和归约，指出第 6 节虽然有整数递推和分块极值表，仍未逐项书面导出每一个整数比较。两个脚本的远程执行记录是计算机辅助证据。以上结果没有经过 Lean 内核验证。
