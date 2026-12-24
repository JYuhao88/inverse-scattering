# 第 1479 轮　公开零点附近的积分曲率预算和多处真实近接触

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [节点通量](nodal-1477.md) · [单图及 ACF](nodalcheck-1477.md) · [共同荷](common-1007.md)

**纸笔候选。** 固定包围球与 k。对任意相异精确同测对，沿用 [1477](nodal-1477.md) 的 \(A,a_i,a,b,E_i,T_e\)，其中 \(E_i=\partial G\cap X_i\)，\(a_i=\|\Re(e^{-i\theta}W_i)\|_2\)，\(a^2=\sum a_i^2\le b^2=\sum\|\Im(e^{-i\theta}W_i)\|_2^2\)，\(W_i\) 为各自差室场补零。\(T_e=\int(\omega\cdot e)^2|A(\omega)|^2d\omega\)，\(e\perp d\) 单位。记 \(\Sigma_i=\partial D_i\)，\(P_i=|\mathrm{II}_{\Sigma_i}|\)。对每个固定 \(p>2\)，有
\[
 \boxed{\quad
 k^3 T_e\ \le\ C_p(1+b)\sum_i a_i
                 \left(1+\int_{\Sigma_i}P_i^p\,dS\right)^{1/(p-1)} .
 \quad}                                                                  \tag{1}
\]
不假设壳的谱位、a 小、凸性、最小自间距、壁面积或有界亏格。严格嵌套只需内件的一份积分。更局部地，若
\[
                 L=\frac{k^3 T_e}{a(1+b)}
\]
足够大，则至少一侧 i 有 \(c_pL\) 个点 \(z_j\in E_i\)，半径 \(0<r_j\le C_p/L\)，满足
\[
 \bar B_{r_j}(z_j)\ \text{两两不交},\qquad
      r_j^{p-2}\int_{\bar B_{r_j}(z_j)\cap\Sigma_i}P_i^p\,dS
                         \ge\epsilon_p>0 .                               \tag{2}
\]
这些球同时触及公开面和本侧原壁。另有最大曲率只在有限点附近任意发散时的去损失版本，见第五节。下文单图步骤需要处理所有 \(0<\alpha<1\)。

## 一　真正节点上的单图二阶估计只需 \(C^{1,\alpha}\)

