# 第八轮　固定内壁后，稳定线的一阶消失速度

[本轮报告](round-eight.md) · [保谱弧](round-eight-arc.md) · [单层势与双壁](pure-wave.md) · [Danus 事实 7be2dcff33ece8f3](../../experiments/danus/signed-runs/round8-speed/7be2dcff33ece8f3.md) · [审稿 139d115a9ac282ef](../../experiments/danus/signed-runs/round8-speed/verification.json)

## 1　原双壁的例外速度

考虑任意严格嵌套的原题光滑双壁 \(I\Subset O\)，夹层 \(Q=O\setminus\overline I\) 连通，\(k>0\) 固定。设夹层在 \(k^2\) 的完整实 Dirichlet 重数 \(m=2\)。取复化后全部模态 \(w\)，用其在 \(S=\partial O\) 上朝外法向迹作密度，用核 \(e^{ik|x-y|}/(4\pi |x-y|)\) 作出射单层势，限制到 \(O\)，得到 \(E_0\)。令 \(E_{n+1}\) 保留 \(E_n\) 中三个一阶偏导仍在 \(E_n\) 的元素。

设 \(r=\dim_{\mathbb C}\bigcap_n E_n=1\)。归一化稳定线上的函数为 \(p=e^{\lambda_0\cdot x}\)，其中 \(\lambda_0\cdot\lambda_0=-k^2\)，点积双线性。写 \(U_I[a]\) 为以整解 \(a\) 入射的内体总场。单层势跳跃与拼接给出 \(U_I[p]=w_0\) 在夹层成立，\(w_0\) 是产生 \(p\) 的模态。特别地，\(U_I[p]\) 在两壁同时为零。令 \(q=\partial_{\nu_O}U_I[p]|_S\)，定义
\[
 \mathcal B=\{v\in C^\infty(S;\mathbb R):\ vq\in
    \{U_I[(\mu\cdot x)p]|_S:\mu\in\mathbb C^3,\ \mu\cdot\lambda_0=0\}\}.
\]
任一开片上 \(q\) 不恒为零，否则零 Cauchy 唯一性给出 \(w_0=0\)。实线性无关的实速度也复线性无关，乘 \(q\) 不破坏这种独立性。右边的复维数至多为二，故
\[
                             \dim_{\mathbb R}\mathcal B\le2 .
\]
这里没有将一个复二维空间粗略计成四个实自由度。

## 2　定量结论

保持内体 \(I\)、频率 \(k\) 不变，取任意光滑外壁形变 \(O(t)\)，在原点为 \(O\)，在一段区间上保持严格嵌套、各连通条件和 \(m=2\)。对任意固定非空小球 \(B_0\Subset I\)，记两模态的外层势像限制到该球所得空间为 \(E(t)\)。若初速度 \(v\notin\mathcal B\)，则存在 \(c,C>0\)，对所有充分小的 \(|t|\) 有
\[
 c|t|\ \le\ D(t):=\inf_{\substack{0\ne f\in E(t)\\\lambda\in\mathbb C^3}}
      \frac{\|\nabla f-\lambda f\|_{L^2(B_0)}}{\|f\|_{L^2(B_0)}}\ \le C|t|.
\]
试验参数 \(\lambda\) 无界且不必满足色散关系。这个量检测全部模态组合。它不直接控制实方向的远场差，也没有给中心的 \(\mathfrak g\) 下界。

## 3　把小残差转成一阶指数

沿形变光滑选择完整谱簇基，参见[固定域谱簇](round-eight-arc.md)。记系数 \(c\in\mathbb C^2\) 的单层势为 \(F_t c\)。分离核给出到 \(H^1(B_0)\) 的光滑性。若势在球内为零，内域唯一延拓、势的迹连续性、外域出射唯一性和法向跳跃依次给出外壁模态法向迹为零，故模态为零。因而在单位系数球面上 \(L^2\) 范数有局部一致的正下界。

取 \(F_0c_0=p\)，选线性泛函 \(\ell(c_0)=1\)。写
\[
              R(t,c,\lambda)=\nabla(F_t c)-\lambda F_t c .
\]
在 \((0,c_0,\lambda_0)\) 处对后两个参数求导，限制到 \(\ell(a)=0\) 的增量 \((a,\mu)\)。若导数为零，除以 \(p\) 后积分得
\[
                  F_0a=(\alpha+\mu\cdot x)p .
\]
等式从球延到整个 \(O\)，可直接用解析性。此函数与 \(p\) 的张成空间对三个偏导都不变。由 \(r=1\) 得 \(\mu=0\)，再由归一化切空间和单射性得 \(a=0\)。此导数在有限维参数上有正下界。

沿 \(c_0,\lambda_0\) 测试给出上界。若下界失败，存在 \(t_j\to0,\ t_j\ne0\) 和残差比为 \(o(|t_j|)\) 的试验。先取 \(\|c_j\|=1\)。一致梯度上界和函数范数下界迫使 \(\lambda_j\) 有界。取子列后极限产生的纯指数必在原稳定线上。于是可改用 \(\ell(c_j)=1\)，得到 \(c_j\to c_0,\lambda_j\to\lambda_0\)。把时间改回零，残差为 \(O(|t_j|)\)。由刚才的导数下界与可微性，
\[
        \|c_j-c_0\|+|\lambda_j-\lambda_0|=O(|t_j|).
\]
差商取子列极限 \(a,\mu\)。对系数 \(c_0+ta\) 记模态为 \(w_t\)，单层势为 \(F(t)\)。残差一阶展开给出
\[
             \dot F(0)=p'=(\alpha+\mu\cdot x)p\quad\text{在 }O .
\]
这里在固定内部点微分，先在球上得到等式，再按解析性延拓。固定频率 Helmholtz 方程给出 \(\mu\cdot\lambda_0=0\)。

## 4　为什么需要同一对壁的 Cauchy 数据

在固定内壁上取密度 \(\partial_{\nu_I}w_t\)，法向从 \(I\) 指向夹层，记其出射单层势为 \(R_i(t)\)。两壁零迹和 Green 表示同时给出
\[
     F(t)=R_i(t)\quad\text{在 }I,\qquad
     F(t)=w_t+R_i(t)\quad\text{在 }O(t)\setminus\bar I.
\]
内域等式给出 \(p'=\dot R_i(0)\) 在 \(I\) 成立。由迹连续和出射唯一性，
\[
                 U_I[p']=p'-\dot R_i(0)\qquad\text{在内体外域}.
\]
夹层等式说明右边恰为 \(w_t\) 的 Euler 导数。只需微分光滑搬运的外壁零迹，即得 \(U_I[p']|_S=-v q\)。这避免了在移动的奇异支撑上直接微分外层势。由于 \(U_I[\alpha p]|_S=0\)，得 \(v\in\mathcal B\)，矛盾。

当 \(S\) 实解析时，[穿孔弧构造](round-eight-arc.md)中初速度的自由度在扣除三个保谱约束后仍为无限维。可先选中心使速度在有限维闭空间 \(\mathcal B\) 之外，再缩小开球进行 Baire 消元。所得同一解析弧兼有本页的双边估计和全部非零时刻的全频唯一性。

证明用到假设 \(r=1\)，允许 \(\lambda_0=ikd\) 恰好是实传播波。若中心真有匹配，结论解释了它可以如何在形变后立即消失。要据此否定中心匹配，还缺少独立迫使某个非例外速度方向上一阶残差消失的机制。
