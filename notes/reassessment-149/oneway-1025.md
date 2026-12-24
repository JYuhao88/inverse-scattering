# 第 1025 轮　单侧近壁和可达小球上的场强转移

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1021 局部压力](cap-1021.md) · [1024 反射读数](curvature-1024.md)

取原题两真件，\(k\ge1\)，同一纯束同测。总场 \(U_i\) 向实体内补零，\(G\) 为公共外域无界分支，仅在 \(G\) 使用 \(U_1=U_2\)。令 \(N_i=\|U_i\|_{L^2(B_T)}\)，固定球包含两件及下文所用的空间球并留正余量。法向 \(\nu_i\) 由实体指向流体。下文不要求互相包含，也不要求没有密封公共口袋。

## 一　一个可达球的三球估计

取 \(x\in\partial D_2\)，\(h>0,\ 0<\delta\le h/2\)，\(C=x+h\nu_2(x)\)。假定
\[
 B_{h-\delta}(C)\subset G,\qquad
 (C-y)\cdot\nu_2(y)\ge0
       \quad(y\in\partial D_2\cap B_{2h}(C)).                               \tag{1}
\]
记
\[
 \theta=\frac{\log(2h/(h+\delta))}{\log(2h/(h-\delta))},
 \qquad 0<1-\theta\le C_0\delta/h .
\]
有绝对常数 \(C_0,C_1\) 使
\[
 \boxed{\quad
  \|U_2\|_{L^2(B_{\delta/2}(x))}
       \le C_1\sqrt{h/\delta}\,e^{2kh}\,N_1^\theta N_2^{1-\theta}.
 \quad}                                                                      \tag{2}
\]
第二条几何条件只在第二壁上使用。例如以 \(x\) 的切面作图，\(B_{3h}(x)\) 中仅有一片、斜率至多 \(1/10\)，则分子 \(h-f(u)+u\cdot\nabla f(u)\ge h-6h/10>0\)。

**证明。** 在四维流体柱 \((\mathbb R^3\setminus\bar D_2)\times\mathbb R\) 内取调和函数 \(V(y,t)=e^{kt}U_2(y)\)，壁上为零。写 \(Y=(y-C,t)\)，四维球心为 \((C,0)\)。记 \(H(r)\) 为球面流体部分的 \(|V|^2\) 积分，\(D(r)\) 为球内流体部分的 \(|\nabla V|^2\) 积分。对几乎处处 \(0<r<2h\)，
\[
 \begin{aligned}
 D(r)&=\Re\int_{\text{球面}}\bar V\,\partial_r V,\qquad
 H'(r)=3H(r)/r+2D(r),\\
 rD'(r)&=2D(r)+2r\int_{\text{球面}}|\partial_r V|^2
          +\int_{\text{球内壁}} Y\cdot\nu_{\rm fluid}\,|\partial_\nu V|^2 .
 \end{aligned}
\]
球面积分均只在流体中取。第一行用 Green 公式及 \(|V|^2\) 的补零径向微分，第二行对
\(Y|\nabla V|^2-2\Re((Y\cdot\nabla\bar V)\nabla V)\)
积分散度。壁上 \(\nu_{\rm fluid}=(-\nu_2,0)\)，故末项非负。可先在横截半径积分，\(D,H\) 局部绝对连续。\(H\) 在小半径为正且 \(H/r^3\) 不减，因场不可能在一小球内恒零。于是 Cauchy–Schwarz 给 \(rD/H\) 不减，\(\log(H/r^3)\) 对 \(\log r\) 凸。

由径向积分和 Hölder，
\[
 M(r)=r^{-4}\int_{|Y|<r}|V|^2
      =\int_0^1\frac{H(ur)}{(ur)^3}\,u^3\,du
\]
也有同一对数凸性。取半径 \(h-\delta,h+\delta,2h\)，得
\(M(h+\delta)\le M(h-\delta)^\theta M(2h)^{1-\theta}\)。
小球全在公共可达区的柱内，两端上界分别为 \(C h^{-3}e^{4kh}N_1^2\)、\(C h^{-3}e^{4kh}N_2^2\)。中球包含 \(B_{\delta/2}(x)\times(-\delta/2,\delta/2)\)，且该时间段上 \(e^{2kt}\) 的积分至少为 \(\delta\)。故得 (2)。

## 二　单侧外扩允许公共口袋

固定一个光滑参考体，只要求第二件是其充分小的 \(C^1\) 法图，第一件满足单侧条件
\[
                   \bar D_1\subset\{y:\operatorname{dist}(y,\bar D_2)\le s\},
                           \qquad 0<s\le s_0 .                              \tag{3}
\]
不要求第一件也是法图。存在统一常数 \(C,A\) 使
\[
                 N_2\le C s^{-A}e^{Cks}N_1,\qquad
        \|\partial_{\nu_2}U_2\|_{L^2(\partial D_2)}
                         \le C k s^{-A}e^{Cks}N_1 .                        \tag{4}
\]
\(s\) 可取任意固定小的上界。\(N_1\le C(1+\|\partial_{\nu_1}U_1\|_{L^1(\partial D_1)})\) 由单层表示及三维 \(1/r\) 的局部平方可积性得到。仅在第一壁面积也有统一上界时才直接将此处的一范数改用二范数估计。

