# 第四十五轮　光学定理给出的单侧容量、交集与空腔下界

[本轮报告](round-forty-five.md) · [第 28 轮单体界](round-twenty-eight-balanced.md) · [第 29 轮分支拼接](round-twenty-nine-glue.md) · [从试探列到严格 SDP 裕量](round-forty-five-margin.md) · [局部 Lean 核验](../../InverseScattering/OpticalCapacity.lean)

## 1　排除范围

固定任意 \(k>0\) 和实单位方向 \(d\)。假设有限个三维非空有界连通光滑域的外域分别连通，其中至少有两个不同的域。在同一 \(p=e^{ikd\cdot x}\) 下，总场满足 Helmholtz 方程和零 Dirichlet 迹，散射修正 Sommerfeld 出射，全部观测方向的复散射远场相同。容量采用牛顿核 \(1/r\)，球的容量等于半径。

记 \(P\) 为所有成对公共外域的有界连通分支的并。若一对的两场在某一分支完全相等，可以从待取并列表中删去该项。置 \(K=(\bigcap_i\overline D_i)\cup\bar P\)。则同测要求同时满足

| 对象 | 本轮必要下界 | 前一界 |
|---|---|---|
| 每一个参与体，无论几何相对位置 | \(k\,\mathrm{cap}(\overline D_i)>117/200\) | \(27/50\) |
| 可取 \(P=\varnothing\) 时的所有闭体交集 | \(k\,\mathrm{cap}(\bigcap_i\overline D_i)>117/200\) | \(27/50\) |
| 一般 \(K\)，任意隐藏接触、空腔及重数 | \(k\,\mathrm{cap}(K)>17/30\) | \(12/25\) |

特别地，只要**一个**障碍物满足 \(k\,\mathrm{cap}(\overline D)\le0.585\)，它对所有允许的比较体都唯一。多体时没有把成对交集的下界当成全体交集下界。一般 \(K\) 中的空腔不能随意删去。

以下换用 \(kx\) 作坐标，波数为一，容量随之乘 \(k\)。在缩放坐标里，远幅 \(A\) 按 \(e^{ir}/r\) 归一。球面测度 \(d\omega\) 为**概率**测度。文中的小数全按有理数使用。

## 2　真实壁源和光学交叉项

[Danus 事实 18e9bdec87f04184](../../experiments/danus/signed-runs/round45-optical/18e9bdec87f04184.md) · [独立文字核验 710997814a142eeb](../../experiments/danus/signed-runs/round45-optical/verification.json) · [入图回执](../../experiments/danus/signed-runs/round45-optical/receipt.json)

取单体时把其总场向体内补零记为 \(Y\)，\(f=|Y|\)，源载体 \(K_0=\bar D\)。取多体时按[多体拼接](../../experiments/danus/signed-runs/round29-many/7eca3fedcb77add3.md)，每点将当地所有有定义的物理解按解析芽分组，每组只取一次。令 \(Y\) 为各支之和，\(f\) 为各支模长之和，\(K_0=K\)。在 \(P\) 外 \(f=|Y|\)。记
\[
 \rho=(\Delta+1)Y,\quad \mu=|\rho|/(4\pi),\quad S=\mu(\mathbb R^3),
 \quad \nu=\mu/S,\quad \alpha=d\rho/d|\rho|,\quad Q=N*\mu,\quad N(t)=1/t.
\]
前驱给出 \(\mu\) 支于 \(K_0\)，有连续牛顿势和有限能量，\((\Delta+1)f\ge4\pi\mu\)。令 \(G\) 为所有闭实体之外的无界分支，\(H=\mathbb R^3\setminus G\) 为填充体。两种取法都使 \(Y\) 在 \(G\) 中等于公共场，故在 \(\partial H\) 上 \(Y=0\)。由下方出射表示和超调和比较，\(Q\ge1\) 在该边界和整个填充体上成立。按[第 28 轮第 1 节](round-twenty-eight-balanced.md)，至少有一个 \(i\) 使 \(\operatorname{int}H\setminus\bar D_i\) 非空。该室上取 \(D_i\) 的总场，其零边值与实虚两相独立性允许取有正负值的实组合，用 Faber–Krahn 估计两个符号域。等容量不等式及平衡势比较给
\(S\ge 2^{1/3}\pi>3.958\)。此步单体只需和一个不同的同测体配对。后文令 \(s=1/S\)。

写
\[
 v(\omega)=\int e^{-i\omega\cdot z}\alpha(z)d\nu(z),\qquad
 H_v(y)=\int e^{i\omega\cdot y}v(\omega)d\omega,\qquad J(t)=|\cos t|/t.
\]
出射表示和实球面平均公式给出
\[
 Y=p-S(e^{ir}/r)*(\alpha\nu),\qquad
 \frac{|Y|}{S}\le J*\nu+|h|,\qquad h=s p-iH_v .
\]
共同远幅为 \(A=-S v\)。在任一原外域积分虚通量，混合项等于 \(-4\pi\Im A(d)\)，出射平方项为 \(4\pi\|A\|_2^2\)，于是
\[
                 x:=S\|v\|_2^2=-\Im v(d),\qquad 0\le x\le1.                 \tag{1}
\]
这也是核对负单层符号的地方。

