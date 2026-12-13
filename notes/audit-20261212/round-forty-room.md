# 第四十轮　横交双壁的正负谱与单波方向检验

[第 39 轮的单室远差界](round-thirty-nine-room.md) · [原壁密度拼接](round-thirty-eight-assembly.md) · [第 32 轮的严格嵌套谱界](round-thirty-two-joint.md)

**要检验的现象。** 在互不包含分支，即使微分迹、辅助出射差都不降秩，仍可检验一个厄米矩阵的正负谱。对候选的两相平面，它在每个阈值上都只能与一张由已知几何确定的比较矩阵相差一个计数。正、负两侧还必须各有固定比例的特征值，大小不能低于式 (1)。若反方向不匹配，最前面的正负两个特征值还要以**同一斜率**线性增长，而校正矩阵虽有线性增长的范数，迹却必须按阶乘衰减。

对任意两个不同实体，第 6 节给出含常数列的厄米矩阵何时比实际辅助出射差**恰好多一秩**的判据。给定方向可以直接代入矩阵恒等式 (15)。若反向入射不匹配，充分高的有限阶上 (15) 只能容许这一个实方向。对严格嵌套、夹层重数恰为二的情形，两份厄米矩阵最终都须满秩且各有且仅有一个负特征值。

这里的角度变量用于在候选几何上解辅助正问题。原题仍只假设给定一束平面波的全方向复远场相同。

## 1　互不包含的两体

给定 \(k>0\)，两个有界、非空、连通 \(C^\infty\) 三维域 \(D_i\)，各自外域 \(X_i=\mathbb R^3\setminus\overline D_i\) 连通，**互不包含**。总场在壁上取零，散射修正满足 Sommerfeld 出射条件，远场按 \(e^{ikr}/r\) 归一。令 \(F_i g\) 为入射
\[
            H_g(x)=\int_{S^2} e^{ik\theta\cdot x}g(\theta)\,dS_\theta
\]
的散射远场，\(F=F_1-F_2\)，球面内积取第一项线性。暂不假设有同测。给非恒零连续权 \(W\)，要求在实球上的一致多项式逼近误差到 \(n\) 阶至多 \(C_0^{n+1}/n!\)。可取 1，也可取任一单束真实平面波的散射振幅作对径共轭。

在球面次数至多 \(N\) 的复多项式空间 \(\mathcal P_N\) 或其零均值子空间上考虑厄米型
\[
                            Q(p)=\Re\langle F(Wp),Wp\rangle.
\]
记 \(\lambda_j^\pm(N)\) 分别为 \(Q,-Q\) 的第 \(j\) 大正特征值，不足补零。则有只依赖固定实验及权的 \(c>0,C>1\)，使得
\[
 \boxed{\quad
  \exp(-C\sqrt j\log(j+1))\le \lambda_j^\pm(N)
                  \le \frac{C^{\ell+1}}{(\ell!)^2},\qquad
       1\le j\le c N^2,\qquad \ell=\lfloor\sqrt{j-1}\rfloor .
       \quad}                                                         \tag{1}
\]
上界对全部 \(j\) 成立。在整个球面 \(L^2\) 上，两边界都适用于所有 \(j\ge1\)。取 \(W=1\)，得到 \(F\) 的奇异值至少为 \(\exp(-C\sqrt j\log(j+1))\)。有限阶中下界只保留固定比例的列，和[上轮式 (7)](round-thirty-nine-room.md)覆盖到末尾有限个例外以前各列的结论互补。这里增强了衰减率，且分两种符号计数。

这些结论不需要暴露交线横截、空腔可达、非陷获或排除内部共振。第 2 至 4 节给出证明。

## 2　如何从一颗内部小球得到确定符号

### 2.1　固定障碍物的符号

在单体 \(D\) 写 \(E=H_g\)，出射修正为 \(s\)，实体外法导 \(q=\partial_\nu(E+s)\)。将总场向实体内部补零，分布作用给出负单层散射公式。用 \(s=-E\) 的壁值，内外分别作 Green 配对，对充分大的固定球 \(B_R\) 有
\[
 \begin{aligned}
 -4\pi\Re\langle F_Dg,g\rangle
 &=\Re\int_{\partial D}q\bar E\\
 &=\int_D (|\nabla E|^2-k^2|E|^2)
    +\int_{B_R\setminus\bar D} (|\nabla s|^2-k^2|s|^2)
    -\Re\int_{\partial B_R}\partial_r s\,\bar s .
 \end{aligned}                                                       \tag{2}
\]
截断外域在内边界用的是 \(-\nu\)。直接推得
\[
 \begin{aligned}
 |\Re\langle F_Dg,g\rangle|&\le C\|E\|_{H^1(D)}^2,\\
 -\Re\langle F_Dg,g\rangle|&\ge c\|E\|_{H^1(D)}^2
       &&\text{对满足固定有限个复线性条件的 }g .
 \end{aligned}                                                       \tag{3}
\]
第一式用迹及提升定理、固定外域出射问题的有界逆，见[截球证明](../../experiments/danus/signed-runs/round31-fixed/1cc3efa01013b6d9.md)。第二式分别使 \(E,s\) 正交于两个有界域中 Neumann 谱不超过 \(2k^2\) 的模态。再令 \(s\) 在 \(\partial B_R\) 的有限个低球谐为零。高阶出射法导乘子是 \(-(\ell+1)/R+O(1/\ell)\)，实部为负。两个体积分从而控制相应的 \(H^1\) 范数，球面项不减小下界。

