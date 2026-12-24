# 第 1146 轮　调制值 1 附近的全部闭线与远区项的强极限

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [115 §七](../audit-20261212/round-115.md) · [1145](tensor-1145.md) · [五轮复审](review-1145.md)

**问题。** 能否从真实单束在无穷远的行为，对 1145 的有界室方向流另得一个上界？下面算出在值 1 附近必须先扣掉的部分。结果也否定一种仅从大闭线存在性识别隐藏室的判据。

## 一　不预设同测对的外域公式

取任一合法真件，令 \(f=e^{-ikd\cdot x}U,\ \zeta=f-1\)。在整个真实外域上记 \(\Lambda,W\) 为 [115](../audit-20261212/round-115.md) 的总弧长与有向投影面积之和，按物理坐标不归一化。用 [1145](tensor-1145.md) 的 S、m 在此域取推前密度。目标值避开 0 与 1 时纤维紧，几乎每值为有限条闭曲线；S、m 的局部绝对连续性见该稿第四节。写 \(a(v)\) 为真实远幅，\(A=|a|,\ c=v\cdot d,\ t=v-d\)，定义
\[
 X=-A^2v+\tfrac12\nabla_{S^2} A^2,\qquad
 I=\int_{S^2}(1-c)A^3\,dv,\qquad
 L=\int_{S^2}|X\times t|\,dv.
\]
则 \(I,L>0\)。对 \(z=\rho e,\ e\in S^1\)，J 为正直角旋转，在每个紧环 \(0<\rho_0\le\rho\le\rho_1<\infty\) 上有以下**强 \(L^1(dz)\)** 极限
\[
\begin{array}{ll}
 \epsilon^2\Lambda(1+\epsilon z)\ \longrightarrow\
             \dfrac{kL}{2\pi\rho^2},&
 \epsilon^3 W(1+\epsilon z)\ \longrightarrow\
             -\dfrac{kI}{6\pi\rho^3},\\[4pt]
 \epsilon^3 S(1+\epsilon z)\ \longrightarrow\
             \dfrac{k^2 I}{\pi\rho^3}\,(Je)(Je)^{\mathsf T},&
 \epsilon^4 m(1+\epsilon z)\ \longrightarrow\
             -\dfrac{k I}{2\pi\rho^4}\,Je .
\end{array}                                                        \tag{1}
\]
其中每个密度的自变量是 f 的值。每个固定有界空间区域的贡献在这些极限中都为零。没有把开集上的弱振荡平均直接当成逐值收敛。

特别地，给定环中的任意正测度角区，除相对测度趋零的一族值以外，都存在一条真实闭线 \(\gamma\) 满足
\[
       \frac{-A_d(\gamma)}{\ell(\gamma)}
             \ \ge\ \frac{I}{4L\,\epsilon |z|}.
\]
这是 (1) 前两式的比值和按弧长加权平均。由从曲线上任一点平移面积原点，\(|A_d|\le\frac12\operatorname{diam}(\gamma)\ell\)，可见这些曲线直径发散，不可能包含在任何固定有界室中。因而即使按角区、按几乎全部缩放目标值要求大负有向面积，也不能凭这件事认定另有一张声软零壁。

## 二　共同远幅为什么给强收敛

