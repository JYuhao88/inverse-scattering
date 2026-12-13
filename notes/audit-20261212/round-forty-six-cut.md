# 第四十六轮　横交时真正失配的空腔必须承载严格上移的谱簇

[本轮总报告](round-forty-six.md) · [完整拼接](round-thirty-eight-assembly.md) · [下游排除与能量代价](round-forty-six-coupling.md)

[Danus 事实 bd4938c87ae11d98](../../experiments/danus/signed-runs/round46-cut/bd4938c87ae11d98.md) · [核验 093c05ddfaea6c98](../../experiments/danus/signed-runs/round46-cut/verification.json) · [第一稿网关错误](../../experiments/danus/signed-runs/round46-cut/gateway-error/receipt.json) · [补充体积界时的网关错误](../../experiments/danus/signed-runs/round46-cut/gateway-error-volume/receipt.json)

## 1　从物理场选取正确的开集

保留原题的同一束实方向平面波、零总场迹、出射散射修正和全部观测方向的复远场。两光滑有界非空连通三维域 \(D,O\) 不同，各自外域 \(X_i\) 连通，假定同测。缩放至 \(k=1\)。本篇不设长管、星形、曲率或横交角限制。

若 \(D\not\subset O\)，则 \(D\cap X_O\ne\varnothing\)。在 \(X_O\) 中去掉**两场实际相等**的所有公共外域连通分支之并的相对闭包，剩余开集记为 \(V\)。无界公共分支属于被删部分。取 \(V\) 中与 \(D\) 有开重叠的任一连通分支 \(\Omega\)。其边界上，\(O\) 的总场 \(U_O\) 必为零。事实上在 \(X_O\) 内的边界点只能位于 \(\partial D\)，且能用两场相等的点趋近。位于 \(\partial O\) 的点直接用物理零迹。

在正负部上截去小正水平，取紧支逼近，得两实相都属于 \(H^1_0(\Omega)\)。任意非平凡实线性关系会延拓到 \(X_O\) 全部，违反无穷远的行波渐近。于是 \(\Omega\) 上变分 Dirichlet 谱在 1 有重数 \(m\ge2\)。沿以下推导不能把 \(m\) 偷换成完整拼接空间的复维数。

## 2　任意相对闭切集的定量检验

取 \(\Omega\) 中相对闭的 \(F\)，\(W=\Omega\setminus F\)。令 \(0\le\chi\le1\) 是全空间 Lipschitz 函数，在 \(F\) 的相对邻域为零。任取 \(t>0\)，以 \(g_t(x)=(4\pi t)^{-3/2}e^{-|x|^2/(4t)}\) 记热核。置
\[
 a=e^{2t}\|g_t*(1_\Omega(1-\chi^2))\|_\infty,\quad
 b=e^{2t}\|g_t*(1_\Omega|\nabla\chi|^2)\|_\infty,\quad
 \alpha=1-a,\qquad H=\frac12+\frac{1+\alpha}{4\sqrt\alpha}+\frac b\alpha .
\]
若 \(a<1\)，则 \(W\) 有至少 \(m\) 个特征值落在 \([1,H]\)，按重数计。其中至少 \(m-r\) 个落在 **\((1,H]\)**，这里
\[
 r=\dim(\ker(-\Delta_{\Omega,D}-1)\cap H^1_0(W)),
\]
按零延拓作交，算子的下标 \(D\) 表示 Dirichlet 条件。若 \(F\) 有内点，唯一延拓给 \(r=0\)。若只切一片界面，\(r\) 不超过 \(W\) 每一个非空分支在 1 的重数。例如任一片的首特征值大于一就足以令 \(r=0\)。单切界面时两边留下的开集都得计入频谱。

**证明。** 记 \(A=-\Delta_{\Omega,D}\)，\(P\) 是谱不超过一的正交投影，\(N=\operatorname{rank}P\)。对该空间任一 \(u\)，写 \(u=e^{-tA}v,\ \|v\|_2\le e^t\|u\|_2\)。Dirichlet 热半群由自由热半群控制，Jensen 给 \(|u|^2\le g_t*|v|^2\)。对粗糙域可用每个固定相位实部的热演化减去自由热核作用于 \(|v|\)，以差的正部作弱检验。由紧支逼近及自由解非负，该正部属于 \(H^1_0\)；从正时刻向零取极限再取稠密相位即可。

