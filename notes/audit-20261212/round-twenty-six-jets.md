# 第二十六轮　同阶微分迹的例外维数和两个旋转的作用

[总报告](round-twenty-six.md) · [双列精确分类](round-twenty-six-coherent.md) · [上轮估计](round-twenty-five-mixed.md)

## 1　从任意多列的局部微分约束出发

[Danus 事实 94a5015ce768f012](../../experiments/danus/signed-runs/round26-jets/94a5015ce768f012.md) · [核验 1f5df0fc559f8be2](../../experiments/danus/signed-runs/round26-jets/verification.json)

令 \(Q=O\setminus\bar I\) 为连通光滑夹层，\(I\Subset O\)，各域及外域连通。\(F_1,\ldots,F_m\) 是 \(Q\) 上固定的 Helmholtz 解，光滑到边界。这里 \(m\) 表示列数，可以大于、等于或小于完整 Dirichlet 重数。取
\[
 b_j(\omega)=\int_{\partial O}
 (e^{-ik\omega\cdot x}\partial_\nu F_j-F_j\partial_\nu e^{-ik\omega\cdot x}),\qquad
 B(\omega)=\binom{b(\omega)}{b(-\omega)} .
\]
在球面立体投影复坐标中，假设分别叠加有限阶 \(\partial_z^a B\) 和 \(\partial_{\bar z}^a B\) 都能在某点达到列满秩。两个点可以不同。令 \(h_0=\max\operatorname{rank}B,\ d_0=m-h_0\)。\(H_N\) 表示**恰好**次数 \(N\) 的复球谐，使用面积 \(L^2\) 范数。

则对一切充分大的 \(N\)，在 \(H_N^m\) 中**同一个余维至多 \(d_0(d_0+1)\) 的子空间**上
\[
 \|bP\|_2\ge C^{-N}\|P\|_2,\qquad
 \left\|\gamma\sum_j P_j(\nabla/(ik))F_j\right\|_2
       \ge N! C^{-N}\|P\|_2.                                      \tag{1}
\]
\(\gamma\) 是两壁值迹，取面积 \(L^2\) 直和。用齐次调和多项式代表球谐。此估计不预设同测。上轮只允许一列固定后乘一个球谐；这里有 \(m\) 个独立且可相消的球谐。

**秩条件的充分判据。** 若 \(b_j\) 在复仿射球面有理函数域上线性独立，两个方向均满足条件。把立体投影的 \(z,\bar z\) 复化为独立的 \(z,w\)，坐标为
\[
 ((z+w)/(1+zw),(z-w)/(i(1+zw)),(1-zw)/(1+zw)).
\]
两份射影直线去掉 \(1+zw=0\) 即给出复球面，固定 \(w\) 的纤维是一条仿射直线。若第一方向所有阶叠加均达不到满秩，所有相应子式由全纯唯一性在复图上恒零。每条纤维上全部行向量的张成等于任一点全部 Taylor 系数的张成。取一般纤维上的最大秩及相应主列，其他列均为它们的线性组合，系数只依赖 \(w\)。用纤维上的有限采样点求系数，每个基点附近都可选使主子式作为芽不恒零的局部采样。否则全纯延拓使这个主子式对全部纤维的全部采样都为零。各局部比值在重叠处相同，故为射影直线上的亚纯函数，即有理函数，矛盾。另一方向相同。

若 \(m=2\)，只需两函数在常数上线性独立。\(h_0=1\) 时比值非恒定且为偶函数。一个 Wirtinger 导数若恒零，比值在复化后只依赖一条母线的参数。但对跖变换交换两族母线，迫使比值恒定。\(h_0=2\) 时直接成立。

## 2　如何得到与 \(N\) 无关的例外维数

设 \(\Delta_{S^2}=\rho\partial_z\partial_{\bar z}\)，\(L=\Delta_{S^2}+\lambda,\ \lambda=N(N+1)\)。各导数叠加的最大秩在达到 \(m\) 以前逐级严格上升。若中途停滞，按系数分式域取行空间，乘积法则给出它对该方向求导封闭，后续也无法上升。在同一小闭盘上各相关主子式可同时保持非零，最迟到 \(d_0\) 阶即满秩。

令 \(G=BP\)，由奇偶性 \(\|G\|_2=\sqrt2\|bP\|_2\)。利用混合导数消元 \(\partial_z\partial_{\bar z}P=-\lambda P/\rho\)，只需保留纯导数。给 \(\lambda^i\) 乘 \(j\) 阶导数赋权 \(2i+j\)。当 \(a\ge1\) 时
\[
 L^aG=U_a\partial_z^aP+V_a\partial_{\bar z}^aP+\text{低阶项},\qquad
 U_a=(\rho\partial_{\bar z})^aB,\quad V_a=(\rho\partial_z)^aB .
\]
低阶项导数阶小于 \(a\)，权至多 \(a\)。这是因为对系数乘纯导数再作用 \(L\)，同时落在 \(P\) 上的两个导数消去最高的 \(\lambda\) 项，余下的含 \(\lambda\) 部分至多有原导数阶减一。只有交叉乘积能将纯导数阶提高一。记 \(U_0=V_0=B\)。

