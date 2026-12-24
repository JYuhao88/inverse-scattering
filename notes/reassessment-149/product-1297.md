# 第 1297 轮　差室两实相的乘积下界

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1007 壁荷](common-1007.md) · [1040 角原子](pocket-1040.md) · [1292 压力读数](pressure-1292.md)

固定 \(k>0\) 与包围球 \(B_R\)。任意原题相异同测对，令 \(0<a\le b\) 为 \(\sum_i M_i\) 的两个特征值的正平方根，空侧计零。常数只依赖 \(k,R\)。有
\[
             \boxed{ab\ge c[\log(2+b)]^{-C}.}                       \tag{1}
\]
包括严格嵌套和有隐藏口袋的交叉对。无需远幅、最小净距、面积或曲率界。a 趋零则 b 至少按 \(c/[a\log^C(2+1/a)]\) 增长。后者只需在 \(b\le1/a\) 时用 (1)。

## 一　在整个填充体上小的整解

按 [1040](pocket-1040.md) 记 \(V\) 为公共无界分支 G 上总场向 \(K=G^c\) 补零，\(W_i=U_i-V\) 为各件差室总场补零。取 \(\theta\) 使 \(e^{-i\theta}W_i\) 实部的直和二范数为 a，虚部为 b。记两类绝对值之和为 \(m_a,m_b\)。由 [1007 §二](common-1007.md) 对实相应用，
\[
 L=\Delta+k^2,\quad e^{-i\theta}LV=\mu+i\chi,\quad
 |\mu|\le Lm_a,\quad |\chi|\le Lm_b .
\]
两测度支于 K，总变差至多 \(Ca,Cb\)。令 \(N=(4\pi|x|)^{-1}\)。有
\[
 N*|\mu|\le k^2 N*m_a-m_a\le Ca .
\]
第一步用正核及 \(\Delta N=-\delta_0\)，先作分布即够。末步在固定球内用核的局部二范数，远处直接估计。

定义 \(\widehat\chi(\xi)=\int e^{-i\xi\cdot x}d\chi(x)\)，
\[
 F(x)=\cos(kd\cdot x-\theta)
          +c_k\int_{S^2}e^{ik\omega\cdot x}\widehat\chi(k\omega)d\omega ,
 \qquad c_k=k/(16\pi^2).
\]
这是实整解。由出射表示 \(V=P-G_k*LV,\ G_k=e^{ik|x|}N\) 得
\[
     |F|\le C_0a\quad\text{在 } K,\qquad |F|\le C(1+b)\quad\text{在全空间}.       \tag{2}
\]
第一式用几乎处处的 \(|F-\Re(e^{-i\theta}V)|=|(\Re G_k)*\mu|\le C_0a\)，再由左边连续性及 V 在 K 为零得逐点界。

## 二　横向二阶测试的下界

只需考虑 a 充分小。由差室非零 Dirichlet 模及 Faber–Krahn，\(|K|\ge c(k)>0\)。固定球内余弦绝对值小于 \(\epsilon\) 的体积至多 \(C\epsilon\)，一致于相角和方向。因此 \(\int_{S^2}|\widehat\chi(k\omega)|d\omega\ge c\)。在两极 \(\pm d\) 删去半径 \(c'/(1+b)\) 的帽，由 \(Cb\) 的一致界可使所删一范数不超过下界的一半。余下球面上 \((1-(d\cdot\omega)^2)^{-1}\) 的积分至多 \(C\log(2+b)\)。以 \(\Delta_\perp=\Delta-\partial_d^2\)，Cauchy 不等式给
\[
 \int (-\Delta_\perp F)\,d\chi
   =c_k k^2\int_{S^2}(1-(d\cdot\omega)^2)|\widehat\chi(k\omega)|^2\,d\omega
   \ge c/\log(2+b).                                                   \tag{3}
\]
横向微分消去两原子。仅以 (2) 的全空间界上估左边会丢失 a。

## 三　对薄处也有效的上界

令 \(H=F/(C_0a),\ D=2+\log(2+(1+b)/a)\)。证
\[
                 \int |\nabla^2 H|\,d|\chi|\le C b D^C .                   \tag{4}
\]
令 \(E_m=\{x\in K:|\nabla^2H(x)|\ge2^m\}\)。对 \(x\in E_m\)，记 \(r_j=2^{-j},\ M_j=\sup_{B_{r_j}(x)}|H|\)，\(J=\lfloor m/4\rfloor\)。对 \(0\le j\le J\)，内估计与 (2) 给
\[
                 c 2^{m/2}\le M_j\le e^{CD}.
\]
以下只论充分大的 m。

**在多数尺度 K 稀薄。** 先固定很小的 \(\epsilon>0\)。存在整数 p 只依赖 \(\epsilon,k\)，当 \(p\le j\le J\) 且 \(M_{j-p}\le M_j^2\) 时，
\[
                  |K\cap B_{r_j}(x)|\le\epsilon |B_{r_j}|.
\]
否则以 \(e^{kt}H\) 在四维半径 \(2^p r_j\) 球作调和齐次展开，限制回 \(t=0\)。在内球 n 次截断误差至多 \(C_k M_j^2(C2^{-p})^{n+1}\)，例如直接展开半径 \(2^{p-1}r_j\) 球上的 Poisson 核。取 \(n=\lfloor c_\epsilon\log M_j\rfloor\)，先令 \(c_\epsilon\) 足够小，再令 p 足够大使误差至多一。多项式在内球中占比至少 \(\epsilon\) 的部分至多二。由 [1040 §二](pocket-1040.md) 的逐线插值，\(M_j\le1+2(C/\epsilon)^n\)，矛盾。插值常数与中心及半径无关。

在每一模 p 的子序列中，坏步使 \(\log M_j\) 向内减半，其余步不增，故共至多 \(C p\log D\) 个坏步。对 \(m\ge C'\log D\) 至少 \(m/8\) 个好步处在 \(p\le j\le J-1\)。

**差室场在这些尺度收缩。** \(e^{kt}m_b\) 四维次调和且空间支撑在 K，于好步用均值不等式得
\[
         \sup_{B_{r_{j+1}}(x)}m_b\le C_k\epsilon\sup_{B_{r_j}(x)}m_b .
\]
固定尺度初值至多 \(Cb\)，由同一均值式及二范数。取前述 \(\epsilon\) 使 \(C_k\epsilon\le2^{-80}\)。在 \(r=2^{-J}\) 球上至多 \(Cb\,2^{-10m}\)。用半径减半球为一、全球外为零的非负光滑截断测试 \(|\chi|\le Lm_b\)，得
\[
            |\chi|(B_{r/2}(x))\le Cr b\,2^{-10m}.
\]
以至多 \(C_Rr^{-3}\) 个这样的球覆盖 \(E_m\)，得 \(|\chi|(E_m)\le C b\,2^{-9m}\)。对 \(m\ge C'\log D\) 逐层求和，其余用总变差界，得到 (4)。

## 四　合并与界限

由 (3)、(4)，\(ab D^C\log(2+b)\ge c\)。若 \(ab<1\)，置 \(s=\log(1/(ab))\)，则 \(D\le C[1+\log(2+b)+s]\)。以 \((1+s)^C\le C'e^{s/2}\) 吸收即可得 (1)，另两种情形 \(ab\ge1\) 或 a 不小直接成立。

此证明的关键是控制大 Hessian 点上的**另一实相**壁荷，未由同一球上 H 的小值直接推出边界导数小。它仍允许两相均大或弱相衰减而强相发散，也没有给出所有固定对所需的相反不等式。
