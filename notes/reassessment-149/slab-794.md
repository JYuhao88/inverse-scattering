# 第 794 轮　真外壁完整零迹、任意重数与薄层的局部极限

[149 末段问题](literature/operators.md) · [174 逐层真空质量](tube-174.md) · [792](layer-792.md) · [793](local-793.md)

## 一　取消对深部场的指定

固定任意光滑严格嵌套 \(I\Subset O\)、固定 \(k>0,d\)。记 \(t\) 为从外壁 \(\Gamma=\partial O\) 向内的有符号距离，\(\nu\) 朝实体外，\(q=\partial_\nu U_O\) 是原束真实外压。考虑一列 \(\epsilon\downarrow0\)，**若**存在实标量乘法势及解
\[
 (-\Delta-k^2+V_\epsilon)u_\epsilon=0\quad\text{于 } X_I,\qquad
 u_\epsilon|_{\partial I}=0,\quad u_\epsilon=U_O\quad\text{于 }X_O ,
\]
其中势支于 \(0\le t\le\epsilon\)，\(\epsilon^2\|V_\epsilon\|_\infty\le C\)。这是对允许在夹层改方程的精确同测试验，外侧等场也可由同测经 Rellich 得到。没有给定深部场，允许任意切向振荡。令 \(\Omega=O\setminus\bar I,\ E=\ker(-\Delta^D_\Omega-k^2)\)。则

* 薄领内 \(\sup |u_\epsilon|=O(\epsilon)\)。取子列后，自由内区局部光滑收敛到某个 \(w\in E\)。全夹层一致收敛，允许 \(w=0\)。令 \(b=\partial_\nu w|_\Gamma\)。
* **每个**壁点 \(b\in\mathbb R q\)，包括 \(q=0\Rightarrow b=0\)。
* 若还有 \(-c\le\epsilon^2V_\epsilon\le C\)，\(0\le c<\pi^2/4\)，则
\[
     b=\rho q,\qquad
     \cos\sqrt c\le\rho\le\cosh\sqrt C .                               \tag{1}
\]
因此自由壳至少二重。若其法导空间中不存在对真实 \(q\) 的这种逐点正实倍，则该类过渡不可能。特别地，若 \(\epsilon^2\|V_\epsilon\|_\infty\to0\)，(1) 迫使 \(b=q\)，与 149 的小范数排除一致。对势恰为零，不能把这个结果重复计算成进展。

## 二　自由内区的控制

取 \(\Omega_\epsilon\) 为 \(\Omega\) 去掉闭薄领后的开域，\(M=\max_{0\le t\le\epsilon}|u_\epsilon|>0\)。在 \(\Omega_\epsilon\) 取调和提升 \(h\)，边值为 \(u_\epsilon\)。有 \(\|h\|_\infty\le M\)，零边值差 \(v=u_\epsilon-h\) 满足 \((-\Delta-k^2)v=k^2h\)。

取 \(k^2\) 的固定小隔离窗。落窗的 Dirichlet 本征函数构成近簇。平行面域经法坐标光滑微分同胚拉回 \(\Omega\)，系数在各固定阶一致收敛。极小极大给谱收敛，窗口内归一化本征函数有一致各阶界，由边界椭圆估计和迭代即得。窗口外的解部分 \(v_0\) 因谱隙与统一 \(H^2\) 估计满足 \(\|v_0\|_\infty\le C_1 M\)。

**多重根仍有线性离开量。** 对任意近簇特征对 \((\lambda_\epsilon,\psi_\epsilon)\)，归一化后
\(|\lambda_\epsilon-k^2|\ge c_1\epsilon\)。若失败，取反例子列使拉回的 \(\psi_\epsilon\to\psi\in E\) 于 \(C^1\)，且 \(\|\psi\|_2=1\)。在 \(\Omega_\epsilon\) 与固定 \(\psi\) 做 Green 配对，边界只有平移面。该面上
\(\psi(y-\epsilon\nu)=-\epsilon\partial_\nu\psi(y)+O(\epsilon^2)\)，而 \(\partial_{\nu_\epsilon}\psi_\epsilon\to\partial_\nu\psi\)，故特征值差乘一个趋一的内积为
\(\epsilon\int_\Gamma|\partial_\nu\psi|^2+o(\epsilon)\)，首项严格正。这里也直接证明了所需的形变估计，未假设简单谱。

于是 \(v=v_0+e_\epsilon\)，其中 \(e_\epsilon\) 为近簇组合，各阶一致界为 \(O(M/\epsilon)\)。由于它在 \(t=\epsilon\) 为零，每个固定 \(L>1\) 上 \(\sup_{\epsilon\le t\le L\epsilon}|u_\epsilon|\le C_L M\)。无根时近簇为空。

