# 第 989 轮补证　共同解析尾的任意有限维模型与完整分布像

[444 旋转基](unitary-444.md) · [490 修正驻波](offaxis-490.md) · [511 共同通道](channel-511.md) · [513 有限复中心](range-513.md) · [976 真内件与改动外算子](cayley-976.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　反查的范围

以下构造只在角谱算子上进行。取波数一、球概率面积、复内积首项反线性，
\(C f(\omega)=\overline{f(-\omega)}\)，
\(p=\xi\delta_d,\ |\xi|=1,\ c=(p+Cp)/2,\ s=(p-Cp)/(2i)\)。
称 \(C\) 固定的向量为实向量，实部、虚部均按此实结构。记 \(\mathcal E\) 为所有有限复中心指数多项式在实球上的限制。

给定任意整数 \(n\ge0\)，存在两份互易幺正算子 \(S_j=1+2iF_j\)，有 \(C S_j C=S_j^*\)，\(F_j\) 都是无限秩光滑核，可由同一小球内光滑紧支双源作两次 Fourier 限制得到。记
\[
 \mathcal K=\ker_{\mathcal D'}(S_1-S_2),\qquad
 B=\mathcal K\cap C^\infty,\qquad E=(S_1-1)\mathcal K.
\]
则同时成立

1. 两件各自的分布无散射空间都是 \(\mathbb C R\)，其中 \(R=c+g\)，\(g\) 是非零实解析密度且 \(Cg=g\)。更强地，
   \[
     F_j(\mathcal D')\cap\mathcal E=0 .
   \]
2. \(\dim\mathcal K=n+2,\ \dim B=n,\ B\subset E,\ \dim E=n+1\)。有 \(p\in\mathcal K,\ Cp\notin\mathcal K\)，唯一同测纯束是 \(d\)。全部 \(\mathcal K\) 只有这两个反足位置的原子和解析密度，
   \[
                \mathcal K=\mathbb C p+\mathbb C C S_1 p+B
   \]
   为直和。
3. \(B\) 中没有任何非零 \(S_j\) 本征向量。\(n\ge1\) 时 \(F_1p\) 与 \(C F_1p\) 复独立，尽管 \(\dim E/(E\cap B)=1\)。\(n=0\) 时只有一份实辐射，时间反演之外再无共同列。

第 511 轮有一条共同本征通道，且第 513 轮用有限复中心否决了其整个原构造。这里同时消掉这两个特征，仍保留共同点质量。没有构造声软壁，不声称模型通过真实夹层像、零迹或压力条件。

## 二　给整个算子像留出有限复中心禁区

先选由半径 \(r_0\) 小球内实光滑紧源给出的 \(C\) 实密度 \(g\notin\mathcal E\)，满足
\[
                 \bar\xi g(d)=-\|g\|^2 .
\]
可沿用 [490 §4](offaxis-490.md) 的 \(g\) 及原光学相位，取 \(r_0\) 略大于其源半径。也可独立选择。转轴令 \(d=e_3\)，取支撑于 \((0,r_0)\) 内很短区间的非零非负光滑团 \(\chi_0\)，令 \(q(\omega)=\int\chi_0(u)e^{-iu\omega_3}\,du\)，有 \(q(d)\ne0\)。取 \(g=|q(d)|q/\|q\|^2\)，按上式定 \(\xi\)。下面的直线估计也证明 \(q\notin\mathcal E\)。线段源与充分小的实径向光滑团卷积，再除以其同频非零 Fourier 值，就给同一球谱。

选 \(r_j\downarrow r_*>r_0,\ j\ge1\)，严格递减。在 \((0,r_j]\) 取非负光滑团 \(\chi_j\)，支撑右端恰为 \(r_j\)。取 \(C\) 实球多项式序列 \(P_j\)，使每条尾序列在 \(C\) 实光滑球函数中光滑稠密。可将可数稠密列逐段重复。置
\[
 L_j(\omega)=\int\chi_j(u)e^{-iu\omega_3}\,du,\qquad
 b_j=P_j+\epsilon_j L_j,\qquad \epsilon_j>0 ,
\]
令 \(\epsilon_j L_j\to0\) 于光滑拓扑。于是 \(b_j\) 的实代数张成仍光滑稠密。球多项式用径向团的微分表示，全部 \(b_j,g\) 可取源支撑于同一个略大于 \(r_1\) 的小球。

沿复方向球上的直线 \(\omega(t)=e_2+t(e_1+i e_3)\)，取权
\[
 M_j=1+\epsilon_j\|\chi_j\|_1+
     \sup_{t\ge0}e^{-r_*t}|P_j(\omega(t))|.
\]
**像的判据。** 若一个小球内紧源的球谱在该复直线上有绝对收敛展开
\[
       a g+\sum_{j\ge1} a_j b_j,\qquad
            |a|+\sum_j M_j |a_j|<\infty ,                         \tag{1}
\]
且在实球亦由同一系数给出，则它若在 \(\mathcal E\) 中必为零。事实上，取首个非零 \(a_m\)。在 \(t\to+\infty\) 时，除 \(a_m\epsilon_m L_m\) 以外的和是 \(O(e^{r_{m+1}t})\)，这里 \(g\) 用实际紧源积分估计。又
\[
 \lim_{t\to\infty} t^{-1}\log L_m(\omega(t))=r_m,\qquad
           e^{-r_m t}L_m(\omega(t))=O_N(t^{-N})\quad(\forall N).
\]
第一式来自右端任意小邻域的正质量，第二式由分部积分。故整份和的指数率为 \(r_m\)，剥掉此指数后比任何负幂还小。非零有限指数多项式不可能如此。合并同指数项后，除以最大实部对应的指数和该组最高幂，余下非零三角和加 \(o(1)\)，其长区间均方有正极限。若无 \(a_m\)，只余 \(ag\)，由 \(g\notin\mathcal E\) 完成。球谱在实球相等时在复球也相等，由实球的全实局部坐标及连通性得到。上面对单个 \(L_m\) 的论证也适用于 \(q\)。

## 三　带权的旋转基与实 Cayley 参数

在 [444](unitary-444.md) 的证明中把初始空间换成
\(V=\operatorname{span}_{\mathbb R}\{g,b_j:j\ge1\}\)。
记 \(U(f)+iT(f)=\bar\xi f(d)\)，\(a=\|g\|,\ g_0=g/a\)。在
\[
 V_0=\{f\in V:\ \langle g,f\rangle=U(f)=0\}
\]
上，\(T\) 对二范数无界，且 \(V_0\) 二范数稠密于实 \(g^\perp\)。确实，否则由约束消元，一条非零点值实分量将是二范数连续泛函。用 \(V\) 光滑稠密可推广到全光滑空间，在 \(d,-d\) 附近缩小支撑可否定。这里两份约束独立，光滑逼近后用两固定元校正也给 \(V_0\) 在相应光滑约束空间中稠密。

同 444，对 \(V_0\) 的可数代数基正交化，再用互不相交的两两旋转消去零 \(T\) 值，得到实正交归一代数基 \(g_j\)，\(T(g_j)<0\)。无限多个非零值来自无界性。取 \(0<s_j<1/2,\ c_j=(1-s_j^2)^{1/2}\)，依次置
\[
 R_0=g_0,\qquad e_j=c_jR_{j-1}-s_jg_j,\qquad
 R_j=s_jR_{j-1}+c_jg_j .
\]
\(R_j\) 只在旋转递推中使用。\(e_j\) 是完备正交归一基，因为余向量每个固定坐标最终连续乘以小于 \(1/2\) 的数。置
\[
 f_j=\langle e_j,g\rangle=a c_j\prod_{l<j}s_l=-U(e_j)>0,\quad
 T_j=T(e_j),\quad \lambda_j=f_j/T_j,\quad
 K=\sum_j\lambda_j e_j\langle e_j,\cdot\rangle .
\]
\(T_1=-s_1T(g_1)>0\)，其余 \(T_j<0\)。\(\lambda_1\) 可取很大，后续 \(|\lambda_j|\) 严格递减且一致很小。具体地 \(j\ge2\) 时，先使 \(s_{j-1}\) 足够小，再对 \(s_j\) 取一上界，即有 \(|T_j|\ge |T(g_{j-1})|/2\)，于是 \(|\lambda_j|\le 2a s_{j-1}/|T(g_{j-1})|\)。前一个 \(|\lambda_{j-1}|\) 在缩小 \(s_{j-1}\) 时有固定正下界。

以下同时控制无限级数。对第 \(j\) 个 \(e_j\) 固定由递推给出的有限展开及源，取 \(N_j\ge1\) 上界控制其 (1) 系数加权和、源的 \(C^j\) 范数及球面 \(C^j\) 范数。用 \(g_0,\ldots,g_j\) 的相应界之和可预先给定，独立于所有旋转角。对 \(j\ge2\) 要求
\[
        |\lambda_j|^{1/2} N_j^2<2^{-j},\qquad
        \|g_{j-1}\|_{C^{j-1}}\prod_{l<j}s_l <2^{-j}.
\]
按上段逐次选取即可。于是 \(K,\,A=|K|^{1/2}\) 均由光滑紧支双源给出，对每个分布输出的级数同时在光滑源拓扑及 (1) 的系数范数中绝对收敛。特别在复直线上每个固定点亦可逐项求值。

由 \(\langle e_j,p\rangle=-f_j-iT_j\)，得
\[
                      KR=0,\qquad Ks=-g,\qquad R=c+g .
\]
若分布 \(w\) 消去所有 \(e_j\)，旋转递推给
\(\langle g_j,w\rangle=c_j\langle g_0,w\rangle/\prod_{l\le j}s_l\)。
有限阶估计及上述小量迫使 \(\langle g_0,w\rangle=0\)。故 \(w\) 消去全部 \(V_0\) 及 \(g_0\)，由光滑稠密性恰为 \(R\) 的倍数。因此
\[
        \ker_{\mathcal D'} K=\ker_{\mathcal D'}A=\mathbb C R .
\]
\(g\) 在每个不同特征值上的坐标都非零，故 \(g,Kg,\ldots,K^l g\) 对任意有限 \(l\) 线性独立。还可保证 \(\langle Kg,g\rangle>0\)，只需首项 \(\lambda_1 f_1^2\) 大于 \(\sup_{j\ge2}|\lambda_j|\,a^2\)。

## 四　把纯束留下，去掉共同本征向量

对 \(n\ge1\)，令
\[
 v=(1+K^2)g,\qquad \beta=\langle v,s\rangle=-\langle Kg,g\rangle\ne0,
 \qquad K_1=K-\tau v\langle v,\cdot\rangle
\]
其中 \(\tau>0\) 小。这里 \(\langle g,s\rangle=0\)，且 \(v\) 消去 \(R\)。用
\((1-iK)(R+i s)=p\) 可直接验得
\[
 \begin{split}
 x&=(1-iK_1)^{-1}p=R+i s+w,\\
 w&=\frac{\tau\beta(1+iK)g}{1+i\tau\langle v,(1+iK)g\rangle}
       =b+i u .
 \end{split}                                                        \tag{2}
\]
确实 \((1-iK_1)(R+i s)=p-\tau\beta v\)，而 \((1-iK)(1+iK)g=v\)。分母趋一。实、虚部 \(b,u\) 属于 \(\operatorname{span}_{\mathbb R}\{g,Kg\}\)，且
\[
     b/(\tau\beta)\longrightarrow g,\quad
     u/(\tau\beta)\longrightarrow Kg,\quad
     K_1 b=u,\quad K_1(s+u)=-g-b .                                 \tag{3}
\]
后两式直接比较 \((1-iK_1)x=p\) 的实虚部。

以下张成均取复数域。定义
\[
 W_r=\begin{cases}
       \mathbb C b,& n=1,\\
       \operatorname{span}\{g,Kg,\ldots,K^{n-1}g\},& n\ge2,
     \end{cases}
 \qquad W=\mathbb C R+\mathbb C(s+u)+W_r .
\]
\(W\) 对 \(C\) 稳定，\(x\in W\)。有
\[
 K_1 W=\operatorname{span}\{g,Kg,\ldots,K^n g\},\qquad
             (1-iK_1)W_r\subset K_1 W .                            \tag{4}
\]
当 \(n=1\)，由 (3) 取 \(g+b,u\) 两列即可，除以相应尺度后极限独立。当 \(n\ge2\)，\(v\) 已在右边，故有包含，取 \(\tau=0\) 时 \(K s=-g\) 及各幂给满秩，足够小扰动保秩。第二个包含随即得到。

\(W_r\) 中没有 \(K_1\) 本征向量。否则沿 \(\tau\downarrow0\) 取单位本征向量子列，在固定有限维空间内收敛，极限将是 \(K\) 在 \(\operatorname{span}\{g,\ldots,K^{n-1}g\}\) 中的本征向量，违反幂的线性独立。这里 \(n=1\) 用 (3) 的归一极限。又
\[
                       Cp\notin(1-iK_1) W .                         \tag{5}
\]
在 \(\tau=0\) 取上述极限空间时，
\((1-iK)(R-i s)=Cp+2g\)。若 (5) 失败，比较两颗原子可知 \((1-iK)^{-1}g\) 属于极限 \(W_r\)，与幂独立矛盾。非包含对足够小 \(\tau\) 保持，因为基列及目标在包含点质量的某个固定负阶 Sobolev 空间中连续，极限增广列独立。

\(n=0\) 时另取 \(\tau=0,\ K_1=K,\ b=u=0,\ W_r=0,\ W=\operatorname{span}\{R,s\}\)。(2)、(4)、(5) 直接成立，无须用 (3) 的商。

## 五　第二件与分布核

在实 \(e_j\) 的有限线性组合中取所有消去 \(W\) 的向量，选其可数实代数基 \(y_l\)。它们在复分布上的共同零化空间恰为 \(W\)。事实上，若一个分布在这些 \(y_l\) 上为零，则它在全部有限 \(e_j\) 组合上的读数经由 \(W\) 的有限组读数因子化。用某个 \(W\) 元相减后消去每个 \(e_j\)，第三节给差在 \(\mathbb C R\subset W\)。用实基是合法的，因为 \(W\) 有实基。

令
\[
       D=\sum_l \eta_l y_l\langle y_l,\cdot\rangle,\qquad
                      K_2=K_1-D ,
\]
取正的 \(\eta_l\) 足够小，使 \(D\) 同样有光滑紧支双源且在分布上满足 (1)。每个 \(y_l\) 只用有限项，照第三节给每项系数、源及球面的 \(l\) 阶界即可。分布与光滑核配对的正平方和绝对收敛，所以 \(\ker_{\mathcal D'}D=W\)。

还需排除单件多出的分布零模。记 \(J=\operatorname{sign} K\) 在 \(L^2\) 上按 \(e_j\) 取值 \(\pm1\)，则 \(K=AJA\)。有
\[
      v=A v_*,\quad v_*=-(1+K^2)J A s\in L^2,\qquad
      y_l=A y_{l,*}
\]
其中 \(y_{l,*}\) 是有限组合。先取 \(\tau\) 足够小，再令
\[
           \tau\|v_*\|^2+\sum_l\eta_l\|y_{l,*}\|^2<1 .
\]
于是 \(K_j=A(J-P_j')A\)，中间两份扰动的算子范数均小于一。该分解在分布上也成立，因为右侧 \(A\) 把分布送到 \(L^2\)，且秩一和绝对收敛。左侧 \(A\) 在 \(L^2\) 单射，\(J-P_j'\) 可逆，故
\[
                         \ker_{\mathcal D'} K_j=\mathbb C R .
\]

最后置
\[
 S_j=(1+iK_j)(1-iK_j)^{-1},\qquad F_j=K_j(1-iK_j)^{-1}.
\]
两份 \(K_j\) 自伴且与 \(C\) 交换，故得互易幺正。逆在分布上的意义是恒等加光滑核，由 \(L^2\) 上的逆及两侧光滑化得到。\(F_j=K_j+iK_j(1-iK_j)^{-1}K_j\) 也有光滑紧支双源。由第二、三节及有限秩改动、\(D\) 的收敛控制，\(K_j(\mathcal D')\) 满足 (1)，所以 \(F_j(\mathcal D')\cap\mathcal E=0\)。各自分布核仍恰为 \(\mathbb C R\)。这两点合在一起，也给 [513 式 (1)](range-513.md) 在同频率的有限束加光滑入射结论。

由 \(S_j=2(1-iK_j)^{-1}-1\) 可知
\[
  \mathcal K=(1-iK_1)W=(1-iK_2)W,\quad
  B=(1-iK_1)W_r,\quad E=2iK_1 W .
\]
第二式用 \(R,s+u\) 两组原子独立。由 (2) 有 \(p\in\mathcal K\)，且
\[
              (S_1-1)p=2(x-p)=2(g+b+i u).
\]
当 \(n\ge1\) 时 \(g+b,u\) 独立，由 (3) 得证。若 \(B\) 有 \(S_1\) 本征向量，取逆送回 \(W_r\) 就有 \(K_1\) 本征向量，已排除。\(C S_1p\) 也在 \(\mathcal K\)，因为 \(S_j C S_j=C\) 且 \(S_1p=S_2p\)。其原子为 \(Cp\)，只含该原子的纯束由 (5) 排除。因此第一节所有结论成立。

**适用边界。** 这否定了从唯一纯束、同一时间反演列、商秩一、没有共同本征通道及排除全部有限复中心直接推出代数矛盾的设想。算子的紧支源不具备指定双壁的单层跳跃及真实夹层压力。即使用 490 的 \(g\)，保留的是校正驻波的整零迹，改动后的 \(F_jp\) 也不能据此充当那对壁的真实出射列。这里没有得到 976 的全辐射像相等或一般几何排除。纸笔推导，未做 Lean 核验或外部同行评审。