### 2.2　指定内球有场，另一实体附近几乎无场

在 \(D_1\setminus\overline D_2\) 内取三个闭包逐层紧含的同心球 \(B\Subset B'\Subset B''\)。在 \(D_2\) 外选一个足够小的光滑法向扩张 \(V\)，使 \(\overline D_2\subset V,\ \bar V\cap\overline{B''}=\varnothing\)。其外域连通，且 \(\mathbb R^3\setminus(\bar B\cup\bar V)\) 连通，因为在 \(V\) 外沿路径穿过 \(B\) 的一段可沿稍大的同心球绕开。

记 \(X_N^0=\{H_g|_{B\cup V}:g\in\mathcal P_N\}\)，用两块上的体积 \(L^2\) 范数。对 \(B''\) 中任意 Helmholtz 解 \(u\)，有
\[
       \operatorname{dist}\big((u|_B,0),X_N^0\big)
               \le C e^{-c_1N}\|u\|_{L^2(B'')}.                       \tag{4}
\]
证明用对偶。任取 \(f\perp X_N^0,\ \|f\|_2=1\)，定义
\[
        v(x)=\int_{B\cup V}
              \frac{e^{ik|x-y|}}{4\pi |x-y|}\,\bar f(y)\,dy .
\]
其远场至 \(N\) 阶的球谐全为零，因为与共轭球谐的积分就是将 \(\bar f\) 与对径共轭密度的入射配对。在固定包围球外只有高阶出射项。包围球上 \(v\) 一致有界，半径放大到两至三倍后球 Hankel 径向比至多为 \(C2^{-\ell}\)，故此环带的 \(L^2\) 范数不超过 \(C2^{-N}\)。如[上一轮的定量传播](../../experiments/danus/signed-runs/round39-room/b8b1e8cc80e15934.md)，调和提升的局部估计和三球插值将小量传至 \(\partial B'\) 的固定邻域。这次只需有限个固定内球，故 \(\|v\|_{C^1(\partial B')}\le Ce^{-c_1N}\)。在 \(B'\) 配对 \(u,v\)，由 \((-\Delta-k^2)v=\bar f\) 得 (4)。这里可用局部 \(H^2\) 正则性或先将体源在 \(L^2\) 中光滑逼近。整个传播都在两块闭集外，无须让物理场穿过障碍物的壁。

## 3　制造足够多的正负方向

记 \(\Pi_n\) 为到 \(\mathcal P_n\) 的正交投影。以 \(B\) 的球心为原点，取截至 \(n\) 阶的正则球谐波，张成 \((n+1)^2\) 维空间。径向分量 \(4\pi i^\ell j_\ell(kr)\) 在任一固定球的径向 \(L^2\) 范数介于 \(C^{-\ell-1}/\ell!\) 和 \(C^{\ell+1}/\ell!\) 之间。这由 \(j_\ell\) 在小环带的幂级数首项及在大球的同级数上界给出。故这些解在 \(B''\) 上的范数至多为 \(C^{n+1}\|u\|_{L^2(B)}\)。

取 \(n=\lfloor c_2 N\rfloor\)，\(c_2>0\) 足够小。在 (4) 作正交投影，线性地选出 \(g\in\mathcal P_N\)，有
\[
 \|H_g-u\|_{L^2(B)}+\|H_g\|_{H^1(D_2)}
       \le C e^{-c_3 N}\|u\|_{L^2(B)},\qquad
 \|g\|_2\le C^{N+1}N!\,\|u\|_{L^2(B)}.                              \tag{5}
\]
导数项由 \(\overline D_2\subset V\) 的内点估计给出。第二式还需处理球心偏离原点。以 \(x_0\) 为中心的新坐标下密度为 \(e^{ik\theta\cdot x_0}g\)，将该相位用固定次数 \(L_0\) 的多项式一致逼近到 \(1/2\)，则新密度到 \(N+L_0\) 阶仍至少保留一半范数。在 \(B\) 中应用上述径向下界，阶乘的固定偏移可吸收到 \(C^{N+1}\)。由第一式，\(N\) 大时 \(u\mapsto g\) 单射。

**加入权 \(W\)。** 从 \(\mathcal P_{3N}\) 到 \(\mathcal P_{2N}\) 的 \(p\mapsto\Pi_{2N}(Wp)\) 有范数至多 \(C^{N+1}\) 的右逆。事实上取固定开帽使 \(|W|\) 在其中远离零。任意 \(f\in\mathcal P_m\) 满足
\[
             \|f\|_{L^2(S^2)}\le C^{m+1}\|f\|_{L^2(\text{开帽})}.       \tag{6}
\]
在穿过最大点和帽中心的大圆上乘 \(e^{imt}\)，用固定短弧内 \(2m+1\) 个等距点作插值。第 \(j\) 个分母至少为 \((c/m)^{2m}j!(2m-j)!\)，故较小帽中最大值至少是全局最大值的 \(C^{-m-1}\) 倍。各大圆上的导数由 Fourier 系数控制在 \(C(m+1)^2\) 倍全局最大值以内，故大帽内半径至少 \(C^{-m-1}\) 的小盘仍保留一半此下界，得 (6)。现在 \(f\in\mathcal P_{2N}\) 时，\(\bar W f\) 的 \(3N\) 阶以上尾部至多 \(C_0^{N+1}\|f\|_2/N!\)，小于 (6) 产生的下界的一半，伴随映射由此有下界，得所需右逆。

取该右逆使 \(\Pi_{2N}(Wp)=g\)。由 (5) 有 \(\|p\|_2\le C^{N+1}N!\,\|u\|_{L^2(B)}\)。低阶全消后，在任一固定有界窗口，
\[
          \|H_{Wp}-H_g\|_{C^1}
                     \le \frac{C^{2N+1}}{(2N)!}(\|p\|_2+\|g\|_2).
\]
这是直接展开平面波和一次导数的结果。一份 \(N!\) 的代价仍远小于 \((2N)!\)，故 (5) 的第一式对 \(Wp\) 仍成立。**替换完成以后**再对新的入射施加第 1 体的 (3) 有限个条件，必要时同时令 \(p\) 零均值，尚有至少 \(cN^2\) 维。在此空间
\[
 -Q(p)\ge c\|H_{Wp}\|_{L^2(B)}^2-C\|H_{Wp}\|_{H^1(D_2)}^2
          \ge c'\|u\|_{L^2(B)}^2
          \ge e^{-CN\log(N+1)}\|p\|_2^2.                               \tag{7}
\]
两体交换便得正号子空间。上述 \(p\) 次数至多 \(3N\)，取 \(N\) 为 \(\sqrt j\) 量级，调小 (1) 的比例即可装入给定的截断阶数中。

反向，令 \(\Pi_{\ell-1}(Wp)=0\)，至多扣除 \(\ell^2\) 维。余下两实体上的 \(H^1\) 范数均至多为 \(C^{\ell+1}\|p\|_2/\ell!\)，由 (3) 第一式和极小极大原理得 (1) 上界。

## 4　物理壁给出的检验

### 4.1　不先指定方向的两相计算

以下再假定同一实方向 \(d\) 的入射 \(e^{ikd\cdot x}\) 给出相同完整复远场 \(A\)，总场分别为 \(U_i\)。取配对的实二维平面
\[
              w=(w_1,w_2),\qquad
              w_i=\alpha U_i+\bar\alpha\bar U_i.
\]
两壁必须使用**同一** \(\alpha\in\mathbb C\)。在这个平面上令 \(Jw\) 对应于 \(-i\alpha\)。写
\[
 \begin{split}
 b_w(\omega)&=-\frac1{4\pi}\int_{\partial D_i}
                e^{-ik\omega\cdot x}\,\partial_{\nu_i}w_i\,dS,\\
 T&=\nabla/(ik),\qquad \tau=ik/(2\pi),\qquad
 W(\omega)=\overline{A(-\omega)} .
 \end{split}
\]
外法向均指向物理外域。取 \(p(T)w_i\) 的完整壁值解第 \(i\) 体外部出射 Dirichlet 问题，记两份辅助远幅之差为 \(\Delta_w p\)。值迹可由壁上零值、真实法导及 Helmholtz 法向递推获得。

[上一轮的单壁公式](../../experiments/danus/signed-runs/round39-weighted/4b43e4e09a35fd61.md)给出
\[
 b_w=\alpha A+\bar\alpha W,\qquad
 \Delta_w p=\tau\bar\alpha F[W(p-p(-d))],\qquad
                  A_i^-=(1+\tau F_i)W ,                               \tag{8}
\]
\(A_i^-\) 表示反方向入射远幅。特别有 \(b_w\) 在两壁一致，\(\Delta_{Jw}=i\Delta_w\)。由 (1)，\(p\mapsto F(Wp)\) 不可能在所有多项式上至多一维，故有一个有限阶多项式使 \(F[W(p-p(-d))]\ne0\)。在该截断上 \(w\mapsto\Delta_w\) 实线性单射，因而可由差响应唯一恢复 \(J\)。在待验平面上若这一等式不成立即可排除。高重数时须检查可能的物理平面，一个随意选取的二维子空间失败不足以排除原题。

### 4.2　所有阈值的计数和迹

固定任意 \(w\ne0\)，在**含常数**的 \(\mathcal P_N\) 定义
\[
 \begin{aligned}
 B&=b_w-i b_{Jw},\qquad b=\bar B\,F(B),\\
 S_N p&=\Pi_N\big[\bar B(2/\tau)\Delta_w p\big],\qquad
 Q_N p=\Pi_N[\bar B\,F(Bp)],\qquad
 H_N=(S_N+S_N^*)/2 .
 \end{aligned}
\]
这些待验量均不使用 \(d\)。由 (8) 有 \(B=2\bar\alpha W\ne0\)，且
\[
                      (S_N-Q_N)p=-p(-d)\,\Pi_N b.                     \tag{9}
\]
因而 \(S_N-Q_N\) 秩至多一。对**任意实阈值**，\(H_N\) 与 \((Q_N+Q_N^*)/2\) 严格超过此值的特征值个数相差至多一。证明只需把相应正子空间限制到余维一的 \(p(-d)=0\)，再交换次序。同理适用于相反数。所以 (1) 的下界对 \(H_N\) 两个符号均成立，调小 \(c\)、增大 \(C\) 即可。上界从第二个特征值起适用，改取 \(\ell=\lfloor\sqrt{j-2}\rfloor\)。

还可对 (9) 的**非厄米**矩阵检验
\[
                 |\operatorname{Tr}(S_N-Q_N)|\le C^{N+1}/N!.          \tag{10}
\]
这是互易性给出的额外消去。各体的平面波振幅满足 \(A_i(-d,\theta)=A_i(-\theta,d)\)。证明在壁上对两种整入射及总场法导作双线性反对称配对。两整入射项由内部 Green 公式相消，另两项用壁值为负散射修正，因两者均出射，外域双线性通量为零。于是由负单层远幅公式得到互易性。原同测使 \((Fg)(-d)=0\) 对任意光滑密度 \(g\) 成立，因而 \(b(-d)=0\)。

\(b\) 是两份紧支壁积分的乘积，核指数可合并，故一致多项式误差仍为 \(C^{N+1}/N!\)。阶数 \(N\) 的评价泛函范数为 \((N+1)/\sqrt{4\pi}\)，于是 \(|(\Pi_N b)(-d)|\) 也只需同型阶乘误差。由 (9)，迹恰为 \(-(\Pi_N b)(-d)\)。即使去常数后的辅助出射差满列秩，(10) 仍可检验。

若 \(FW=0\)，两体也在 \(-d\) 匹配，\(S_N=Q_N\) 全部有界。这要求每个差异室的重数至少为四，见 (8) 所引事实。否则 \(b\ne0\)，并且
\[
 \begin{split}
 \|S_N-Q_N\|&=(N+1)\|b\|_2/\sqrt{4\pi}+o(1),\\
 \lambda_1^\pm(H_N)&=(N+1)\|b\|_2/(2\sqrt{4\pi})+O(1).
 \end{split}                                                          \tag{11}
\]
第一式用 (9) 的两因子范数。将 \(\Pi_N b\) 正交投影到评价向量的垂直空间，校正的算子范数正是 (10) 的左端量。两因子正交时，秩一算子的厄米部分在其张成空间上的两个特征值为模长乘积的一半，符号相反。加回一致有界的 \(Q_N\) 厄米部分即得第二式。

(10) 约束的是至多秩一的校正 \(S_N-Q_N\)，它与去常数后的辅助响应能否满秩是两项不同的检验。式 (9) 还给出方向性更强的有限阶检验：任一非零校正行在多项式空间上须为同一实球点评价的倍数。常数列定标后，一次列确定该球点，其余列必须等于相应高次单项式。这一读法直接来自 (9)，未另行送审。

## 5　包含、任意接触与角窗

本节不假设同测。允许两个不同实体有任意相切、重合开片或不规则差异域，仍各自光滑且外域连通。定义物理散射算子及相对厄米算子
\[
      \mathscr S_i=I+\tau F_i,\qquad
      \mathcal C=\operatorname{Herm}(\mathscr S_1^*F)
                =\operatorname{Herm}(\mathscr S_2^*F).
\]
因 \(\mathscr S_1-\mathscr S_2=\tau F\)，两表达式的差取自斜厄米算子。由光滑密度 Herglotz 入射的入、出球波系数 \(-g(-\omega)/\tau,\ g(\omega)/\tau\) 和总场零通量，\(\mathscr S_i\) 等距；由 \(F_i\) 紧性知其满射，故为酉算子。

取任意非空开入射窗 \(U\) 和观测窗 \(V\)，两者可以不交。记 \(J_U\) 为补零，\(J_V^*\) 为限制。计数结论如下。

| 几何 | \(J_U^*\mathcal C J_U\) 的谱 | \(J_V^*FJ_U\) 的奇异值 |
|---|---|---|
| \(D_1\subsetneq D_2\) | 负谱至多有限个，正谱满足 (12) | 满足 (12) |
| \(D_2\subsetneq D_1\) | 正谱至多有限个，负谱的绝对值满足 (12) | 满足 (12) |
| 互不包含 | 正负两侧各无限，按模均满足 (13) | 满足 (13) |

按各自降序记对应正数为 \(\sigma_j\)，则
\[
 \begin{aligned}
 \log\sigma_j&=-\sqrt j\log j+O(\sqrt j),                               \tag{12}\\
 -C\sqrt j\log(j+1)&\le\log\sigma_j\le-c\sqrt j\log(j+1)
                             &&\text{对充分大的 }j.                     \tag{13}
 \end{aligned}
\]
第一列谱是**先组成完整相对算子再限制入射窗**，仍要使用所有中间观测方向。第二列直接作用于两小角窗上的普通远场差。这里区分两种数据要求。

### 5.1　不在间隙上作积分

设 \(D_1\subsetneq D_2\)。令 \(w_i=E\) 于 \(D_i\)，\(w_i=-s_i\) 于 \(X_i\)，连续取迹。写 \(Zg=\delta=w_2-w_1\) 限制在固定大球 \(B_R\)，定义
\[
 a(v,w)=\int_{B_R}(\nabla v\cdot\nabla\bar w-k^2v\bar w)
                -\langle T_Rv,w\rangle_{\partial B_R},
\]
其中 \(T_R\) 是精确出射球面 Dirichlet 到 Neumann 映射。两体分别有
\[
 a(w_i,v)=\int_{\partial D_i} q_i\bar v,\qquad
 a(w_i,w_i)=-4\pi\langle F_i g,g\rangle .
\]
因为 \(\delta=0\) 在 \(D_1\) 内，由内侧取迹得到 \(a(w_1,\delta)=0\)。出射场的反厄米部分满足
\[
                a(v,w)-\overline{a(w,v)}
                            =-2ik\langle v_\infty,w_\infty\rangle .
\]
在球外 \(\delta,w_1\) 的远幅依次为 \(Fg,-F_1g\)。将 \(a(w_2,w_2)-a(w_1,w_1)\) 展开，交叉项为 \(2ik\langle Fg,F_1g\rangle\)，移项得
\[
             \boxed{4\pi\langle\mathscr S_1^*F g,g\rangle
                                  = a(Zg,Zg).}                         \tag{14}
\]
整个证明只在球和两张原壁使用迹，接触导致的间隙退化不影响等式。

如式 (3)，对球内场施加固定有限余维的条件后，\(\Re a(v,v)\ge c\|v\|_{H^1(B_R)}^2\)。在这些条件的正交补上加充分大的有限秩正修正，便得全空间实部强制的 \(a_0\)。因此相对厄米型的负指数有限。又有 \(\|Z(I-\Pi_{n-1})\|\le C^{n+1}/n!\)。令 \(Y=\operatorname{ran}(Z\Pi_{n-1})\)，以 \(a_0(v-Pv,y)=0,\ y\in Y\) 定义斜投影 \(P\)，由强制性有一致范数界。近似式 \(a_0(PZg,Zh)\) 只用至多 \(n^2\) 维，余项在任一输入属于 \(\mathcal P_{n-1}\) 时为零，故可对两侧同时用高阶尾，误差至多 \(C^{n+1}/(n!)^2\)。原来的有限秩修正照取，酉因子不损失奇异值。这给出 (12) 的上界；正谱上界也可直接令 \(\Pi_{n-1}g=0\)。

下界利用包含是严格不等的这一点。在 \(D_2\setminus\overline D_1\) 内有固定小球，球上 \(\delta\) 等于第 1 体总场。对 \(g\in\mathcal P_n\)，由第 3 节的球谐估计和[第 39 轮第 2.2 节](round-thirty-nine-room.md)从任一内球到外球的固定球链，
\[
                \|Zg\|_{H^1(B_R)}\ge C^{-n-1}\|g\|_2/n!.
\]
确切地，入射在 \(B_1\) 内有上述径向下界，任何较大固定球内的入射范数至多为 \(B_1\) 内的 \(C^{n+1}\) 倍。内球上的总场按此局部先验经固定次三球插值传至外球，外球 Cauchy 数据又向内恢复 \(E\)，从而得到所写的下界。对 \(Zg\) 施加固定有限余维条件后，(14) 给出维数至少 \((n+1)^2-O(1)\) 的空间，其相对厄米型下界为 \(C^{-n-1}\|g\|_2^2/(n!)^2\)。酉性及 Cauchy–Schwarz 给同阶奇异值下界。取 \(n=\sqrt j+O(1)\) 即得 (12)。反包含时交换编号即可。

### 5.2　互不包含与任意角窗

在互不包含分支，取第 3 节中 \(W=1\) 的局部化空间。相对厄米型比 (7) 的普通厄米型多一项
\[
               \Re[-\tau\langle Fg,F_1g\rangle].
\]
自配对的实部为零，余项至多 \(C\|E\|_{H^1(D_1)}\|E\|_{H^1(D_2)}\)。因后者相对前者指数小，此项无法抵消 (7) 的严格负号。交换两体同样得到严格正号。上界只需单侧截断 \(\|F(I-\Pi_{n-1})\|\le C^{n+1}/n!\)。此处仍没有得到 (12) 的尖锐系数。

对角窗，(6) 给 \(\Pi_m J_U\) 一个范数至多 \(C_U^{m+1}\) 的右逆。从前面任一个 \(n\) 阶子空间出发，取 \(m=\lceil L n\rceil\)，其中 \(L\) 为充分大的固定数。将 \(g\) 线性地换为 \(\tilde g=J_U h\)，使 \(\Pi_m\tilde g=g\)，且 \(\|h\|_2\le C_U^{m+1}\|g\|_2\)。两份入射之差的矩至 \(m\) 阶全消，故两个实体上 \(H^1\) 改变至多 \(C^{m+1}\|g\|_2/m!\)。由 (14) 或 (2) 和相对交叉项，相对厄米型改变至多 \(C^{m+1}\|g\|_2^2/m!\)。取 \(L\) 大于前述下界中 \(n\log n\) 的系数，误差就小于其一半。按 \(\|h\|_2\) 重新归一只损失 \(e^{Cn}\)，保持 (12) 的首项及 (13) 的量级。

最后，\(\|FJ_U h\|_2\) 在同一空间有同阶下界。其远幅在全实球面有 \(C^{m'+1}\|h\|_2/m'!\) 的一致多项式逼近误差，因固定光滑壁解的法导有统一 \(L^1\) 控制。取 \(m'=\lceil L'n\rceil\) 足够大，在 \(V\) 对逼近多项式用 (6)，误差乘上 \(C_V^{m'+1}\) 仍小于全球下界一半。故限制到 \(V\) 又只损失 \(e^{Cn}\)，不要求 \(U\cap V\ne\varnothing\)。

## 6　完整多项式空间的精确增秩与方向恢复

### 6.1　任意几何的光学恒等式

重新假定第 4 节的同测与两相配对。现在允许任意两个不同的候选实体。由于第 5 节给出 \(F\) 的无限秩，\(W\) 实解析且几乎处处非零，\(W\mathcal P_N\) 的并在球面 \(L^2\) 稠密，故第 4.1 节恢复 \(J\) 的办法始终适用。为免与第 4 节的普通厄米部分相混，另取相对算子
\[
 R=\mathscr S_2^*F,\quad Dp=(2/\tau)\Delta_w p,\quad
 L(p,q)=\langle\mathscr S_2^*Dp,Bq\rangle,\quad
 a(p)=L(p,1),\quad \ell(p)=p(-d).
\]
写 \(c_k=k/(4\pi)\)，\(r_N=\operatorname{rank}(D|_{\mathcal P_N})\)，
\(n_N=(N+1)^2-1\)。该处的 \(D\) 表示辅助差映射，\(D1=0\)。取
\(\operatorname{Im}L=(L-L^*)/(2i)\)，\(\operatorname{Re}L=(L+L^*)/2\)。
则有精确的有限维恒等式
\[
 \boxed{\quad
 \operatorname{Im}L(p,q)=c_k\langle Dp,Dq\rangle+
       \frac{a(p)\overline{\ell(q)}-\ell(p)\overline{a(q)}}{2i}.
 \quad}                                                               \tag{15}
\]
这给出一个可检验的必要条件。给定 \(d\) 时，在球谐基逐项代入就能检验，不必选定旋转参数。右边的第一项需要辅助差列的**完整远场**内积。有限维指的是试验多项式的个数，未主张用有限个观测点代替该积分。

由 \(\mathscr S_2^*\mathscr S_1=I+\tau R\) 酉，\(R\) 正规，且
\(\operatorname{Im}\langle Rh,h\rangle=c_k\|Fh\|^2\)。置
\(p_0=p-\ell(p)\)，由 (8) 有 \(Dp=F(Bp_0)\)，于是
\[
          L(p,q)=\langle R(Bp_0),Bq_0\rangle+
                        a(p)\overline{\ell(q)}.
\]
极化即得 (15)。这里选 \(\mathscr S_2^*\) 确保光学项为正。

沿代数分解 \(\mathcal P_N=\ker\ell\oplus\mathbb C1\)，首块为正半定、秩 \(r_N\)，常数对角为零，通向常数的交叉项 \(a/(2i)\) 在首块的核上为零。删去该核后，若 \(a|_{\mathcal P_N}\ne0\)，首块的 Schur 补严格为负，反之为零。故
\[
 \boxed{\quad
   (\# +,\# -,\operatorname{rank})(\operatorname{Im}L)=
        (r_N,\varepsilon_N,r_N+\varepsilon_N),
        \qquad
        \varepsilon_N=\mathbf1_{\{a|_{\mathcal P_N}\ne0\}} .
 \quad}                                                               \tag{16}
\]
这是与实际差映射秩的等式。常数列在 \(D\) 中消失，在厄米化后会增加一个负方向。判据由 \(a\) 决定，不需要预先知道高重数时损失了几个列方向。

### 6.2　方向未知时

若 \(\varepsilon_N=1\)，使 (15) 成立的实单位方向至多两个。事实上任意两个解的泛函差 \(s\) 满足 \(a(p)\overline{s(q)}=s(p)\overline{a(q)}\)。取 \(a(q)\ne0\)，得 \(s\) 是 \(a\) 的实倍数。算法上可先解 (15) 的实线性方程，将解族限制到三个一次坐标多项式，取实球交点，再对其余所有列核对是否确为同一点的评价。若 \(a\) 在一次坐标上均为零，则坐标至多有一个取值。记得所得球点是 \(-d\)。

除非反方向也匹配，否则所有充分高的有限阶都有 \(\varepsilon_N=1\)，且真正方向是唯一解。证明写作
\[
      a(p)=\int_{S^2}p f\,dS-p(-d)\int_{S^2}f\,dS,\qquad
                  f=B\,\overline{R^*B}.
\]
由多项式在连续函数中的稠密性，\(a\) 在所有阶上恒零当且仅当 \(f=0\) 几乎处处。由 \(B\) 几乎处处非零及 \(R\) 正规，等价于 \(FB=0\)，即反向也匹配。若从 \(N_0\) 阶起 \(a\) 非零而有任意高阶的第二方向，限制到 \(N_0\) 阶后第二方向及比例常数只能固定。于是两个不同点评价之差在所有多项式上等于 \(a\) 的非零实倍数。但上式的测度在第二点没有原子，矛盾。这里没有给出首个有效阶数的一致上界。

**交叉复核补充，未单独送审。** 若允许直接使用两体解算器的完整输出，(8) 给出更短的定向公式。在已经恢复 \(J\) 且 \(FB\ne0\) 时，
\[
        \ell(p)=\frac{\langle F(Bp)-Dp,FB\rangle}{\|FB\|_2^2}.
\]
取三个一次坐标即读出 \(-d\)。恢复 \(J\) 本身可能需要更高阶。辅助入射、两体解算器以及候选相位平面都属于数学检验的输入，原实验只给出一束入射的远场。

若只保留 (15) 中的厄米型数据，也可给出明确的阶数和余量。对实多项式写 \(x=\Im a\)，\(M=2\Re(\operatorname{Im}L-c_k\langle D\,\cdot,D\,\cdot\rangle)\)。则
\[
 M=x\otimes\ell+\ell\otimes x,\qquad
 \ell(q)=\frac{M(p,q)}{x(p)}-\frac{x(q)M(p,p)}{2x(p)^2}\quad (x(p)\ne0).
\]
由于 \(x(p)=\int p\Im f-c_k\|FB\|_2^2\ell(p)\)，且 \(R\) 正规，\(\|R^*B\|_2=\|FB\|_2\)，有
\[
 \|x\|_{(\mathcal P_N(\mathbb R))^*}\ge
    c_k\|FB\|_2^2\frac{N+1}{\sqrt{4\pi}}-\|B\|_\infty\|FB\|_2 .
\]
故 \(N+1>\sqrt{4\pi}\|B\|_\infty/(c_k\|FB\|_2)\) 即足够。对 \(N\ge1\) 代入错误实方向 \(d'\)，(15) 的残差算子范数至少为
\(\|x\|\sqrt{3/(4\pi)}|d-d'|/2\)。确实，实对称张量 \(x\otimes y+y\otimes x\) 的算子范数至少 \(\|x\|\|y\|\)，令 \(y\) 为两点评价之差，并限制到归一化的一次坐标子空间即可。这里的阈值依赖反方向失配，没有给出跨几何统一阈值。

### 6.3　严格嵌套时任意重数的正谱

再设 \(\overline D_1\subset D_2\)，夹层连通，\(m\) 为其在 \(k^2\) 的完整复 Dirichlet 重数，\(a_0=m-2\)。取充分大的固定实数 \(\sigma>0\)，定义
\[
            H_\sigma=\operatorname{Re}L+\sigma\operatorname{Im}L.
\]
式 (16) 的三个数对 \(H_\sigma\) 原样成立。把第 \(j\) 大正特征值记作 \(\lambda_j\)，不足补零，按全空间的球面 \(L^2\) 范数计。取 \(l=\lceil\sqrt j\rceil\)，则有与 \(j,N\) 无关的 \(C>1\) 使
\[
 \begin{aligned}
      \lambda_j&\ge C^{-l}/(l!)^2 && (1\le j\le n_N-a_0),\\
      \lambda_j&\le C^l/(l!)^2    && (2\le j\le (N+1)^2).
 \end{aligned}                                                        \tag{17}
\]
因此去掉首个正特征值及至多 \(m-2\) 个末端方向，正谱满足 (12) 的尖锐首项。若 \(m=2\)，每阶都有 \(r_N=n_N\)，反向匹配不可能。两个厄米型在充分高阶均可逆，惯性为 \((n_N,1)\)。

**证明。** 令 \(Qh\) 是第 2 体对密度 \(h\) 的物理总场法导，值于 \(X=H^{-1/2}(\partial D_2)\)。令 \(\mathcal T\subset X\) 为夹层全部模态在外壁的法导空间，维数 \(m\)。[共振因子分解](../../experiments/danus/signed-runs/round32-pencil/e5ed33f332f147fb.md)和[第 32 轮的投影证明](../../experiments/danus/signed-runs/round32-galerkin/d0979cb07a0a71c8.md)给出
\[
 \Re[(1-i\sigma)\langle Rh,h\rangle]\asymp
                   \operatorname{dist}_X(Qh,\mathcal T)^2.
\]
其核为 \(\ker F\)，因为分解中的两端因子是 \(Z=\Pi_{\mathcal T^\perp}Q\) 及其伴随。对 \(p\in\ker\ell\)，左端取 \(h=Bp\) 即 \(H_\sigma(p,p)\)。通向常数的交叉项改为 \((1-i\sigma)a/2\)，仍在首块的核上消失。重复 Schur 补证明即得 (16)。

在 \(\ker\ell\) 上再令 \(Bp\) 的次数低于 \(L_0\) 的矩为零，总余维至多 \(1+L_0^2\)。入射指数的 Taylor 展开和固定外域的有界解算子给出 \(\|Q(Bp)\|_X\le C^{L_0+1}\|p\|_2/L_0!\)。取 \(L_0=\lfloor\sqrt{j-2}\rfloor\)，由极小极大原理得上界。

下界只利用 \(\mathcal T\) 中的物理二维子空间 \(\mathcal T_2\)。它由 \(Q\) 作用于
\[
       a_\beta=\beta_1\delta_d+\beta_2(\delta_{-d}-\tau W)
\]
张成。两个总场恰为 \(U_2,\bar U_2\)，可由入球波系数核对。它们在外壁的法导与从夹层内侧取到的法导一致，且两夹层模态独立，否则延拓到无穷将使两个反向入射模衰减后相关。没有假定其余 \(m-2\) 个模态来自某种入射。

沿用[角向矩估计](../../experiments/danus/signed-runs/round32-price/aa7b4c8da7301a39.md)。在第 2 体内固定小球，球心 \(x_0\)，令 \(\rho=e^{ik\theta\cdot x_0}\)。入射在此球内等于其物理总场法导的出射单层势。由球谐径向下界，
\[
       \|\Pi_M[\rho(h-a_\beta)]\|_2
                \le C^{M+1}M!\|Qh-Qa_\beta\|_X .
\]
现在取 \(p\in\ker\ell\cap\mathcal P_n,\ \|p\|_2=1,\ h=Bp\)。由 (6) 有 \(\|h\|_2\ge C_1^{-n-1}\)。取充分大的固定 \(H\)，
\(L_0=\lceil Hn/\log(n+2)\rceil,\ M=n+2L_0\)。因 \(\rho B\) 仍为紧支 Fourier 积分，\(\rho h\) 的 \(n+L_0\) 阶以上尾部至多 \(C^{L_0+1}/L_0!\)，对大 \(n\) 可压至 \(\epsilon=C_1^{-n-1}n^{-5}\)。在 \((n+L_0,M]\) 的频带中，两原子列的 Gram 对角为 \(((M+1)^2-(n+L_0+1)^2)/(4\pi)\)，非对角由交错求和为 \(O(M)\)。光滑校正项 \(\rho W\) 范数有界。写 \(E=\|\Pi_M[\rho(h-a_\beta)]\|_2\)，可得
\[
      c\sqrt{nL_0}\,|\beta|\le E+\epsilon,\qquad
      C_1^{-n-1}\le E+\epsilon+C(M+1)|\beta|.
\]
由此 \(E\ge C_2^{-n-1}\)，且 \(M!/n!\le e^{O(n)}\)，故
\[
        \operatorname{dist}_X(Q(Bp),\mathcal T_2)
                        \ge C^{-n-1}/n! .
\]
有限个小 \(n\) 用紧性补齐。若距离为零，两份入射在内球相同，全部球谐矩相同，光滑密度与两原子的等式只能令两原子系数为零，违背 \(\|h\|_2>0\)。

最后再加至多 \(a_0\) 个条件 \(Q(Bp)\perp\mathcal T\ominus\mathcal T_2\)，则到两空间的距离相等，故得到至少 \((n+1)^2-1-a_0\) 维的正下界空间。选满足该维数不小于 \(j\) 的最小 \(n\ge1\)，则 \(n\le N\) 且 \(n=l+O_m(1)\)。代入极小极大原理得 (17)。反向匹配要求 \(m\ge4\)，如第 4.2 节，故 \(m=2\) 的增秩结论随即成立。

## 7　核验与一般问题的距离

| 本文范围 | Danus 事实与原证明 | 审稿 | 网关回执 |
|---|---|---|---|
| 第 1 至 3 节，互不包含的正负谱 | [3a2e72cdfe97417f](../../experiments/danus/signed-runs/round40-room/3a2e72cdfe97417f.md) | [0b542985a8b50ac6](../../experiments/danus/signed-runs/round40-room/verification.json) | [room](../../experiments/danus/signed-runs/round40-room/receipt.json) |
| 第 4 节，秩一校正、迹与两端增长 | [0cc3b76f43fea55b](../../experiments/danus/signed-runs/round40-sign/0cc3b76f43fea55b.md) | [f889ae8f4dbc8596](../../experiments/danus/signed-runs/round40-sign/verification.json) | [sign](../../experiments/danus/signed-runs/round40-sign/receipt.json) |
| 第 5 节，真包含、接触与两角窗 | [b57b0dbd7c24705a](../../experiments/danus/signed-runs/round40-contain/b57b0dbd7c24705a.md) | [a1d56b8019184a0f](../../experiments/danus/signed-runs/round40-contain/verification.json) | [contain](../../experiments/danus/signed-runs/round40-contain/receipt.json) |
| 第 6 节，厄米秩、方向和严格嵌套正谱 | [147a5e0d63c4be56](../../experiments/danus/signed-runs/round40-strict/147a5e0d63c4be56.md) | [8617055fd42173dc](../../experiments/danus/signed-runs/round40-strict/verification.json) | [strict](../../experiments/danus/signed-runs/round40-strict/receipt.json) |

四份回执均为 Danus 独立 AI 书面审稿通过，原证明的 PDE 与谱论部分尚无 Lean 内核验证。本节未使用数值拟合判定任一非零量。

这些结果为固定几何给出必要检验。即使辅助出射差在去常数后满列秩，若 (15) 在指定方向上有一项失败，或增秩和符号不符 (16)，该配对平面仍可排除。真正的障碍是尚未证明任意两体的每个候选配对平面必有一项检验失败。方向恢复也以给定候选几何与配对平面为条件，不能直接从原题的一份远场恢复几何。一般唯一性与真实反例均未解决。
