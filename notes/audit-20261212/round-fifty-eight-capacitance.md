# 第五十八轮补充　用两次单体常值出射求解检验零位移列

[第四十一轮的零位移条件](round-forty-one-zero.md) · [共同 Schiffer 场](round-fifty-seven-moment.md) · [正权与精确核](round-fifty-seven-dual.md)

## 1　检验的对象

取两个三维非空有界连通光滑实体 \(I\Subset O\)，各自外域连通，记 \(Q=O\setminus\overline I\)，\(\Gamma_D=\partial D\)，\(\nu\) 一律从实体指向外部。固定 \(k>0\)。这里检验完整拼接空间 \(E\) 内是否有非零列在两壁同时满足
\[
                          \nabla F=0 .                                      \tag{1}
\]
这叫零位移列。真实单波匹配要求某个给定的实单位方向 \(d\) 下，入射 \(p_d=e^{ikd\cdot x}\)，两体零 Dirichlet 总场的散射修正出射，全观察方向的复远场相同。式 (1) 用于检验严格正权证书可能多出的一种障碍。它本身不表示某个真实入射。

只知道有实 Helmholtz 场 \(\psi\) 满足非零常值、全梯度零的双壁 Cauchy 条件，还不足以把它放进 \(E\)。本篇同时使用外部的出射约束，给出只需**分别计算两体各自的常值 Dirichlet 响应及其一次频率导数**的必要条件。计算在同一个频率上进行，无须假设某一族频率都能匹配，也不要求额外实验入射。

对于 \(D=I,O\)，令 \(v_D(\kappa)\) 解外部问题
\[
 (\Delta+\kappa^2)v_D=0,\qquad v_D|_{\Gamma_D}=1,\qquad
 v_D\ \text{满足 Sommerfeld 出射条件}.
\]
以 \(e^{i\kappa r}/r\) 归一记远幅 \(A_D(\kappa,\omega)\)。以下均在 \(\kappa=k\) 取值，撇号对 \(\kappa\) 求导，保持实体与边值 \(1\) 不变。记
\[
 C_D=\int_{\Gamma_D}\partial_\nu v_D\,dS,\qquad
 P_D=\int_{S^2}\overline{A_D}A_D'\,dS .
\]
这里的 \(C_D\) 是有向的复总法导。两项均用**未归一化**面积。\(A_D\) 是常值边界问题的远幅，与原实验散射远场有别。

**结论。** 若 (1) 在 \(E\) 内有非零解，则
\[
 \Im C_D=k\|A_D\|_2^2>0,\qquad
             \rho=\frac{C_I}{C_O}\ \text{为实数},\qquad
             \rho>\frac{|I|}{|O|}.                                      \tag{2}
\]
\(|D|\) 表示体积。第二步取
\[
 J=\frac32(\rho|O|-|I|),\qquad
 D_0=\frac{C'_I-\rho C'_O}{2k},\qquad W=\Im(P_I-\rho P_O).
\]
必须有
\[
 \boxed{\qquad W>0,\qquad W(2\Re D_0-2J+W)\ge(\Im D_0)^2 .\qquad}       \tag{3}
\]
特别是归一化的平均相位导数有严格顺序
\[
                  \frac{\Im P_I}{\|A_I\|_2^2}>
                  \frac{\Im P_O}{\|A_O\|_2^2}.
\]
式 (3) 第二项取等时还必须有
\[
 \begin{gathered}
 r_0=\frac{\Im D_0}{W}
    =\frac{\Re C_I}{\Im C_I}=\frac{\Re C_O}{\Im C_O},\\
 \frac{\partial_\nu v_D}{C_D}\ \text{在 }\Gamma_D\text{ 上取实值},\qquad
  \overline{A_D(-\omega)}=\frac{\overline{C_D}}{C_D}A_D(\omega).          \tag{4}
 \end{gathered}
\]
此时按内壁值一归一化的 \(F\) 有全空间实 Helmholtz 延拓，实空间中在无穷远按 \(O(1/|x|)\) 衰减。尚未排除这个等号分支。

## 2　为何必须比较复数总法导

写 \(L=-\Delta-k^2\)。按[完整拼接](round-thirty-eight-assembly.md)，每个 \(F\in E\) 在 \(O\) 中有两种表示
\[
 F=W_D+S_D^+q_D,\qquad
 LW_D=-q_D\delta_{\Gamma_D}\ \text{于 }O,\qquad
 L(W_I-W_O)=-q_I\delta_{\Gamma_I}+q_O\delta_{\Gamma_O}\ \text{于全空间}.
\]
\(S_D^+\) 是核为 \(e^{ik|x|}/(4\pi|x|)\) 的出射单层，\(q_D\) 为整张物理壁上的光滑复密度，\(W_I\) 是 \(H_0^1(Q)\) 中 Dirichlet 零模的全空间补零，\(W_O=0\)。各 \(\delta_{\Gamma_D}\) 用壁面面积测度。