如 [1477 独立证明](nodalcheck-1477.md) 在四维调和提升。设 \(v\) 在 \(B_1\cap\{x_4>f(x')\}\) 调和，图上为零，\(\|v\|_\infty\le1\)，\(Z=t e_4,\ 0<t\ll1,\ v(Z)=0\)。墙逐件光滑，统一只取 \(f(0)=0,\ Df(0)=0,\ [Df]_\alpha\le\eta_\alpha\) 足小。则
\[
                   |D^2 v(Z)|+t^{-1}|\nabla v(Z)|\le C_\alpha.             \tag{3}
\]

**替换球屏障。** 在较小图点 P 的切平面坐标、任一小半径 s 归一化后记 \(\xi=(X-P)/s,\ \xi_n\) 为向内法坐标。单位球的局部域位于 \(\xi_n\ge-C\eta_\alpha|\xi|^{1+\alpha}\)，底面还满足反向上界。取
\[
       B(\xi)=\xi_n+c|\xi|^{1+\alpha}-C|\xi_n|^{1+\alpha},
                  \quad C=(3+\alpha)c/\alpha,\quad 0<C<1/4 .
\]
在单位球超调和，因 \(\Delta|\xi|^{1+\alpha}=(1+\alpha)(3+\alpha)|\xi|^{\alpha-1}\)；负幂在法向零片处局部可积。取 \(\eta_\alpha\) 足小，B 在图域非负，在球面至少 \(c/2\)，且 \(B\le C'_\alpha|\xi|\)。可将 \(\min(4B/c,1)\) 延为球外一，仍是非负超调和屏障。故 [1477 独立证明第一节](nodalcheck-1477.md) 的边界梯度界及逐环求和 (4) 都可用。具体地
\[
  |\nabla v(P)|\le C_\alpha s^{-1}\sup_{B_s(P)}|v|,
\qquad
 \sup_{B_r}|V_i|\le C_\alpha
   \left(r+A(r)+\sum_{s=2^j r,\ j\ge0,\ s\le s_*}(r/s)A(s)\right),            \tag{4}
\]
其中 \(V_i=\partial_i v,\ i\le3\)，\(A(s)\) 控制 \(|X|\le2s\) 的图上 \(|V_i|\)，各球只取图域，\(s_*\) 固定小。固定尺度屏障和内梯估计先给 \(|\nabla v|\le C_\alpha\) 于小图域，故 (4) 外圈有界。

**零点反复提升。** 初始对 \(s\ge t\) 有 \(\sup_{B_s}|v|\le C_\alpha s\)。若已得
\(\sup_{B_s}|v|\le C s^{1+\beta}\) 于 \(t\le s\le s_*\)，则在 (4) 中由
\(V_i=-\partial_i f\,\partial_4 v\)
可用 \(A(s)\le C s^{\beta+\alpha}\)（固定最外几圈调整常数）。若 \(\beta+\alpha>1\) 得 \(\sup_{B_s}|V_i|\le C s\)；否则对任何 \(0<\gamma<\beta+\alpha\) 得 \(\sup_{B_s}|V_i|\le C_\gamma s^\gamma\)。后一支可固定取 \(\gamma=\beta+\alpha/2\)，前一支记 \(\gamma=1\)。

沿法轴用半个离底尺度作内梯估计，再用调和方程补法法项，得
\[
 |D^2v(u e_4)|\le C \max(t,u)^\gamma/u,\qquad
 \partial_4 v(Z)=t^{-1}\int_0^t u\,\partial_{44}v(u e_4)\,du=O(t^\gamma).
\]
由 \(v(Z)=0\) 和上式向上积分至 \(s\ge t\) 得轴上 \(|v|\le Cs^{1+\gamma}\)。向下梯度可多 \(Ct^\gamma\log(t/u)\)，再积一次仍给 \(Ct^{1+\gamma}\)。从轴点或水平线最后一个图交点积分切导，得 \(\sup_{B_s}|v|\le C s^{1+\gamma}\)。迭代有限次到 \(\gamma=1\)，由轴上各式给 (3)。使用固定倍小球的损失只与 \(\alpha\) 相关。

**只控制一号时。** 若只知 \(v^-\le1\)，在固定较小图域也有同样结论。按 [1477 第二节](nodalcheck-1477.md) 作调和非负配平 \(v=H_+-H_-\)。上屏障给 \(H_+(Z)=H_-(Z)\le C t\)。为代替内切球，取
\(b(\xi)=\xi_n-c|\xi|^{1+\alpha}+C|\xi_n|^{1+\alpha}\)
在上半球和图域交中比较。b 次调和，底面非正，外半球面上 b 正的部分离底图有固定正距。用固定内点的 Harnack 下界（比较球是原图的固定小子球），将 b 乘该内点值的小固定倍，得 \(H_+(Z)\ge c' t H_+(A)\)。由此内参考值受控。高度倍增球链使 \(H_+\le C h^{-M}\) 于离图 h 的点，固定小指数可积，补零次调和迭代给较小盒上界，详见同稿第二节。无需统一内外切球。

## 二　从局部积分曲率得到适用尺度

给定 \(z\in E_i\)，取固定小 \(r_0\in(0,1/8)\) 及
\[
 r(z)=\sup\left\{0<s\le r_0:
             s^{p-2}\int_{B_s(z)\cap\Sigma_i}P_i^p\le\epsilon_p\right\}.
                                                                            \tag{5}
\]
开球在 \(s=r(z)\) 仍满足不等式，若 \(r(z)<r_0\)，闭球在此处满足反向不等式。用单调极限即可，允许有正面积恰在球面。记 \(v_i=\Im(e^{-i\theta}U_i)\) 为本件真实亮相。在 E 上有
\[
               |D^2 v_i(z)|\le C_p(1+b)/r(z).                               \tag{6}
\]
此处 E 指对应的 \(E_i\)。给出 (6) 的局部化细节。

把 \(r(z)\) 归一为一。在半球半径一半以内，每个墙点有一张自身切平面上固定半径的图，且斜率及 \(C^{0,\alpha}\) 斜率半范数可预定为小量，\(\alpha=1-2/p\)。事实上先在斜率至多 \(1/4\) 的最大图中，图二导的 p 次积分至多 \(C\epsilon_p\)，二维圆盘 Morrey 不等式给斜率半范数至多 \(C_p\epsilon_p^{1/p}\)，常数由缩放与圆盘半径无关。故斜率不会先到 \(1/4\)。若半径先停在固定小数之前，图 Lipschitz 延至边圈，墙光滑嵌入且投影局部可逆，紧边圈的有限图可向外再延，矛盾。这里取每个墙点各自的一张图，未声称该处无别片。

在中心的充分小固定倍球中，若 z 靠墙，以最近点为底，所有近片均可在同一小盘上排为小斜率图。正如 [1477 第三节](nodalcheck-1477.md)，若另一点切面斜角过大，在其自身图里沿有大竖直分量的切方向取正负两端，距离取近柱半径的足够大固定倍，端点必在底图两侧。交点的切面仍不同，违反嵌入。可先预定允许近片斜率，再选柱半径与各自图半径的比，最后缩小 \(\epsilon_p\)。重作平行图后 \(C^{1,\alpha}\) 小量保持。相交图由局部唯一性重合，其余按高度排序，因横截竖轴及紧性，逐件仅有限张。

用 [1477 第三节的四维 ACF 与协方差](nodalcheck-1477.md)，在 \(R=c_p r(z)\) 的球有一号提升场上确界至多 \(C R(1+b)\)。这里真实亮相的固定球二范数由 [共同荷](common-1007.md) 和单层至多 \(C(1+b)\)。若离壁与 R 可比或更大，中心零值加 Harnack、内估计即得 (6)。否则令 h 为最近底点竖直再碰到上片的高度和 R 的较小者。在包住 z 的条带，若 \(Ah\le s\le R\)，宽至多 \(h+2\eta s\)，\(\eta\) 为上面可预定的小斜率。把已选一号仅留在条带内，补零次调和。从 s 到 \(s/2\) 次平均使其上界缩小因子至多 \(C(h/s+2\eta)\)。取 A 大、\(\eta\) 小使每步因子至多 \(1/4\)。到 h 尺度即得上界 \(C R(1+b)(h/R)^2\)。\(h\asymp R\) 可直接用原上界。在 h 的小倍单图流体中按第一节配平和 (3)，或当离壁距离与 h 可比时直接作内估计，即证 (6)。

## 三　弱相 Newton 势给出的跨尺度界

在 \(E_i\) 记
\[
          d\mu_i=|x|dS,\qquad x=\partial_\nu\Re(e^{-i\theta}U_i),
\]
法向朝公共无界侧。记 \(w_i=\Re(e^{-i\theta}W_i)\)。由 [1007 第二节](common-1007.md) 的 Kato 截断，
\(\mu_i\le(\Delta+k^2)|w_i|\) 为全空间测度不等式。特别
\[
     \mu_i(\mathbb R^3)\le C a_i,\qquad
     \sup_y\int\frac{d\mu_i(z)}{|z-y|}\le C a_i .                          \tag{7}
\]
第二式用正 Newton 核测试，右端等于
\(k^2\int |w_i(z)|/|z-y|\,dz-4\pi|w_i(y)|\)
作为上界。可先平滑核再用 Fatou，三维核在固定支持上二范数一致有界。第一式按总质量即可。

由 (5) 和闭球下界有
\[
     r(z)^{1-p}\le r_0^{1-p}
       +\epsilon_p^{-1}\int_{\Sigma_i}|z-y|^{-1}P_i(y)^p\,dS_y .
\]
对 \(\mu_i\) 用 (7) 和 Tonelli，得
\[
    \int r(z)^{1-p}d\mu_i(z)
              \le C_p a_i\left(1+\int_{\Sigma_i}P_i^p\,dS\right).
\]
再用 Hölder 控制 \(\int r^{-1}d\mu_i\)。代入 [1477 式 (8)](nodal-1477.md)
\[
           k^3T_e=\sum_i\int_{E_i} x\,\partial_{ee}v_i\,dS ,
\]
结合 (6) 即得 (1)。整个过程没有把隐藏的共同流体中两份场认作同一份。

## 四　为什么必须有许多处真实近接触

至少一侧有 \(M_i=\int_{E_i}|\partial_{ee} v_i|\,d\mu_i\ge k^3 T_e/2\)。取概率测度 \(d\lambda=|\partial_{ee}v_i|\,d\mu_i/M_i\)。由 (6)(7)
\[
        \int r\,d\lambda\le C_p/L,\qquad
        \sup_y\int \frac{r(z)}{|z-y|}\,d\lambda(z)\le C_p/L .             \tag{8}
\]
故可限制在 \(r\le 2C_p/L\) 上重新归一，第二界至多损失二倍。独立抽两点，闭球相交的概率至多 \(C'_p/L\)，因相交指标受 \((r(z)+r(z'))/|z-z'|\) 控制。独立抽 \(\lfloor c L\rfloor\) 个点，取 c 足小，期望相交对数小于点数一半，存在某次取样删去每对中一端后保留至少一半。对充分大 L 均有 \(r<r_0\)，遂给 (2)。可以要求每个所选点两压力读数 \(x,\partial_{ee}v_i\) 都非零。

## 五　有限点缺陷与原题界限

还可在所有公开点的局部尺度中直接使用上确界曲率。令
\[
        \kappa_i(z)=1+k+
            \sup_{y\in\Sigma_i}\min\{P_i(y),|y-z|^{-1}\}.
\]
半径 \(1/(2\kappa_i(z))\) 内曲率至多 \(\kappa_i(z)\)，故局部化的 [节点估计](nodalcheck-1477.md) 给 \(|D^2v_i(z)|\le C(1+b)\kappa_i(z)\)。若存在有限正测度 \(\sigma_i\) 使
\[
          \kappa_i(z)\le C_0+\int |z-y|^{-1}d\sigma_i(y)
                                  \quad(z\in E_i),
\]
则 \(k^3T_e\le C(1+b)\sum_i a_i(C_0+\|\sigma_i\|)\)。例如取有限点集 \(F_i\)，若每对 \(z\in E_i,y\in\Sigma_i\) 满足
\[
          |z-y|\ge c\,\operatorname{dist}(z,F_i)
   \quad\text{或}\quad
          P_i(y)\le C_0+C_1/\operatorname{dist}(y,F_i),
\]
取 \(0<c<1/2\)。当第一项不成立时 \(\operatorname{dist}(y,F_i)\ge (1-c)\operatorname{dist}(z,F_i)\)，故只须在这些点各放固定质量，预算与实际最大曲率、最小净距无关。点的位置可随真件列移动。

特别沿 [1475](fixed-1475.md) 的 \(a\to0,\ ab=O(1)\) 假想列，\(n\log n=\log(1/a)\) 时 \(L\gtrsim\log n\)。故每个固定 \(p>2\) 至少一侧有 \(\int P_i^p\gtrsim_p(\log n)^{p-1}\)，还须满足 (2) 的空间分散；上段统一有限点情形整列排除。(1)(2) 本身不要求上述渐近。没有给出所有固定几何的反号不等式，未判定任意异对。
