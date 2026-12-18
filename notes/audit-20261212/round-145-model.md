# 第 145 轮　双球源的加权正交可达角谱截点减三

[第 144 轮模型及公式](round-144-model.md) · [第 143 轮球函数估计](round-143-model.md)

## 1　结论

沿用上轮两球 \(r=\pi-1/m,\ R=\pi+1/m,\ m\equiv2\bmod4\) 及指定单束 \(e^{id\cdot x}\)。当 \(m\) 足够大，可把[上轮 (1)](round-144-model.md) 的权次数取为
\[
                              K=m-3 .                                \tag{1}
\]
即两张壁上分别对所有不超过该总次数的三元多项式，四项荷与迹的配对同时精确为零。仍有

* 实部在整个闭外球上为零，两层外都是真空，散射场出射。
* 实荷与全荷强度满足 \(nN\asymp1,\ N\asymp\|W\|_{L^2(B_5)}\)，强度包含总变差及绝对值牛顿势。上轮 (2) 的两个 \(\sqrt{2\pi}\)、对径角谱一致误差 \(O(1/m)\) 均保留。
* 选好两迹后固定[上轮 (14)](round-144-model.md) 的整壁非局部条件，所有入射上的远场算子精确幺正、互易。加权要求只施于指定单束。

上述强度及远幅最终界的常数绝对。反向地，**这组解**在外壁只要到 \(m-2\) 次已有一致有界的权，误差达 \(N^2/m\) 量级。§8 另证，固定这一类外迹时，即使任意重调全部内壁荷也不能把所有配对再增加一阶。没有证明所有球面源都受此上界。两张壁的虚部迹仍不为零，并非真实声软反例。

本轮处理三个随维数变化的问题。外迹改用 Chebyshev 基，利用阶数平移把配对误差再降一阶。外壁虚荷的校正只针对极小的低阶误差。内壁用一个更高阶球谐乘以可变多项式，由次数 \(K\) 的测试在一范数下的对偶来控制校正。

## 2　记号与外迹第一组

为便于核对，设 \(t=d\cdot\omega,\ E_l(t)=\sqrt{(2l+1)/(4\pi)}P_l(t)\) 为 Legendre 正交规范基，积分取单位球面积。逐阶乘子、已含球面积因子的荷沿用[上轮 (3)–(6)](round-144-model.md)。外壁虚迹 \(T\)、内壁虚荷 \(F\) 为实函数，三组待解方程为
\[
 \langle p T,Q\rangle=0,\qquad
 \langle p T,b-\tau F\rangle=0,\qquad
 \langle p F,\tau T+\delta F\rangle=0,\qquad
                    Q=q-D^0 T,                                     \tag{2}
\]
其中 \(p\) 遍历次数至多 \(K\) 的一元多项式。令 \(\|V\|_{\mathcal C}=\sum_l |V_l|\) 为在 \(E_l\) 基中的系数绝对值和。取上轮 (8) 的形式
\[
 T/H=U=\Pi_m T^0/H+\sum_{i=0}^K u_i E_{m+i},\qquad
 T_l^0=q_l/D_l^0,\quad H=T_{m-2}^0>0 .
\]
由 \(j_l,y_l\) 的阶乘估计，与上轮相同但保留阶数，有
\[
  \|\Pi_m T^0/H-E_{m-2}\|_{\mathcal C}=O(m^{-2}),\qquad
  \|Q/q_m-E_m\|_{\mathcal C}=O(m^{-2})                                \tag{3}
\]
在 \(\sum |u_i|\le3\) 上成立，第二式含参数一阶导数（以向量一范数计）。确实低项的相邻偶阶比为 \(O(m^{-2})\)，低奇阶总和除以 \(H\) 可忽略。\(q\) 的 \(m+1\) 阶为 \(O(\sqrt m\,|j_{m+1}(R)|/|h_{m+1}(R)|^2)\)，故其后尾总量为 \(O(|q_m|m^{-2})\)，再用 \(H D_m^0/|q_m|=O(m^{-2})\)。

