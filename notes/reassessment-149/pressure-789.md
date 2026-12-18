# 第 789 轮　用一件的两份出射能量控制两壁真实压力平方

[647 抛物截面](parabola-647.md) · [648 球外尾式](tail-648.md) · [788 下游与上游](downstream-788.md) · [787 球层截止](../../papers/coaxial/plane-sections.tex)

## 结论

取 788 的固定同测对，暂不设包围球。任取原点，\(r=|x|,\ n=x/r,\ z=d\cdot x,\ s=r+z,\ \omega=1+n\cdot d=s/r\)。平移只差常相位。记
\(\Omega=\operatorname{int}H\setminus\bar I\)，仍用 \(u=u_I=p+V\)。可取整个 \(\Omega\) 或其中任一分量 \(U\)。令 \(\Gamma\) 为 \(\partial U\) 局部光滑且 \(U\) 居于一侧的开片之并，\(q=\partial_\nu u\) 从 \(U\) 一侧计算。对任意 \(\sigma\ge0\)，令
\[
 \chi=\min(1,k(s-\sigma)_+),\quad
 D=\int_{U\cap\{s>\sigma\}}|\nabla(e^{-ikr}V)|^2,\qquad
 F=k^{-2}\int_{U\cap\{s>\sigma\}}|\nabla(e^{-ikr}\nabla V)|^2 .
\]
向量和矩阵均用分量平方和。则
\[
 \boxed{\int_\Gamma\omega\chi^3 |q|^2\,dS
      \ \le\ k(1800 D+13 F).}                                      \tag{1}
\]
右端可扩大为只在 \(I\) 外、\(s>\sigma\) 的积分，有限且只用 \(I\) 的真实散射解。中心处相位 Lipschitz，远处各导数去相位后的梯度均为 \(O(r^{-2})\)。可交换两件重用。特别地在严格嵌套 \(\bar I\subset O\) 时取 \(U=\Omega\)，左端包括两张完整壁的真实压力。当 \(U\) 与 \(I\) 相邻，\(q\) 与真实法导相差符号。在 \(\partial H\setminus\bar I\) 上由 \(G\) 一侧相等得到 \(q=q_O\)，因为 \(u_I\) 穿过此壁光滑。**没有计入隐藏在口袋中的 \(O\) 壁**。对横交不需要交棱上有经典法导。取 \(\sigma=0\) 时权只在反向半轴上为零。

令 \(\bar I\subset B_R,\ kR\ge1,\ M=\int_{\partial B_R}|V|^2\)。无须 \(O\) 有任何统一曲率、直径、面积或正常延拓半径。对 \(T\ge4R\)，
\[
 \boxed{\int_{\partial H\cap\{z>T+1/(2k)\}} |q_O|^2\,dS
     \le 7155\, k^3 R^2 M/T.}                                       \tag{2}
\]
此处是真实外壁压力的绝对平方，远下游没有角权。更一般地在 \(s\ge2T+1/k\) 上可保留权 \(\omega\) 和同一上界。

## 一　同号流及导数层次

记 \(B=e^{-ikr}V,\ b=\sqrt{\omega}\chi\)。由 [647 式 (3)](parabola-647.md)，对几乎每张 \(s\) 截面有
\(\int |u|^2\,dt\,d\varphi\le4k^{-2}\int |B_s|^2\,dt\,d\varphi\)，此处 \(t=r-z\)。直接乘 \(s/2\)，由 \(\omega\,dx=(s/2)\,ds\,dt\,d\varphi\) 得
\[
 k^2\int_{U\cap\{s>\sigma\}}\omega |u|^2\le2D .
\]
该证明只需 \(u\) 在 \(U\) 的零延拓属 \(H^1_0(U)\) 意义下的 Dirichlet 解，见 787 最后一节的截断。下文用较松的 \(k\|bu\|_2\le2\sqrt D\)。

