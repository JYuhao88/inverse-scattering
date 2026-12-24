# 第 840 轮　纯束在任意差室的精确剩余量

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [159](dominant-159.md) · [718 弱装配](walls-718.md)

## 1　从零推导

设 \(\Omega\) 为任意非空有界开集，\(u\in H^1_0(\Omega;\mathbb C)\) 是波数 \(k>0\) 的弱 Dirichlet 模，允许为零。置 \(p=e^{ikd\cdot x},\ |d|=1,\ V=p-u\)。以零延拓或 \(H^1_0\) 的定义处理不规则边界。下式不需要边界分片或有限重数。
\[
 \boxed{\quad 2\int_\Omega |V|^2=|\Omega|+
    k^{-2}\int_\Omega |\nabla\Psi|^2,\qquad
    \Psi=p(V-p/2)=p^2/2-pu .\quad}                         \tag{1}
\]
确实，弱方程以 \(u\) 及 \((d\cdot x)u\) 测试，取后者虚部，得
\(\|\nabla u\|^2=k^2\|u\|^2,\ \Im\int\bar u\partial_d u=0\)。
因而 \(\|\nabla(pu)\|^2=2k^2\|u\|^2\)。再由
\(-\Delta(p^2/2)=2k^2p^2\) 及 \(pu\in H^1_0\)，展开平方即得 (1)。特别是完整复相位进入了边值，任意单位模函数不享有这里的分部式。

## 2　只读壁形的严格下界

令 \(h\) 为 \(p^2/2+H^1_0(\Omega)\) 中的调和延拓，即能量最小元。令
\[
 C_d(\Omega)=k^{-2}\|\nabla h\|^2 .
\]
正交给
\[
 2\|V\|^2=|\Omega|+C_d(\Omega)+k^{-2}\|\nabla(\Psi-h)\|^2,
 \qquad 0<C_d(\Omega)<|\Omega|.                              \tag{2}
\]
右端最后一项也**严格正**。若 \(\nabla h=0\)，则 \(h-p^2/2\) 的零延拓有零横向导数，紧支，必恒零，与 \(p^2\) 非常值矛盾。上界严格因 \(p^2/2\) 不调和。若 \(\Psi=h\)，则
\(\Delta\Psi=2ik\partial_d\Psi\) 迫 \(\partial_d h=0\)。用 \(h-p^2/2\) 测试调和式即得 \(\|\nabla h\|=0\)，亦矛盾。

不解 Dirichlet 问题也能取显式下界。对几乎处处的 \(y\in d^\perp\) 写
\(\{t:y+td\in\Omega\}=\bigcup_j(a_j(y),b_j(y))\)，令 \(\ell_j=b_j-a_j\)。以紧支光滑逼近 \(pu\)，Fubini 取子列得几乎每线上的 \(H^1\) 收敛，故所有区间端点的值为零，孤立删点也算端点。对每段的 \(h\) 同样得到两端的指定值。于是
\[
  C_d(\Omega)\ge
    \int_{d^\perp}\sum_j \ell_j
              \left(\frac{\sin(k\ell_j)}{k\ell_j}\right)^2\,dy .           \tag{3}
\]
只用端值与一维 Cauchy。右侧可按枚举有理内点和删去重复区间来测量。沿 \(d\) 短的分支给近乎完整的长度代价，整半波长处此显式下界可以为零，(2) 仍严格。还可取 \(L^2\) 散度零向量场投影
\[
 C_d=k^{-2}\sup_{0\ne Z\perp\nabla H^1_0}
              |\langle Z,ikd\,p^2\rangle|^2/\|Z\|^2 .
\]
这是 Hilbert 空间投影，故允许用有限个显式场给可证下界。

## 3　另一读法及真实应用

记 \(\|f\|_{-1}=\sup_{0\ne v\in H^1_0}|\langle f,v\rangle|/\|\nabla v\|\)。任意 \(b\in\mathbb R^3\) 给
\[
 \|V\|^2\ge |\Omega|-(k^2+|b|^2)\|e^{i(kd+b)\cdot x}\|_{-1}^2.             \tag{4}
\]
因为 \(\|\nabla(e^{ib\cdot x}u)\|^2=(k^2+|b|^2)\|u\|^2\)，对交叉项用对偶并配方即可。取 \(b=kd\) 就是 (2) 的非严格部分，由 Poisson 方程 \( -\Delta(p^2/2-h)=2k^2p^2\) 可对照常数。\(b=-kd\) 得扭转刚度估计。只改变测试，入射保持同一束。

原题同测时对任一件 \(I\) 取 \(G\) 为两件的无界公共外域，\(\Omega=(\mathbb R^3\setminus\bar G)\setminus\bar I\)。若非空，\(u\) 取 \(I\) 的真总场限制，\(V\) 是该件散射场的负值。由两件的开域等式和连续性，\(u\) 在 \(\partial\Omega\) 零。此处可直接核实弱条件。总场在有界部分光滑至本壁并有光滑延拓，故在 \(\Omega\) 中由到边界距离乘常数控制。乘去边界薄层的距离截断，梯度误差在该薄层上一致有界，层体积趋于零。因此 \(u\in H^1_0\)。内部方程自动给弱方程。没有把公共口袋的两份场认同。

[159](dominant-159.md) 已能用纵向导数给半体积及谱改进。本轮保留了投影后的实际梯度代价，并在无谱数据时给纯几何的下界，未证明它处处优于 159。它只有配合出射的上界才能产生排除。检验的下一步是把 (2) 同真实内壁压力的扣除项放在同一条不等式上。