令 \(r=|x|,\ v=x/r,\ y=\epsilon r\)。由球外 Green 表示，远处有
\[
  \zeta=\frac{e^{ikr(1-c)}}r a_r(v),\qquad
  a_r(v)=a(v)+O(1/r)
\]
且在变量 \(1/r,v\) 上有光滑余项，可逐次微分。对固定紧环的原像，\(y\le C\) 一致成立。置
\[
  B=\nabla\Re f\times\nabla\Im f,\qquad
  b(x)=\tfrac12(d\times x)\cdot B .
\]
由余面积，\(\Lambda,W\) 分别是 \(|B|\,dx,b\,dx\) 的推前。利用
\(B=\tfrac12\Im(\overline{\nabla\zeta}\times\nabla\zeta)\)，直接展开
\[
\begin{split}
 B&=k r^{-3} X\times t+O(r^{-4}),\\
 b(x)&=\frac{k}{2r^2}(d\times v)\cdot(X\times t)+O(r^{-3}),\\
 Df Df^{\mathsf T}
   &= k^2|t|^2(J\zeta)(J\zeta)^{\mathsf T}+O(r^{-3}),\\
 \partial_d f&=-k(1-c)J\zeta+O(r^{-2}).
\end{split}                                                       \tag{2}
\]
在后三式中将方向 \(e=\zeta/|\zeta|\) 保留作目标变量的函数。弧长项在 \(y\to0\) 需要另估。去掉主相位后，\(\nabla\zeta=ik\zeta t+O(r^{-2})\)，故环上 \(|B|\le C(\epsilon r^{-2}+r^{-4})\)。对 \(R<r<\eta/\epsilon\) 积分，弧长推前的总变差至多 \(C(\eta+1/R)\)。而固定 \(r\le R\) 上用 \(\mathbf 1_{\{\rho_0\epsilon\le|\zeta|\le\rho_1\epsilon\}}\to0\) 及有界性。后三项的缩放推前分别带 \(\epsilon,\epsilon,\epsilon^2\)，在 \(y<\eta\) 的总变差由 \(O(r^{-2}),O(r^{-2}),O(r^{-1})\) 分别得到 \(O(\eta),O(\eta),O(\eta^2)\) 加趋零量。故可先限制 \(\eta<y<C\)。

在该紧带上，只需离开 \(a=0\) 处（原像上 \(A\ge\eta\rho_0/2\)），分片用局部幅角。对映射
\[
 (y,v)\longmapsto
 \left( \frac{|a_{y/\epsilon}(v)|}{y},\
   k(1-c)y+\epsilon\arg a_{y/\epsilon}(v)\right)=(\rho,s)
\]
最终的角是 \(s/\epsilon\bmod 2\pi\)。映射在紧片上 \(C^1\) 趋于
\((A/y,k(1-c)y)\)。极限映射几乎处处秩二，因为第一坐标的 y 导数非零，两坐标乘积 \(k(1-c)A\) 的球面梯度几乎处处非零。后一点来自 \((1-c)^2|a|^2\) 全球实解析、在 d 为零、又不恒零。这里真实散射非零由 Rellich 和声软边界保证。

为严谨说明强极限，先用光滑截断和有限满秩片覆盖，舍去的空间积分可任意小，因紧带上的源权有界。必要时先在稍大目标环截断。满秩片取一个附加坐标使三坐标是局部微分同胚，缩小片后近似映射与极限共用该坐标，逆在紧子片 \(C^1\) 收敛。故对去掉目标因子 \(Je,(Je)(Je)^{\mathsf T}\) 后的每个标量权，普通换元再积分附加坐标，得 \((\rho,s)\) 上的推前密度在 \(L^1\) 收敛。折回角变量是总变差收缩。对固定密度 h，折回给
\[
      \epsilon\sum_{n\in\mathbb Z} h(\rho,\epsilon(\theta+2\pi n))
                 \ \longrightarrow\ (2\pi)^{-1}\int h(\rho,s)\,ds
                   \quad\text{于 }L^1(d\rho\,d\theta).
\]
紧支连续函数是等距 Riemann 和，一般 \(L^1\) 由逼近。再乘回有界目标因子即可。由此可用均匀角平均计算 (2)，并已控制原像退化处。对整个目标环，\(d z=\rho\,d\rho\,d\theta\)。

## 三　常数及独立的符号检查

