# 第 125 轮　弯曲串联窗的出射约束和两相传递

[第 124 轮直窗](round-124-window.md) · [第 122 轮 §§3、8](round-122.md) · [第 75 轮直管](round-seventy-five-slot.md)

## 1　假设和新增结论

沿用[直窗 §1](round-124-window.md)的严格嵌套、真实单束同测、固定容器 \(K\)、外扩 \(K_t\) 和入射紧集。具体地，\(k=1,\ \lambda_2(K)=\lambda_3(K)=1,\ I\Subset O\subset K_t,\ \Omega=O\setminus\bar I\)，\(U=U_I|_\Omega\) 在两壁零迹且在外壁向外的法导为 \(q_O^d\)。要求每个单位实相的参考法导 \(b\cdot q_K^d\) 在整壁取严格两号，临界球时对全部入射成立。设 \(M_b=\|b\cdot U\|_{L^2(\Omega)},\ m=\min_{|b|=1}M_b,\ M=\max_{|b|=1}M_b\)。

仍要求上游 \(A\)、单管、下游 \(B\) 串联无旁路，管侧壁在 \(\partial I\)，整张 \(\partial O\) 在下游，沿截面切开的域 Lipschitz。记 \(E_s\) 为从管内弧长 \(s\) 到末端 \(L\) 的管段与 \(B\) 连同出口组成的开域。假设
\[
                  \lambda_1(E_0)\ge1+\delta,\qquad\delta>0 .
\]
管为以下嵌入的像
\[
 X(s,y)=\gamma(s)+\epsilon N(s)R_s(y),\qquad
     0<s<L\le L_0,\qquad y\in D.                                  \tag{1}
\]
\(\gamma\) 单位速，\(N\) 是两列正交单位法标架，允许扭转。\(D\subset\mathbb R^2\) 固定光滑有界连通，\(R_s\) 将其闭包光滑微分同胚地变为 \(\bar D_s\)。对标架和截面族取统一光滑界，截面映射及其逆一致双 Lipschitz，包含 \(s\) 导数的各阶界也固定。可取任意固定光滑族的子段。因而方向、宽度和形状均可变，变化在弧长尺度上受控。\(L/\epsilon\) 足够大，\(\epsilon,t\) 足够小。常数允许依赖这些固定界。

令 \(\mu_i(s)\) 为 \(D_s\) 的 Dirichlet 特征值，含重数。定义
\[
 \kappa_i(s)=\sqrt{\epsilon^{-2}\mu_i(s)-1},\qquad
 \Theta_i=\int_0^L\kappa_i(s)\,ds,\qquad
 \Theta_*=\tfrac12(\Theta_2+\Theta_3).
\]
若 \(\inf_s(\mu_3(s)-\mu_2(s))\) 有统一正下界，则以下 \(\Theta_*\) 可全部提高到 \(\Theta_3\)。\(\mu_2=\mu_3\) 全程成立时默认值已是 \(\Theta_3\)。一般允许重数变化。

**传递。** 有
\[
       m\ge c\epsilon^{-1} e^{\Theta_2},\quad
       M\ge c\epsilon^{-1} e^{\Theta_*},\quad
       m M\ge c\epsilon^{-2} e^{\Theta_2+\Theta_3}.                 \tag{2}
\]
§5 给出入口的一条正线性泛函，所有实相在此泛函上的投影同时受 \(C e^{-(\Theta_2-\Theta_1)}\) 压制。泛函由管和实际下游的 Dirichlet 问题决定，距入口首横模的误差至多 \(C(\epsilon+e^{-cL/\epsilon})\)。对弯管未声称原始首横模系数本身总有指数小界。

