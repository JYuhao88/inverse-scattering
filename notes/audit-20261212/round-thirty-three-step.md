# 第三十三轮附录　以匹配方向为中心的缩帽常数阶梯

[本轮总报告](round-thirty-three.md) · [阶数估计 8a5f708be33764ae](../../experiments/danus/signed-runs/round33-scale/8a5f708be33764ae.md) · [边界型与压缩负指标 e5ed33f332f147fb](../../experiments/danus/signed-runs/round32-pencil/e5ed33f332f147fb.md)

## 1　量词和首项

[Danus 事实 a03a17fc363c3d8e](../../experiments/danus/signed-runs/round33-step/a03a17fc363c3d8e.md) · [核验 a9622406c4f5a50c](../../experiments/danus/signed-runs/round33-step/verification.json)。该结果为书面证明和独立 AI 审稿，未将算子、PDE 和临界极限标作 Lean 内核验证。

设 \(I\Subset O\) 为三维两个光滑、有界、非空、连通声软域，外域各自连通，夹层 \(\Omega=O\setminus\bar I\) 连通。假设在指定的 \(k_0>0\)、实单位方向 \(e\) 上，一次 \(e^{ik_0 e\cdot x}\) 照明产生相同的完整复远场，零总场 Dirichlet 迹，散射修正出射。写 \(w\) 为内体物理总场在夹层的限制，\(M=\|w\|_{L^2(\Omega)}^2>0\)。

以下只要求 \(\lambda_0=k_0^2\) 的完整复 Dirichlet 重数 \(m\) 为二或三。任意更高重数时，可将这一条件换成「所有支于 \(e\) 且两体匹配的球面分布均为 \(\delta_e\) 的复数倍」。支于单点的分布是有限阶角导数的组合。这一替换条件不要求别的方向没有匹配。

\(F_i,F_o\) 作用于球面面积测度下的入射密度 \(g\)，对应入射场 \(\int e^{ik\omega\cdot x}g(\omega)\,dS_\omega\)，远场取 \(e^{ikr}/r\) 的系数。沿用
\[
 S_o=1+\frac{ik}{2\pi}F_o,\qquad
 B=S_o^*(F_i-F_o),\qquad C(\lambda)=\operatorname{Re}B+\sigma\operatorname{Im}B
\]
的 Hermitian 实部和虚部，\(\lambda=k^2\)，\(\sigma>0\) 固定且充分大。取 \(\lambda=\lambda_0-t,\ t\downarrow0\)。将 \(C(\lambda)\) 的入射变量压缩到以 \(e\) 为中心、测地半径 \(\rho=b t^a\) 的球冠，相应输入先延零，输出再限制回去。\(a,b>0\) 固定，球冠面积 \(A=2\pi(1-\cos\rho)\)。记最负特征值的绝对值为 \(\mu_1(t)\)。

非临界时有完整首项
\[
 \boxed{\quad \lim_{t\downarrow0}\frac{4\pi\mu_1(t)}{t A}
       =\frac{M}{(1+\lfloor1/(4a)\rfloor)^2}
       \qquad \left(\frac1{4a}\notin\mathbb N_{>0}\right).\quad}        \tag{1}
\]
例如 \(a>1/4\) 时右边是 \(M\)，\(1/8<a<1/4\) 时为 \(M/4\)，\(1/12<a<1/8\) 时为 \(M/9\)。奇数阶阈值不会改变这个中心对准的阶梯。

当 \(a=1/(4n)\)，\(n\) 为正整数时，
\[
 \boxed{\quad \lim_{t\downarrow0}\frac{4\pi\mu_1(t)}{t A}
       =\Lambda_n(b^{4n}),\qquad
       \frac{M}{(n+1)^2}<\Lambda_n(b^{4n})<\frac M{n^2}.\quad}          \tag{2}
\]
\(\Lambda_n(s)\) 在 \(s>0\) 上实解析且严格递减，从 \(M/n^2\) 过渡到 \(M/(n+1)^2\)。两个极限对任意固定 \(a\) 和紧集内的 \(0<b<\infty\) 一致。这里按指定的 \(a,b\) 让 \(t\) 趋零，两候选的辅助算子可在邻频比较，不预设邻频或邻角仍匹配。

## 2　边界型和角导数

记 \(X=H^{-1/2}(\partial O)\)，\(T\subset X\) 为全部夹层模态在外壁的法导空间，\(P\) 为其正交投影。对 \(q\in X\)，取 \(Y_q\) 为
\[
  (-\Delta-\lambda_0)Y_q=q\,\delta_{\partial O}\quad\text{于 }I\text{ 外},
 \qquad Y_q|_{\partial I}=0
\]
的出射解，定义
\[
 L_0[q]=\Re\langle Y_q|_{\partial O},q\rangle+
              \sigma\Im\langle Y_q|_{\partial O},q\rangle ,
\]
配对对第一项线性。由前驱 \(L_0\) 非负，核恰为 \(T\)，在 \(T^\perp\) 上强正。

