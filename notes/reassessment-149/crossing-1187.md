# 第 1187 轮　圆细管穿过复零壁后，局部零片也不能保留的一种机制

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1006 反射环](screen-1006.md) · [1007 真场的容量极限](common-1007.md) · [1148 管领](wire-1148.md)

## 一　几何和结论

取固定 \(k>0,d\in S^2\)。令 \(D\) 为有限个互不接触的光滑闭实体的内部之并，外域 \(X\) 连通，\(U=e^{ikd\cdot x}+U^s\) 为其声软总场。设 \(S\Subset X\) 是光滑连通紧致无边曲面，且
\[
      U|_S=0,\qquad q=\partial_\nu U\ne0\quad\text{在整个 }S .
\]
选任一连续单位法向 \(\nu\)。\(S\) 实解析，因为在任一点可用一个实投影及隐函数定理。记
\[
          \beta=\Im(dq/q)=d\arg q,\qquad
          {\rm II}^{\,0}={\rm II}-\tfrac12(\operatorname{tr}{\rm II})\,g_S .
\]
\(g_S\) 为第一基本形式，第二基本形式的符号只影响下面的整体符号。

在材料间接一条固定光滑嵌入弧 \(\gamma\)，按弧长 s 参数化。端点在旧壁上且横向进出，开弧在 \(X\)，两端继续一小段进原材料。延长弧取有固定正半径的光滑法管。在其内用横向半径 r 计管粗。新材料 \(D_\epsilon\) 和旧材料满足
\[
   \bar D\cup T_{c\epsilon}\ \subset\ \overline{D_\epsilon}\
                       \subset\ \bar D\cup T_{C\epsilon},
                   \qquad 0<c<1<C,\quad \epsilon\downarrow0.                \tag{1}
\]
\(T_a\) 为延长弧的闭半径 a 管，两端面均深在材料中。假定新壁光滑、外域连通。允许接头在 (1) 范围内圆滑化。记 \(U_\epsilon\) 为同一实验的新总场。下面的第一结论只用 (1)，第二结论另要求在各穿点固定小邻域中新管恰为 \(r\le\epsilon\)。也允许有限多条法管彼此分离的弧，各自满足同样条件。

设 \(E=S\cap\gamma\) 有限。在某个 \(p\in E\) 假定 \(\beta(p)\ne0\)，并有下列情形之一。

* \(\gamma\) 在 p 横截 S，且不是正交穿越。
* \(\gamma\) 在 p 正交穿越，且 \({\rm II}^{\,0}(p)\ne0\)。
* \(\gamma\) 在 p 相切，接触阶为有限的 \(m\ge2\)。

则有以下结论。

1. 对 \(S\setminus E\) 的每一紧子集，存在其固定开邻域，在所有充分小 \(\epsilon\) 下，新外域中该邻域内没有一张非空光滑二维开片使 \(U_\epsilon\) 恒零。允许开片位置和大小任意依赖于 \(\epsilon\)。
2. 若**所有**交点都横截，且在各穿点附近为上述精确圆管，则可取**整个 \(S\)** 的一个固定开邻域。只需一个穿点满足上列障碍，无须在每处检出对数项。

两结论允许先对旧壁作 \(O(1/\log(1/\epsilon))\) 级光滑法图校正，(1) 中的 \(D\) 相应换为校正件。这里的级别要求法图的每个固定阶范数各有此界，弧和 \(S\) 仍按原始未校正件固定，详见第二节末。若提供障碍的 p 是横截点，**第七节进一步只要求旧壁在光滑法图拓扑趋于原型，不限趋零速度**。全文是纸笔证明，待独立审计。

## 二　一阶项来自整条管的真实散射问题

记 \(L=\Delta+k^2\)，\(\lambda_\epsilon=2\pi/\log(1/\epsilon)\)，\(G_D\) 为旧外域出射零迹 Green 核，\(-L G_D=\delta\)。本节先固定旧壁。新场向新增材料中补零。在 \(X\) 中写 \(w=U_\epsilon-U\)。将证
\[
 \frac{w(x)}{\lambda_\epsilon}\ \longrightarrow\
 V(x)=-\int_{\gamma\cap X}G_D(x,\gamma(s))\,U(\gamma(s))\,ds
                      \quad\text{于 } C^\infty_{\rm loc}(X\setminus\gamma). \tag{2}
\]
多弧时右侧相加。包含旧壁和管之间的全部反馈。

取固定大球包住全部几何，记去掉旧材料的截域为 \(\Omega\)。在旧内壁零迹的 \(H^1(\Omega)\) 空间上，用复双线性型
\[
 A(v,\phi)=\int_\Omega(\nabla v\cdot\nabla\phi-k^2 v\phi)
                     -\int_{\partial B}(\Lambda_B v)\phi ,
\]
\(\Lambda_B\) 为球外出射 DtN，沿球外法向求导。它对双线性配对对称，\(A\) 对称，且 \(\Re A(v,\bar v)\ge c_0\|v\|_{H^1}^2-C_0\|v\|_2^2\)，由球外 DtN 的一阶主符号 \(-|\xi|\) 及紧迹估计得到。新空间为其中在新增材料内为零的闭子空间，因光滑零迹补零与此条件等价。对所有新空间的 \(\phi\)，\(A(w,\phi)=0\)，同一入射的球端数据恰消去。

