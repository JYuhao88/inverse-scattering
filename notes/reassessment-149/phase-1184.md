# 第 1184 轮　允许少掉一个严格低模的纯真空定量排除

[1183 基本估计](vacuum-1183.md) · [222 正反向配对](quadrature-222.md) · [时间反演](literature/operators.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　定理

沿用 1183 的 \(I\subseteq J\Subset O,\ P,S,q,\mathcal E,W,m,g,f,b\)。仍只在一个入射下比较 J 与 O。假设 \(m\ge1\)，将原来的 m 个低模要求减为
\[
               \lambda_{m-1}(O\setminus\bar J)\le k^2-\epsilon,     \tag{1}
\]
\(m=1\) 时完全删去此条件。记
\[
  \delta_-=\min_{|\xi|=1}
       \operatorname{dist}_{L^2(S;\mathbb R)}
                    (\Re(\xi q),W_{\mathbb R}),\qquad
             p=\|\Pi_W f\|_{L^2(S)} .
\]
则有与 J 无关的常数 C，使得
\[
 g\,\delta_-^2\le
   C\left( |b(d)|+|b(-d)|+\|b\|_2+\|b\|_2^2+p+g^{-1}p^2\right).      \tag{2}
\]
如果 \(W=0\)，\(\delta_->0\) 自动成立，因为纯束的每个实相在任一开壁片的法导均不恒零。于是 \(\|b\|_\infty\ge c g\)。特别当
\(\lambda_1(P)< k^2 <\lambda_2(P)\) 时，这对**任意**合法 \(I\subseteq J\Subset O\) 都成立。不要求 J 接近 I，无附加曲率、容量或拓扑控制。\(k^2<\lambda_1(P)\) 由 1183 直接覆盖。这里精确唯一性本身已有低谱判据，增量是相对真壁距的统一下界。

如果 \(W\ne0\) 且 \(\delta_->0\)，可像 [1183 §四](vacuum-1183.md) 一样用纯远幅代替 p，代价是依赖 g 的逼近常数。若某实相已命中 W，(2) 左侧为零，不能使用这一条下界。参数 \(k,d\) 全程固定。

## 二　出射场取实相的误差

记 \(\Lambda\) 为 O 外出射 DtN，\(\mathcal T\) 把 S 上迹送到全角出射远幅。按复内积第一项线性，用外域第二 Green 公式、虚通量极化得
\[
        \Lambda^\top=\Lambda,\qquad
        \frac{\Lambda-\Lambda^*}{2i}=k\mathcal T^*\mathcal T .
\]
转置对称说明右边是实算子，\(\Lambda^*=\bar\Lambda\) 表示核共轭。故
\(\|\mathcal T\bar f\|_2=\|\mathcal T f\|_2=\|b\|_2\)。
对单位 \(\xi\) 记 \(f_\xi=\Re(\xi f)\)，则
\[
 \|\mathcal T f_\xi\|_2\le\|b\|_2,\qquad
 \Lambda f_\xi-\Re(\xi\Lambda f)
            =i k\bar\xi\,\mathcal T^*\mathcal T\bar f .              \tag{3}
\]
右边在 \(H^{-1/2}(S)\) 范数至多 \(C\|b\|_2\)。这两式只涉及原来的出射差和外部正问题算子。没有假设取实部后的外场仍然出射。

在 P 内令
\[
  u_\xi=\Re(\xi U_J),\quad x_\xi=\Pi_{\mathcal E_{\mathbb R}}u_\xi,
    \quad r_\xi=u_\xi-x_\xi ,
\]
各自补零的约定与 1183 相同，特别 \(x_\xi\) 定义在整个 P。将 \(r_\xi\) 在 O 外接为**重新求解**的出射延拓，边值 \(f_\xi\)。在 I 内补零。所得函数仍记 \(r_\xi\)。记 \(N_\xi=\|r_\xi\|_{H^1(B_T)}\)。
内侧法导是 \(q_\xi+\Re(\xi\Lambda f)-q_{x_\xi}\)，其中 \(q_\xi=\Re(\xi q)\)。分部并用 (3) 得
\[
 \Re a(r_\xi,r_\xi)=
  \int_S(q_\xi-2q_{x_\xi})f_\xi
        +O(N_\xi\|b\|_2).                                         \tag{4}
\]
先对 \(u_\xi\) 在 J 外部积分，交叉项用 \(x_\xi\) 在 P 的零迹，外部实能量抵掉 \(\Lambda f_\xi\) 项。由 [222 §一](quadrature-222.md)，
\[
 2\int_S q_\xi f_\xi
       =\mathcal L(b)+\Re(4\pi\xi^2 b(-d)).
\]
上式中 \(\mathcal L\) 取 1183 定义，含原来全角的 A。只用同一束的正后向读数和全角内积。

## 三　补一列严格负的试探方向

在固定 P 令 \(V_-\) 为严格低于 \(k^2\) 的 m 维实空间，Q 为 [1183 §二](vacuum-1183.md) 的 Dirichlet 型。取 \(O\setminus\bar J\) 的前 \(m-1\) 个实正交归一模 \(v_l\)，向 P 补零。在 \(V_-\) 内选二范数单位实元 z，使
\(Q(z,v_l)=0\) 对全部 l 成立。少一条约束，必有非零解。于是对某个与 J 无关的 \(\epsilon'>0\)，
\[
   Q\Big(\sum c_l v_l+c_m z,\sum c_l v_l+c_m z\Big)
                        \le-\epsilon'\sum_{l=1}^m |c_l|^2 .          \tag{5}
\]
这里不要求 z 在 J 上零迹。选择单位 \(\xi\) 使
\(Q(r_\xi|_P,z)=0\)。
这是两个实系数上的一个实齐次方程，z 已先固定。对其余 \(m-1\) 模仍有 \(Q(r_\xi|_P,v_l)=0\)，由真实齐次方程与投影方程给出。选择的是分析中的相角，不是新的入射。

对这样选出的 \(\xi\)，一致地有
\[
                  N_\xi^2\le C\big([\Re a(r_\xi,r_\xi)]_+
                                          +\|b\|_2^2\big).          \tag{6}
\]
逐项核对紧性。若失败，按 \(N_\xi\) 归一并抽列。由 (3) 替换后的外场归一远幅趋零，故弱极限 R 在 O 外为零，\(R|_P\in H^1_0(P;\mathbb R)\) 且正交于 \(\mathcal E_{\mathbb R}\)。\(v_l\) 弱一阶强二范数收敛，z 在固定有限维空间强收敛。对实系数，归一化场加上 (5) 的试探组合，逐级交叉项为零。下半连续性给 [1183 式 (4)](vacuum-1183.md) 的同一界，右侧为 \(-\epsilon'\sum c_l^2\)。这也迫使极限试探列仍线性无关。若 R 非零，则这 m 列加 R 给无核交的 \(m+1\) 维非正空间，违反负指标 m。R 为零后再由球面和二范数趋零与一阶归一化矛盾。

## 四　代入净距和有限投影

在 S 内侧长 \(g/2\) 的真空领用 [1183 §三](vacuum-1183.md) 的测试，再由 (3) 得
\[
 \|q_\xi-q_{x_\xi}\|_{H^{-1}(S)}
                       \le C(g^{-1/2}N_\xi+\|b\|_2).
\]
左端在 \(W_{\mathbb R}+\operatorname{span}_{\mathbb R}\{\Re q,\Im q\}\) 上控制二范数。故
\[
  \sqrt g\,\delta_-\le C(N_\xi+\sqrt g\,\|b\|_2),\qquad
  \|q_{x_\xi}\|_2\le C(1+N_\xi/\sqrt g+\|b\|_2).
\]
在 (4) 用 \(\|\Pi_{W_{\mathbb R}} f_\xi\|_2\le p\)，再由 (6) 与 Young 不等式吸收，得 (2)。

若 \(\delta_->0\)，取 [1183 §四](vacuum-1183.md) 的全角版本 \(C_W\)，直接对 \(f_\xi\) 使用。由 (3)，
\[
 \|\Pi_{W_{\mathbb R}} f_\xi\|_2
                \le C_{\rm tr}\eta N_\xi+C_W(\eta)\|b\|_2 .
\]
并有 \(1+N_\xi/\sqrt g+\|b\|_2\le C_{\delta_-}(N_\xi/\sqrt g+\|b\|_2)\)。取 \(\eta=c_{\delta_-}\sqrt g\) 充分小，同样吸收，得
\[
  g\le C_{\delta_-}\left(|b(d)|+|b(-d)|+\|b\|_2+
          [1+g^{-1}C_W(c_{\delta_-}\sqrt g)^2]\|b\|_2^2\right).
\]
本证明不能把观测片误差直接用在 (3) 代替全角范数。也不能用同一相角同时强迫两条独立实线性条件。真正允许精确同测的内域可能恰好损失至少两个严格负方向，这正是两相补列法的边界。

## 五　已命中一相时的内件代价

将 (2) 左侧加强为
\[
 \Delta(J)=\min_{\substack{|\xi|=1\\x\in\mathcal E_{\mathbb R}}}
 \left[g\|q_\xi-q_x\|_2^2+
     \operatorname{dist}_{H^1(P)}(x,\mathcal Z_J)^2\right],
 \quad \mathcal Z_J=\{v\in H^1(P;\mathbb R):v=0\text{ 几乎处处于 }J\cap P\}.
\]
确实，对第三节选的 \(\xi\)，\(x_\xi+r_\xi=u_\xi\) 在新材料中为零，故第二项至多 \(N_\xi^2\)，首项由第四节相同估计控制。这不需另设 \(\delta_->0\)。

若 J 严格增材，则 \(\Delta(J)>0\)。法导映射在有限维核上单射，极小序列有界，若取零则有某一 x 在 \(J\cap P\) 的开球中恒零，故 x 为零，违反纯束的实相压力非零。若 J 包含 P 中同一固定开球，将第二项限制到该球并用 \(g\le1\)，就有 \(\Delta(J)\ge c g\)，其中 c 与其余改造无关。这样的下界同样允许第四节的远幅吸收，因为 \(\sqrt g\) 仍可由 \(C(N_\xi+\sqrt g\,\|b\|_2)\) 控制。不可对退缩到某实相内部零集的新增集合未经检验使用同一常数。