在参考法管坐标 \((p,t)\) 中，第二图写作 \(t=f(p)\)，\(\sigma=t-f(p)\)。取较小固定法管，\(|\nabla\sigma|\le2\)。将第二图沿参考法线整体升高 \(3s\) 后，其外侧连通且包含于 \(G\)。确实升高后的外侧避开 \(\bar D_2\)，在法管中离第二件至少 \(3s/2\)（若距离很小，最短线段全在稍大法管），管外有固定余量，故由 (3) 也避开第一件。外侧连通由法管中的图变形保持。因此第二件流体在 \(G\) 外的部分均落在 \(0<\sigma\le3s\) 内，包括任何可能的密封口袋。

在第二壁任一点取 \(h=16s,\ \delta=h/2\)。缩小法图邻域并取 \(s_0\) 足够小，可使 \(B_{3h}(x)\) 上 \(|\nabla\sigma(y)-\nu_2(x)|\le1/10\)，因为参考法向一致连续且法图的一阶偏差一致小。于是 \(B_{h/2}(C)\) 中 \(\sigma\ge h/2-3h/20>3s\)，故该球在 \(G\)。壁上的符号条件也成立，取更小的固定邻域即可保证前节的浅斜率图。由 (2)，每个 \(B_{4s}(x)\) 内的第二场二范数至多 \(C e^{32ks}N_1^\theta N_2^{1-\theta}\)，这里 \(\theta=\log(4/3)/\log 4\) 固定。

取第二壁上的极大 \(s/2\) 分离网，点数至多 \(Cs^{-3}\)，其半径 \(4s\) 的球覆盖上述剩余层，因各点沿参考法线离第二图至多 \(3s\)。在 \(G\) 用等场，其余处第二场为零或在覆盖中。于是
\[
                 N_2\le N_1+C s^{-3/2}e^{32ks}N_1^\theta N_2^{1-\theta}.
\]
若 \(N_2>2N_1\) 就吸收到左边，得 (4) 第一式，可取 \(A=3/(2\theta)\)。第二式用[第 1021 轮 (2)](cap-1021.md) 的紧支 Rellich 乘子，只需要第二壁的统一法向分量下界。

## 三　只在一块帽有可达球时的条件推论

设第二壁紧片 \(\Gamma\) 上每点都满足 (1)，允许帽外两件相距很远。另假定在同一个固定球中已有
\[
                         N_2\le e^{C_* k},\qquad N_1\le e^{c_* k},            \tag{5}
\]
其中 \(0\le C_*<\infty\) 是既定粗界，\(c_*\ge0\)。本稿不证明该全局粗界。令
\(\Gamma^{+r}=\{y:\operatorname{dist}(y,\Gamma)<r\}\)。
对固定 \(h,\delta\) 有
\[
 \|U_2\|_{L^2(\Gamma^{+\delta/8})}
   + k^{-1}\|\partial_{\nu_2}U_2\|_{L^2(\Gamma)}
 \le C_{h,\delta}
          \exp\!\left[\big(2h+c_*+C_0 C_*\delta/h\big)k\right].             \tag{6}
\]
对压力项再要求局部统一浅斜率图，涵盖帽的固定小邻域即可。场项由 (2) 在 \(\Gamma\) 上取极大 \(\delta/8\) 分离网直接得到。压力项在每个网点用常法向乘非负截断作 Rellich 向量场，在半径 \(\delta/8\) 内截断取一，半径 \(\delta/4\) 外取零，向量场与真外法线点积在支集内非负且内球上至少 \(1/2\)。用零迹及局部 Caccioppoli 把体积分控制为 \(C_\delta k^2\|U_2\|_{L^2(B_{\delta/2}(x))}^2\)。求和并用 \(1-\theta\le C_0\delta/h\) 即得 (6)。

因此给定目标指数 \(\varepsilon>0\)，若几何允许，可先在既定粗界下选 \(2h<\varepsilon/4\)，再令 \(\delta/h\) 足够小使 \(C_0 C_*\delta/h<\varepsilon/4\)，最后要求 \(c_*<\varepsilon/4\)。固定这些参数后取 \(k\) 大以吸收常数，即得帽上的 \(e^{\varepsilon k}\) 界。这里必须逐次保证 \(B_{h-\delta}(x+h\nu_2(x))\subset G\)，单凭一点公开或两壁全局有交不能推出此事。若还需控制帽邻域以外的流体，须另证其属于 \(G\) 或给其他估计。

本稿给同测时的转移估计，未排除一般固定同测对。纸笔推导，未作 Lean 核验或外部评审。