因此
\[
 \|\chi u\|^2\ge\alpha\|u\|^2,\qquad
 \|u\nabla\chi\|^2\le b\|u\|^2,\qquad
 \|\nabla(\chi u)\|^2=\Re\langle Au,\chi^2 u\rangle+\|u\nabla\chi\|^2 .
\]
在低谱空间上令 \(M=P\chi^2P\)。这里 \(\alpha I\le M\le I\)，而 \(2A-I\) 的限制范数至多一。不可假定两者交换。直接有
\[
 2\Re\langle Au,Mu\rangle\le\langle u,Mu\rangle+\|u\|\|Mu\|,
 \qquad
 2\sqrt\alpha\|u\|\|Mu\|\le\alpha\|u\|^2+\|Mu\|^2
       \le(1+\alpha)\langle u,Mu\rangle .
\]
末步利用 \(M^2\le(1+\alpha)M-\alpha I\)。所以 \(\chi u\) 的 Rayleigh 商至多 \(H\)。质量损失的独立代价为 \((1-\sqrt\alpha)^2/(4\sqrt\alpha)\)，在 \(a\) 的二阶。

乘 \(\chi\) 单射进入 \(H^1_0(W)\)，故至少 \(N\) 个特征值不超过 \(H\)。按域单调性，至多 \(N-m\) 个严格低于一。在 \(W\) 的不超过一的低谱空间上再令函数与 \(\Omega\) 的 \(N-m\) 个低于一的本征函数正交，余下每个非零函数的 Rayleigh 商只可能等于一，且零延拓必在上述交空间。因而至多 \(N-m+r\) 个不超过一。这就给出严格上移条数。

## 3　局部容量足够小的切集

若每个整数单位立方体内 \(\bar F\) 的牛顿容量至多 \(\eta\)，取 \(t=1\)，有
\[
                        a\le C\eta^3,\quad b\le C\eta,\quad H\le1+C'\eta
\]
对充分小的 \(\eta>0\) 成立。每格取等于一的邻域截断 \(h_j\)，支于三倍立方体，\(H^1\) 范数平方至多 \(C\eta\)，\(0\le h_j\le1\)。换成 \((2h_j-1)_+\) 后，由全空间 Sobolev 不等式，其支撑体积至多 \(C\eta^3\)。取一减去这些截断的逐点最大值作 \(\chi\)。每格只受固定数目的截断影响，热核在各格上的上确界可和。常数不随直径、边界图数、空腔数而变。

**实际应用。** 取 \(F=\Omega\cap\bar D\)，则 \(r=0\)，\(W\) 恰为这一室内全部真实失配的有界公共分支。实际可先按第 2 节计算热核判据，或直接要求切掉的闭实体满足第 3 节的小容量上界。若使用[分段容量](round-forty-six-channel.md)，需核对从壁到实体的转换。更直接的统一做法是对长管使用下面的界面切法，无需此转换。

取 \(F=\Omega\cap\partial D\)，此时单位格容量由分段条件直接控制。留在 \(D\) 内的开片全部位于横宽 \(1/2\) 的层内，首特征值至少 \(4\pi^2\)，且至少有一片非空。故 \(r=0\)。将 \(H\) 取到小于 \(4\pi^2\) 时，全部 \(m\) 个严格上移的特征值仍只能由失配口袋承担。

若每个剩余失配口袋的第二个特征值都大于 \(H\)，则需要至少两个不同口袋贡献。一般情形中，贡献这些特征值的口袋总体积至少为半径 \(\pi/\sqrt H\) 的球体积的两倍。若只有一个贡献，取第二特征函数的正负部，分别对零延拓用 Faber–Krahn 即得。另有多个口袋时各用第一特征值。不能据此说每个口袋的第一特征值都严格大于一。
