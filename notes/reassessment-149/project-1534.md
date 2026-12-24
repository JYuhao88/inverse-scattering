# 第 1534 轮　整个复差室的变权平方和

[840 未加权身份](cost-840.md) · [843 非径向电流](cancel-843.md) · [847 两行提升](covariant-847.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　任意固定双侧几何

固定一束 \(p=e^{ikd\cdot x}\)，\(k>0,\ |d|=1\) 实，取任意有界开集 Q 和弱 Dirichlet 模 \(u\in H^1_0(Q;\mathbb C)\)，即 \((\Delta+k^2)u=0\)。记 \(V=p-u,\ g=|V|^2\)。不要求 Q 光滑或连通。可取任意根重数或零解。

同测时的一侧用法如下。令 G 为两外域交的无界分支，I 为任选一件，X 为它的外域。取 \(X\setminus\bar G\) 的任一开分支或任意并 Q。这里 \(u=u_I\)，因此 \(V=-u_I^s\)。在 X 中接 G 的边界总场为零，由 Rellich 及另一件的零迹。在 \(\partial I\) 也为零。故在 Q 中 \(u\in H^1_0\)。可用 \(u(1-\epsilon/|u|)_+\) 作紧内支近似，零点取零。局部导数由常数乘 \(|\nabla u|\) 支配，故 \(H^1\) 收敛，紧内支可再磨光。隐蔽分支中只用本件自己的真场，两件可以交换另算，不能在隐蔽区域把两份 u 当成相等。严格嵌套时以内件作 I 可直接取全夹层。

## 二　同时允许变权与变方向

取实 Lipschitz 标量 S 于 Q 的邻域，假定
\[
      a=\nabla S,\qquad D=d\cdot a,\qquad E=D-|a|^2\ge0
                                                    \quad\text{几乎处处}.
\]
等价于 \(|2a-d|\le1\)。令 \(F=f(S)\)，f 为实 \(C^1\) 函数，记 \(f'\) 在 S 处取值。定义复三向量
\[
 T=F(\nabla u+ik a u)-(ikd F-\nabla F)p .
\]
有如下**精确恒等式**
\[
\boxed{\begin{split}
 \int_Q k^2F^2\{(1+D)g-D\}+ D(f')^2 -F\nabla F\cdot\nabla g
          =\int_Q |T|^2+ E|kF u-i f'p|^2 .
\end{split}}                                                       \tag{1}
\]
两侧积分均覆盖所在行的完整被积式。允许 F 变号或在开区恒零。若 \(F^2\) 有有界二阶弱导，则等价于
\[
 \boxed{\begin{split}
 \int_Q \big\{(1+D)k^2F^2+\tfrac12\Delta(F^2)\big\} g
    ={}&\int_Q\big\{D(k^2F^2-(f')^2)+\tfrac12\Delta(F^2)\big\}\\
       &+\int_Q\big\{|T|^2+ E|kF u-i f'p|^2\big\}.
 \end{split}}                                                      \tag{2}
\]
因为 \(g-1\in W^{1,1}_0(Q)\)，该分部在无界面正则性保证时仍成立。取紧内支光滑 \(u_j\to u\) 即得 \(|u_j|^2\to|u|^2\) 于 \(W^{1,1}\)，交叉项同理。只有一阶资料时用 (1)，不能丢掉 S 折面上的二阶奇异项。

证明。写 \(Z=\bar p u\)，有 \(\nabla F=f'a\)，\(F^2a=\nabla\int_0^S f(v)^2dv\)。弱方程用 \(F^2u\) 测试实部，再用该原函数乘 u 测试虚部，给
\[
 \begin{split}
 \int F^2|\nabla u|^2&=\int k^2F^2|u|^2-F\nabla F\cdot\nabla |u|^2,\\
 \int F^2 a\cdot\Im(\bar u\nabla u)&=0.
 \end{split}
\]
故 T 第一部分的模平方积分用上式加 \(k^2F^2|a|^2|u|^2\) 的积分，第二部分为 \(k^2F^2+|\nabla F|^2\)。两部分的复交叉积（第二部分共轭）积分为
\[
 \begin{split}
 \int \bar p(-ikd F^2-F\nabla F)\cdot(\nabla u+ik a u)
       =\int k^2(1+D)F^2 Z - F\nabla F\cdot\nabla Z
                                    +ik F f'E Z .
 \end{split}
\]
此式先写 \(\bar p\nabla u=\nabla Z+ikd Z\)，对 \(-ik F^2d\cdot\nabla Z\) 作一次分部，得 \(2ikF d\cdot\nabla F\,Z\)。再和两项含 \(d+a\) 的项合并即得最后的 \(E\)。于是
\[
 \begin{split}
 \int |T|^2=\int{}& k^2 F^2\{(1+D)g-D\}
                    -F\nabla F\cdot\nabla g\\
            &+|a|^2(f')^2 - k^2 F^2 E |u|^2
                         +2kF f' E\Im Z .
 \end{split}
\]
补上第二个平方得到 (1)。

## 三　线性层、弯曲层和特殊退化

1. \(S=z=d\cdot x\) 时 \(D=1,E=0\)，任意实二阶光滑 f 给出
\[
 \int_Q(2k^2 f^2+(f')^2+f f'') g
                  =\int_Q(k^2 f^2+f f'')+\int_Q |T|^2 .           \tag{3}
\]
常数 f 退回 840。取 \(f=e^{\alpha z}\) 得到 \(\int f^2g\ge\int f^2/2\) 对所有实 \(\alpha\) 同时成立，包括原先只用零指数的约束。非空 Q 时严格。若 T 为零，其横向部分迫 \(\nabla_\perp u=0\)，补零后具有紧支即迫 \(u=0\)，再看 \(T=-(ik-\alpha)dFp\) 矛盾。
2. 任意实单位方向 e，取 \(S=(d\cdot e)(e\cdot x)\)，则 \(D=(d\cdot e)^2,\ E=0\)。若 \(d\cdot e\ne0\)，选 \(F=e^{\alpha e\cdot x}\)，(2) 给
\[
    \int_Q e^{2\alpha e\cdot x}g\ \ge\
       \frac{k^2(d\cdot e)^2+\alpha^2}{k^2(1+(d\cdot e)^2)+2\alpha^2}
                          \int_Q e^{2\alpha e\cdot x}.             \tag{4}
\]
垂直方向由固定 Q 有界和方向极限保留。不能把 (3) 的一半无条件搬到每个 e。
3. 任意 1-Lipschitz 实 \(\psi\) 可取 \(S=(d\cdot x+\psi)/2\)。当 \(|\nabla\psi|=1\) 几乎处处时第二平方的系数为零。例如 \(\psi=\pm |x-y|\) 给抛物面层，任意非空闭集的距离在其外可给多条到达方向，折处仍用 (1)。每个这类选择只用一个原始纯束。
4. 这里没有 [847](covariant-847.md) 的超调和 K 前提，也未丢掉实电流行。代价是 (2) 中 g 的系数含 \(\Delta(F^2)/2\)，且取特殊的方向场。与 [843](cancel-843.md) 相比，左端只读散射场模平方，在局部曲率项有界时不另取出射场导数数据。
