# 第 152 轮　高势垒的流量差，系数只用真外球或一般真外壁

[临界势下界](defect-152.md) · [问题来源](current-151.md) · [弱模型](models.md) · [重审](README.md)

## 1　结论

任取固定 \(I\Subset O\) 两件，\(O\) 不要求球形或解析。任取原题 \(k,d\)。记 \(q=\partial_n U_O\) 为外件**真空**总场沿指向外域法线的导数，\(\Gamma=\partial O\)。在 \(I\) 的外域加势 \(V_\lambda=\lambda^2 1_{O\setminus\bar I}\)，取 \(\lambda\to\infty\)，所得实际正问题场与远幅为 \(U_\lambda,A_\lambda\)。记 \(W_f\) 为 \(O\) 外真空出射 Dirichlet 解，壁值为 \(f\)，\(\Lambda f=\partial_n W_f\)。则
\[
 A_\lambda=A_O+\lambda^{-1}W_q^\infty+O(\lambda^{-2}),\qquad W_q^\infty\not\equiv0 .                  \tag{1}
\]
令 \(J_\lambda=\Im(\bar U_\lambda\nabla U_\lambda)\)，同[上篇](defect-152.md)记 \(E_t\)。有
\[
 \lim_{\lambda\to\infty}\lambda E_0(V_\lambda)
 =\frac12\int_\Gamma
      \frac{|\Im(\bar q\nabla_\Gamma q)|^2}{|q|^2}\,dS
 =:c_\Gamma>0.                                                       \tag{2}
\]
零分母记零。系数是用 \(|q|^2\) 加权的外壁切向相位能量的一半。因 \(E_t\le E_0\)，全部正则高度、共同满足 \(0\le a\le1\) 的角权的额外势积分也可一致压到零。此列只给远幅逼近，(1) 反而保证充分大时每一件都**不同测**。以下证明也允许 \(I\) 随 \(\lambda\) 改变，只要离 \(\Gamma\) 有固定正距离，故不依赖任何内部曲率控制。

## 2　薄领的两个系数

用内向距离 \(r\) 和外壁足点 \(y\)，\(x=y-rn(y)\)。选固定薄领与光滑截断 \(\chi\)，在壁旁恒一，领的末端恒零，整领避开 \(I\)。令 \(H=\operatorname{div}_\Gamma n\)。此处
\[
       \Delta=\partial_r^2-H_r\partial_r+\Delta_{\Gamma_r},\qquad
       H_r=H+O(r),\qquad dx=(1+O(r))\,dr\,dS_y .
\]
写 \(s=\lambda r,\ h=Hq/2,\ b=h+\Lambda q\)。取连续近似场
\[
 U^a=
 \begin{cases}
 U_O+\lambda^{-1}W_q+\lambda^{-2}W_b,&x\in X_O,\\
 \chi(r)e^{-s}\{\lambda^{-1}q(y)+\lambda^{-2}[b(y)+s h(y)]\},&x\in O\setminus\bar I .
 \end{cases}                                                        \tag{3}
\]
内式在领外置零。内侧朝 \(n\) 的导数在壁为 \(q+\lambda^{-1}(b-h)\)，故外减内的法导跳跃是 \(\lambda^{-2}\Lambda b\)。在 \(-\Delta+\lambda^2-k^2\) 下，内侧零阶项 \(e^{-s}(2h-Hq)\) 消失。其余项用壁函数固定的光滑范数控制，至多 \(C\lambda^{-1}(1+s)^2 e^{-s}\)，截断导数支撑上另有指数小项。因此体残差二范数 \(O(\lambda^{-3/2})\)，壁残差二范数 \(O(\lambda^{-2})\)。外部的入射与出射条件完全正确。

## 3　为什么薄领近似足够精确

取包围 \(O\) 的固定大球 \(B\)，以[上篇 §3](defect-152.md)的出射球面算子截断。记 \(Y=B\setminus\bar I,\ L=O\setminus\bar I\)，内壁零迹空间上取
\[
      \|w\|_\lambda^2=\|w\|_{H^1(Y)}^2+\lambda^2\|w\|_{L^2(L)}^2.
\]
相应齐次出射变分算子的逆从此范数的对偶到本空间，对充分大 \(\lambda\) 一致有界。否则取单位范数列、残差对偶范数趋零。在 \(I\) 补零得全固定球 \(H^1\) 有界，子列强二次收敛，极限在 \(O\) 为零。对 \(O\) 外零迹测试作零延拓（其加权范数不变），得极限为零壁的出射齐次解，故全零。再测自身取实部，外球算子实部非正，迫使单位范数趋零，矛盾。各级存在性见上篇，未排除原夹层的任意本征值。