取固定小半径 \(a>0\)，在法管中用
\[
 \psi_\epsilon=
 \begin{cases}
  1,& r\le C\epsilon,\\
  \log(a/r)/H_\epsilon,& C\epsilon<r<a,\\
  0,& r\ge a,
 \end{cases}
 \qquad H_\epsilon=\log(a/(C\epsilon)).
\]
s 的端部只在整截面深处于旧材料时截断。多管可相加。直接积分得
\(\|\psi_\epsilon\|_2=O(H_\epsilon^{-1})\)，
\(\|\psi_\epsilon\|_{H^1}=O(H_\epsilon^{-1/2})\)。

新空间上的逆估计常数一致。若有单位 \(H^1\) 列使双线性型在新空间单位球上的上确界趋零，取弱 \(H^1\)、强 \(L^2\) 子列。任一旧空间光滑试验乘 \(1-\psi_\epsilon\) 在新空间中，强 \(H^1\) 趋于原试验。故极限在旧空间上齐次，由出射唯一性为零。对原列取自身共轭作试验，Gårding 界与强 \(L^2\) 收敛矛盾。现在 \(w+\psi_\epsilon U\) 属新空间，用此逆估计得
\[
                      \|w\|_{H^1(\Omega)}=O(H_\epsilon^{-1/2}).            \tag{3}
\]
无须对新管边界使用一致曲率估计。

对任意光滑紧支源 \(F\) 于 \(X\setminus\gamma\)，置 \(Z=G_D F\)。球可预先取得足够大。由对称性及 \((1-\psi_\epsilon)Z\) 可作新空间试验，
\[
               \int_\Omega Fw=A(w,Z)=A(w,\psi_\epsilon Z).
\]
在旧材料内把 \(U,w,Z\) 补零。取沿弧平行的法标架 \(n_1,n_2\)，即 \(n_j'=-\kappa_j\gamma'\)，记 \(y=r(\cos\varphi,\sin\varphi)\)。映射
\(\gamma(s)+n_1(s)y_1+n_2(s)y_2\) 的度量为
\(h^2 ds^2+|dy|^2\)，其中 \(h=1-\kappa(s)\cdot y>0\)。可将 a 缩小。依 (3)，含 \(\psi_\epsilon\) 而不含其梯度的体积分为 \(O_F(H_\epsilon^{-3/2})\)。其余一项恰为
\[
 -\frac1{H_\epsilon}
     \int ds\,d\varphi\int_{C\epsilon}^{a}
                          (\partial_r w)\,Z h\,dr .                        \tag{4}
\]
端部截断处三场已补零。分部后，外圆 \(r=a\) 的项在括号内为 \(O_F(H_\epsilon^{-1/2})\)，由固定圆管的迹估计得。含 \(w\,\partial_r(Zh)\) 的项同阶，因补零的 Z 局部 Lipschitz，且
\(\int |w|\,dr\,ds\,d\varphi\le C\|w\|_{L^6}\)，这里 \(1/r\) 对体积属于 \(L^{6/5}\)。

内圆的值也有确定主项。由 (1) 在 \(r=c\epsilon\) 有 \(w=-U\)。两半径之间径向积分及 Cauchy 不等式给
\[
 \|w(C\epsilon)-w(c\epsilon)\|_{L^2(ds\,d\varphi)}
                     \le C_1\sqrt{\log(C/c)}\,\|\nabla w\|_2 .
\]
补零 U 和 Z 有固定 Lipschitz 界，故在内圆
\(w(C\epsilon)=-U(\gamma(s))+O_{L^2}(H_\epsilon^{-1/2}+\epsilon)\)。
由 (4) 内端符号为正，得到
\[
 \int_\Omega Fw
   =-\frac{2\pi}{H_\epsilon}\int_{\gamma\cap X}U(\gamma(s))Z(\gamma(s))\,ds
                   +O_F(H_\epsilon^{-3/2}).                               \tag{5}
\]
上述分部对一阶 Sobolev 场可在每个正内半径上用径向切片，补零穿旧壁不产生跳跃。固定远离弧和旧壁的紧集上，支持于其内的 F 所需 Z 的近弧 Lipschitz 界由旧域固定出射逆和局部零迹边界估计给出，可取常数乘 \(\|F\|_{L^2}\)，先缩小 a 避开该紧集。故 (5) 及 Green 对称性先给离弧局部二范数估计，再由齐次内估计，对任意 \(K_1\Subset X\setminus\gamma\) 和有限阶 j 有
\[
       \|w-\lambda_\epsilon V\|_{C^j(K_1)}
                                    \le C_{K_1,j}\lambda_\epsilon^{3/2}.    \tag{6}
\]
用了 \(2\pi/H_\epsilon=\lambda_\epsilon+O(\lambda_\epsilon^2)\)。

