# 第二十一轮　双触角方程的刚性

[第十四轮接触图](round-fourteen-contact.md) · [第十四轮实球面分支](round-fourteen-kelvin.md) · [第二十轮相位商](round-twenty-phase.md)

[Danus 事实 9219287971cdb4e6](../../experiments/danus/signed-runs/round21-angular/9219287971cdb4e6.md) · [核验 50b2cd8b69f9b954](../../experiments/danus/signed-runs/round21-angular/verification.json) · [首次网关错误回执](../../experiments/danus/signed-runs/round21-angular/gateway-error/receipt.json)

首次文字审稿判为正确，网关返回 HTTP 500。相同提案重试后已入图。

## 1　究竟要排除哪些接触图

保留一般物理设定。\(I\subset\mathbb R^3\) 为非空有界连通光滑开集，外域连通。固定 \(k>0\)、单位实向量 \(d\)，\(U\) 是同一束 \(e^{ikd\cdot x}\) 产生的声软 Dirichlet 总场，散射修正满足 Sommerfeld 出射条件。用 [41762b49a7456d40](../../experiments/danus/signed-runs/round10-rim/41762b49a7456d40.md) 的特征圆周提升。对 \(Z=x+iV,\ \tau=|V|>0\)，圆周以 \(x\) 为心，半径 \(\tau\)，法向 \(v=V/\tau\)。安全时圆周避开 \(\bar I\)，平方根在 \(\bar I\) 上连续选定，使用实外域正根的路径分支，取极限时保留内点锚符号。\(F,G\) 分别提升 \(U,\bar U\)，复点积均为双线性。

考虑一张光滑实三维接触开片 \(E\)，在每一点圆周都避开 \(I\)，恰有两个不同的真实触点，且沿圆周单位弧长的外正有符号距离在两点处的二阶导数都严格正。第十四轮的来源是安全侧共同简单复零面光滑至此，两处最小净距在零面上给出同一边界，受限微分非零，安全侧同向。以下推导只需 \(E\) 的三维浸入、这两处普通接触、固定锚上的 \(F|_E=0\) 和两个高端检验
\[
 g=\nabla F,\qquad g\cdot g\ne0,\qquad
 (\operatorname{tr}H)^2-4\det H\ne0. \tag{1}
\]
其中 \(H\) 用双线性度量从 \(\operatorname{Hess}F\) 在 \(g^\perp\) 上的限制得到。最后一节另加 \(\det H\ne0\)。所有微分均取安全侧极限，[第十八轮 Whitney 引理](round-eighteen-whitney.md) 允许在 \(E\) 上使用链式法则。

**结论。** 在两触点同时成立的开稠密子集上，物理壁均非脐，以下矩阵 \(M\) 均可逆。每个触点的复半径倒数 \(h\) 随切向角仅有一种可能的形式，
\[
 h(y,t)= A(y)+i\big(u(y)\cdot t+C(y)\sqrt{M_y(b,b)}\big),\qquad
 M=A\,\mathrm{Id}+S,\quad u=M^{-1}\nabla A,\quad C\ne0.
 \tag{2}
\]
这里 \(y\) 是触点，\(n\) 是物理外法向，\(S=Dn\)，\(t\) 是下面定义的单位切向，\(b=n\times t\)。各量均在一张局部乘积开片上，根号取正。式 (2) 只要求在开角弧上成立。它还满足第 5 节的两个只在物理壁上取导的方程。

对原问题，这是一条带有精确前提的局部必要条件。[第十四轮 b1a74279eaff3f32](../../experiments/danus/signed-runs/round14-umbilic/b1a74279eaff3f32.md) 给出相应的普通单触或双触择一。这里只处理满足式 (1) 的双触开片。没有假定厄米型非退化，没有把双触的结果推广到单触，也没有预设物理壁解析。

## 2　投影与实部的角向常数性

在任一触点 \(y\) 写
\[
 e=(x-y)/\tau,\quad n=a e+b_0v,\quad t=-b_0 e+a v,\quad
 L=n+i t,\quad c=\tau(a+i b_0),\quad Z=y+cL .
\]
驻点条件保证 \(n\in\operatorname{span}_{\mathbb R}\{e,v\}\)，且 \(a^2+b_0^2=1\)。把两处临界值记为 \(\delta_j\)。沿驻点 \(y_j\) 微分 \((Z-y_j)^2=0\)，取法向实部得
\[
 d\delta_j=\Re(L_j\cdot dZ).
\]
去掉各自的非零倍数，两复法向是 \(e_j+iv\)，由 \(e_1\ne e_2\) 复线性无关，且 \(L_j^2=0,\ L_1\cdot L_2\ne0\)。