**同一截面的频移。** 有固定大常数 \(H>5\)，取 \(s_*=L-H\epsilon\)。在 \(s_*+2\epsilon\) 切去其后的管段和下游，记余域 \(A_*\)。则
\[
 \begin{split}
        \lambda_2(A_*)-1&\le C\epsilon e^{-2\Theta_*},\\
        \lambda_3(A_*)-1&\le C\epsilon e^{-2\Theta_2},\\
        (\lambda_2(A_*)-1)_+(\lambda_3(A_*)-1)_+
                      &\le C\epsilon^2 e^{-2(\Theta_2+\Theta_3)} .
 \end{split}                                                       \tag{3}
\]
直窗 (4a) 仍成立，\(\kappa_1 L\) 改为 \(\Theta_1\)。§7 把 (2) 和首模消去推广至只要求 \(\lambda_3(K)=1\) 的情形，并给 (3) 失效时夹层首值必须满足的指数界。若 \(K\) 为临界球 \(B_R\)，\(A\) 及至 \(s_*+3\epsilon\) 的管段位于 \(B_{R+h}\)，\(0\le h\le t\)，则
\[
                h+\epsilon e^{-2\Theta_*}\ge c\epsilon^5 .          \tag{4}
\]
特别 \(h=0\) 仍迫使 \(L/\epsilon\le C(1+|\log\epsilon|)\)。

## 2　任意分离截面先受两个真实约束

先不用 (1)。从[直窗 §2](round-124-window.md)可取有限组光滑测试 \(0\le\chi\le1\) 及 \(c>0\)，对于每个 \(|b|=1\) 都能使
\(\int_{\partial O}\chi\, b\cdot q_O^d\) 分别 \(\ge c,\ \le-c\)。这是精确同测、参考壁的两号和出射正问题紧性的输入。后面没有给实际夹层模任意指定法导。

若某 Lipschitz 截面分离出含整张外壁的下游，且下游首值严格大于一，则每个 \(b\cdot U\) 在此截面必取两号。否则用相反符号部测试下游方程得该部为零，外壁向外法导就不能取两号。特别两相的截面迹实线性独立。多块截面须在并集上应用这一结论。

还可令 \(z\) 在 \(E_0\) 解 \((-\Delta-1)z=0\)，外壁取 \(\chi\)，其余边界取零。由谱隙及 Newton 势比较有 \(0\le z\le C\)，详见直窗 §2。令 \(v=b\cdot U\)，在 \(E_0\) 取截断 \(\zeta\)，入口附近为零、外壁附近为一，则
\[
   \int_{\partial O}\chi\, b\cdot q_O^d
             =\int_{E_0}(z\nabla v-v\nabla z)\cdot\nabla\zeta .    \tag{5}
\]
由 \(Q(v,\zeta z)-Q(z,\zeta v)\) 得到，测试在入口附近已消失。若截断过渡区及其厚度 \(c\epsilon\) 的稍大邻域 \(J\) 体积至多 \(C\epsilon^3\)，\(|\nabla\zeta|\le C/\epsilon\)，该邻域仅可触及齐次侧壁，则
\[
                         \|v\|_{L^2(J)}\ge c\sqrt\epsilon .         \tag{6}
\]
这里厚度也可在管内用一张梯度 \(O(1/\epsilon)\) 的嵌套截断表达，允许其他不相邻的管段在空间中靠近。对 \(z,v\) 用 Caccioppoli，(5) 绝对值至多 \(C\epsilon^{-2}\|z\|_{L^2(J)}\|v\|_{L^2(J)}\)，再用 \(\|z\|_{L^2(J)}\le C\epsilon^{3/2}\)。由单位质量实际列补零后的次平均上界，已得一般局部窗 \(m\ge c/\epsilon\)。要提高指数，以下利用 (1)。

## 3　截面演化和实际下游的误差

