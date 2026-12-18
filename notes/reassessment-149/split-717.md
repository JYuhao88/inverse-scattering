# 第 717 轮　两件的真远场可以分别检验，内共振误差由纯束直接算出

[原始验收](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [354 混合互易](energy-354.md) · [452](frozen-452.md) · [475](pressure-475.md) · [549](index-549.md) · [716](power-716.md)

## 一　三份有限维空间

固定 \(I\Subset O\)，沿用 716 的归一化。所有远幅看作光滑至外壁的外域出射解 \(V\) 的远幅，以 Rellich 识别。以下用复双线性壁配对。先取实解再复化，
\[
 E=\{\chi\in C^\infty(\bar O):(\Delta+k^2)\chi=0,\ \chi|_{\partial O}=0\},\qquad
 H=\{\phi\in C^\infty(\bar O):(\Delta+k^2)\phi=0,\ \phi|_{\partial I}=0\},
 \quad K_0=E\cap H .
\]
\(H\) 有限维，因限制到内件内模单射。通常不能把任一内件内模延到整个 \(O\)。取如下远幅空间。

* \(T\) 为夹层法导单层的完整辐射像。取正负号均可。
* 对 \(\psi\in E\)，令 \(W_\psi\) 为内件外域以 \(\psi\) 为迹的出射解，远幅 \(B_\psi\)。像记 \(B\)。
* 对 \(\eta\in H\)，令 \(V_\eta\) 为外件外域以 \(\eta\) 为迹的出射解，远幅 \(C_\eta\)。像记 \(C\)。

后二者的核均为 \(K_0\)。三空间是代数直和。更强地，有三份互相消去的投影，在任意真实差幅上都能**先算出全部三个投影**。不声称投影在球面 \(L^2\) 上有界。

## 二　独立读数与符号

记 \(W^I=W,W^O=V_\bullet\)，对各自的解空间定义
\[
 Z_D(u,v)=\int_{\partial D} v(\partial_\nu W^D_u-\partial_\nu u).
\]
由内外 Green 公式对称。对实基，矩阵虚部就是 \(k\) 乘远幅的 Hermitian Gram 矩阵（实对称）。事实上对任意复输入，\(\Im Z_D(u,\bar u)=k\| (W^D_u)^\infty\|^2\)，内配对实，外配对取远球通量。极化并用对称性即得。故在相应的商上非退化。对 \(T\) 用夹层模外法导 \(t\)，外单层迹的双线性矩阵 \(M\) 按 452 在非辐射核的商上可逆。

对任意外域出射解 \(V\) 读三组数
\[
 \ell_T(V;t)=\int_{\partial O}t V,\quad
 \ell_B(V;\chi)=-\int_{\partial O}V\partial_\nu\chi,\quad
 \ell_C(V;\phi)=\int_{\partial O}(\phi\partial_\nu V-V\partial_\nu\phi).
\]
对 \(K_0\) 的 \(C\) 行要特别小心，\(\phi\) 在外壁为零，故此行等于 \(B\) 行，**对一般 \(V\) 未必为零**。因此精确定义投影的共同环境为
\[
 \mathcal X=\{V^\infty:\ \int_{\partial O} V\partial_\nu h=0
                                        \ \ (h\in K_0)\}.
\]
\(T\) 行的核也正对应这些 \(h\)。下文如需在所有场上投影，可只取三个商的预选补基。在 \(\mathcal X\) 上不依赖选择。

三组读数对三列 \(S_O t,W_\psi,V_\eta\) 的矩阵为
\[
                         {\rm diag}(M,Z_I,Z_O).
\]

逐项核对如下。\(B\) 行在任一能延至 \(O\) 的内解之迹为零，故消去另外两列。在 \(W_\psi\) 上用夹层 Green，得到 \(Z_I(\psi,\chi)\)。\(C\) 行在 \(W_\psi\) 上移到内壁只余 \(-\int_{\partial I}\psi\partial_\nu\phi=0\)，最后用 \(I\) 内 Green。在 \(S_Ot\) 上用跳跃得 \(-\int_{\partial O}t\phi=0\)，最后用夹层 Green。这也消去 \(T\) 行的 \(C\) 列。若 \(t_I\) 为同模内法导，\(T\) 行在 \(W_\psi\) 上为 \(\int_{\partial I}t_I\psi=\int_{\partial O}t\psi=0\)。每列均在 \(\mathcal X\)，故对角块求逆给投影。

## 三　真实纯束，三份投影事先确定

在 \(E/K_0,H/K_0\) 分别求
\[
 Z_I(\psi,\chi)=4\pi\xi B_\chi(-d),\qquad
 Z_O(\eta,\phi)=4\pi\xi C_\phi(-d).
\]
记 \(A_0\) 为 452 压缩荷的负单层远幅，即 \(M\) 行右端取 \(-\int_{\partial O}t p\)。则真实两件均在 \(\mathcal X\)，且有
\[
 \boxed{\quad A_I=A_0+B_\psi+R_I,\qquad
               A_O=A_0+C_\eta+R_O.\quad}                            \tag{1}
\]
两个余项的三组投影全零。证明时在外壁读两真实总场，\(p\) 只贡献 \(T\) 行。两总场的 \(T\) 行均零，由夹层相容得内件那一行。外件的 \(B\) 行显然零，内件的 \(C\) 行由夹层 Green 为零。内件的 \(B\) 行为 \(\int_{\partial I}\chi q_I^*\)，外件的 \(C\) 行为 \(\int_{\partial O}\phi q_O^*\)。[354](energy-354.md) 的混合互易给上述右端。这里没有假定任何一件入像。

分别将实基按远幅正交归一、再将矩阵实部正交对角化，得
\[
 B_\psi=\frac{4\pi\xi}{k}\sum_j \frac{B_j(-d)}{t_j+i}B_j
\]
及 \(C\) 侧同式，\(t_j\) 是相应实对称矩阵除以 \(k\) 的实特征值。真同测必使两组方向值同时为零。任一组没有共同球面零点就排除**所有方向**，不必查对手真实远场或规定壳重数。若两商均零，这个必要条件为空。

## 四　两个真实余项不能相等而非零

有下列严格等价
\[
 R_I=0\iff R_O=0\iff R_I=R_O
 \iff A_I-A_O\in T\oplus B\oplus C.
\]
最后两个条件等价由投影。若余项相同，外域有 \(U_I-W_\psi=U_O-V_\eta\)。则
\(w=U_I-W_\psi+\psi+\eta\)
在夹层两壁为零，来自真正的夹层核。所得单层试验远幅就是 \(A_I-B_\psi\)，因为在内件外域 \(U_I-W_\psi\) 的内壁迹为 \(-\psi\)，内侧可取 \(-\psi-\eta\)，法导差恰为壳模法导。故 \(A_I-B_\psi\in T\)，从而余项全零。

反过来，若 \(R_I=0\)，取 \(A_0\) 的同壳代表 \(q\)，使 \(A_0=-L_D q_D\)。置 \(F=S_O^-q_O-p\)，在 \(I\) 与内层误差相同。Rellich 给 \(U_I-W_\psi=p-S_I q_I\) 于内件外域，故 \(F-\psi\in H\)。在外壁 \(F\) 是 \(F-\psi\) 的迹，故 \(A_O-A_0\in C\)。若 \(R_O=0\)，同理外壁 \(F\) 为 \(\eta\) 的迹，\(F-\eta\in E\)，内壁取迹给 \(A_I-A_0\in B\)。

因此 \(A_O\in T\) 当且仅当 \(A_I-A_O\in B\)，这时差幅准确等于 \(B_\psi\)。内外互换得 \(A_I\in T\) 当且仅当差幅在 \(C\)，这时等于 \(-C_\eta\)。特别两件分别在 \(T\) 中即同测，即使未事先指定代表相同。这一末项也可直接用 \(T\) 行的唯一性证明。新增内容是两侧未入像时仍有效的 (1)、精确余项关系和两组独立方向读数。仍缺排除一个方向上投影和两余项同时满足全部要求。内部纸笔推导，有限维分案受独立 AI 推导启发，未作外审。