有 \(|\nabla s|\le2,\ |\nabla\omega|\le\sqrt{2\omega}/r\le2\omega/s\)。故
\[
 |\nabla b|\le 3k\sqrt{\omega}\,\mathbf1_{s>\sigma},\qquad
 |\nabla(\omega\chi^3)|\le 8k b^2 .
\]
这些权在轴、中心补零后 Lipschitz，分段公式给弱导数。以下范数均在 \(U\) 上。用 \(b^2u\) 测弱方程取实部得
\(\|\nabla(bu)\|_2^2=k^2\|bu\|_2^2+\|u\nabla b\|_2^2\)。故
\[
 L=\|b\nabla u\|_2\le(\sqrt{40}+6)\sqrt D\le13\sqrt D .
\]
完整平面波同时用于两阶导数。按导数指标在前的约定，
\[
 \nabla u=iknu+ik(d-n)p+e^{ikr}\nabla B,\qquad
 \nabla^2 u=ik n\otimes\nabla u-k^2(d-n)\otimes d\,p
                 +e^{ikr}\nabla(e^{-ikr}\nabla V).
\]
由第一式 \(k\|b(d-n)p\|_2\le L+(2+\sqrt2)\sqrt D\)，再代第二式得
\[
 k^{-1}\|b\nabla^2u\|_2\le30\sqrt D+2\sqrt F .                         \tag{3}
\]

## 二　保留模的壁面测度

令 \(w\) 为 \(u|_U\) 补零。分布 \(\lambda=(\Delta+k^2)|w|\) 为非负测度。具体地，对非负光滑紧支 \(\eta\) 用 \(\eta u/(|u|^2+\epsilon^2)^{1/2}\) 作 Dirichlet 测试，取实部。链式法则的余项为欧氏范数光滑近似的非负 Hessian 二次型，令 \(\epsilon\downarrow0\) 得上述符号。正分布为局部有限正测度。在 \(\Gamma\) 上有
\(\lambda\ge |q|\,dS\)。可在 \(q\ne0\) 的每个局部图内将 \(u\) 写成内向距离乘不消失的光滑函数。零延拓后的模跨壁一阶导跳为 \(|q|\)。其余零法导点对该下界无贡献。这样不必对 \(U\) 的全部边界使用散度定理。

用非负函数 \(\eta=\omega\chi^3|\nabla u|\) 测此不等式。在 \(\bar U\) 外可用原光滑壁附近的 \(C^2\) 延拓，再乘远处截止；紧支 Lipschitz 测试经卷积一致且在 \(H^1\) 逼近。迹上 \(|\nabla u|=|q|\)。分部一次，使用 \(|\nabla|\nabla u||\le|\nabla^2u|\) 和 \(\omega\chi^3\le b^2\)，得
\[
 \int_\Gamma\omega\chi^3 |q|^2
 \le k^2\|bu\|_2 L+L\|b\nabla^2u\|_2+8kL^2
 \le k(1768D+26\sqrt{DF}) .
\]
用 \(2\sqrt{DF}\le D+F\) 即得 (1)。若仅用应力张量配常向量，只控制带法向的有符号积分。这里没有这种抵消，也不用外壁法向的 Lipschitz 常数。

## 三　单球读数及限制

取 \(\sigma=2T\) 则 \(r>T\) 于积分区。由 648 的球外尾式
\(D\le3 k^2 R^2 M/T\)。787 的球层截止给 \(R_1\in[3R/2,2R]\) 使
\(\int_{\partial B_{R_1}}|\nabla V|^2\le15 k^2 M\)，因为该宽 \(R/2\) 的平台内梯度平方总积分至多 \((15/2)k^2RM\)。三分量导数仍是出射解，对各自使用 648，\(T\ge2R_1\)，故
\(F\le135 k^2 R^2 M/T\)。因 \(1800\cdot3+13\cdot135=7155\)，而 \(z>T+1/(2k)\) 保证 \(s>2T+1/k,\ \omega\ge1\)，得 (2)。

**离全称的距离**　(1) 控制给定对，(2) 对同一 \(I\) 的所有对手统一。若给定压力违反任一界即可排除该对。没有证明假想夹层的两份独立实迹必然迫使某一模平方过大。两个实相的合计仍有可能很小，不能从非负性跳到严格不容。下一轮反审能否用同一个夹层空间给出方向无关的相反下界。