在领内用一维乘积求导和截断得到
\[
 \|w|_\Gamma\|_2^2\le C\|w\|_{L^2(L)}\|w\|_{H^1(L)}
                 \le C\lambda^{-1}\|w\|_\lambda^2 .
\]
故两项残差在对偶中均为 \(O(\lambda^{-5/2})\)，
\[
                    \|U_\lambda-U^a\|_\lambda=O(\lambda^{-5/2}).    \tag{4}
\]
固定外环的自由解内估计与球面表示给 (1)，误差在任意固定角导数阶成立。若 \(W_q^\infty=0\)，则 \(W_q=0\)，真总场两迹皆零，矛盾。

## 4　相位能量的极限

不估相位导数本身。取有界实向量场 \(N\) 在薄领内为 \(\nabla r\)，令
\(D_\lambda U=\nabla U+\lambda NU\)，则 \(\Im(\bar U D_\lambda U)=J\)。在领的伸缩坐标上，把
\(F_\lambda=\lambda U_\lambda,\ G_\lambda=\lambda D_\lambda U_\lambda\)
延零到 \(\Gamma\times(0,\infty)\)。在 \(dS_y ds\) 的强 \(L^2\) 中有
\[
 F_\lambda\longrightarrow e^{-s}q,\qquad
 G_\lambda\longrightarrow e^{-s}(\nabla_\Gamma q+h\nabla r).
\]
对 (3) 用指数控制的支配收敛即可。对误差用 (4)，\(G_\lambda\) 的误差范数至多 \(C\lambda^{3/2}\lambda^{-5/2}\)，\(F_\lambda\) 还多省一次 \(\lambda\)。在夹层 \(O\setminus\bar I\) 扣去薄领后有 \(\lambda^3\int|D_\lambda U_\lambda|^2=O(\lambda^{-2})\)。

对 \(\alpha\ge0\) 设
\[
 P_\alpha(F,G)=\frac{\Im(\bar F G)}{\sqrt{|F|^2+\alpha^2}},
\]
分母零时置零。则 \(|P_\alpha|\le |G|\)。\(\alpha=0\) 可能在 \(F=0\) 处不连续，但极限 \(q=0\) 集上 \(\nabla_\Gamma q=0\) 几乎处处，故该集的极限 \(G\) 为零。任取子列再抽使二者点态收敛，先把 \(G_\lambda\) 换成极限 \(G\)，误差在二范数消失，再用 \(G\) 支配。乘入有界且趋一的 Jacobian 得
\[
 \lim_{\lambda\to\infty}\lambda E_{\alpha/\lambda}(V_\lambda)
 =\int_\Gamma\int_0^\infty
   \frac{e^{-4s}|\Im(\bar q\nabla_\Gamma q)|^2}
        {e^{-2s}|q|^2+\alpha^2}\,ds\,dS .                           \tag{5}
\]
实曲率项与 \(q\) 同相，已消失。取 \(\alpha=0\) 得 (2)。若 \(c_\Gamma=0\)，在 \(q\ne0\) 的任一小壁片上相位恒定。相应垂直实投影的值和法导皆为零，局部补零后唯一延拓，和同一束入射在无穷远的振荡矛盾。对固定 \(t>0\) 用 (5) 及单调性令 \(\alpha\to\infty\)，得到 \(E_t=o(\lambda^{-1})\)。

**外部给出的量化下界。** 在[第 78 轮公式](../audit-20261212/round-seventy-eight-gram.md)中取横向单位向量 \(e\perp d\)。出射解 \(\partial_e U_O\) 的通量为
\[
 k^3\int_{S^2}(e\cdot\omega)^2 |A_O(\omega)|^2\,dS_\omega
       =\int_\Gamma(e\cdot n)e\cdot\Im(\bar q\nabla_\Gamma q)\,dS .
\]
所以左边的平方不超过 \(2c_\Gamma\int_\Gamma(e\cdot n)^2|q|^2\,dS\)。该下界非零且仅用实际外件。这也校验了 (2) 对真空纯行波的严格性。

## 5　真空领与证明边界

若要求势光滑且紧支于夹层，可对每个固定大 \(\lambda\) 以不超过 \(\lambda^2\) 的非负光滑紧支势点态逼近阶跃势。由 \(L^{3/2}\) 强收敛及 Sobolev 不等式，截断算子的差依算子范数趋零，固定 \(\lambda\) 的逆有界，故场 \(H^1\) 强收敛。上段的 \(P_0\) 论证（极限场零集的梯度仍几乎处处为零）给 \(E_0\) 收敛，且远幅收敛。沿整数 \(\lambda\) 分别使两项误差小于 \(\lambda^{-3}\)，即可同时保留 (1) 的主项与 (2)。此时各级有真空外领，**领宽不统一**。同样可对预定有限组 (5) 中的参数作此选取。

因此在固定不同对上，势强度失控时不可能仅靠逼近外场与 \(E_t\) 很小推出真空同测。它既不给出每级同测，也不处理无界势下要求**每级精确匹配**的更强问题。假如取完全真空，则一开始就 \(E_t=0\)。故将 (4) 的体积分代回原式求矛盾仍须未知内场，停止单纯改权和提高势垒渐近阶数。
