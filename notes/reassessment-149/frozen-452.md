# 第 452 轮　冻结临界荷后用频率导数唯一确定非辐射代表

[第 451 轮](work-451.md) · [零阶可解性](../compressed-wall-test.md) · [公开面合荷](interpolate-449.md) · [第 402 轮](wedge-402.md)

## 1　一次求导的正定块

严格嵌套取 \(D=O\)，互不包含且可达交处全横截取开填充体 \(D=\mathbb R^3\setminus\bar G\)，\(\Gamma=\partial D\)。用 [449](interpolate-449.md) 的固定 \(k\) 处完整临界合荷空间 \(E\subset L^2(\Gamma;\mathbb C)\)，或任一事先知道包含所有真实同测荷的复子空间。\(K\) 为 \(E\) 上非辐射核。定义 \(S_\kappa\) 的核为 \(e^{i\kappa r}/(4\pi r)\)，\(p_\kappa=e^{i\kappa d\cdot x}\)。以第一变量共轭，取
\[
        M(\kappa)(u,q)=\langle u,S_\kappa q\rangle_\Gamma,\qquad
        b(\kappa)(u)=\langle u,p_\kappa\rangle_\Gamma,\quad u,q\in E.
\]
**求导时不改变 \(E,K\)、基或候选列。** 仅需一个 \(k\)，无需邻频数据。矩阵整，因为 \(\Gamma\) 紧 Lipschitz，单层弱奇性一致可积，导数核 \(i e^{ik r}/(4\pi)\) 连续。

对 \(c\in K\) 令 \(h_c=S_k c|_D\)。它是内 Dirichlet 临界模，外场为零，补零后
\((-\Delta-k^2)\tilde h_c=c\delta_\Gamma\)，故 \(c\mapsto h_c\) 单射。写 \(S=S_k,\ p=p_k\)。有
\[
 \begin{split}
 M'(k)(c,q)&=2k\langle h_c,S q\rangle_D,\\
 b'(k)(c)&=2k\langle h_c,p\rangle_D.
 \end{split}                                                        \tag{1}
\]
微分后 \((-\Delta-k^2)S'_k q=2k S q\) 在全空间分布成立，入射同理。用补零方程配对得 (1)，可在闭实体附近乘等于一的截断。\(S q\in H^1_{\rm loc}\)，故核导数局部 \(H^3\)，无须在反入棱求经典高阶导。

零阶 \(M(k)\) 的左右核都为 \(K\)，因虚部二次型为正倍数的远谱范数平方，非辐射列单层及其入射型共轭核的单层壁迹都零。\(b(k)|_K=0\) 由内模 Green 公式。把 \(K^\perp\cap E\) 的行保持原样，将 \(K\) 的行整体除以 \(\kappa-k\)，含右端，所得系统在 \(k\) 解析可去。去奇点后按 \(K^\perp\cap E,K\) 分块是下三角，右下块为
\(2k(\langle h_i,h_j\rangle_D)_{ij}>0\)，左上块可逆。因此在充分小穿孔邻域 \(M(\kappa)\) 可逆，且
\[
 q^\circ(d)=\lim_{\kappa\to k}M(\kappa)^{-1} b(\kappa)
\]
存在唯一。等价地，取任一零阶解再消去 \(S q-p\) 在 \(h_K\) 上的体积投影即可。若真同测则 \(S q=p\) 于整个 \(D\)，故**该唯一代表正是真实合荷**。并未把邻频压缩解视为邻频匹配。即使任意全部交换微分词在 \(K\) 测试行上都为零，(1) 仍保留正定块。在光滑壁的 \(K\) 行上也可用 \(x\cdot\nabla\) 代替 \(k\partial_k\)，因为二者作用于此内解后所得源相同。

## 2　两壁独立恢复与体积差

严格嵌套时取实体外向 \(q_O,q_I\) 对应同一夹层模 \(w\)。则 \(S_O q_O-S_I q_I=\tilde w\)。两壁辐射核相同，零阶矩与右端也相同，见 [415](shift-415.md)。但各壁独立按 (1) 恢复的模系数须相同。对共同零阶解，\(F=S_O q_O-p\) 于 \(I\) 内也等于 \(S_I q_I-p\)。对非辐射列 \(c\)，两份 \(h_c\) 在 \(I\) 内相同，外件的 \(h_c\) 在夹层中等于 \(w_c\)。故两壁导数残差之差恰为
\(2k\langle w_c,F\rangle_{O\setminus\bar I}\)。
更一般地用任意模 \(w_j\)，在外、内两面都作用于**同一份外层** \(S'_{O,k}q_O-p'_k\)，外面减内面的配对差就是 \(2k\langle w_j,F\rangle_{O\setminus\bar I}\)，因为补零源是两荷之差。

## 3　两壁恢复相同并非自动

取 \(k=1,\ d=e_3\)，令 \(h=j_0(r)+\epsilon j_2(r)P_2(x_3/r)\)。取 \(\pi,2\pi\) 附近两张正则闭零壁。根据 [443](balance-443.md) 的孤立谱窗论证，两体临界单根，壳亦简单，全部由 \(h\) 张成，故 \(E=K\)。真匹配已可由非辐射排除。本例只测试双壁校正的逻辑独立性。代表系数为 \(\langle h,p\rangle_D/\|h\|_D^2\)。在 \(\epsilon=0\) 两系数均为一，导数分别为
\[
            -\frac{\int_0^R r^2 j_2(r)^2\,dr}
                    {\int_0^R r^2 j_0(r)^2\,dr}
            =-(1-6/R^2),\qquad R=\pi,2\pi .
\]
边界项因 \(h=0\) 消失，球平均用 \(p\) 的二阶分量 \(-5j_2P_2\)。径向积分用 \(\tfrac12R^3(j_l^2-j_{l-1}j_{l+1})\)（由递推求导可验）及 \(j_0(R)=0\)。故小非零参数时两代表确实不同。原来的零阶数据和所有把内部解仍送到内部解的测试都消失。

项目内推导，独立 AI 提出伸缩校正与例子，本稿用紧支分布扩到反入公开棱。
