# 第二十七轮　从两壁有限阶导数恢复入射指数的实正交空间

[本轮结论](round-twenty-seven.md) · [早期四维校准](round-three-gap.md) · [奇词通量](round-five-words.md) · [相邻两阶采样](round-twenty-seven-phase.md)

[Danus 事实 2053342eab4439f9](../../experiments/danus/signed-runs/round27-filter/2053342eab4439f9.md) · [审稿](../../experiments/danus/signed-runs/round27-filter/verification.json)

**新问题。** 上轮同阶微分的相对集中可以是可延拓性自动造成的。即使所有平移和一阶旋转混合迹都满秩，能否直接从有限阶壁面数据读出一个平面或一条直线，区分实方向与复指数？以下给出肯定答案。没有证明这组数据永远读不出平面。

## 1　假设与结论

取 \(k>0\)，光滑有界非空连通三维实体 \(I,O\)，各自外域连通，\(\bar I\subset O\)，夹层 \(Q=O\setminus\bar I\) 连通。任取夹层 \(k^2\) 处两个线性无关的实 Dirichlet 模态 \(w_1,w_2\)，不限总重数。两壁均取各自实体外法向。记 \(q_j=\partial_\nu w_j\) 为外壁 \(\Gamma\) 上的迹，\(F_j=S^+q_j\) 为外壁出射单层势在 \(O\) 内的限制，取行 \(F=(F_1,F_2),\, b=(b_1,b_2)\)，
\[
 b_j(\omega)=-\frac1{4\pi}\int_\Gamma e^{-ik\omega\cdot x}q_j(x)\,dS_x .
\]
只假设有一组
\[
 Fc=e^{ikz\cdot x},\quad z\cdot z=1,\quad
 z=X+iY,\quad c=\alpha+i\beta,\quad J=[\alpha,\beta],\quad \delta=\det J .
\]
点积复双线性。若 \(z\) 实，单层跳跃给出同一束入射的真实匹配。一般复 \(z\) 只是辅助指数。由[两相独立性](round-five-words.md)，\(\delta\ne0,\ A=bc\ne0\)，而 \(|X|^2=1+|Y|^2,\ X\perp Y\)。

由 \(b\) 选定有限表，不需预先输入 \(z,c\)。每个正整数 \(N\) 得到若干实对称二阶矩阵 \(D(v)\)，对 \(v\in\mathbb R^3\) 是齐次多项式。两列 \(b_j\) 独立时次数八，相关时次数四。对每个 \(N\) 都有
\[
  v\cdot z=0\ \Longrightarrow\ \forall D\in\mathcal D_N,\quad D(v)=0 .
\]
对全部充分大的 \(N\) 和全部实单位 \(v\) 同时有
\[
 h|v\cdot z|^2\ \le\ \max_{D\in\mathcal D_N}\|D(v)\|_F
                    \ \le\ C|v\cdot z|^2 ,\qquad 0<h\le C<\infty .        \tag{1}
\]
从而公共实零集是 \(X^\perp\cap Y^\perp\)。对于指定的 \(d\)，实物理匹配要求每一阶都有整个 \(d^\perp\) 平面。检验只能恢复无向轴，符号另用[指定方向检验](round-twenty-seven-phase.md)。重数高时不能把某一模态平面不通过当成对其他平面的结论。

## 2　怎样选择试验

令 \(\chi_v=(v\cdot\omega)^2\)，用球面面积 \(L^2\) 内积，第一变量取共轭。设
\[
 W=\operatorname{span}_{\mathbb C}
       \{\omega_i\omega_j b_s:1\le i,j\le3,\ 1\le s\le2\}.
\]
取 \(m\) 使至多 \(m\) 次的多项式积分矩在 \(W+\omega_1 W\) 上单射。\(m\) 只表示这一截断阶数。由有限维及稠密性必存在，比较矩和 Gram 秩可选。令 \(\Pi_j\) 为球面上次数至多 \(j\) 的多项式空间。

* 在 \(\Pi_{m+1}\) 中取满足 \(g(-\omega)=\overline{g(\omega)}\) 的实基列表 \(g\)，即取该实结构的不变空间之基。
* 在 \(\Pi_{m+1}\cap W^\perp\) 中同样取实基 \(f\)。实结构保持各空间，复张成回到原空间。因而 \(\langle\chi_v f,b_j\rangle=0\)，且当 \(|v|=1\) 时全部 \(\langle\chi_v g,\cdot\rangle\) 在 \(\operatorname{span} b\) 上分离各点。后一条用 \(\chi_v b_j\in W\) 和乘子几乎处处非零。