实三维切空间 \(T E\subset g^\perp\) 复张成整个复二平面。其与 \(iT E\) 的交是一条复直线，由两净距微分知 \(L_1,L_2\) 同时消去该直线。于是 \(g\) 是两者的线性组合，且 \(g\cdot g\ne0\) 迫使两个系数都非零，故 \(g\cdot L_j\ne0\)。向 \((y,t)\) 投影的微分核只能给出 \(dZ=L\,dc\)，又有 \(g\cdot dZ=0\)，故投影为局部微分同胚。这重获第十四轮的投影结论。

固定这里作为第一触点的 \(y\)，以 \(W\) 表示 \(Wt=b\) 的角微分。则
\[
 WZ=ic b+(Wc)L,\qquad L\cdot WZ=0 .
\]
又有 \(g\cdot WZ=0\)，所以**另一触点的复法向**也满足 \(L_2\cdot WZ=0\)。令 \(c=\tau e^{i\varphi}\)，写 \(e_2=e\cos\psi+b\sin\psi\)。利用 \(e+i v=e^{i\varphi}L\) 得
\[
 \frac{Wc}{c^2}=\frac{i\sin\psi}{\tau(1-\cos\psi)},\qquad
 W A=0,\qquad h=\frac1c=A+iB . \tag{3}
\]
该式也允许圆周上两点对径。换一个实几何说法，把第二个触点反演到 \(r_2=2(y_2-y)/|y_2-y|^2\)，由 \((Z-y_2)^2=0\) 得 \(L\cdot r_2=h\)。所以固定 \(y\) 后，即使第二个触点移动，所有 \(r_2\) 都落在同一实平面 \(n\cdot r_2=A(y)\)。

令 \(X\) 沿 \(b\) 移动、在壁内平行搬运 \(t\)。写
\[
 \kappa=b\cdot S b,\quad \omega=t\cdot S b,\quad
 \alpha=A+\kappa>0 .
\]
最后的不等式是普通接触条件，因为单位速圆周加速度是 \(e/\tau\)。从
\[
 X Z=(1+c\kappa)b+(Xc-ic\omega)L
\]
及 \(g\) 消去 \(XZ,WZ\)，得到
\[
 Xh=-i\omega h-i(h+\kappa)Wh,\qquad
 \boxed{\,dA(b)=\omega B+\alpha WB,\quad XB=-A\omega+B WB\,}. \tag{4}
\]
式 (3) 使式 (4) 的第一个实方程成为定基点的角向常微分方程。

## 3　线性角分支必使高端判别式为零