**校正旧壁。** 若先作第一节的光滑小图，写 \(D^0_\epsilon,U^0_\epsilon\) 为校正后、接管前的件和场。用恒等于固定管中段附近的领微分同胚拉回旧壁问题，弱形式系数与原来差 \(O(\lambda_\epsilon)\)，其逆在小图下一致有界。因此拉回场差在固定截域 \(H^1\) 为 \(O(\lambda_\epsilon)\)，在远离旧壁处各阶同样。旧壁领内用拉回方程和零迹估计也有各固定阶界。体源与旧壁正距时，对应 \(Z\) 有相同的拉回差估计，近弧用远离体源的局部估计，常数乘 \(\|F\|_2\)。补零后在物理弧上取值的差仍为 \(O(\lambda_\epsilon)\)，由位移量和一致 Lipschitz 界即可。新空间的逆估计仍成立，前述反设列可拉回，试验截断的 \(H^1\) 代价同阶。因而 (6) 对 \(U_\epsilon-U^0_\epsilon\) 成立，V 仍取原式，替换 (5) 的积分仅增加 \(O_F(\lambda_\epsilon^2)\)。抽子列后
\[
        (U_\epsilon-U)/\lambda_\epsilon\ \longrightarrow\ W=V+W_0
                              \quad\text{于 }C^\infty_{\rm loc}(X\setminus\gamma),
                                                                            \tag{7}
\]
其中 \(W_0\) 在**整个** X 内满足齐次方程，由 \( (U^0_\epsilon-U)/\lambda_\epsilon\) 的局部各阶有界与对角子列得到。无校正时取 \(W_0=0\)。允许的旧壁校正不能改变穿点附近 V 的奇异部分。

## 三　从任意小的零片到一阶相位条件

若第一结论不成立，可取趋零序列和开复零片上的点趋于 \(x_0\in S\setminus E\)。在 \(x_0\) 附近取固定实投影 \(\Re(e^{-i\alpha}U)\)，法导一致正。由 (7) 和隐函数定理，新场同一投影的零集在固定小盒内是连通实解析图，写作旧壁法图 \(x+\delta_\epsilon(x)\nu(x)\)，且 \(\delta_\epsilon=O(\lambda_\epsilon)\)。任一二维光滑零片落在该图上的部分在图中相对开，故另一投影也在整张图上为零。对真零迹沿旧法线展开，
\[
          0=q(x)\delta_\epsilon(x)+\lambda_\epsilon W(x)+o(\lambda_\epsilon).
\]
取与 \(\bar q\) 的乘积虚部后除以 \(\lambda_\epsilon\)，得
\[
                      \Im(\bar q W)=0\quad\text{于 }S\setminus E.           \tag{8}
\]
这里从小片到整个穿孔面的传递只对极限式做实解析延拓。\(S\) 连通且去有限个点仍连通，\(W\) 在弧外实解析。未假设各个 \(\epsilon\) 的复零片能越过穿点。

## 四　穿点线势的对数系数

在指定穿点 p 取原点，法向为正 z 轴，壁写作 \(x=(X,f(X))\)，\(f(0)=0,\ df(0)=0\)。令 \(A=D^2 f(0)\)。本节把 \(U,q,W\) 同除以原来的 \(q(0)\)，不改变 (8)，此后 \(q(0)=1\)。因此 \(\beta=\Im dq(0)\)。由 \(\nabla U=q\nu\) 和 \(LU=0\) 得
\[
 U_z(X,f(X))=\frac{q(X)}{\sqrt{1+|\nabla f(X)|^2}},\qquad
 U_{zz}(0)=\operatorname{tr} A .
\]
后式来自两次微分零迹给 \(U_{ii}(0)=-f_{ii}(0)\)，\(i=1,2\)。

把弧在 p 的参数平移到零。Green 核中除自由基解 \(e^{ikR}/(4\pi R)\) 外为局部光滑项，弧的其余远段也只贡献光滑项。因 \(\sin(kR)/R\) 是 \(R^2\) 的整函数，(8) 要求以下实函数在壁内穿点处有光滑延拓，
\[
       I(x)=\int_{-b}^b
          \Im\!\left(\overline{q(x)}U(\gamma(s))\right)
                             \frac{\cos(kR)}R\,ds,\qquad R=|x-\gamma(s)|.  \tag{9}
\]
此处 b 固定充分小，省去了非零常数 \(-1/(4\pi)\)。只需找出沿某条壁内射线不可能光滑的对数项。

### 4.1　有限阶接触和斜穿