在 \(e\) 的正交测地坐标 \(y=(y_1,y_2)\) 中，\(Q_t(y)\in X\) 是外体对入射方向 \(\exp_e y\)、波数 \(\sqrt{\lambda_0-t}\) 的总场外法导。写 \(p=Q_0(0)\in T\)，它对应的夹层模态正是 \(w\)。定义
\[
 D_j z=\sum_{|\alpha|=j}\frac{z_\alpha}{\alpha!}\partial^\alpha Q_0(0).
\]
[单点入射分布的维数估计](../../experiments/danus/signed-runs/round33-scale/8a5f708be33764ae.md)说明，任一给定点处可匹配的分布维数至多 \(\lfloor m/2\rfloor\)。这来自时间反演后单点奇支移到对跖点，光滑补偿不能消去该奇支。当 \(m=2,3\) 已有 \(\delta_e\) 匹配时，全部这类分布只剩它的数倍。又因外体法导在点分布空间单射，法导属于 \(T\) 恰等于匹配，所以对每个有限 \(J\) 有
\[
        \Big\|(1-P)\sum_{j=1}^J D_j z_j\Big\|_X
        \ \ge c_J\Big(\sum_{j=1}^J |z_j|^2\Big)^{1/2}.                 \tag{3}
\]

记 \(q_t(g)\) 为把 \(Q_t\) 对密度 \(g\) 积分所得的实际法导。每个非空开帽的列空间都在 \(X\) 中稠密，故缩帽后仍有 \(m\) 个负特征值。由[物理边界型展开](../../experiments/danus/signed-runs/round32-pencil/e5ed33f332f147fb.md)，负方向上
\[
 \operatorname{dist}(q_t(g),T)\le C\sqrt t\,\|q_t(g)\|.
\]
若 \(q_t(g)=\eta p+\sqrt t\,x_t+o(\sqrt t)\)，其中 \(\eta,x_t\) 有界，则
\[
   -\frac{4\pi}{t}(C(\lambda_0-t)g,g)
       =M|\eta|^2-L_0[x_t]+o(1).                                      \tag{4}
\]
这是在 \(X\) 中对实际法导作展开。\(P x_t\) 引起归属模态的 \(O(\sqrt t)\) 变化，\(L_0\) 湮灭此项。这里不在增大的 \(g\) 范数上直接套算子 Taylor 余项。

## 3　缩放球冠与有限个矩

令 \(y=\rho\xi\)，\(|\xi|\le1\)。球面概率 \(dS/A\) 在盘中对应 \(\nu_\rho\)，密度光滑收敛到 \(\nu=d\xi/\pi\)。设
\[
 f(\xi)=A g(\exp_e(\rho\xi)),\qquad
 m_{j,\rho}(f)=\left(\int\xi^\alpha f\,d\nu_\rho\right)_{|\alpha|=j},
 \qquad m_j(f)=\left(\int\xi^\alpha f\,d\nu\right)_{|\alpha|=j}.
\]
零阶为标量，积分均不带共轭。则 \(\|f\|_{\nu_\rho}^2=A\|g\|_2^2\)。对范数有界的 \(f\)，
\[
 q_t(g)=m_{0,\rho}(f)p+\sum_{j=1}^J \rho^j D_j m_{j,\rho}(f)
                         +O(t+\rho^{J+1}).                           \tag{5}
\]
频率误差 \(O(t)\) 用的是 \(\|g\|_1\le\|f\|_{\nu_\rho}\)，没有 \(A^{-1/2}\) 损失。

取最负特征向量并归一到 \(\|f\|_{\nu_\rho}=1\)。式 (4) 左端此时正是 \(4\pi\mu_1/(tA)\)。若 \(\rho^{J+1}=o(\sqrt t)\)，由 (3)、(5) 和负方向估计有
\[
                     \rho^j m_{j,\rho}(f)=O(\sqrt t)
                      \quad(1\le j\le J).                             \tag{6}
\]
任一弱收敛子列的极限在单位盘 \(L^2(\nu)\) 中范数至多一，所有固定矩收敛到它的相应矩。反向构造试验时，给定次数不超过 \(J\) 的盘上多项式及一组通过 \(J\) 阶的矩目标，只要目标趋于它原来的矩，即可用趋于该多项式的另一多项式对 \(\nu_\rho\) 精确实现。理由是有限单项式 Gram 矩阵趋于正定极限。这些试验若极限范数为一，就满足 \(A\|g\|^2\to1\)。

## 4　盘上评价与阶梯