本节允许 \(0<\lambda\le1\)。设 \(v\) 在 \(E_0\) 解 \((-\Delta-\lambda)v=0\)，入口给定，其他边界零迹。令 \(J_s=|\det R_s'|\)，其中撇号指横向微分，写
\[
 f(s,y)=\epsilon\sqrt{J_s(y)}\,v(X(s,y)),\qquad
 T_s=\mathcal U_s(-\Delta_{D_s})\mathcal U_s^{-1},\qquad
 (\mathcal U_s w)(y)=\sqrt{J_s(y)}\,w(R_s(y)).
\]
这样 \(f\) 的二范数就是实际截面二范数，\(T_s\) 在固定 \(L^2(D)\) 上自伴，形式域 \(H^1_0(D)\)。记
\[
       K_s=(\epsilon^{-2}T_s-\lambda)^{1/2},\qquad
       \|g\|_{s}^2=\langle K_s g,g\rangle,\qquad
       \delta_s=\epsilon+e^{-c(L-s)/\epsilon}.
\]
此处 \(K_s\) 是算子，与容器的平行域记号区分。下式是所需截面方程，在 \(0<s\le L-H\epsilon\) 成立
\[
 \big|\langle f'(s),g\rangle+\langle K_s f(s),g\rangle\big|
                      \le C\delta_s\|f(s)\|_s\|g\|_s .              \tag{7}
\]
特别 \(\int_0^{L-H\epsilon}\delta_s\,ds/\epsilon\le C\)。这使指数中的长度可以取到 \(L\)，不需把弯曲损失写成横向衰减率的固定比例。

**下游形式。** 在截面 \(s\) 给定迹 \(g\)，其余边界为零，令 \(D_s^\lambda\) 为 \(E_s\) 上的外法导算子，以相同的截面酉变换表示。证明
\[
 \big|\langle(D_s^\lambda-K_s)g,g\rangle\big|
                               \le C\delta_s\|g\|_s^2 .             \tag{8}
\]
先取光滑紧支截面数据。用 \(r\) 表示自该截面计的弧长，\(\rho=L-s\)。把实际能量拉回到固定 \(D\)，冻结横向几何的比较型为
\[
 Q_s^0(F)=\int_0^\rho
                \big(\|F_r\|_2^2+\|K_s F\|_2^2\big)\,dr.
\]
令 \(e(F)^2=\|F_r\|_2^2+\epsilon^{-2}\|\nabla_yF\|_2^2\)，它与上式被积量一致可比。实际管内形式与比较型的双线性被积量之差至多
\[
                         C(\epsilon+r)e(F)e(G).                   \tag{9}
\]
为直接核对，写 \(\partial_s X=a\gamma'+\epsilon N R_s'\beta\)，\(a=1+O(\epsilon)\)，\(\beta\) 一致有界。切向于轴的实际导数经截面酉变换成为
\[
          a^{-1}(\partial_s-\mathcal B_s),\quad
          \mathcal B_s=\beta\cdot\nabla_y+
                \tfrac12(\partial_s\log J_s-\beta\cdot\nabla_y\log J_s).
\]
体积元额外乘 \(a\)，横向梯度项用 \(\epsilon^{-2} T_{s+r}\) 的梯度型再在积分内乘 \(a\)。横向系数从 \(s\) 到 \(s+r\) 改变 \(O(r)\)，\(\mathcal B_s\) 的贡献由横向 Poincaré 多得 \(O(\epsilon)\)。这给出 (9)。

取 \(F_0(r)=e^{-rK_s}g\)，以 \(\chi(r/\rho)\) 截断，\(\chi=1\) 于前 \(1/3\)，在后 \(1/3\) 为零。令 \(F=\chi F_0\)，在 \(B\) 补零。由横向谱展开，半无限比较型对 \(F_0\) 的值为 \(\|g\|_s^2\)，且
\[
  \int_0^\rho(\epsilon+r)^2 e(F)^2\,dr\le C\epsilon^2\|g\|_s^2,\qquad
  \int_{\rho/3}^\infty e(F_0)^2\,dr
                       \le C e^{-c\rho/\epsilon}\|g\|_s^2 .
\]
确实每个模的速率均至少 \(c/\epsilon\)，截断导数至多 \(C/\rho\)，\(\rho\ge H\epsilon\)。因而 \(Q_\lambda(F)=\|g\|_s^2+O(\delta_s\|g\|_s^2)\)，其中 \(Q_\lambda\) 指实际梯度平方减 \(\lambda\) 倍质量的型。对任意零迹 \(w\in H^1_0(E_s)\) 及其管内变换 \(G\)，
\[
       |Q_\lambda(F,w)|\le C\delta_s\|g\|_s\|w\|_{H^1(E_s)} .
\]
冻结型的交叉项由 \(Q_s^0(F_0,\chi G)=0\) 减出，只剩截断导数与 \(F_0G_r-(F_0)_rG\) 的积分，指数常数可减小。其余用 (9)。实际解与 \(F\) 之差是零迹的，故由下游统一强制性，其能量范数至多 \(C\delta_s\|g\|_s\)。极小能量等于外法导配对，这证明 (8)。极化并稠密延拓到截面形式域即可，所需完整数据也可用 \(H^1_0(D)\) 迹逼近。

在实际内截面，\(f'=-aD_s^\lambda f+\mathcal B_s f\)。乘子 \(a-1\) 在 \(\|\cdot\|_s\) 的算子范数为 \(O(\epsilon)\)，且
\[
           |\langle\mathcal B_s f,g\rangle|\le C\epsilon\|f\|_s\|g\|_s .
\]
第一项用 \(a-1\) 乘冻结半无限最小提升，函数与横向导数皆 \(O(\epsilon)\)。第二项对 \(F_0=e^{-rK_s}f,\ G_0=e^{-rK_s}g\) 把 \(\langle\mathcal B_s F_0,G_0\rangle\) 从零到无穷积分其导数，遇到 \(\partial_r F_0\) 时先横向分部把 \(\mathcal B_s\) 移到 \(G_0\)。一次横向导数的二范数在该积分中由 \(e\) 给出因子 \(\epsilon\)。由此 (8) 给出 (7)。

## 4　不可出现只剩正横模的截面

以下取 \(\lambda=1\)。先选 \(H\) 大和 \(\epsilon\) 小使 (7) 给出
\[
             (\|f\|_2^2)'\le - \|f\|_s^2,\qquad s\le L-H\epsilon .   \tag{10}
\]
固定 \(T_s\) 的正单位首模 \(\phi_s\)，写 \(P_s\) 为相应投影。若 \(v=b\cdot U\) 是任一实际非零实相，则存在固定 \(A_0,H\) 使
\[
         \|P_s f\|_2\le A_0\|(1-P_s)f\|_2\qquad(0\le s\le L-H\epsilon).
                                                                         \tag{11}
\]
这里不以定量的截面变号推出 (11)，而是用变号在每张后继截面都成立。

否则可取 \(\epsilon_j\to0,\ (L_j-s_j)/\epsilon_j\to\infty\) 的反例，换符号并除以 \(\|f(s_j)\|_2\)，使起始迹与正首模的距离趋零。用 \(r=(s-s_j)/\epsilon_j\) 放大。在任意固定的 \(0\le r\le R\) 上，(10) 给出关于 \(r\) 一致的横向 \(L^2\) 界和 \(\int_0^R\epsilon_j\|f(s_j+\epsilon_j r)\|_{s_j+\epsilon_j r}^2\,dr\le 1\)（\(f\) 已归一），只需 \(j\) 相应充分大。这只控制横向半阶导数，包含入口的区间不使用横向一阶界。由 (7) 还得 \(r\) 导数在 \(L^2([0,R];H^{-1}(D))\) 一致有界，因
\(\epsilon_j\|g\|_s^2\le C\|g\|_{H^1_0(D)}^2\)。
截面映射经子列收敛到固定映射，\(T_s\) 相应趋于 \(T_\infty\)。其逆的算子范数收敛由形式系数收敛及一致强制性得到。首模单重，故 \(\phi_s\) 趋于正首模 \(\phi_\infty\)。

极限 \(F\) 的起始迹在 \(H^{-1}\) 中为 \(\phi_\infty\)，满足半无限直筒的调和方程 \(F_{rr}=T_\infty F\)，侧壁零迹且横向二范数有界。事实上变换后的弱方程在紧支的正 \(r\) 区间传到极限，那里 Caccioppoli 也给出完整的一阶界，(9) 的误差在缩放后趋零。起始迹由上面的导数界对每个测试的 \(1/2\) 阶连续性确定。逐模解常系数方程得
\[
                         F=e^{-r\sqrt{\mu_1^\infty}}\phi_\infty .
\]
在 \(r=1\) 截面直到侧壁，由放大后局部一致光滑、椭圆及齐次边界估计，收敛强于 \(C^1\)。极限内部严格正且外法导严格负，因此充分晚的整张开截面严格正，违反 §2。证明了 (11)。以下只会增大 \(H\)，固定 \(A_0\) 不变。

## 5　慢模消去，截面积及出射下界

**截面分解。** 先取 \(p=2\)，或在第三值与第二值一致分离时取 \(p=3\)。写 \(P\) 为前 \(p-1\) 模投影，\(Q=1-P\)，
\[
         x=\|P f\|_2,\quad y=\|Q f\|_2,\qquad
                       Z=\langle K_s Qf,Qf\rangle .
\]
所取投影有一致有界的一阶导数。对首模使用截面族紧性、连通及首模单重得到一致谱隙。两种投影均可对紧自伴 \(T_s^{-1}\) 作隔离谱的围道积分，在局部固定围道；其一阶导数界由对变分逆求导即得。由 (7) 和投影导数界，
\[
 \tfrac12(x^2)'\ge-\kappa_{p-1} x^2-C\delta_s(x^2/\epsilon+Z),
 \qquad
 \tfrac12(y^2)'\le -Z+C\delta_s(x^2/\epsilon+Z).                      \tag{12}
\]
这里 \(Z\ge\kappa_p y^2\)，\(\kappa_p-\kappa_{p-1}\ge c/\epsilon\)。给定固定 \(A\ge1\)，在 \(x=A y\ne0\) 时 \( (x^2-A^2 y^2)'>0\)，只须 \(H\) 充分大、\(\epsilon\) 充分小。因此若 \(x(s_*)\le A y(s_*)\)，则之前一直有 \(x\le A y\)。非零解途中不能有整张零截面，由下游唯一性和管内唯一延拓即知。此时
\[
     y'\le(-\kappa_p+C_A\delta_s/\epsilon)y,\qquad
     \|f(s)\|_2\le C_A e^{-\int_0^s\kappa_p}\|f(0)\|_2
                  \quad (0\le s\le s_*).                            \tag{13}
\]
实际解在 \(p=2\) 全部满足终端条件。\(p=3\) 时取某个非零实相使 \(f(s_*)\) 正交于该截面第二模，用 (11) 即可。只需一个实线性方程。

**入口的正泛函。** 任取初值 \(f(0)=g\in H^1_0(D)\) 在 \(E_0\) 作真实下游零边值解，此处其余边界包括 \(\partial O\) 全为零。令
\[
          \ell(g)=\langle f(s_*),\phi_{s_*}\rangle,\qquad
                             \mathcal L=\ell/\ell(\phi_0).
\]
非负入口给非负解。由 (10) 泛函延至 \(L^2\)。对首模初值，取 \(p=2\)，由 (12)
\[
           (x^2-y^2)'\ge-2(\kappa_1+C\delta_s/\epsilon)(x^2-y^2).
\]
确实高模留有统一正隙，可吸收所有误差。故 \(\ell(\phi_0)\ge c e^{-\Theta_1}\)，而对真实两相中的任意组合，(13) 给
\[
                     |\mathcal L(f(0))|
              \le C e^{-(\Theta_2-\Theta_1)}\|f(0)\|_2 .            \tag{14}
\]
以上从 \(s>0\) 积到入口时用迹连续性，亦可由 (10) 和 \(H^1\) 归属直接取极限。

为比较 \(\mathcal L\) 与首模，在 \(\ker\ell\) 上用 (13) 的 \(p=2\)。设 \(\alpha=\langle f,\phi_s\rangle\)，则
\[
    |\alpha'+\kappa_1\alpha|\le C\delta_s\|f\|_s/\sqrt\epsilon .
\]
从 \(\alpha(s_*)=0\) 回积，将积分按长度 \(\epsilon\) 分段，末段可缩短。由 (10) 每段的 \(\int\|f\|_s^2\) 至多为左端的 \(\|f\|_2^2\)，再用 (13) 和一致谱隙，得到
\[
  |\alpha(0)|\le C\|g\|_2
       \sum_{i\epsilon<s_*} e^{-c i}
         \big(\epsilon+e^{-c'(L-i\epsilon)/\epsilon}\big)
       \le C(\epsilon+e^{-c''L/\epsilon})\|g\|_2 .
\]
由 Riesz 表示，这就是单位化后泛函方向与首模夹角的正弦上界。因 \(\mathcal L(\phi_0)=1\)，
\(\|\mathcal L-\langle\,\cdot\,,\phi_0\rangle\|\le C(\epsilon+e^{-c''L/\epsilon})\)，调大 \(L/\epsilon\) 的固定下限即可。没有用实际外壁测试对首模有统一的耦合下界。

**两相投影面积。** 这里始终只切出首模，允许第二、第三值相交。对任意两条独立的实际实相列，设 \(\mathscr A(s)\) 为其 \(Q f(s)\) 两列张成的平行四边形面积。由 (11) 及 §2 此面积不为零。计算对数导数时，每个给定 \(s\) 可把这两列用在此点选定的常系数变换变为正交单位列，因常系数变换只给面积乘常数。由 Gram 行列式求导和 (12)，
\[
     (\log\mathscr A)'\le -(1-C\delta_s)(Z_1+Z_2)
                   \le -(1-C\delta_s)(\kappa_2+\kappa_3).
\]
最后一步对两条正交单位高模列在 \(Q\) 中逐模展开，每阶权在零与一之间，总和为二。积分给
\[
             \mathscr A(s_*)\le C e^{-(\Theta_2+\Theta_3)}
                                         \mathscr A(0).             \tag{15}
\]
这里及 (13) 从 \(s_*\) 补到 \(L\) 只损失固定因子。

用 (6) 在 \(s_*+\epsilon\) 和 \(s_*+2\epsilon\) 之间过渡，稍大邻域取 \(s_*<s<s_*+3\epsilon\)。令 (10) 在这段也成立，只须事先把 \(H\) 加大三。故每个单位实相都有 \(\|f(s_*)\|_2\ge c\)，由 (11) 也有 \(\|Q f(s_*)\|_2\ge c'\)。相反，入口有 \(\|f(0)\|_2\le C\epsilon M_b\)，由 \(\Omega\) 中两壁零迹解的绝对值补零并调和升维次平均。于是 (13) 给 \(m\) 的下界，以及第二、第三值分离时 \(M\) 的加强下界。以两条实现 \(m,M\) 的正交输入方向应用 (15)，入口面积至多 \(C\epsilon^2 mM\)，末面积至少 \(c'^2\)，因为投影后的映射对所有单位输入均有下界。这证明 (2)。


## 6　谱偏差及几何后果

以实际两相平面 \(\mathscr V\) 的 \(\Omega\) 质量为定义域范数，令 \(s_1\ge s_2>0\) 为截面取值 \(v\mapsto f(s_*)\) 的奇异值。由 (11)、(13)、(15)，
\[
 \begin{split}
 s_1&\le C\epsilon e^{-\Theta_2},\qquad
 s_1s_2\le C\epsilon^2 e^{-(\Theta_2+\Theta_3)},\\
 s_2&\le C\epsilon e^{-\Theta_*}.
 \end{split}                                                       \tag{16}
\]
对面积上界从 \(Q f\) 回到 \(f\)，用 (11) 对整平面成立，所以逆投影的面积放大有固定上界。最后一式默认由 \(s_2^2\le s_1s_2\)，有间隙时由选出的 \(p=3\) 方向。

取 \(0\le\xi\le1\) 从 \(s_*+\epsilon\) 到 \(s_*+2\epsilon\) 由一变零，管外在 \(A\) 取一、在 \(B\) 取零，梯度至多 \(C/\epsilon\)。任一 \(\Omega\) 的零迹特征函数 \(v\)，特征值 \(\lambda\le1\)，有
\[
   \|(1-\xi)v\|_{H^1(\Omega)}^2
       +\|v\|^2_{L^2(\{\xi<1\})}
       \le C\epsilon^{-1}\|f(s_*)\|_2^2 .                           \tag{17}
\]
确实 \(Q_\lambda((1-\xi)v)=\int_\Omega v^2|\nabla\xi|^2\)，左边由下游谱隙强制，右边用 (10) 在过渡段即得。对 \(v\in\mathscr V\) 还有
\[
                 Q_1(\xi v)=\int v^2|\nabla\xi|^2
                                 \le C\epsilon^{-1}\|f(s_*)\|_2^2 .
\]

按[直窗 §3](round-124-window.md)取两条质量正交单位实际列 \(u_1,u_2\)，令 \(G=|u_1|+|u_2|\)。有 \(Q_1(G)\le-c\)。这是由临界容器两列极限为独立全域第二模及[第 121 轮 §6](round-121.md)的严格负交叉项给出的。又 \(Q_1(v,G)=0\) 于 \(\mathscr V\)，故 \(G\) 离开该平面的质量距离至少 \(\sqrt c\)。由 (16)–(17)，截断后负界与质量 Gram 的一致非退化均保留，因 \(|(1-\xi)u_i|\) 的 \(H^1\) 范数等于 \((1-\xi)u_i\) 的范数。由
\[
       |Q_1(\xi v,\xi G)|=|Q_1(\xi v-v,\xi G)|
                          \le C\epsilon^{-1/2}\|f(s_*)\|_2
\]
吸收交叉项，得 \(Q_1(\xi v+c'\xi G)\le C\epsilon^{-1}\|f(s_*)\|_2^2\) 对任意实 \(c'\) 成立。在 \(\mathscr V\) 中分别用全平面和最小奇异方向，极小极大给
\[
      (\lambda_3(A_*)-1)_+\le C s_1^2/\epsilon,\qquad
      (\lambda_2(A_*)-1)_+\le C s_2^2/\epsilon .
\]
这就给出 (3)。

令 \(r\) 为 \(\Omega\) 严格低于一的谱计数，\(n=\dim E_K\) 为容器特征值一的重数。与直窗一样 \(1\le r\le n-1\)。任一质量单位低模及两条实际列均满足
\(\|f(s_*)\|_2\le C\epsilon e^{-\Theta_1}\)，在 (7) 中直接用 \(\sqrt{\mu_1/\epsilon^2-\lambda}\ge\kappa_1\) 积分并以次平均控制入口。故这 \(r+2\) 列截断后的质量 Gram 仍一致非退化，且 \(Q_1\) 各配对误差为 \(O(\epsilon e^{-2\Theta_1})\)。含两份截断差的项用 (17)，含一份的项用
\(Q_1(v_i,(1-\xi)v_j)=(\lambda_i-1)\int_{\{\xi<1\}}v_i(1-\xi)v_j\)
及 (17)。由严格域单调及极小极大，
\[
          0<\lambda_{r+1}(A_*)-1\le\lambda_{r+2}(A_*)-1
                                   \le C\epsilon e^{-2\Theta_1}.    \tag{18}
\]
此处 \(\Omega\) 连通，切去非空开集。若 \(r=2\)，(3) 第一项不能据此要求正号。

最后，在 \(s_*+2\epsilon<s<s_*+3\epsilon\) 内取半径 \(c\epsilon\) 的球。这由局部放大后收敛到固定直筒、横截面有一致内球得到。对 \(B_{R+h}\) 用[直窗 §4](round-124-window.md)的偶极投影，\(A_*\) 前两模中单位且正交于球首模的组合，与其偶极投影的平方能量距离至多 \(C(h+\epsilon e^{-2\Theta_*})\)。组合在所选小球为零，偶极在减半小球的平方积分至少 \(c\epsilon^7\)，而 Sobolev 给出上界 \(C\epsilon^2\) 乘上述平方距离。这证明 (4)。

## 7　若只有第三值在端点

将 \(\lambda_2(K)=\lambda_3(K)=1\) 放宽到 \(\lambda_3(K)=1\)，仍要求参考外法导的严格两号。§§2–5 全部成立，包括 (2)、(14)。其中唯一用到容器端点的地方是 §2 的真实外场测试，而[第 122 轮 §§2–3](round-122.md)在那里只需第三值。§6 中 (16)、(17) 仍成立，(18) 也成立，只将计数上界改为
\(r+2\le \#\{i:\lambda_i(K)\le1\}\)。首值严格小于一由 \(\Omega\) 连通和实际双模即可。

设 \(\delta_0=1-\lambda_1(\Omega)>0\)。则有统一 \(C_0\)，令
\[
                    a_1=\epsilon e^{-2\Theta_1}.
\]
若 \(\delta_0\ge C_0 a_1\)，则 (3) 原样成立。若 \(\delta_0<C_0 a_1\)，则
\[
  -C_0 a_1\le\lambda_1(A_*)-1\le C\epsilon e^{-2\Theta_*},\qquad
             \lambda_2(A_*)-1\le C\epsilon e^{-2\Theta_2}.           \tag{19}
\]
后两上界只需对一条和两条实际相用 (16)–(17)，下界由域单调。后一分支在 \(\epsilon\to0,\ t\to0\) 时强制[主稿 §2](round-125.md)的三个符号室及整谱分裂。

证明前一分支。改取 \(\Omega\) 单位首模 \(\psi\)，由 (18) 之前的估计及特征方程
\[
 Q_1(\xi\psi)\le-\delta_0+C a_1,\qquad
 \|(1-\xi)\psi\|_{H^1}+\|\psi\|_{L^2(\{\xi<1\})}
                                  \le C\sqrt{a_1}.
\]
第一式来自 \(Q_1(\xi\psi)=-\delta_0\|\xi\psi\|_2^2+\int\psi^2|\nabla\xi|^2\)。对实际列 \(v\)，记 \(B(v)=\epsilon^{-1/2}\|f(s_*)\|_2\)。交叉项有更小的界
\[
 \begin{split}
 Q_1(\xi v,\xi\psi)
     &=-Q_1((1-\xi)v,\psi)+Q_1((1-\xi)v,(1-\xi)\psi),\\
 |Q_1(\xi v,\xi\psi)|&\le C B(v)\sqrt{a_1}.
 \end{split}
\]
第一项在移位方程中只有 \(\delta_0\int (1-\xi)v\psi\)，两项均可用 (17)。选 \(C_0\) 充分大，负项至少保留 \(\delta_0/2\)，吸收交叉项的代价至多 \(C B(v)^2 a_1/\delta_0\le C' B(v)^2\)。截断前质量正交，截断后仍一致非退化。故仍可按 (16) 用最小奇异方向与全平面得到 (3)。这一步不要求 \(\delta_0\) 有固定下界。

## 8　直窗反查与边界

第 124 轮直窗 §§1–5 未发现实质断点。入口的法向为负的轴向，故其 (6) 符号正确。相反号的外壁实测试必按实际相选择，不能用先验的非负截面数据替代。其 (7) 第二项用首横模的 Hopf 下界和其余模的多项式导数界，提取第 \(p\) 项指数后仍可求和。末端强制性只用于零迹差，反射已包括在内。两管选择一个相消去一管首项时，另一管的首项权用外壁测试加统一正数才能与最大权比较，原文已有这一步。严格域单调给出的是按 \(r\) 编号的下界，未见符号倒用。

本稿的弯管仍需单段无旁路、末端下游统一谱隙以及形状和标架的固定尺度控制。一般分离面只无条件保留 §2 在相应下游假设下的结论。无统一横向隙时未将 \(\Theta_*\) 普遍提高到 \(\Theta_3\)。高度弯曲到与宽度同阶或多个并联细窗尚需新的控制。所有结论限于必要条件，没有借精确同测假定外部场大小在管内有统一上界。