设 \(\gamma'(0)=(t,c_1)\)，\(t\in\mathbb R^2\)，写
\[
      \gamma_z(s)-f(\gamma_T(s))=c_m s^m+O(s^{m+1}),\qquad c_m\ne0 .
\]
横截时 \(m=1\)。固定非零向量 X，取 \(x=(\tau X,f(\tau X))\)，令
\[
      a=t\cdot X,\qquad r^2=|X|^2-a^2>0,\qquad
      Q=(s-\tau a)^2+\tau^2 r^2 .
\]
相切时暂避开平行于 t 的射线。按 \((s,\tau)\) 总次数，\(R^2=Q+O_3\)，\(O_j\) 表示光滑函数的 j 阶以下 Taylor 项全零。由沿 z 展开的两式，\(U(\gamma(s))\) 的首项是实的 \(c_m s^m\)，次项的虚部恰为 \(c_m\beta(t)s^{m+1}\)，在 \(m=1\) 时 \(U_{zz}(0)\) 仍只贡献实数。于是
\[
 \Im(\overline{q(x)}U(\gamma(s)))
   =c_m\{\beta(t)s^{m+1}-\tau\beta(X)s^m\}+O_{m+2}.                         \tag{10}
\]
取 (10) 主项除以 \(\sqrt Q\) 来算 \(I\)，所余积分在 \(\tau=0\) 是 \(C^{m+1}\)。事实上 \(Q\gtrsim (|s|+|\tau|)^2\)，在小邻域同样控制 \(R^2\) 的下界。除主项后的被积余项取 \(j\le m+1\) 次 \(\tau\) 导数是 \(O((|s|+|\tau|)^{m+1-j})\)，由 \(R^2-Q=O_3\) 及 \(\cos(kR)-1=O_2\) 的 Taylor 公式得。对 \(s\ne0\) 逐项求导再用支配收敛即可。

对非负整数 l 定义
\[
 C_l(a,r)=\sum_{j=0}^{\lfloor l/2\rfloor}
    {l\choose 2j}a^{l-2j}(-1)^j\,\frac{\binom{2j}{j}}{4^j}\,r^{2j}.
\]
则 \(\int_{-b}^b s^l/\sqrt Q\,ds\) 的对数部分为
\(2\tau^l C_l(a,r)\log(1/|\tau|)\)，其余光滑。确实令 \(v=s-\tau a\)，奇幂项的原函数由 \(v^2+\tau^2r^2\) 的正半整数幂给出，端点离零。偶幂 \(2j\) 项分部，除光滑端值后是上一偶幂积分乘 \(-(2j-1)\tau^2r^2/(2j)\)，零次项用反双曲正弦即可。因此光滑性迫使
\[
                     \beta(t)C_{m+1}(a,r)-\beta(X)C_m(a,r)=0              \tag{11}
\]
对所有上述 X 成立。

若斜穿，\(0<|t|<1\)，\(C_1=a,\ C_2=a^2-r^2/2\)。取 \(X\perp t\) 得 \(\beta(t)=0\)，再取 \(a\ne0\) 即迫 \(\beta=0\)。若相切，\(|t|=1\)，写 \(X=a t+u e\)，其中 \(e\perp t\) 为单位向量，\(r^2=u^2\)。比较 (11) 关于 u 的奇部，得 \(\beta(e)=0\)，因为 \(C_m\) 含 \(a^m\)。又 \(C_{m+1}-aC_m\) 中 \(a^{m-1}u^2\) 的系数为 \(-m/2\)，故 \(\beta(t)=0\)。两种情形均与假设冲突。

### 4.2　正交穿越的第三阶项

令参数正向为 \(\gamma'(0)=\nu(0)\)，以 \(\kappa\in\mathbb R^2\) 记弧在该点的曲率向量。因 s 是弧长，\(\gamma''_z(0)=0\)。设 \(\alpha=\operatorname{tr}A/2\)，则
\[
 \begin{split}
    U(\gamma(s))&=s+\alpha s^2+b_3s^3+O(s^4),\\
    R^2&=Q-s\tau^2 A(X,X)-s^2\tau\,\kappa\cdot X+O_4,\quad
                       Q=s^2+\tau^2|X|^2 .
 \end{split}
\]
第一行中曲率的二阶贡献为零，因为 \(\nabla U(0)\) 垂直于 \(\gamma''(0)\)。记 (9) 的虚部因子为 \(N=N_2+N_3+O_4\)，则
\[
 N_2=-\tau\beta(X)s,\qquad
 N_3=\Im(b_3)s^3-\alpha\tau\beta(X)s^2+\tau^2 B_2(X)s
\]
其中 \(B_2\) 为实二次式。至 \(C^3\) 积分余项为止，被积式等于
\[
          \frac{N_2+N_3}{\sqrt Q}
              +\frac{N_2\left(s\tau^2 A(X,X)+s^2\tau\,\kappa\cdot X\right)}
                     {2Q^{3/2}} .                                         \tag{12}
\]
余项 j 阶导数界为 \(O((|s|+|\tau|)^{3-j})\)，\(0\le j\le3\)，理由同上。对称区间内 \(N_2/\sqrt Q\)、\(N_3\) 中的两奇幂和**全部弧曲率项**都因 s 奇性积分为零。余下用
\[
 \begin{split}
 \int_{-b}^{b}s^2 Q^{-1/2}\,ds
   &=-\tau^2|X|^2\log(1/|\tau|)+\text{光滑项},\\
 \int_{-b}^{b}s^2 Q^{-3/2}\,ds
   &=2\log(1/|\tau|)+\text{光滑项}.
 \end{split}
\]
第二式因 \(s^2=Q-\tau^2|X|^2\) 及 \(\partial_s(s/\sqrt Q)=\tau^2|X|^2/Q^{3/2}\)。所以 (9) 的 \(\tau^3\log(1/|\tau|)\) 系数为
\[
               \beta(X)\big(\tfrac12\operatorname{tr}(A)|X|^2-A(X,X)\big). \tag{13}
\]
若 \(\beta\ne0\)，此多项式恒零只能有 \(A\) 为标量矩阵，即 p 为脐点。与假设矛盾。第一节结论 1 证毕。

## 五　横穿圆管的真截面一直控制到管壁

本节只在一个横穿点附近工作，不要求它是第四节检出的那个点。用第二节的平行法标架坐标，s 在该点为零。取固定乘积管
\[
                 |s|<l_0,\qquad \epsilon<|y|<a_0 ,
\]
不碰旧壁和其它弧，内圆柱面是真实零壁，\(1/2<h<2\)。设 \(Y_\epsilon=\sqrt h\,U_\epsilon\)。由度量给出的
\(\Delta=h^{-1}\partial_s(h^{-1}\partial_s)+h^{-1}\nabla_y\cdot(h\nabla_y)\)
得
\[
 \Delta_y Y_\epsilon+\partial_s(h^{-2}\partial_sY_\epsilon)+Q_0Y_\epsilon=0,
\quad
 Q_0=k^2+\frac{|\kappa|^2}{4h^2}
                    -\frac{h_{ss}}{2h^3}+\frac{5h_s^2}{4h^4}.               \tag{14}
\]
系数光滑一致有界。一致 \(H^1\) 界由 (3) 给出。下面逐步证明沿 s 的导数控制，避免在收缩内圆上套用依赖曲率的常数。

**第一步。** 对每个固定 j，在 \(l_1<l_0,\ a_1<a_0\) 的较小乘积管中，\(\partial_s^jY_\epsilon\) 一致有 \(H^1\) 界，**不缩掉内圆附近**。每个固定 \(\epsilon\) 可先用光滑边界正则性求导。对 (14) 求 j 次 s 导数，主部仍是原散度型主部。右端为 s 散度项及零阶项，分别由有界系数乘 \(\partial_s^{j-i+1}Y_\epsilon,\partial_s^{j-i}Y_\epsilon\) 构成，其中 \(1\le i\le j\)。它们的 \(L^2\) 界由前一级的 \(H^1\) 界给出，未知量本身的 \(L^2\) 界也已给出。乘较大管内固定截断平方与未知量共轭作能量估计，截断只需在两端及外圆前消失，因每个 s 导数在内圆为零。取实部及 Cauchy 不等式吸收一半梯度项即可。用有限层中间管归纳。

**第二步。** 对所需的有限个 j，在又一较小管内有
\[
             \|\partial_s^jY_\epsilon\|_\infty\le C_j,
       \qquad \|\Delta_y\partial_s^jY_\epsilon\|_\infty\le C'_j.           \tag{15}
\]
先固定稍小的外圆半径 \(a_2>0\)。由 (14) 和第一步，\(\Delta_y\partial_s^jY_\epsilon\) 作为取值于 \(L^2(\epsilon<|y|<a_2)\) 的 s 函数有一致一阶 Sobolev 界，故每个内段 s 的截面 \(L^2\) 范数一致有界。这里可先在第一步多取三个 s 导数。外圆上 \(\partial_s^jY_\epsilon\) 一致有界，由离管收敛得。固定 s，将截面右端的绝对值补零入内盘，在整个固定圆盘上解零迹负 Laplace 方程。该非负解有一致上界，由固定盘 \(H^2\) 估计及二维嵌入得到。它加外圆上界就控制环中解实部、虚部及其负值，因为内圆零迹。先得到第一项，令 j 多取两级，再回 (14) 即得第二项。特别 \(j=0,1\) 的常数在以下选择更小外半径时保持不变。

**第三步。** 横截给 \(dU(\gamma(s))/ds|_{s=0}\ne0\)。固定转相实投影
\(v_\epsilon=\Re(e^{-i\alpha}Y_\epsilon)\)，使 \(b(s)=\Re(e^{-i\alpha}U(\gamma(s)))\) 有 \(b'(0)>0\)。取充分小的固定 \(l>0\)，有
\[
      \inf_{|s|\le l} b'(s)>0,\qquad b(l)>0,\quad b(-l)<0 .
\]
旧壁 S 在相应小盒是 \(\Re(e^{-i\alpha}\sqrt h\,U)=0\) 的唯一小图，必要时先缩小 l 和允许的横截面。取 \(0<\epsilon<\delta<a_2\)，记
\[
          J(r)=\frac{\log(r/\epsilon)}{\log(\delta/\epsilon)},\qquad
          B(r)=\frac{(\delta^2-\epsilon^2)J(r)-(r^2-\epsilon^2)}4 .
\]
在平面环上 \(J\) 调和，内外值为 0、1，\(B\) 两端零，\(-\Delta_y B=1\)，故 \(0\le B\le\delta^2 J/4\)。固定 \(\delta\) 后，对 \(j=0,1\) 有
\[
 \sup_{|s|\le l,\ |y|=\delta}
       |\partial_s^j v_\epsilon(s,y)-b^{(j)}(s)|
                                   \le C\delta+o_{\epsilon\to0;\delta}(1),
\]
由外圆上离管收敛及光滑极限得。固定 s，用 (15) 和正负两侧比较于环中得
\[
 \big|\partial_s^j v_\epsilon(s,y)-b^{(j)}(s)J(r)\big|
       \le \big(C\delta+o_{\epsilon\to0;\delta}(1)+C'\delta^2/4\big)J(r).
                                                                            \tag{16}
\]
先取 \(\delta\) 充分小，再取 \(\epsilon\) 充分小。故在整个开环及 \(|s|\le l\) 有 \(\partial_s v_\epsilon>0\)，两端值严格异号。这里的正性允许随 \(r\downarrow\epsilon\) 退化。

于是实零集恰为一张连通图 \(s=s_\epsilon(y)\)，定义在整个 \(\epsilon<|y|<\delta\) 上。虽然弧和坐标只要求光滑，该图在物理空间中是实解析面，因为正因子 \(\sqrt h\) 不改零集，且物理空间实投影的梯度在图上非零。若任一开复零片进入此小盒，则另一实投影在整张连通图上恒零。在固定 \(y_0\) 满足 \(|y_0|=\delta/2\) 处，离管收敛和唯一简单实根使图上点趋至原 S 上该处的点，后者不在 E。每个新图在该处附近遂有开复零片，违反结论 1。

所有穿点横截时，有限多个这样的小盒覆盖 E，剩余的 S 的紧部分用结论 1，得到结论 2。若只有有限阶相切，在第四节已经得到离管结论，但此处的 \(b'(0)>0\) 可能失败，未排除全部缩向相切点的小片。

## 六　用于第 1006 轮及反例设计的限制

在 [1006](screen-1006.md) 的候选定理及其 [990](meridian-proposal.md)、[1004](focus-1004.md) 的近圆极限成立前提下，选一次充分接近极限、此后固定的有限几何。取 \(D=I\cup C,\ S=\partial O\)。同测及外域唯一延拓给 \(U|_S=0\)。亦可直接用其解出的零迹。该选择满足本篇两项处处条件。

* 在子午参数 \(\theta\) 中，S 的母线在 \(C^2\) 接近半径 b 的圆，\(q\) 在 \(C^1\) 接近 \(J_1'(b)e^{i\theta}\)。前者来自带权小图，后者来自同一近圆极限在离内件正距的外壁邻域的场收敛和内估计。若用乘 \(\sqrt{\rho/R}\) 的场，该正因子在零壁上不改变压力相位。\(J_1'(b)\ne0\)，故 \(q\ne0,\ \beta(\partial_\theta)\ne0\) 一致成立。
* 子午主曲率的绝对值接近 \(1/b\)，方位主曲率的绝对值至多 \(1/\rho=O(1/R)\)。在足够大的有限 R 上无脐点。

此时从 I 接到 C 的任何固定横穿路径必遇 S，因为 \(I\Subset O,\ \bar C\cap\bar O=\varnothing\)。所有相交都横截即自动有限。以沿这条弧的圆细管连成单件，允许 (1) 的接头及第二节量级的旧壁校正，则**在原 S 整个固定邻域内，所有充分细的正半径真件连一小块附加复零面也没有**。若只知道有限多个有限阶交点，仍有离交点的结论。这里先固定几何，再令管半径减小，常数可依赖弧、波数、原型及各正距。

[1007](common-1007.md) 已经限制围绕相同公共件的两份连通同测逼近。本篇只改内侧这一份，允许没有任何第二个实现，直接检验单个纯束总场的局部复零集。没有排除同一新件在别处的附加零面，也未处理跟半径一起剧变的路径、沿 S 的一段布材、交点成网或正粗度的全新反射配置。独立的第一至五节及下节的横截加强不依赖第 1006 轮正确性。原题仍未闭合。

## 七　加强　横截情形的旧壁校正无需规定趋零速度

现把第一节的量级限制去掉。只要求接管前 \(D_\epsilon^0\) 在光滑法图拓扑趋于 D。假设原 \(S\) 上有一个**横截**穿点 p 满足第一节的斜穿或正交障碍，\(E\) 仍有限。结论 1 成立，且在所有交点横截并在各交点采用精确圆管时结论 2 也成立。这个加强不靠 (7) 中 \(W_0\) 存在。这里仍固定弧。仅由高阶相切点提供障碍时，以下移动交点办法不直接适用。

### 7.1　到线距离缩小后的统一误差

简记 \(\lambda=\lambda_\epsilon\)，取
\[
   V_\epsilon^0(x)=
      -\int_{\gamma\cap X_{D_\epsilon^0}}
                G_{D_\epsilon^0}(x,\gamma(s))U_\epsilon^0(\gamma(s))\,ds .
\]
(3) 至 (5) 均可直接以 \(D_\epsilon^0\) 作接管前基准，w 换为 \(U_\epsilon-U_\epsilon^0\)。一致逆估计的反设列只需在拉回域上系数收敛，截断代价仍是 \(O(\sqrt\lambda)\)。接管前的补零场在管中一致 Lipschitz，在 S 的固定领内逐阶趋于 U。远离弧时
\(U_\epsilon-U_\epsilon^0-\lambda V_\epsilon^0=O(\lambda^{3/2})\)
逐阶成立，且 \(U_\epsilon\to U\)。

在 p 的一个固定小球内取任意 x，\(\operatorname{dist}(x,\gamma)\ge \rho\)，\(0<\rho\ll1,\ C\epsilon<\rho/4\)。球的适当放大仍避开所有旧材料。对 \(j=0,1\) 有
\[
 \begin{split}
   |\nabla^j V_\epsilon^0(x)|&\le C_j\rho^{-1-j},\\
   |\nabla^j(U_\epsilon-U_\epsilon^0-\lambda V_\epsilon^0)(x)|
                                  &\le C_j\lambda^{3/2}\rho^{-2-j}.
 \end{split}                                                              \tag{17}
\]
第一式用自由核及其光滑修正即可，光滑修正对以 x 为源的边值由 x 与旧壁一致分离控制，利用互易性在整段弧上估计。第二式的细节如下。在 \(B(x,\rho/4)\) 取光滑径向平均核
\[
         F_x(y)=c_\rho\,\rho^{-3}\phi((y-x)/\rho),
\]
其中 \(\phi\) 非负、径向、支在半径 \(1/4\) 的开球内，积分一。\(c_\rho^{-1}\) 为 \(\phi(z)\) 对 \(\sin(k\rho|z|)/(k\rho|z|)\) 的加权积分，趋于一。由齐次 Helmholtz 场的球平均公式，配 \(F_x\) 恰读出中心值。公式也可直接将球平均代入径向常微分方程得出。固定 \(\rho\) 对 x 求导，\(\nabla_x^j F_x\) 读出相应导数。上式所测的各场在这只小球及稍大邻域中均齐次。

把 (5) 的试验源换为 \(\nabla_x^j F_x\)。其旧域解 Z 在第二节整根固定法管中，连同补零的 Lipschitz 范数至多 \(C_j\rho^{-2-j}\)。确实自由卷积源的上界为 \(C_j\rho^{-3-j}\)，一阶自由核在半径 \(O(\rho)\) 的球上的绝对积分至多 \(C\rho\)，即使球含核奇点亦然。离源更远时界不变。为消掉旧壁迹所加的出射场，由正距和源的 \(L^1\) 界 \(O(\rho^{-j})\) 在固定领及法管上得到 \(C^1\) 界 \(O(\rho^{-j})\)。这些界对光滑收敛的旧壁一致。式 (4) 分部及 (5) 的误差只用到 Z 的这一 Lipschitz 范数，**不要求整个截断法管与平均核分离**。实际需要 \(\psi_\epsilon=1\) 在新增材料上，故 \((1-\psi_\epsilon)Z\) 仍是合法试验。由对称性，主项是 \(2\pi/H_\epsilon\) 乘 \(V_\epsilon^0\) 的相应导数，换系数的 \(O(\lambda^2\rho^{-1-j})\) 可吸收。这证明 (17)。

### 7.2　在移动实零图上读取复数等式

反设有开复零片逼近 \(S\setminus E\) 上一点。可沿 \(S\setminus E\) 内任一固定紧路径，把该开片传到路径末端附近的实零图。为说明这一点，在路径上用有限个固定小盒，分别选实投影，使法导对原场正且一致离零，对新场也成立。每张实零图在缩小盒中连通，且趋于原 S。某盒内复零在一开片成立，便在整张图成立。相邻盒有共同内点及其固定小邻域，前图上的开片会落入后一盒，故可逐盒传递。只用到固定正距离管处的收敛。下文取路径末端在 p 附近且离 p 正距。

在 p 的固定小球中选固定相位使旧场某个实投影的法导为正。用接管前 \(U_\epsilon^0\) 的同一投影作局部实零图 \(S_\epsilon^0\)，它逐阶趋于 S。由横截性，\(S_\epsilon^0\) 和弧有唯一邻近交点 \(p_\epsilon\to p\)。在 \(p_\epsilon\) 处用趋至第四节标架的正交坐标，将 \(S_\epsilon^0\) 写作
\[
            x_\epsilon(X)=(X,f_\epsilon(X)),\qquad
              f_\epsilon(0)=0,\quad df_\epsilon(0)=0 .
\]
按该图取单位法向 \(\nu_\epsilon^0\) 和
\(q_\epsilon^0(X)=\partial_{\nu_\epsilon^0}U_\epsilon^0(x_\epsilon(X))\)。
这些数据均逐阶收敛，所选实投影的法导一致正。一般 \(U_\epsilon^0\) 在图上有非零虚残差，**没有**把 \(S_\epsilon^0\) 当成复零壁。

置 \(r=\lambda^{1/40}\)。在 \(r/2<|X|<r_0\) 的固定外半径小环内，沿图法线走 \(|z|\le c_2 |X|\) 的点至弧距离至少 \(c_3 |X|\)。因切平面与弧直线横截，在线性近似中已有正角下界，取 \(c_2,r_0\) 小即可一致保持。由 (17)，新场在这些法段上相对接管前场的值差 \(O(\lambda r^{-1})=o(r)\)，一阶差 \(O(\lambda r^{-2})=o(1)\)。故新场同一实投影的零图在整环内唯一、连通，其图高 \(\delta_\epsilon=O(\lambda r^{-1})\)。上段固定路径可通至此环的固定外半部，故整环图上有真复零。仍只对物理实解析面作恒等延拓。

将真零沿图法线展开，再乘 \(\overline{q_\epsilon^0}\) 取虚部，实图高的一阶项消去，得到
\[
 \begin{split}
   B_\epsilon(X)+\lambda L_\epsilon(X)
             &=O(\lambda^{3/2}r^{-2}+\lambda^2 r^{-3})=o(\lambda r^3),\\
   B_\epsilon&=\Im(\overline{q_\epsilon^0}\,U_\epsilon^0(x_\epsilon(X))),\\
   L_\epsilon&=\Im(\overline{q_\epsilon^0}\,V_\epsilon^0(x_\epsilon(X))).
 \end{split}                                                              \tag{18}
\]
旧场的二次误差 \(O(\delta_\epsilon^2)\) 已吸收，线势在法段上移动的代价由 (17) 第一式给 \(O(\lambda r^{-2}|\delta_\epsilon|)\)。由旧壁正距下的内估计和实投影法导一致非零的隐函数定理，\(B_\epsilon\) 一致有界至任意固定阶，包括下文的第 44 阶。所需的是这些一致界，未将它除以 \(\lambda\) 后取极限。

### 7.3　消去平滑背景和所有低阶对数

固定单位切向 X。沿 \(x_\epsilon(\tau X)\)，\(\tau>0\)，有
\[
 L_\epsilon(\tau X)=
     \sum_{j=0}^{3}\big(a_{j,\epsilon}+b_{j,\epsilon}\log(1/\tau)\big)\tau^j
                        +o(\tau^3).                                       \tag{19}
\]
余项对充分小 \(\epsilon\) 一致。每个 \(b_{j,\epsilon}\) 趋于未改旧壁时第四节算出的对应系数，计入 \(-1/(4\pi)\) 及取消 \(q(0)=1\) 归一的正倍数。此处低阶对数系数可非零，无需它们与 r 有指定大小关系。

验证一致性。把弧参数原点移到 \(p_\epsilon\)，截取固定小对称区间。其余段及核的光滑部分在固定点邻域有各阶一致界。局部奇项如 (9)，分子现在不必消失。记平方距离为 \(R^2=Q_\epsilon+O_3\)，\(Q_\epsilon\) 为二次部，因横截有 \(Q_\epsilon\gtrsim s^2+\tau^2\) 一致成立。将 \(\cos(kR)\) 并入光滑分子。分母按
\[
       Q_\epsilon^{-1/2}
       \left(1+\frac{R^2-Q_\epsilon}{Q_\epsilon}\right)^{-1/2}
\]
展开。括号参数为一阶小量，保留其零至三次项，各光滑分子再作 Taylor，保留总齐次次数 \(-1,0,1,2\) 的项。余项的 i 阶 \(\tau\) 导数对 \(0\le i\le3\) 一致为 \(O((|s|+|\tau|)^{3-i})\)。积分后的三阶导数在零点等度连续，因可先删任意小的 \(|s|<\delta\) 段，只付 \(O(\delta)\)，再在其余段用一致光滑界。于是该部分有一致三阶 Taylor 余项 \(o(\tau^3)\)。

每个保留项形如 \(P_{j+2l}(s,\tau)/Q_\epsilon^{l+1/2}\)，P 为齐次多项式，\(0\le j\le3\)。令 \(s=\tau v\)，其积分成为 \(\tau^j\) 乘在 \([-b/\tau,b/\tau]\) 上的固定有理根式积分。两端被积函数以 \(u=|v|\) 计，均为 \(u^{j-1}\) 乘 \(1/u\) 的解析函数，展开在一致的大 u 范围内成立，系数连续依赖有限射流。展开至 \(u^{-4}\) 或更低再积分，只有 \(u^{-1}\) 项给 \(\tau^j\log(1/\tau)\)，其余为常数乘 \(\tau^j\)、普通整数幂及 \(O(\tau^4)\) 余项。这证明 (19) 和对数系数的连续性。

最后取斜穿时 \(l=2\)，正交穿越时 \(l=3\)。按 (11) 或 (13) 可选 X 使 \(\lim b_{l,\epsilon}\ne0\)。在 \(1\le u\le2\) 上取一个**固定有限点值组合** T，消去 \(u^j\) 的 \(0\le j\le43\) 以及 \(u^j\log u\) 的 \(0\le j\le3,\ j\ne l\)，且 \(T(u^l\log u)=1\)。这些函数线性独立，代 \(u=e^v\) 后是不同指数的指数多项式，可按各指数用常系数微分算子分离。有限维空间上的点值张成对偶，故 T 存在。

将 (18) 取 \(X\) 参数为 \(ruX\)，作用 T。\(B_\epsilon\) 的四十三阶 Taylor 多项式全消，余项 \(O(r^{44})=o(\lambda r^3)\)，因 \(\lambda=r^{40}\)。由 (19)，普通幂及带 \(\log(1/r)\) 的幂全消，故
\[
                   -\lambda r^l b_{l,\epsilon}=o(\lambda r^3).
\]
矛盾。如此得到加强后的结论 1。第五节只用到一致 \(H^1\) 界、精确圆管和离弧光滑收敛，均仍成立，故也有加强后的结论 2。特别对第六节的固定 1006 原型，若所有穿点横截，任意光滑趋零的原型壁校正均不能救回原 S 附近的附加零片。此加强没有给出任意非微扰连接的排除。