取非负径向测度 \(\eta\)，以 \(d\lambda(r)\) 记它的半径分布，即球壳均为概率测度。只用正半径小于 \(\pi\) 且远离零的紧支核。令 \(\mathrm{sinc}(r)=\sin r/r\)，在零取一，要求
\[
 \int\mathrm{sinc}(r)d\lambda=1,\qquad a=\int d\lambda,\qquad
 m=\int\mathrm{sinc}^2(r)d\lambda,\qquad
 W(\omega,\theta)=\int\mathrm{sinc}(r|\omega-\theta|)d\lambda .
\]
若 \(W\ge0\)，由两次球面平均其行积分为 \(m\)。对固定 \(y\)，把 \(\int|H_v(y+u)|^2 d\eta(u)\) 写成核 \(W\) 对带相位的 \(v\) 的二次型，由 \(2|ab|\le |a|^2+|b|^2\) 得
\[
                     \int|H_v(y+u)|^2 d\eta(u)\le m\|v\|_2^2.             \tag{2}
\]

真正的抵消发生在按**同一源** \(y\sim\nu\) 平均时。令
\[
 w(\omega)=W(\omega,d),\qquad c_y=\alpha(y)\overline{p(y)},\qquad
 b_y=\overline{\alpha(y)}\int w(\omega)e^{i\omega\cdot y}v(\omega)d\omega .
\]
则 \(\Im\mathbb E c_y=-x\)，\(\mathbb E b_y=B=\int w|v|^2\) 为实数。加权 Cauchy 给 \(\mathbb E|b_y|^2\le m B\)，所以
\[
 \mathbb E|b_y-m/2|^2\le m^2/4,\qquad
 \Im\mathbb E(c_y b_y)\le m(1-x)/2 .
\]
最后一步用 \(|c_y|=1\)。展开混合项时 \(\Re(-i z)=\Im z\)，与 (2) 合并恰得
\[
 \boxed{\quad\iint |h(y+u)|^2\,d\eta(u)d\nu(y)
        \le a s^2 + m s x + m s(1-x)=a s^2 + m s .\quad}              \tag{3}
\]
逐项取绝对值将失去这次抵消。

## 3　径向核与单体排除

定义
\[
 g(t)=\int_{r>t}\frac{\sin(r-t)}{rt}\,d\lambda(r),\qquad
 C=\sup_{t>0}\{N(t)-g(t)+(\eta*J)(t)\}.
\]
\(g\ge0\)，原点奇性和每层的一阶跳跃给
\((\Delta+1)g=4\pi(\eta-\delta_0)\)。同 Kato 不等式卷积，因 \(g-N\) 连续有界，得逐点不等式
\[
                    f+g*\mu\le\eta*f.                                 \tag{4}
\]
若仅取一个实体或 \(P=\varnothing\)，处处有 \(f=|Y|\)。在 \(y\sim\nu\) 平均 (4)，略去左边的 \(f\)，除以 \(S\)，补上 \((N-g)*\nu\)。容量定义和 (3) 给
\[
 \frac1{\mathrm{cap}(K_0)}\le\iint N(y-z)d\nu(z)d\nu(y)
             \le C+\sqrt{a(a s^2+m s)} .                               \tag{5}
\]
第 5 节第一组核给 \(a\le1.61,\ m\le0.667,\ C\le1.047\)，\(W\ge0\)。代入 \(s<1/3.958\)，右端严格小于 \(200/117\)。

还有一个独立的强共振检验。即使不要求 \(W\) 符号，\(\|H_v\|_\infty\le\|v\|_2\) 给 (5) 右端的另一上界 \(C+a(1+\|A\|_2)/S\)。第 5 节第二组核给
\[
 \frac1{\mathrm{cap}(K_0)}\le 0.990+2.34(1+\|A\|_2)/S,\qquad
                   \|A\|_2\le\sqrt S .                                \tag{6}
\]
例如一列缩放后的真实单体壁源总量若趋于无穷，容量下极限至少为 \(100/99\)。这里不假定所有高频候选都有大壁源。

## 4　公共口袋中有多支时

[事实 28d845707a4f2b5e](../../experiments/danus/signed-runs/round45-density/28d845707a4f2b5e.md) · [审稿 ea7fdaaa6ea9c016](../../experiments/danus/signed-runs/round45-density/verification.json) · [第一次网关未入图](../../experiments/danus/signed-runs/round45-density/gateway-error/receipt.json)

反设 \(\mathrm{cap}(K)\le17/30\)。以 \(R=(3|P|/(4\pi))^{1/3}\)，等容量不等式给 \(R\le17/30<0.57\)。取第 5 节第三组核，\(a\le1.687,\ m\le0.648,\ C\le1.040,\ W\ge0\)，体密度至多 \(0.801/(4\pi)\)。因此每个中心的 \(\eta\) 落入 \(P\) 的质量都至多 \(0.801R^3/3\le0.05\)。