在中心对每个 \(1\le l\le d_0\) 取
\[
  \partial_z^{l-a}L^aG,\quad\partial_{\bar z}^{l-a}L^aG\quad(0\le a<l),
  \qquad L^l G .
\]
前两组的首项分别只含一边的纯 \(l\) 阶导数，系数堆叠后各自秩至少 \(h_0+l-1\)。最后一组首项是 \((U_l,V_l)\)，若前两组还未全满，就再增至少一维。因此补至多 \(2(d_0-l)+1\) 个线性零条件就能唯一恢复最高两组导数。在零阶补 \(d_0\) 个，合计 \(d_0(d_0+1)\)。到 \(d_0+1\) 阶首项在整个小盘上都已满秩。

把 \(j\) 阶纯导数除以 \(N^j\)，直到 \(d_0\) 阶组成向量 \(Z\)。在这些补充条件的核上，逐次解方程给出
\[
 |Z(0)|\le CN^C\|G\|_{C^{2d_0+2}},\qquad
 |\nabla Z|\le CN |Z|+CN^C\|G\|_{C^{2d_0+2}} .
\]
第二式用到了权界，保证系数只线性增长。沿线段积分得 \(\sup |P|\le e^{CN}\|G\|_{C^{2d_0+2}}\)。\(d_0=0\) 时直接取左逆。对于单位 \(P\)，Sobolev 插值及球谐固定阶范数的多项式界给出右端至多 \(e^{C'N}\|bP\|_2^\epsilon\)，\(\epsilon>0\) 固定。单位向量在小盘上的上确界至少 \(e^{-C''N}\)。取通过盘心与某分量最大点的大圆，圆上三角多项式乘 \(e^{iN t}\) 后是 \(e^{it}\) 的至多 \(2N\) 次多项式。在固定短弧等距取 \(2N+1\) 点，第 \(j\) 个 Lagrange 分母模至少 \((c/N)^{2N}j!(2N-j)!\)。这就给出所需界。

## 3　转到真实两壁

对式 (1) 的第二个量记 \(W=\sum P_j(T)F_j,\ g=\|\gamma W\|_2\)。把 \(W\) 正交投影到完整 Dirichlet 特征空间及其正交补。由[上轮 Green 估计](round-twenty-five-mixed.md)，正交补在固定内平行面上的 \(C^1\) 范数至多 \(Cg\)，而 \(W\) 的球面矩恰为 \(bP\)。因而单位输入下特征投影的矩范数至多 \(C(1+g)\)，无需控制不辐射模态的系数。

取带宽 \(w=\lceil D N/\log(N+2)\rceil\)。以 \(w\) 次多项式逼近 \(b\) 的误差至多 \(C^w/w!=e^{-DN+o(N)}\)。乘 \(P\) 后主项只占 \(N-w\) 至 \(N+w\) 次。取足够大固定 \(D\)，该频带仍保留至少 \(e^{-C'N}\) 的范数。反过来对正交补矩及固定有限维特征矩空间分别作 \(N-w-1\) 次逼近，频带范数之和至多 \((1+g)C^N/N!\)，因为 \(N!/(N-w-1)!\le e^{O(N)}\)。比较即得 (1)。

## 4　真实单体加两个旋转，所有近抵消方向都可排除

[Danus 事实 30422270ac1bd5a4](../../experiments/danus/signed-runs/round26-frame/30422270ac1bd5a4.md) · [核验 6aeb2eb58d9c8de1](../../experiments/danus/signed-runs/round26-frame/verification.json)

取任意真实单体 \(I\)，保持原题的全部正问题条件，\(U\) 是总场，\(A\) 是散射振幅。任意固定实定向正交标架取前两个转轴，共用中心 \(c\)，令
\[
 b_c=(A,R_1A+ik(c\cdot(e_1\times\omega))A,
            R_2A+ik(c\cdot(e_2\times\omega))A).
\]
这里 \(R_j=(e_j\times\omega)\cdot\nabla_{S^2}\)，\(R_j^c=(e_j\times(x-c))\cdot\nabla\)。存在一个非零实多项式 \(D(c)\)，次数至多三。对所有 \(D(c)\ne0\) 的中心和每个充分大的 \(N\)，
\[
 \|b_cP\|_2\ge C^{-N}\|P\|_2,\qquad
 \|\gamma[P_0(T)U+P_1(T)R_1^cU+P_2(T)R_2^cU]\|_2
       \ge N!C^{-N}\|P\|_2                                         \tag{2}
\]
对 \(H_N^3\) 的**全部**向量同时成立。常数和起始阶数可依赖中心。第二式可取任意满足第 1 节条件的外壁，甚至不需 \(U\) 在外壁为零。若确实同测，它成为同一对物理相位的检验。此处改变了所用的三列，不能据此把[双平移的例外](round-twenty-six-coherent.md)从原来的双列映射中删去。

### 局部判据

若 \((b_c(\omega),b_c(-\omega))\) 两行在开盘上线性独立，核列 \(h\) 满足 \(\det(h,h_x,h_y)\ne0\)，则式 (2) 的第一式成立。取单位 \(P\)，令 \(\varepsilon=\|b_cP\|_2\)。用两行的光滑右逆在小闭盘上写 \(P=h f+e\)，与上节相同的插值给 \(\|e\|_{C^4}\le CN^C\varepsilon^\delta\)。作用 \(L\) 后
\[
 h(\Delta f+\lambda f)+(\Delta h)f+2\sum g^{ij}h_i f_j=-Le .
\]
在 \(h,h_x,h_y\) 基下，后两行解出 \(\nabla f=a f+E\)，其中 \(E\) 的 \(C^1\) 范数同样受控。再求导消去 \(\Delta f\)，首行得到 \((\lambda+a_1)f=E_1\)，固定 \(a_1\) 有界。故充分大 \(N\) 时盘上 \(\sup|P|\le CN^C\varepsilon^\delta\)，与大圆插值下界合用即可。式 (2) 第二式由第 3 节对三列应用，外壁矩正是 \(-4\pi b_c\)。

### 如何选中心

在上半球取 \(x=\omega_1/\omega_3,y=\omega_2/\omega_3\)。在 \(H=A(\omega)A(-\omega)\ne0\) 的盘上记
\[
 S_j=R_j\log H/2,\qquad F_j=(R_j\log A(\omega)-R_j\log A(-\omega))/2 .
\]
分别除以 \(A(\pm\omega)\) 后取两行的半和与半差，得到 \((1,S_1,S_2),(0,L_1,L_2)\)，其中
\[
 L_1=F_1+ik\omega_3(yc_3-c_2),\qquad L_2=F_2+ik\omega_3(c_1-xc_3).
\]
取 \(h=(-S_1L_2+S_2L_1,L_2,-L_1)^{\mathsf T}\)。固定盘中一点，判据中的行列式关于 \(c\) 至多三次。最高次项只取 \(L\) 的线性部分，在 \(c_3(c_1-xc_3)\ne0\) 时相应列除以非零标量后为
\[
 (-S_1-t S_2,1,t)^{\mathsf T},\qquad t=(c_2-yc_3)/(c_1-xc_3).
\]
因 \(t_y\ne0,\ t_x+t t_y=0\)，行列式最高次项非零等价于
\[
 (\partial_x+t\partial_y)S_1+t(\partial_x+t\partial_y)S_2\ne0 .    \tag{3}
\]
固定位置可由实中心实现所有实 \(t\)。

若 (3) 处处失败，比较系数得 \(S_1=a y+b_1,\ S_2=-a x+b_2\)。由于 \(R_1 x=-xy,\ R_1 y=-1-y^2,\ R_2 x=1+x^2,\ R_2 y=xy\)，有 \(R_1S_2-R_2S_1=0\)。交换子给 \(R_3\log H=0\)。由 \(xR_1+yR_2+R_3=0\) 得 \(b_1=b_2=0\)。于是 \(H=C\omega_3^{2a}\)。此式从小盘延拓到上半球，赤道处解析性迫使 \(2a\) 为非负整数，故 \(H\) 在复球面是多项式。

为排除这一步，不能只说乘积是多项式所以两因子也都是。用[第二十四轮的双有理图](round-twenty-four-gap.md)
\[
 \omega_1=v+(1-v^2)u,\qquad i\omega_2=-v+(1+v^2)u,\qquad \omega_3=1-2vu .
\]
在 \(\mathbb C^2\) 上两个整因子的积为 \(C(1-2vu)^l\)。该零曲线光滑且连通，各点局部用 \(1-2vu\) 作坐标可知因子的消失阶沿曲线恒定。将第一因子除以对应幂后得到无零整函数，可取整对数。沿过原点的任一复直线，因紧支源给出的增长界及分母在原点为一，对数实部上界为 \(O(1+|t|^3)\)。其圆周平均固定，对实部作 Fourier 估计给出高于三次的 Taylor 系数全零。故整对数是至多三次多项式，两对数偏导均有理。这违反[真实单体的有理对数微分障碍](../../experiments/danus/signed-runs/round24-gap/a5d4149601c5a323.md)第一步。

所以在某一点最高次项非零，取该点行列式实部或虚部中有非零最高次项的一项即得 \(D\)。[AngularTraceJets](../../InverseScattering/AngularTraceJets.lean) 中的 coherent_frame_minor 核验式 (3) 的行列式化简，[公理检查](../../experiments/devcloud/20261212T185130Z-3278a0dd/lean-target-axioms.log)仅列标准三项。任何对三次多项式唯一插值的实中心集都含合格中心。见[外壁相对集中检验](round-twenty-six-coherent.md)末节。