在单位盘 \(L^2(\nu)\) 单位球中约束 \(m_1=\cdots=m_l=0\)。则最大 \(|m_0|\) 为
\[
                       \frac1{\lfloor l/2\rfloor+1}.                  \tag{7}
\]
事实上对次数至多 \(l\) 的任一多项式 \(P_0\) 有 \(\int P_0 f\,d\nu=m_0 P_0(0)\)。在原点评价时按方位角平均不增范数，故评价范数只需计算径向多项式。变量 \(s'=|\xi|^2\) 把径向问题化为 \([0,1]\) 上均匀概率下的 \(\lfloor l/2\rfloor\) 阶多项式。由移位 Legendre 正交基，评价范数平方等于 \(\sum_{j=0}^{\lfloor l/2\rfloor}(2j+1)\)。用归一化的实再生核取到上界，得到 (7)。

在 (1) 中取 \(n=\lfloor1/(4a)\rfloor\)，则 \(2n<1/(2a)<2n+2\)。令 \(J=2n+1\)，式 (6) 迫使一切正阶至 \(2n\) 的盘上矩趋零。式 (4) 丢弃非正项，再由 (7) 得到上界。下界用 \(l=2n+1\) 的盘上极值多项式，精确复现其矩至 \(J\)，使 (5) 的余项为 \(o(\sqrt t)\)。两端的 (7) 相同，因为奇数阶矩已被径向对称消掉。这一步不要求障碍物有任何对称性。

## 5　临界过渡的有限维公式

在 (2) 中取 \(r=2n,\ J=r\)，有 \(\rho^r=b^r\sqrt t\)。按 (6) 取上极限子列时，弱极限 \(f\) 满足 \(m_1=\cdots=m_{r-1}=0\)，并可进一步取子列使
\(\rho^{j-r}m_{j,\rho}\to z_j\) 对 \(1\le j<r\) 成立。定义
\[
 R(v)=\min_{z_1,\ldots,z_{r-1}}
            L_0\left[D_r v+\sum_{j=1}^{r-1}D_j z_j\right] .
\]
这是正定二次型，由 (3) 和 \(L_0\) 在补空间上的强正性得到。式 (4) 的极限至多为
\[
                         M|m_0(f)|^2-b^{2r}R(m_r(f)).
\]
投影到 \(r\) 次以下含 \(r\) 次的多项式空间，不动这些矩且不增范数。取
\[
 E=\{f\in\Pi_r:m_1(f)=\cdots=m_{r-1}(f)=0\},\quad
 m_0(f)=(f,u),\quad (Hf,f)=R(m_r(f)).
\]
则
\[
             \Lambda_n(s)=\max_{\substack{f\in E\\\|f\|=1}}
                  \big(M|(f,u)|^2-s(Hf,f)\big),\qquad s=b^{4n}.        \tag{8}
\]
单位球上的最大值正，因为 (7) 在 \(l=r\) 仍给正的零阶矩，故最大值一定在单位球面取到。为实现下界，取 (8) 的极值多项式及 \(R\) 的极小系数，精确设置零阶和第 \(r\) 阶矩为该多项式对应值，中间各阶取 \(\rho^{r-j}z_j\)。第 3 节的 Gram 构造只使多项式变动 \(o(1)\)，代回 (4)、(5) 就有等号。

## 6　严格性与可恢复信息

令 \(w_\beta=\|P_\beta u\|^2\)，其中 \(P_\beta\) 为 \(H\) 的谱投影。分别用 (7) 的 \(l=r-1,r\) 可得
\[
                   \sum_\beta w_\beta=\frac1{n^2},\qquad
                   w_0=\frac1{(n+1)^2}.
\]
第二个等式利用了 \(R\) 正定，故在 \(E\) 中加上 \(m_r=0\) 恰是 \(\ker H\)。解秩一正项减 \(sH\) 的最大正特征值方程即得
\[
                       1=M\sum_\beta\frac{w_\beta}{\Lambda+s\beta}.   \tag{9}
\]
因为 \(w_0>0\) 且有正谱权重，右边对正的 \(\Lambda\) 严格递减，随 \(s\) 也严格递减。存在唯一正根，隐函数定理给出解析性和严格单调性。利用 \(\Lambda\ge M w_0\) 在两端取极限得到 (2) 的端点值。以上子列证明同样适用于 \(b\to b_0\in(0,\infty)\)，故得到前述局部一致性。

在 \(s>0\) 上，\(s/\Lambda_n(s)\) 扫过全部正数。由 (9)，
\[
 \frac{\Lambda_n(s)}M=\sum_\beta
           \frac{w_\beta}{1+(s/\Lambda_n(s))\beta}.
\]
部分分式及常数项唯一，故整条临界曲线恢复 \(H\) 在平均值向量 \(u\) 下的谱测度。零权重特征值不可见，也没有由此恢复整个矩阵。这是对假定匹配的两体作辅助角谱检验，尚不能从原题的一束观测直接读出该曲线或排除全部匹配。