**随阶矩阵。** 令 \(C_j(\cos\theta)=\cos(j\theta)\)，\(J\) 是乘 \(t\) 的矩阵，相邻系数 \(a_l=l/\sqrt{4l^2-1}\)。写
\[
 B_{ji}=\langle C_j E_m,E_{m+i}\rangle,\qquad 0\le i,j\le K .
\]
该矩阵为下三角，且
\[
 \begin{split}
 B_{ji}&=(1+\mathbf 1_{j=0})\mathbf1_{i=j}/2+O(j/m^2),\\
 |\langle C_jE_m,E_{m-2}-E_{m+2}\rangle|
                                  &\le C j/m^3 .                     \tag{4}
 \end{split}
\]
这里若只用第一行近似，累加误差还不够小。

为证 (4)，在相对指标 \(k\in\mathbb Z\) 上将起点 \(m\) 平移为零，与 \(J_0 e_k=(e_{k-1}+e_{k+1})/2\) 比较。矩阵元的右端点均可取在起点右边或起点自身（第二行左移两阶者先用对称性改为从 \(m-2\) 右移）。次数至多 \(K\) 的多项式中，每条行走路径既要到达终点，故至多走到起点左方 \(K/2\) 处。因此可以在相对指标 \(k<-2m/3\) 处将副对角元全置为 \(1/2\)。仍记修改后矩阵为 \(J\)，则 \(E=J-J_0\) 的每条副对角是 \(O(m^{-2})\)，改起点为 \(m-2\) 时系数之差为 \(O(m^{-3})\)，来自 \(a_l\) 的导数。两次修改均用相同的相对指标截点。

令 \(v_j=C_j(J)e_0\)，\(v_j^0=C_j(J_0)e_0\)。Chebyshev 递推给
\[
 v_j-v_j^0=S_{j-1}(J_0)Ee_0+
       2\sum_{k=1}^{j-1} S_{j-1-k}(J_0)E v_k ,
\]
其中 \(S_n(\cos\theta)=\sin((n+1)\theta)/\sin\theta\)，\(j\ge1\)。\(S_n(J_0)\) 是移位 \(-n,-n+2,\ldots,n\) 之和，各矩阵元至多一，一范数算子界 \(n+1\)。因此
\(\|v_j\|_1\le1+(C/m)\sum_{k<j}\|v_k\|_1\)，从而一致 \(O(1)\)。回代到单个矩阵元得首行。两起点之差 \(d_j\) 同理由
\(\|d_j\|_1\le C/m+(C/m)\sum_{k<j}\|d_k\|_1\)
得一范数 \(O(1/m)\)，回代到单个矩阵元得 \(O(j/m^3)\)，证明第二行。

下三角 \(B\) 的一范数逆界为 \(O(1)\)，因解 \(Bu=v\) 时
\(|u_j|\le C|v_j|+(C/m)\sum_{i<j}|u_i|\)。
取 \(p=C_j\)，(2) 第一组除以 \(Hq_m\) 后由 (3) 与 \(\sup|C_j|=1\) 得
\[
       Bu+(\langle C_j E_m,E_{m-2}\rangle)_j+
                                      O_{\ell^1}(1/m)=0.
\]
余项含一阶导数界，每行误差 \(O(m^{-2})\)。用 (4) 第二行在 \(u_i=-\mathbf1_{i=2}\) 处起步，误差的一范数 \(O(1/m)\)。乘 \(B^{-1}\) 后由收缩映射得精确根，且
\[
                U=U_m^*+O_{\mathcal C}(1/m),
             \qquad U_m^*=E_{m-2}-E_{m+2}.                            \tag{5}
\]


## 3　外壁虚荷的精确校正

记 \(a_*=e^{-2/\pi}\)。由 (5)、上轮 §4 的对数导数与球函数估计，
\[
  b/(mH)=-2\pi U_m^*+O_{\mathcal C}(1/m),\qquad
  (\tau-a_*)U_m^*=O_{\mathcal C}(1/m).
\]
对 \(l\le3m\)，\(\tau,\tau^{-1},m\delta\) 均一致有界。取待定绝对大数 \(A_0\)。将 \(F\) 的低阶部分写为
\[
 F_{\rm lo}=mH(A_0 E_0+Y),\qquad
 Y=\tau^{-1}\big(b^{[3m]}/(mH)+P U\big),                             \tag{6}
\]
其中 \(b^{[3m]}\) 只取至 \(3m\) 阶，\(P\) 次数至多 \(K\)。高阶部分将在远离这些阶数的范围取值。因 \(pU\) 次数至多 \(m+2K\)，第二组只要求
\[
              \langle pU,PU\rangle=-A_0\langle pU,\tau E_0\rangle . \tag{7}
\]
因为 \(U\) 非零，(7) 的 Gram 矩阵正定。为控制解的大小，下面证
\[
       |\langle p,U\rangle|\le C m^{-3/2}\|p U\|_2
                               \qquad(\deg p\le m-3).
                                                                    \tag{7a}
\]