弧长积分的径向权为 \(k|X\times t|\,dy/y\)，换元 \(y=A/\rho\) 给第一式。后三项在体积因子后分别用 \(dy,dy,y\,dy\)。由 \(|t|^2=2(1-c)\) 立即得 S、m 两式。面积系数用
\[
 (d\times v)\cdot(X\times t)=(1-c)(d+v)\cdot X.
\]
其乘 A 后的球面积分为
\[
 \int_{S^2}(1-c)
       \left[-(1+c)A^3+\tfrac13\nabla c\cdot\nabla A^3\right]\,dv
       =-\tfrac23 I ,
\]
因为 \(\operatorname{div}_{S^2}((1-c)\nabla c)=-(1-c)(3c+1)\)。
\(A^3\) 至少 \(C^1\)，分部积分无额外零荷。这也证明 L 正。用 \(\nabla W=Jm\) 检第一导数，及 \(\operatorname{Div}S=-2kJm\) 检二阶张量，缩放后的两个恒等式在穿孔平面上符号和系数均相合。

## 四　对原题的反向审查

第 1145 轮的平方预算只能在有限室或适当截断后使用。这里 \(\Lambda^2\) 在值 1 附近已经不可积，由 (1) 和 Cauchy 在一个固定缩放环上就有发散下界。主项 S 秩一，不可凭其 \(L^1\) 极限推断缩放行列式的极限。对同测 N、X，在公共无界外域两个 f 整体相同。将 S、m、W、总长作为推前测度，在任何避开 1 的值域上作线性相减，公共部分在每个截断上精确消去，剩下分别就是两个差室的有符号差。各差室量有限，可继续越过 1。这个操作没有从辐射端获得额外体内上界。对非线性行列式先相减则有交叉项，不能把线性消去搬过去。

因此暂停从这一奇异项单独提取判别信号。保留其为未来检验非线性交叉项的基准。下一步按五轮复审切向改变公共远幅的有限连通构造。

## 五　判据的严格反例与复算

补一个没有任何隐藏室的真件，避免只证明 (1) 的普遍性。固定原始 k，取半径充分小的球，缩放到单位球后波数 \(\kappa\to0^+\)。用外法向、核 \(e^{i\kappa|x-y|}/(4\pi|x-y|)\) 和外侧双层迹 \(I/2+K_\kappa\)。散射场取 \((D_\kappa+S_\kappa/2)\varphi\)。单位球面上 \(K_0=-S_0/2\) 由 \((y-x)\cdot y=|x-y|^2/2\) 直接得出，故零频边界算子恰为 \(I/2\)。小波数时边界核的差一致 \(O(\kappa)\)，由 \(e^{it}=1+it+O(t^2)\) 及 \((it-1)e^{it}=-1+O(t^2)\)。于是连续函数空间上 Neumann 级数给密度一致有界且 \(\varphi\to-2\)。这些密度也给经典外解，因球面组合核除光滑项外为距离乘光滑径向系数，先对切向求一次导即得 Lipschitz 密度，外迹跳跃式适用。

故在每个离壁定距的紧环上，总场趋于 \(1-1/r\)，因外部零频双层常密度贡献为零，单位单层常密度贡献 \(1/r\)。且 \(r\ge2\) 时散射场模一致 \(\le C/r\)，直接估核。取固定充分大的外半径，其外总场非零。贴壁处同样有 \(C^1\) 收敛。详言之，在 \(1<r<2\) 两解之差内壁为零，外壁数据由离源核在各固定阶趋零，方程右侧为 \(-\kappa^2(1-1/r)\)。对固定光滑环作零频 Dirichlet Schauder 估计，把 \(\kappa^2\) 乘差的项吸收即可（等价地由零频解算子在该环作 Neumann 级数，第一 Dirichlet 值正保证唯一）。故实部在贴壁环上径向导数严格正，其余紧环上实部严格正。实际外域处处非零，但 (1) 及大负面积闭线结论全部成立。这个辅助例绝非同测异体。

另一路独立复算已检查 (1) 的四个常数、相位折回的总变差收缩、满秩片和小 y 截除。本节的小球检验为随后补充。