**这些 \(f\) 在整个复二次面没有公共零点。** 若在 \(\zeta\cdot\zeta=1\) 同时为零，则该点的评价泛函在 \(\Pi_{m+1}\) 上可写作 \(p\mapsto\langle w,p\rangle,\ w\in W\)。这是核包含给出的有限维对偶。球面多项式在复球面上的值无歧义，可对第三个变量作二次除法。代入 \(p=(\omega_1-\zeta_1)p_0,\ p_0\in\Pi_m\)，得到 \((\omega_1-\bar\zeta_1)w=0\)，故 \(w=0\)，与常数测试矛盾。

## 3　角向滤波怎样留下方向因子

写 \(T=\nabla/(ik),\, R_j=(e_j\times x)\cdot\nabla\)。设
\[
 L=\sum R_j^2,\quad Q_N=\prod_{j=1}^N(1+L/[j(j+1)]),\quad
 p=\chi_v f,\quad q=\chi_v g,\quad p^*(\omega)=p(-\omega),
\]
\[
 P_{fg}=p(T)Q_N q^*(T)-q(T)Q_N p^*(T).
\]
也可取 \(g_1,g_2\) 作为两输入。各多项式用 \((i\omega)^\alpha\) 的实线性组合表示。\(P=P_{fg}\) 为实算子，最高阶至多 \(2N+2m+6\)。角向算子 \(P^\infty\) 将 \(T\) 换成 \(\omega\)，\(L\) 换成球面 Laplace 算子。前者对 Green 配对 \(B(u,w)=\int_\Gamma(u\partial_\nu w-w\partial_\nu u)\) 反对称，后者对球面 \(L^2\) 斜自伴且保持上述实结构。用两份数据组成
\[
 M_{fg}=(B(w_i,Pw_j))_{ij}
       =\left(-\int_\Gamma q_i Pw_j\right)_{ij},\qquad
 a_{fg}=\langle b_1,P^\infty b_2\rangle\in\mathbb R .
\]
\(M_{fg}\) 实对称，在内壁用相同的实体法向约定得到完全相同的值。两壁的法向高阶导数由零值迹、法向一阶迹和 Helmholtz 递推决定。两壁计算的相等源于 Green 公式，本身不会排除任何候选。