写 \(M=\sup f/S\)，局部连续性与无穷远渐近保证有限。由[分支比较](round-twenty-nine-glue.md)在 \(P\) 内用最大值原理，外面直接用出射核，得
\[
 f\le1+Q+Tf,\qquad Tf=N*(f\,1_P)/(4\pi)\le S M R^2/2 .
\]
此处无需给每一支未知场设增长上界。先用粗估 \(f/S\le J*\nu+|h|+M1_P\)，代入 (4)，由 (2) 在每个中心得
\[
 (Q+f)/S\le C+a s+\sqrt{a m s}+0.05 M.
\]
与 \(f/S\le s+Q/S+M R^2/2\) 相加后取上确界。用 \(s<0.253\) 得
\[
 (2-0.05-0.57^2/2)M\le 1.040+2.687\cdot0.253+\sqrt{1.687\cdot0.648\cdot0.253},
 \qquad M<1.27.
\]
在 \(P\) 内，利用 \((1-|\cos t|)/t\le2/\pi\)，有
\[
                 f/S\le J*\nu +s+2/\pi+M R^2/2\le J*\nu+1.1 .
\]
重新按 \(\nu\) 平均 (4)。记 \(\delta=(\nu\otimes\eta)\{y+u\in P\}\le0.05\)。只在其补集用 (3) 和 Cauchy，得到
\[
 \frac1{\mathrm{cap}(K)}
 \le1.040+\sqrt{(1.687-\delta)(1.687\cdot0.253^2+0.648\cdot0.253)}+1.1\delta
 <30/17.
\]
末式在该区间随 \(\delta\) 递增，代入 \(0.05\) 即可。矛盾。没有在不同的解析分支上使用同一相位。

## 5　把核的计算变成可复核的有理数界

[离散球壳程序](../../experiments/optical_capacity.py) · [离散结果](../../experiments/devcloud/20261213T035328Z-05155176/run.log) · [连续密度程序](../../experiments/optical_density.py) · [连续结果](../../experiments/devcloud/20261213T035831Z-d7698666/run.log)

离散组用程序末尾列出的整数权 \(q_j\) 和半径 \(r_j\)，取 \(a_j=q_j/Z,\ Z=\sum q_j\,\mathrm{sinc}(r_j)\)。连续组在每个区间 \([j/10,(j+1)/10]\) 放半径质量 \(b_j r\,dr/Z\)，\(b_j\) 为程序列出的正整数，\(Z=\int b(r)\sin r\,dr\)。体密度为 \(b(r)/(4\pi r Z)\)。常模 \(m=Z^{-1}\int b(r)\sin^2(r)/r\,dr\)，被积三角因子的导数绝对值至多 3。所需非负性只用于第一、三组。因 \((\sin t-t\cos t)'=t\sin t\)，只须核对 \(4.4\) 处仍为正，就知 \(\mathrm{sinc}\) 在 \([0,4.4]\) 递减。故角核最小值在弦长 2，程序分别按离散和积分公式给出正下界。

令 \(J_1(v)=\int_0^v|\cos u|du,\ J_2(v)=\int_0^v J_1(u)du\)。则 \(F(t)=t(N-g+\eta*J)(t)\) 等于
\[
 1+\int\frac{J_1(t+r)-J_1(|t-r|)-2\,1_{t<r}\sin(r-t)}{2r}d\lambda(r).
\]
归一化给 \(F(0)=0\)。写 \(j=\lfloor v/\pi+1/2\rfloor\)，则
\(J_1(v)=2j+(-1)^j\sin v\)，
\(J_2(v)=1-(-1)^j\cos v+2jv-\pi j^2\)。
连续组对 \(r\) 积分时，分子的原函数是
\[
 J_2(t+r)-\operatorname{sgn}(r-t)J_2(|r-t|)+2\cos((r-t)_+) .
\]

每单位壳对 \(F\) 的普通二阶导绝对值至多 \(2/r\)，导数在 \(t=r\) 处跳跃 \(-2/r\)。离散壳都位于网格端点，连续密度则在普通界外再计 \(2\max b_j/Z\)。两份程序分别验证每格内部的二阶导绝对值至多 10。步长 \(1/N_0=10^{-4}\)，网格端点已用有理数向外包围。插值误差至多
\(5(t-l)(u-t)\le5t/N_0\)，其中 \(l,u\) 为格端点。即使第一格除以 \(t\) 也只须预留 \(5/N_0\)。在 \(t\ge4\) 直接用球壳定理 \(F(t)/t\le(1+a)/t\)。正余弦界用整数 Taylor 递推和显式余项，半周期编号由 \(3.1415926<\pi<3.1415927\) 夹定。

两份程序都在 DevCloud 运行并核对源文件哈希，复核者另作静态检查。试选权重曾用浮点线性规划，最终全区间结论只依赖列明的整数和有理不等式。Danus 对解析推导的审查把第 5 节数值界作为输入。[Lean 核验](../../experiments/devcloud/20261213T040009Z-b6c607be/lean-target-axioms.log)覆盖中心化平方、光学抵消及常数消元，未形式化积分、Kato 不等式或两个整数程序。