由[事实 2ea9c891c0ba7a4a](../../experiments/danus/signed-runs/round41-zero/2ea9c891c0ba7a4a.md)，只乘一次复常数，可将非零 \(F\) 归一为实场 \(\psi\)，内外壁值分别为 \(1,b\)，其中 \(b\ne0\) 为实数。理由是壁连通且全梯度零，故值为常数。若常数为零，零 Cauchy 数据会使全场消失。内壁值取一后虚部的 Cauchy 数据为零。

每张壁的实体内 \(\psi=S_D^+q_D\)。单层连续性及外 Dirichlet 唯一性给 \(S_I^+q_I=v_I\)、\(S_O^+q_O=bv_O\) 于各自外域。由全空间源等式，\(S_I^+q_I-S_O^+q_O=W_O-W_I\)，因为余项是全空间齐次出射解。故令 \(s=v_I\)，有
\[
 s=bv_O\ \text{于 }O\text{ 外},\qquad
                   w=s-\psi\ \text{在 }Q\text{ 内满足双壁零迹}.
\]
这里 \(w=-W_I|_Q\)。特别地 \(A_I=bA_O\)。

外域截球取共轭 Green 公式，按 \(\nu\) 从实体向外的约定得 \(\Im C_D=k\|A_D\|_2^2\)，边值一和 Rellich 保证严格正性。另一方面，在 \(Q\) 上对 \(\psi,s\) 用双线性 Green 公式，内壁的夹层外法向为 \(-\nu\)，得到
\[
                       b^2 C_O-C_I=0 .
\]
故 \(\rho=b^2=\|A_I\|_2^2/\|A_O\|_2^2\)。两远幅成比例只决定了虚部之比，实部还要满足同一个比例。

## 3　夹层正交与严格体积界

取 \(Z=x\cdot\nabla\psi\)。它在两壁为零，且
\[
                   (\Delta+k^2)Z=-2k^2\psi .
\]
在 \(Q\) 中与零迹的 \(w\) 配对，有 \(\int_Q\psi w=0\)。在任一壁，沿切向微分 \(\nabla\psi=0\) 并用 Helmholtz 方程，得到
\[
  \nabla^2\psi=-k^2\psi\,\nu\nu^\top,\qquad
                  \partial_\nu Z=-k^2\psi\,x\cdot\nu .
\]
在各自实体内对 \(\psi,Z\) 用 Green 公式，利用 \(\int_{\Gamma_D}x\cdot\nu=3|D|\)，得到
\(\int_D\psi^2=\tfrac32(\psi|_{\Gamma_D})^2 |D|\)。相减即有
\[
           \int_Q\psi^2=J>0,\qquad \int_Q\psi\,\Im s=0 .
\]
这就给出了 (2) 的严格体积比。若 \(\Im s\) 在 \(Q\) 上恒零，实唯一延拓使 \(v_I\) 在外域取实值，与 \(\Im C_I>0\) 矛盾。因此 \(\Im s\) 与 \(\psi\) 都是非零向量，且相互正交。

## 4　一次频率求导恢复两个夹层积分

先说明在可能有内共振时的求导。外 Dirichlet 解可用出射双层减 \(i\) 倍单层的组合作表示。光滑闭壁上的外迹为半恒等加紧算子，核对 \(\kappa\) 解析。齐次外解为零时，由跳跃式内势满足 \(\partial_\nu u=i u\)，Green 虚部给出零迹，从而内势及密度均零。故算子可逆，逆在 \(k\) 附近解析。在高阶 Sobolev 空间同样求解并取法导，可对上述量求导。在固定大球以外，核的直接展开给
\[
 v_D(\kappa,r\omega)=e^{i\kappa r}r^{-1}a_D(\kappa,r^{-1},\omega),
               \qquad a_D(\kappa,0,\omega)=A_D(\kappa,\omega),
\]
其中 \(a_D\) 光滑至 \(r^{-1}=0\)。

**固定 \(b\)**，只用频率 \(k\) 上的等式。置
\[
                         h=v'_I-bv'_O\quad\text{于 }O\text{ 外}.
\]
虽然分别求导会产生非齐次项和 \(ir\) 因子，\(h\) 仍是出射齐次解。因为右端 \(-2k(v_I-bv_O)\) 为零，且上一式中 \(a_I(k,r^{-1},\omega)-b a_O(k,r^{-1},\omega)\) 对所有足够大 \(r\) 恒为零，指数项求导的贡献完全抵消。\(h\) 的远幅为 \(A'_I-bA'_O\)。