**乘 \(U\) 的局部估计。** 以下 \(s=\sin\theta\)，\(0<\theta<\pi\)，
\(\Phi_l=(l+1/2)\theta-\pi/4\)。有
\[
   U(\cos\theta)=\frac4\pi\sqrt s\,\cos\theta\sin\Phi_m
                          +O\!\left(\frac{1}{m\sqrt s}\right),
     \qquad \sup|U_m^*|\le C .                                      \tag{7b}
\]
事实上，令 \(g_l=\sqrt s E_l(\cos\theta)\)。[第 143 轮 §4](round-143-model.md) 给 \(|g_l|\le C\)，其方程为
\(g_l''+(l+1/2)^2g_l=-g_l/(4s^2)\)。由赤道初值和从赤道积分（详见 §6），
\(g_l'=-(l+1/2)\sin\Phi_l/\pi+O(1/s)\)。对 \(l=m\pm1\)，将其代入
\[
 E_{l-1}-E_{l+1}=\frac{2l+1}{l(l+1)}(1-t^2)E_l'(t)
                       +O(1/(m\sqrt s))
       =\frac{2\sqrt s}{\pi}\sin\Phi_l+O(1/(m\sqrt s)).
\]
第一式来自 Legendre 导数递推，误差来自相邻规范系数不同。相加并用 (5) 与 \(|E_l|\le C/\sqrt s\) 得 (7b) 首式。在 \(s\ge1/m\) 已给 \(U_m^*\) 的一致界，\(s<1/m\) 时在导数递推中改用 \(\sup|P_l'|\le l^2,\ \sup|P_l|\le1\)，规范系数差的误差也只有 \(O(m^{-1/2})\)。

固定足够大的常数 \(C_*\)。在
\[
 \mathscr G=\{\theta:s|\cos\theta|\ge C_*/m,\ 
                                      |\sin\Phi_m|\ge 1/2\}
\]
上有 \(|U|\ge c\sqrt s\,|\cos\theta|\)。\([0,\pi]\) 的每个长 \(D_*/m\) 的子区间中都含有长 \(c_*/m\) 的完整小区间落在 \(\mathscr G\)，因第一条件只去掉两端和中点周围 \(O(C_*/m)\) 的区间，第二条件按量级 \(1/m\) 的周期重复，这里 \(D_*\) 足够大。

给出所需的取样论证。若 \(h\) 为次数不超过 \(m\) 的奇三角多项式，则
\(\int_0^\pi |h|^2\le C\int_{\mathscr G}|h|^2\)。把 \([0,\pi]\) 等分为长 \(\ell\in[D_*/m,2D_*/m]\) 的区间。只保留对每个 \(j\ge1\) 均有
\(\|h^{(j)}\|_{2,I}\le(3m)^j\|h\|_{2,I}\) 的好区间。由 Parseval 和奇偶对称，丢失平方质量比例至多 \(\sum_{j\ge1}9^{-j}=1/8\)。在每个好区间上有
\[
 \sup_I |h^{(k)}|
   \le (1+6D_*) (3m)^k\ell^{-1/2}\|h\|_{2,I}.
\]
由一维积分和上述局部界即得。取其中长度 \(c_*/m\) 的好集子区间 \(J\)。在 \(J\) 选 \(k\) 个两两相距至少 \(|J|/(4k)\) 的点，点值绝对值至多 \(2|J|^{-1/2}\|h\|_{2,J}\)，按测度可贪心选取。在 \(I\) 最大点作 Lagrange 插值，余项至多
\((1+6D_*)(6D_*)^k\ell^{-1/2}\|h\|_{2,I}/k!\)。
固定 \(k\) 足够大，使之前因子小于 \(1/2\)，各插值系数仅有固定损失，遂有 \(\|h\|_{2,I}\le C\|h\|_{2,J}\)。求和得取样结论。

现在令 \(v=p(\cos\theta)\sin\theta\)，对 \(h=v\cos\theta\) 应用取样结论，得
\[
         \|v\cos\theta\|_{L^2(d\theta)}\le C\|pU\|_2 .
\]
又 \(\|v\|_{L^2(d\theta)}\le C m\|v\cos\theta\|_{L^2(d\theta)}\)，因 \(\sup |v|\lesssim\sqrt m\|v\|_{L^2(d\theta)}\)，可先吸收中点长为小常数除以 \(m\) 的小区间。故对 \(l\le K\)
\[
 |\langle p,E_l\rangle|
      =2\pi\left|\int_0^\pi v E_l\,d\theta\right|
                  \le C\sqrt m\|v\cos\theta\|_{L^2(d\theta)} .
\]
确实在 \(|\cos\theta|\ge1/2\) 用 \(\sup|E_l|\lesssim\sqrt m\)，其余处 \(E_l\) 一致有界，用 Cauchy 加权 \(\cos^2\theta+m^{-2}\)，倒数积分是 \(O(m)\)。由 (3) 及 \(K=m-3\)，\(U\) 在这 \(K+1\) 阶的 \(\mathcal C\) 范数为 \(O(m^{-2})\)，得到 (7a)。

**回到外荷。** 在 (7) 取 \(p=P\)，由 (7a) 得 \(\|P U\|_2\le C A_0 m^{-3/2}\)。因 \(PU\) 至多 \(3m\) 阶，\(\|PU\|_{\mathcal C}\le C A_0/m\)，从而
\[
                  Y=-(2\pi/a_*)U_m^*+O_{\mathcal C}((1+A_0)/m).
                                                                    \tag{8}
\]
(5)、(8) 中误差在一致范数为 \(O((1+A_0)m^{-1/2})\)，因 \(\max |E_l|\lesssim\sqrt{l+1}\)。对 \(\tau U,m\delta Y\) 一样，注意 \(m\delta_{m\pm2}=-(1-a_*^2)/(2\pi)+O(1/m)\)。故先固定 \(A_0\)，再取 \(m\) 充分大，有
\[
           \|Y\|_\infty+\|\tau U\|_\infty+\|m\delta Y\|_\infty\le C  \tag{9}
\]
右边为绝对常数。

## 4　内壁所需的高阶配对

以下 \(p\) 的一范数按概率测度 \(dt/2\)，记 \(\|p\|_{1,*}\)。对次数至多 \(K\) 的多项式空间取该范数，实线性泛函的对偶范数记为 \(\|\cdot\|_*\)。取整数
\[
          n_0=\lceil C_0m\rceil,\qquad L=\lceil C_1 n_0\rceil
\]
其中 \(C_0,C_1\) 是稍后按次序固定的绝对大数。这里 \(n_0\) 与弱荷强度 \(n\) 无关。记
\[
       d_m=m\delta_0\to 2/\pi^2,\qquad
       \gamma=-m\delta_L>0,\qquad
       \mathcal D_l=-m\delta_l/\gamma .
\]
对固定比例，\(\gamma\asymp m/L\)。取高阶项
\[
              F=F_{\rm lo}+mH A_0\sqrt{d_m/\gamma}\,Z_*,
 \qquad  Z_*=E_L V(t),\quad \deg V\le 2n_0 .                         \tag{10}
\]
由 Legendre 递推，新增项支于 \(L-2n_0,\ldots,L+2n_0\)，前两组不变且第三组与低阶项无交叉。由 (6)，第三组等价于
\[
 \langle p Z_*,\mathcal D Z_*\rangle=\mathcal R(p),\qquad
 \mathcal R(p)=
 \frac{\langle p(A_0E_0+Y),\ \tau U+m\delta(A_0E_0+Y)\rangle}
                        {A_0^2 d_m}.
                                                                    \tag{11}
\]
由 (9)，\(\|\mathcal R-\mathcal I\|_*\le C/A_0\)，其中
\(\mathcal I(p)=\int_{-1}^1 p\,dt/2\)。只需高阶项能覆盖此一范数对偶中的固定小球。


## 5　高阶乘子的点态误差

令 \(y\) 是圆周上偶实函数，\(\|y\|_\infty\le1\)，角坐标 \(\theta\) 下 \(t=\cos\theta\)。置
\[
 a(\theta)=\sqrt{(\pi/2)|\sin\theta|},\qquad
 V(\cos\theta)=(J_{n_0}*a)(\theta)\,[1+(J_{n_0}*y)(\theta)] .          \tag{12}
\]
此处 \(J_n\) 是圆周非负积分一的卷积核，将
\(\big|\sum_{k=0}^{\lfloor n/2\rfloor-1} e^{ik\theta}\big|^4\)
按积分归一，次数不超过 \(n\)。从几何和式得，对 \(j\le2,\ |\theta|\le\pi\)，
\[
    |J_n^{(j)}(\theta)|\le C n^{j+1}(1+n|\theta|)^{-4}.
\]
确实归一前积分为 \(\asymp n^3\)，和式及其 \(j\) 阶导数由近零直接求和与远处对商求导给界 \(C n^{j+1}/(1+n|\theta|)\)。故 (12) 是次数至多 \(2n_0\) 的多项式。由 \(a\) 的 \(1/2\) 阶 Hölder 界，
\[
  \|J_{n_0}*a-a\|_\infty\lesssim n_0^{-1/2},\quad
  |\partial_\theta^j V|\lesssim n_0^j\sqrt{\sin\theta+1/n_0}
             \quad(0\le\theta\le\pi,\ j=0,1,2).
\]
且 \(\cot\theta\,\partial_\theta V\) 满足同一二阶上界，至两端距离小于 \(1/n_0\) 时用端点一阶导数为零。

记 \(\mathcal L_S=-\Delta_{S^2}\)，\(\zeta=n_0/L\)。由 §3 所用的球谐能量估计，
\[
 |\partial_\theta^j E_L(\cos\theta)|\le
                C L^j(\sin\theta+1/L)^{-1/2}\qquad(j=0,1).
\]
端点内距离 \(1/L\) 时用 \(|P_L|\le1,\ |P_L'|\le L^2\)。于是
\[
 |Z_*|\le C\sqrt{\frac{\sin\theta+1/n_0}{\sin\theta+1/L}},\quad
 \|Z_*\|_2\le C,\qquad
 \|(\mathcal L_S-L(L+1))Z_*\|_\infty\le C L n_0/\sqrt\zeta .         \tag{13}
\]
最后一步用乘积公式，两项分别是 \(E_L\mathcal L_S V\) 和 \(-2\nabla E_L\cdot\nabla V\)。

**乘子引理。** 在上述频带上
\[
       \|(\mathcal D-1)Z_*\|_\infty\le C\sqrt\zeta,\qquad
       \|\tau Z_*\|_\infty\le C/\sqrt\zeta .                          \tag{14}
\]
证明如下。对 \(l/L=x\in[1/2,2]\)，由球函数渐近式，
\[
 \tau_l=e^{-\beta x/2}+O(L^{-1}),\quad
 \mathcal D_l=B(x)+O(L^{-1}),\quad
 B(x)=\frac{1-e^{-\beta x}}{x(1-e^{-\beta})},\qquad
 \beta=2L\log(R/r).
\]
确实 \(\delta_l=j_l(r)y_l(r)-\tau_l^2 j_l(R)y_l(R)
 =-[1-(r/R)^{2l+1}]/[(2l+1)r]+O(L^{-2})\)。将指数 \(2l+1\) 换成 \(2l\) 在方括号内误差 \(O(1/L)\)，因 \(\beta e^{-\beta/2}\) 有界。这里 \(\beta\ge1\)，所以对 \(x\) 的固定各阶导数界均与大比例无关。对两个余项分别用球谐加法定理，频带的二范数到一致范数损失至多 \(C\sqrt{Ln_0}\)，乘 \(O(1/L)\) 给 \(C\sqrt\zeta\)。

若光滑乘子 \(b(l/L)\) 支在 \(1/2<x<2\)，前四阶导数有统一界，它在球上有一致的无穷范数算子界。为见此，核为
\(\sum_l (2l+1)b(l/L)P_l(t)/(4\pi)\)，乘 \(1-t\) 把系数 \(b_l\) 换成
\[
 b_l-\frac{l b_{l-1}+(l+1)b_{l+1}}{2l+1}.
\]
这是二阶差分与乘 \(O(1/L)\) 的一阶差分之和，所得系数及其 \(j\le2\) 阶差分为 \(O(L^{-2-j})\)。再用一次给 \(O(L^{-4})\)。故原核绝对值至多 \(C L^2(1+L^2(1-t))^{-2}\)，球面积分有界。取光滑截断在 \([3/4,5/4]\) 等于一。对 \(\tau\) 的主项直接用此结论。对 \(\mathcal D-1\) 则将
\[
    \frac{B(x)-1}{x(x+1/L)-(1+1/L)}
\]
乘同一截断，分母在一的简单零点可消，导数一致有界。把该乘子作用于 \(L^{-2}(\mathcal L_S-L(L+1))Z_*\)，由 (13) 得 (14)。这里先在全比例宽的频段控制光滑乘子，未假定窄频段的锐截断在一致范数有界。


## 6　多项式一范数对偶中的局部满射

记 \(\Phi(y)(p)=\langle p Z_*,\mathcal D Z_*\rangle\)，\(Z_*\) 由 (10)、(12) 给出。以下证明
\[
  \left\|\Phi(y)-\left[p\longmapsto
          \tfrac12\int_0^\pi p(\cos\theta)(1+J_{n_0}*y)^2
                                     \sin\theta\,d\theta\right]\right\|_*
    \le C\left(\sqrt{\zeta}+\sqrt{m/n_0}\right)
                       \qquad(\|y\|_\infty\le1).                     \tag{15}
\]
关键是绝对误差按 \(\|p\|_{1,*}\) 计，在两极附近集中的测试也允许使用。

先记 \(s=\sin\theta\)，以下 \(p\) 在角积分中取 \(p(\cos\theta)\)。有
\[
             \int_0^\pi |p|\,d\theta\le C m\|p\|_{1,*}.
\]
事实上次数 \(d\) 的三角多项式 \(g\) 在圆周上满足
\(\|g\|_\infty+\|g'\|_1\le C(d+1)\|g\|_1\)。
前项从 Fourier 系数直接得出。后项用光滑截断核，乘子在 \(|k|\le d\) 为一、在 \(|k|\ge 2(d+1)\) 为零，形如 \(\chi(k/(d+1))\)。导数核由求和及两次差分得
\(C(d+1)^2/(1+(d+1)|\theta|)^2\) 上界，积分即得。故在 \(p\) 的无权积分中可先吸收两端长为小常数除以 \(m\) 的两段，再在其余处用 \(s\gtrsim 1/m\)。

由 (13)，\(\int_{S^2} |p| Z_*^2\,dS\lesssim\int|p|(s+1/n_0)d\theta
\lesssim\|p\|_{1,*}\)。因此 (14) 与 Cauchy 给出
\[
   |\Phi(y)(p)-\int_{S^2}p Z_*^2\,dS|
                                 \lesssim\sqrt\zeta\,\|p\|_{1,*}.
\]

再求高阶球谐平方的平均。由
\(g=\sqrt{s}E_L(\cos\theta)\)，\(\nu=L+1/2\)，
\(g''+\nu^2 g=-g/(4s^2)\)，且 \(\sup|g|\le C\)。赤道初值
\(g(\pi/2),g'(\pi/2)/\nu\) 分别为
\(\pi^{-1}\cos(L\pi/2),-\pi^{-1}\sin(L\pi/2)\) 加 \(O(1/L)\)，用中心二项式与 \(P_L'(0)=L P_{L-1}(0)\) 可得。直接从赤道积分右端，误差至多 \(C/(Ls)\)，两端亦有平凡界，故
\[
    2\pi s E_L^2
      =\pi^{-1}\big(1+\sin((2L+1)\theta)\big)+O((1+Ls)^{-1}).
\]
误差乘 \(|p| V^2\) 积分至多 \(C(m/n_0)\|p\|_{1,*}\)，因为
\(V^2\lesssim s+1/n_0\)。振荡项用一次分部，端点及一阶导数项按上述三角多项式估计作用于 \(pV^2\)（偶函数，次数 \(\le K+4n_0\)），得 \(C\zeta\|p\|_{1,*}\)。主项 \(\int p V^2 d\theta/\pi\) 中把 \(J_{n_0}*a\) 替换为 \(a\) 的代价至多
\[
 C\int_0^\pi |p|(\sqrt{s/n_0}+1/n_0)\,d\theta
                  \le C\sqrt{m/n_0}\,\|p\|_{1,*}
\]
由 Cauchy 得出。这就证明 (15)。

为解精确方程，令
\[
          \mathcal B y(p)=\int_0^\pi p\,y(\theta)\sin\theta\,d\theta .
\]
它将实偶有界函数满射到所需的对偶空间，且每个目标 \(\ell\) 有原像范数至多 \(\|\ell\|_*/2\)，由一范数 Hahn–Banach 延拓即得。用平滑的 \(J_{n_0}*y\) 代替 \(y\)，算子误差至多 \(C m/n_0\)。确实圆周上 \(p|\sin\theta|\) 的弱导数一范数不超过 \(C m\|p\|_{1,*}\)，因为可分半周对三角多项式 \(p\sin\theta\) 用上面的估计，端点没有跳跃。把卷积移到测试函数并用核的一阶绝对矩即得。

写 \(\Phi(y)=\Phi(0)+B_1 y+B_2(y,y)\)。这是精确二次式，由 (15) 对 \(y,-y,0\) 分别使用并极化，
\[
  \|\Phi(0)-\mathcal I\|_*+\|B_1-\mathcal B\|
           \le C(\sqrt{\zeta}+\sqrt{m/n_0}),\qquad \|B_2\|\le C .
\]
先取小绝对半径 \(\rho>0\) 使 \(2\|B_2\|\rho\le1/4\)，再取 \(C_0,C_1,A_0\) 足够大，使
\(\|\Phi(0)-\mathcal R\|_*\le\rho/2,\ \|B_1-\mathcal B\|\le1/4\)。
从零起步，每次选修正 \(h\) 使
\(\mathcal B h=\mathcal R-\Phi(y)\)，且 \(\|h\|_\infty\) 不超过当前残差范数的一半。于是新残差至多旧残差的 \(1/4\)，而所有修正的范数和小于 \(\rho\)。归纳时先由已有残差界把下一点放在球中再估计新残差。故在有界偶函数空间收敛到精确解。无需连续选择 Hahn–Banach 延拓。虽然用有界函数来求解，最终 (12) 中的 \(V\) 仍为真正多项式。由此完成 (11) 和全部 (2)。

## 7　强度、反向检验与次数

(6)、(8)–(10)、(13)–(14) 给出内外虚荷的一致范数均至多 \(C mH\)，因为 \(C_0,C_1,A_0\) 现已是绝对常数。内球零阶仍为 \(mH(A_0+o(1))\)。实荷 \(Q\) 的首项及余项见 (3)。照[上轮 §6](round-144-model.md) 以球面三范数控制绝对值势，以内球零阶控制全场，得
\[
       n\asymp\sqrt m/|y_m(R)|,\qquad
       N\asymp \|W\|_{L^2(B_5)}\asymp mH,\qquad nN\asymp1 .
\]
高阶远幅仍至多 \(C\sqrt m H/|h_m(R)|=O(1/m)\) 加声软高尾，因为新增的 \(T_l\) 只到 \(m+K\)，且由 (5) 有 \(\|U\|_{\mathcal C}\le3\)。故上轮 (2) 仍成立。非局部条件及完整幺正验证直接采用上轮 §7。外壁虚部迹由 (5) 非零，内壁虚迹零阶由 \(\delta_0 F_0\sim d_0 A_0 H\) 亦非零。

反向取外壁角权
\[
                 p_m(t)=(1-t^2)E_{m-4}(t).
\]
其一致范数有绝对界，次数是 \(m-2\)。因频带严格分离，\(\tau Z_*\) 和 \(b-b^{[3m]}\) 都与 \(p_m U\) 正交。故 (6)、(7) 和 \(\tau_0\to-1\) 给
\[
  \frac{\langle p_m T,b-\tau F\rangle}{A_0mH^2}
      =\langle p_m U_m^*,E_0\rangle+o(1)
                   \longrightarrow -\frac{1}{4\sqrt{4\pi}}.         \tag{16}
\]
这里 \(\|P U\|_2\le C A_0m^{-3/2}\)，配对该权的代价趋零，最后的常数只用乘 \(t\) 的两次递推。故该权读出 \(\asymp N^2/m\) 的绝对误差。此构造留下的问题是能否用不同的外迹消去 \(m-2\) 阶乃至更高阶的权、逐点声软条件，以及真实差室两实列的实现。

## 8　固定外迹时，任意调内荷都不能再多一阶

(16) 是直接测量构造出的荷。还能排除另一种补救。固定 §2 解出的 \(T\)，或任意满足 (5) 的 \(T/H\)（要求阶数至多 \(2m\)），保留 (2) 的球面传递关系，让内壁虚荷 \(F\) 在全部阶数任意变化。则在充分大 \(m\) 时，下面三个配对不能同时为零：

* 内外两壁各自的虚荷与虚迹无权配对；
* 外壁的虚荷与虚迹加权 \(E_{m-2}\) 的配对。

这里只需密度光滑，不对调节幅度作限制。因而在这个外迹类内，次数 \(m-3\) 是精确上限。

记 \(X=F/(mH)\)，\(\mathfrak d_l=-m\delta_l>0\) 对 \(l\ge1\)。若不用轴对称限制，可把 \(X_l\) 视为全角阶向量，\(X_0\) 是常数模系数。无权外配对及内配对依次给
\[
 \langle X,\tau U\rangle=\langle U,b/(mH)\rangle=-4\pi+o(1),
 \qquad
 d_m |X_0|^2=\sum_{l\ge1}\mathfrak d_l\|X_l\|^2+4\pi+o(1).          \tag{17}
\]
此处 \(d_m=m\delta_0\)，与 §4 一致。取 \(V_m=E_{m-2}U\)。将证
\[
 \langle V_m,b/(mH)\rangle=o(1),\qquad
 \limsup\frac{d_m\sum_{l\ge1}
            (\tau_l^2/\mathfrak d_l)\|(V_m)_l\|^2}
                  {|\tau_0(V_m)_0|^2}<1,\qquad
              |\tau_0(V_m)_0|\to 1/\sqrt{4\pi}.                    \tag{18}
\]
由所列第三个配对，\(\langle V_m,\tau X\rangle=o(1)\)。按阶分开零阶，余项用权 \(\mathfrak d_l\) 的 Cauchy 不等式和 (17)–(18)，得到
\[
        |\tau_0(V_m)_0 X_0|
            \le o(1)+c|\tau_0(V_m)_0 X_0|
\]
其中 \(c<1\) 固定。这与 (17) 中零阶系数有正下界矛盾。

**配对函数的两种角频率。** 由 (7b) 及 §6 中的赤道积分，
\[
 V_m=B_0+B_m^{\rm hi}+o_{L^2}(1),\qquad
 B_0=\frac4{\pi^2}t^2\sqrt{1-t^2},\qquad
 B_m^{\rm hi}=\frac2{\pi^2}t\sin((2m-1)\theta-\pi/2).
\]
乘法中用的是 \(\cos(\Phi_m-2\theta)\sin\Phi_m\)。两端无集中，因 \(E_{m-2}U_m^*\) 在 \(s\ge1/m\) 由 (7b) 一致有界，在 \(s<1/m\) 由同处 \(U_m^*=O(m^{-1/2})\) 的证明也一致有界，而 \(U-U_m^*\) 一致为 \(O(m^{-1/2})\)。

\(B_m^{\rm hi}\) 的平方质量集中在 \(l/m\to2\)。确实先在两极附近去掉任意小的固定帽，乘固定光滑截断，所得函数作用 \(\mathcal L_S-4m^2\) 后二范数为 \(O(m)\)，直接对角坐标求导即可。故在 \(|l/m-2|\ge\epsilon\) 的平方质量趋零，再将去掉的帽缩小。\(B_0\) 则为固定函数。于是 \(V_m\) 与 \(U_m^*\) 的内积趋零，由 §3 得 (18) 首式。积分给
\[
     \|B_0\|_2^2=\frac{128}{35\pi^3},\qquad
     \|B_m^{\rm hi}\|_2^2\to\frac8{3\pi^3},\qquad
     \langle B_0,E_0\rangle=\frac1{\sqrt{4\pi}}.
\]

**逆权。** 因 \(V_m\) 至多 \(3m\) 阶，只需 \(1\le l\le3m\)。由 Wronskian，
\[
 \frac{\tau_l^2}{\mathfrak d_l}
  =\left[m\int_r^R
         \frac{j_l(R)^2}{x^2 j_l(x)^2}\,dx\right]^{-1}
  \longrightarrow
   \left[\frac1{\pi^2}\int_0^2 e^{2c z/\pi}\,dz\right]^{-1}
                         \quad(l/m\to c).
\]
因为 \(j_l'/j_l=l/x+O(1)\) 在所用区间一致，代 \(x=R-z/m\) 即得，亦有统一界。因此 (18) 的中间比值极限是
\[
 \frac{512}{35\pi^2}-1
         +\frac{32}{3\pi^2}\,\frac{8}{\pi(e^{8/\pi}-1)}
                  <1 .
\]
这里第一项扣掉常数模，第二带用 \(c=2\)；不等式只需 \(3<\pi<22/7\) 和 \(e^{5/2}>12\)。此论证不涉及权阶更高时改变外迹的可能性。