## 三　放大不需假定内部有界

若 \(M/\epsilon\to\infty\)，在达到薄层最大值的足点按三方向同尺度 \(\epsilon\) 放大，函数除以 \(M\)。以向内为第三坐标 \(s\)。由第二节和外场光滑零迹，每个固定球上函数一致有界，放大势也一致有界。取局部 \(C^1\) 收敛子列（内点 \(W^{2,p}\) 估计取 \(p>3\)），系数弱星收敛。极限满足 \((-\Delta+W)U=0\) 于全空间，\(W\) 有界实且支于 \(0\le s\le1\)。在 \(s<0\) 上解全零，在某个 \(0\le s\le1\) 的点模为一，违反弱唯一延拓。此处只用有界势的经典定理，可参见 [Jerison–Kenig](https://doi.org/10.2307/1971205)，亦可用 [793 §三](local-793.md) 令内环误差为零后放大权参数。由此 \(M=O(\epsilon)\)。

现在 \(h+v_0=O(\epsilon)\)，近簇项拉回后可取子列在 \(C^1\) 收敛到 \(w\)，薄领内两解均为 \(O(\epsilon)\)，得全域一致收敛。内点高阶收敛用自由方程。取任意壁点 \(y\) 或任意 \(y_\epsilon\to y\)，放大后改为除以 \(\epsilon\)。每个子极限满足同一类平层方程，且
\[
 U(Y,s)=-s q(y)\quad(s\le0),\qquad
 U(Y,s)=-(s-1)b(y)+O(1)\quad(s\ge1),                                  \tag{2}
\]
\(Y\in\mathbb R^2\)。第二项来自近簇项从移动面起的一阶 Taylor 展开，误差中的有界项由 \((h+v_0)/\epsilon\) 给出，常数不随 \(Y,s\) 改变。先在每个固定紧集过极限，再逐点使用同一常数。因 \(W\) 为实，任一消去 \(q(y)\) 的实投影在 \(s<0\) 全零，唯一延拓故也消去 \(b(y)\)。这证明逐点同相必要条件。

## 四　严格次临界时的正实倍

当 \(q(y)\ne0\) 时，记 \(U/(-q(y))=u\) 为实函数，\(u=s\) 于外侧，\(u=\rho s+O(1)\) 于深部。考虑半空间 \(s>0\) 的算子 \(P=-\Delta+W,\ -c\le W\le C\) 于薄层，层外 \(W=0\)。

**比较原理。** 若有界实函数 \(z\) 在 \(s=0\) 为零，\(Pz\le0\)，并与下述应用一样在闭半空间有平移一致的局部 \(C^{1,\beta}\) 界，则 \(z\le0\)。选 \(\sqrt c<\alpha<\pi/2,\ 0<\delta<\pi/2-\alpha\)，取
\(\psi=\sin(\alpha s+\delta)\) 至 \(s=1\)，其后沿切线延续。它严格正，线性长大，\(P\psi>0\) 于 \(0<s<1\)，其后为零。如 \(z/\psi\) 上确界为正，则沿切向平移取极限，在有限正高度取得正最大值。极限系数可再取弱星子列。令极限上界为 \(K\)，非负差 \(K\psi-z_*\) 为弱上解且有内零点，用 \(-\Delta+W_+\) 的强极小原理迫其全零，违反层内严格性。接面处因一阶连续没有面源。

若 \(\rho=0\)，对 \(u,-u\) 应用比较将迫其为零。若 \(\rho\ne0\)，令 \(v=u/\rho\)。构造两条从零起、在 \(s=1\) 处斜率一的函数
\[
 f_+(s)=\frac{\sinh(\sqrt C s)}{\sqrt C\cosh\sqrt C},\quad
 f_-(s)=\frac{\sin(\sqrt c s)}{\sqrt c\cos\sqrt c}
                         \qquad(0\le s\le1),
\]
参数零取极限，之后线性延续。\(P f_+\le0,\ P f_-\ge0\)，差 \(f_+-v,\ v-f_-\) 有界，比较得 \(f_+\le v\le f_-\)。取零端斜率得
\(1/\cosh\sqrt C\le1/\rho\le1/\cos\sqrt c\)。这就是 (1)。\(q\) 的实虚列必独立，否则外部实投影为零 Cauchy 数据与纯束无穷远矛盾，所以 \(w\) 给两份独立自由壳模。

**边界**　一般非零实倍条件与两件真实法导恰好相等仍有距离。必须单查退化的 \(w=0\)，尤其 \(c=\pi^2/4\) 的层。下一步检查该临界点和另一相完整压力。