取 \(\mathcal W(f,h)=\int_{\Gamma_O}(f\partial_\nu h-h\partial_\nu f)dS\)。将积分移到大球，两出射项双线性配对为零，一项换成入射共轭后则有
\[
  \mathcal W(s,h)=0,\qquad
  \mathcal W(\bar s,h)=2ik\int_{S^2}\overline{A_I}(A'_I-bA'_O)dS
                     =2ik(P_I-\rho P_O).
\]
回到 \(Q\) 中，对 \(f=s,\bar s\) 及 \(v'_I\) 使用 Green 公式。\((\Delta+k^2)v'_I=-2ks\)，内壁的 \(v'_I\) 值迹为零，贡献 \(-C'_I\)。在外壁分解 \(v'_I=bv'_O+h\)，第一项贡献 \(\rho C'_O\)，因为 \(s=b\) 为实且 \(v'_O\) 零迹。故
\[
 -2k\int_Q f s=\rho C'_O-C'_I+\mathcal W(f,h).
\]
于是两个单体的频率响应恰恢复
\[
   \int_Q s^2=D_0,\qquad M:=\int_Q |s|^2=D_0-i(P_I-\rho P_O).
\]
由此 \(W=M-\Re D_0=2\int_Q(\Im s)^2>0\)。再用上一节的正交性，得到 \((\Re w,\Im w)\) 的实 \(L^2(Q)\) Gram 矩阵
\[
 \begin{pmatrix}
 \Re D_0-J+W/2 & \Im D_0/2\\
 \Im D_0/2     & W/2
 \end{pmatrix}\succeq0 .
\]
行列式给 (3)。等价地 \(M-J\ge|D_0-J|\)。

## 5　为何第二个不等式只写非严格

行列式为零恰好意味着 \(\Re w=r_0\Im w\)，其中 \(r_0=\Im D_0/W\)，因为 \(\Im w=\Im s\ne0\)。这允许 \(\Re w=0\)，也不意味着 \(\psi\) 与 \(\Im s\) 成比例。此时
\[
                 \psi=\Re s-r_0\Im s\qquad\text{在 }Q .
\]
右端在 \(I\) 的整个外域给出实延拓，与 \(O\) 内的 \(\psi\) 在交叠区完全相同，故得到衰减的全空间实解。两壁法导为零且 \(s=v_I=bv_O\) 在外壁一带从外侧给出相同法导，于是
\[
                  \partial_\nu v_D=(r_0+i)\Im\partial_\nu v_D .
\]
积分即得 (4) 的第一行。再由法导跳跃 \(q_I=-\partial_\nu v_I,\ q_O=-b\partial_\nu v_O\)，\(v_D\) 分别是密度 \(-\partial_\nu v_D\) 的出射单层。除以 \(C_D\) 后此密度为实，球面 Fourier 变换有反足共轭对称性，得到 (4) 的全部结论。这里没有把实衰减解当作出射解。

## 6　与正权证书的接口

令 \(\gamma\) 为两张壁从各自实体内取值迹的有序对。用同一个复线性读数 \(R\)，要求它在所有值迹和三组一阶导数迹联合张成的空间上单射，记
\[
               B=R\gamma,\qquad T_j=R\gamma\,\partial_j/(ik)
                       \quad\text{限制到 }E .
\]
只要 (2)、(3) 或等号情形必需的 (4) 任一失败，\(T_j\) 的纵向堆叠即单射。按[正权事实 da7764228294d478](../../experiments/danus/signed-runs/round58-positive/da7764228294d478.md)，在 \(E\ne0\)、两体非同心球且 \(\dim\ker B\le9\) 时，若通过这种方式排除了 (1)，则
\[
 \exists H\succ0,\ G_j=G_j^*,\quad
       \sum_jT_j^*HT_j-B^*HB+i\sum_j(B^*G_jT_j-T_j^*G_jB)\succ0
\]
与不存在任何实方向匹配等价。仅排掉 (1) 仍不足以推出一般单平面波唯一性。

[事实 b9a1f89883b51de8](../../experiments/danus/signed-runs/round58-capacitance/b9a1f89883b51de8.md) · [核验 ed003f50a7634866](../../experiments/danus/signed-runs/round58-capacitance/verification.json) · [原生回执](../../experiments/danus/signed-runs/round58-capacitance/receipt.json) · [哈希清单](../../experiments/danus/signed-runs/round58-capacitance/SHA256SUMS)

本篇已通过原生 Danus 独立 AI 文字审查，未作 Lean 内核验证。