先允许稍宽的形式 \(h=A'(y)+i u(y)\cdot t\)，其中 \(A'\) 可以是复函数，\(u\) 为实切向量场。代入式 (4) 的复方程，所得三角多项式在开角弧恒等，故可比较 \((t,b)\mapsto(-t,-b)\) 的奇偶部。得到
\[
 \nabla A'=(A'\mathrm{Id}+S)u,\qquad
 t\cdot\big(\nabla_bu+A'Sb-(u\cdot b)u\big)=0 .
\]
这里 \(\nabla\) 在壁上取内蕴导数。第二式括号中的线性映射有开弧上的每一条 \(b\) 为特征方向，因此是某个标量 \(\rho\) 乘恒等。令 \(r=A'n+u\)，切、法两分量合并后，对于每个切向 \(Y\)，
\[
 D_Yr=\rho Y+(r\cdot Y)r.
\]
故一形式 \(r\cdot dy\) 闭，局部可取非零复函数 \(f\) 使 \(df=-fr\cdot dy\)。于是 \(d(fr)=f\rho\,dy\)。再取外微分，由两个坐标切向独立知 \(f\rho=\gamma\) 为常数。积分得
\[
 fr=\gamma y+v_0,\qquad f=-\gamma y^2/2-v_0\cdot y+q_0
\]
其中各常数可为复数。利用 \(r\cdot L=h,\ L^2=0\)，可见整片落在
\[
 P(Z)=\gamma Z^2/2+v_0\cdot Z-q_0=0.
\]
由于 \(\nabla P\cdot L=f/c\ne0\)，而 \(T E\) 张成 \(g^\perp\)，在 \(E\) 上 \(g\) 为 \(\nabla P\) 的光滑非零倍数。沿实切向微分，再与另一切向点乘，倍数的导数项消失。复双线性延拓到 \(g^\perp\)，得到 \(H\) 为纯量，违反式 (1)。这里无需先把高端共同零面延拓过边界。

## 4　为何奇异 \(M\) 在开片上不可能

若 \(\det M=0\) 在某乘积开片成立，则 \(M(b,b)>0\) 迫使其恰有一个正特征值 \(\lambda\) 和一个零特征值。取定向光滑正交主标架 \(e_1,e_2\) 与之依次对应，收小角弧并选择标架符号使
\[
 b=x e_1+z e_2,\qquad t=z e_1-x e_2,\qquad
 x=\cos\theta>0,\quad z=\sin\theta,\quad W=\partial_\theta .
\]
由 \(\alpha=\lambda x^2,\ \omega=\lambda xz\)，置 \(P=e_1(A)/\lambda,\ Q=e_2(A)/(2\lambda)\)，则
\[
 W(B/x)=P/x^2+2Qz/x^3,\qquad
 B=C_0(y)x+Pz+Q/x .
\]
这一步允许 \(A\) 常数。固定基点，\(X\) 在 \(\partial_\theta\) 上的系数为活动标架联络一形式作用于 \(-b\)，是有界的一次角谐波。因此 \(X B\) 在 \(x=0\) 至多出现二阶极点。而式 (4) 的右侧 \(B WB\) 唯一的三阶极点项为 \(Q^2z/x^3\)。乘以 \(x^3\) 即得三角多项式恒等，可以代入 \(x=0\)，无须该几何方向本身是普通触点。故 \(Q=0\)。余下的 \(B\) 是 \(t\) 的线性式，违反第 3 节。因此 \(M\) 可逆的点开稠密。此处没有逐点排除奇异 \(M\)。

## 5　剩余角律及两条物理壁方程

在 \(M\) 可逆的开片令 \(u=M^{-1}\nabla A,\ u_1=u\cdot t,\ u_2=u\cdot b\)。因 \(dA(b)=\alpha u_2+\omega u_1,\ W\alpha=-2\omega\)，式 (4) 给
\[
 \alpha W(B-u_1)=-\omega(B-u_1),\qquad B=u_1+C(y)\sqrt\alpha .
\]
由第 3 节 \(C\) 在开稠密集非零。如果真实低壁上有整张脐面开片，则其上 \(\alpha\) 与角无关，取 \(A'=A+iC\sqrt\alpha\)，仍属于第 3 节排除的形式。这就证明低壁非脐点也开稠密。

在 \(C\ne0\)、低壁非脐的可逆开片，把上式代入第二个实输运方程，用 \(XB\) 中 \(X\alpha=dA(b)+(\nabla_b S)(b,b)\)、\(W B=u_2-C\omega/\sqrt\alpha\) 消去 \(\omega u_1\)。得到
\[
 \begin{aligned}
 P_1+\frac{C}{2\sqrt\alpha}P_2&=0,\\
 P_1&=t\cdot\big(\nabla_bu+(A+C^2)Sb-u_2u\big),\\
 P_2&=(\nabla_b S)(b,b)+3dA(b)
          +\big(2\,dC(b)/C-4u_2\big)(A+\kappa).
 \end{aligned}
\]
两个 \(P_j\) 都是三角多项式。在主标架中 \(\alpha=\lambda_1\cos^2\theta+\lambda_2\sin^2\theta\)，两特征值不同且均非零。视为 \(e^{i\theta}\) 的有理函数时，\(\tan^2\theta=-\lambda_1/\lambda_2\) 给出简单零点，因为对应正切值既非零也非 \(\pm i\)。故 \(\alpha\) 不是有理函数域中的平方。若 \(P_1\) 不恒零，在子弧上解出平方根后平方会与此矛盾。因此两项必须分别恒零。这一理由也允许 \(M\) 不定，无须假设所给角弧能连到其对跖弧。

第一项按第 3 节的线性代数，第二项按全角三角多项式恒等，得到
\[
 \boxed{\begin{aligned}
 \nabla_Yu+(A+C^2)SY-(u\cdot Y)u&=\rho Y,\\
 (\nabla_b S)(b,b)+3dA(b)+
       \big(2\,dC(b)/C-4u\cdot b\big)(A+\kappa)&=0 .
 \end{aligned}} \tag{5}
\]
第一式对所有切向 \(Y\)，第二式对所有单位切向 \(b\)。这两式可以在整圈方向上检验，接触图本身仍只保证一段角弧。上述开稠密条件按两个触点分别施加，取有限交即可。

## 6　常数 \(A\) 的额外检验

若另有 \(\det H\ne0\)，则 \(A\) 不能在任一开片为常数。否则在第 5 节的开片 \(u=0\)，式 (5) 第一行和非脐性迫使 \(A=-C^2\)。故 \(C\) 局部为常数。第二行给所有方向上 \((\nabla_b S)(b,b)=0\)，由 Codazzi 恒等式和极化知 \(\nabla S=0\)。两主曲率不同且恒定，局部正交主标架平行，故内蕴高斯曲率为零。一条主曲率必为零。对应单位主向 \(w\) 沿壁的切、法导数均为零，是固定环境向量。

沿 \(w\) 移动、平行搬运 \(t\)，\(n,t\) 的环境值不变，\(\alpha,h\) 也不变。故 \(Z\) 以速度 \(w\) 平移，在整个开片 \(g\cdot w=0\)。沿 \(E\) 微分，利用实切向复张成 \(g^\perp\)，得到 \(H\) 杀掉非零向量 \(w\)，矛盾。

本节没有排除 \(dA=0\) 的个别点。第 1–6 节是局部书面推导，未做 Lean 内核验证。