记 \(V_{fg}=P^\infty A=\chi_v V'_{fg}\)，撇号表示提取公因子。由[奇词公式](round-five-words.md)及 \(\langle A,P^\infty A\rangle=2i\delta a_{fg}\) 得
\[
 c^{\mathsf T} M_{fg} c=-8\pi V_{fg}(-z),\qquad
 c^*M_{fg}c=-8\pi\Re V_{fg}(\bar z)-4k\delta a_{fg}.                 \tag{2}
\]
这里 \(c^*\) 为共轭转置。即使出现偶长度词，反序之差也可用相邻交换子降为短词，因为生成元交换子仍是生成元的线性组合。式 (2) 亦可直接用配对反对称性与出射保持性推得。

**滤波估计。** 角向 \(Q_N\) 保留常数，杀掉一至 \(N\) 阶。对 \(\ell>N\)，乘子绝对值为
\[
 \frac1{N+1}{\ell-1\choose N}{\ell+N+1\choose N}\le8^\ell .
\]
由紧支源指数展开，任一固定多项式乘 \(b_j\) 的 \(\ell\) 阶投影范数至多 \(C^{\ell+1}/\ell!\)，包括再乘 \(\chi_v\) 而 \(|v|=1\)。球谐在固定复球面紧集上的上界至多另乘 \(C^{\ell+1}\)，将点写为 \(e\cosh t+i u\sinh t\)，在该实大圆用有限 Fourier 展开和球谐加法公式即可。故过滤后收敛到面积平均，误差至多 \(C^{N+1}/N!\)。特别地，对 \(\zeta\) 在复球面紧集内有一致极限
\[
 V'_{fg}(\zeta)\longrightarrow
 \frac{ f(\zeta)\langle\chi_v g,A\rangle-g(\zeta)\langle\chi_v f,A\rangle}{4\pi},
\quad
 a_{fg}\longrightarrow
 \frac{\det\big(\langle\chi_v u,b_j\rangle\big)_{u=f,g;\,j=1,2}}{4\pi}.
\]
这只用于角向函数，没把 \(Q_N\) 当作真实壁上有界收敛的投影。

## 4　精确消去积分项

若 \(b\) 秩一，\(a_{fg}=0\)，取 \(D=M_{fg}\)。若秩二，遍历全部组合取
\[
 D=a_{g_1g_2}M_{fg}-a_{fg}M_{g_1g_2}.
\]
把对应 \(V'\) 单独或同样线性组合记为 \(H_D\)。式 (2) 变为
\[
 c^{\mathsf T}D c=-8\pi(v\cdot z)^2 H_D(-z),\qquad
 c^*D c=-8\pi\Re[(v\cdot\bar z)^2 H_D(\bar z)].                     \tag{3}
\]
这三个实数确定 \(J^{\mathsf T}DJ\) 的对角差、两倍非对角元及迹，给出 (1) 的上界和任意阶必要性。下界只需第一个收缩。因为含 \(f\) 的 \(a_{fg}\) 极限为零，\(H_D(-z)\) 的极限为
\[
 f(-z)\langle\chi_v g,A\rangle/(4\pi)
\]
乘以一或 \(a_{g_1g_2}\) 的极限。第 2 节保证每个 \(v\) 有一个非零乘积，秩二时可选两列给非零行列式。有限表取最大再用紧性，得到正下界。

在所有实二维平面中，取单位向量上最大残差的最小值。取 \(X^\perp\) 得上界 \(C|Y|^2\)。若 \(Y\ne0\)，任何二维平面都与 \(\operatorname{span}(X,Y)\) 有非零交，交中的单位向量给下界 \(h|Y|^2\)。从而当第二、三轮的完整 \(m=2,r_{\rm stable}=1\) 假设成立时，该残差在充分大阶严格正恰对应 \(\mathfrak g\not\equiv0\)。此处既不通过通量的正性推断差项，也没用两份相同数据相减制造正性。

## 5　怎样判定阶数已足够

[Danus 事实 86d6be62e7db4f74](../../experiments/danus/signed-runs/round27-threshold/86d6be62e7db4f74.md) · [复核](../../experiments/danus/signed-runs/round27-threshold/verification.json)

固定任意内球 \(B\Subset O\)。\(F_j\) 线性无关，因为零内场使单层外迹为零，出射唯一性、法导跳跃和夹层 Cauchy 唯一性依次迫使模态为零。记 \(E=\operatorname{span}_{\mathbb C}\{F_1,F_2\}\)，令
\[
 Z=\max\left(1,\max_{0\ne F_0\in E}
       \frac{\|\nabla F_0\|_{L^2(B)}}{k\|F_0\|_{L^2(B)}}\right).
\]
解析性保证球上范数非退化，因此有限。任何可实现指数均有 \(|z|\le Z\)。

检查紧集上的下界
\[
 \mu_N=\min_{\substack{|v|=1,\ v\text{ 实}\\
               \zeta\cdot\zeta=1,\ |\zeta|\le Z\\
               A\in\operatorname{span}b,\ \|A\|_2=1}}
                 \max_{D\in\mathcal D_N}|H_D(\zeta;v,A)|>0 .             \tag{4}
\]
三个变量独立取值。有限维及上述一致收敛使 (4) 最终成立，即使根本没有可实现指数。一个阶数通过即足以得到 (1) 在该阶的下界，取 \(h=8\pi\mu_N\|bc\|_2/\|c\|^2\)。用紧支指数级数、一切已用导数的余项界和球面面积可把这里有限个函数一致逼近到任意精度。放大 \(Z\) 至已知有理数，用正交归一辐射基并有理近似多项式系数后，用实量词消去验证最小值严格超过统一误差界。同时枚举精度和 \(N\) 会成功。这里假设已知所需秩、基及可靠数据包络，不能把无误差控制的有限元输出直接代入。

记 \(S_N(v)\) 为全部 \(D(v)\) 的矩阵元平方和。如果存在真实匹配方向 \(d\)，由 (3) 每项矩阵元都被 \((v\cdot d)^2\) 整除。因此对每个阶数
\[
 S_N=(v\cdot d)^4 T_N(v).
\]
一旦通过 (4)，\(T_N\) 在实单位球上严格正，由 (1) 在平面外的下界和连续性即可。在存在复指数的前提下，通过 (4) 后 \(S_N\) 有实齐次一次因子恰好说明 \(Y=0\)。因为 \(Y\ne0\) 时公共实零集仅是直线。早期阶数若已无实一次因子也能排除实入射。若所有矩阵在早期都为零，零多项式可被任何一次式整除，不构成排除。

## 6　独立反驳与证据边界

* 仅看 \(M_{fg}\) 的角平均极限会丢掉 \(a_{fg}\) 在有限阶的贡献。即使它很小，在 \(v\cdot z\) 更小时也不能任意扔掉。式 (3) 先作精确校正，后作一致估计。
* 多项式无公共零点要在复二次面证明，仅在实球面抽样会漏掉 \(Y\ne0\) 的情形。反过来 \(S_N\) 的一次因子只在**实域**检查。独立代理核查了这两点及复共轭、斜配对符号和 (4) 的量词。
* [AngularFilter.lean](../../InverseScattering/AngularFilter.lean) 核验未归一化乘子的精确升降阶乘公式、低阶全消、尾项 \(8^\ell\) 界及斜积分项消元的标量代数。有限维选表、层势、Green 配对、球谐收敛、紧性和算法终止性留在书面论证中。
* 检验不假设混合微分列出现核，适用于最大秩和辐射退化两支。**它没有证明 \(S_N\) 必无实一次因子。** 这一点没有独立于原题的一般性证据。
