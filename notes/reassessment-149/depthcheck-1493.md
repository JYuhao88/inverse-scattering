# 第 1493 轮　首层三次相容式与旋转真件的任意开片排除

[1403 首层](depth-1403.md) · [下测试流线](rough-1403.md) · [内层接触定理](contact-1403.md) · [旋转全壁和水平射线](meridian-1493.md)

**纸笔候选，需独立复核。** 完整沿用 1403 连续深度稿的三项条件及量词。固定同一个连续正 H，每个先固定的 \(\epsilon\) 先取内层极限，再沿一列 \(\epsilon\downarrow0\)。以下计算曲率修正并说明如何越过主方向退化。在固定连通解析旋转真壁、入射沿旋转轴时得到加强，**任一非空开片的任意连续正 H** 都不容许上述构造。允许子午闭曲线、压力零点和非轴对称 H。未从单个精确异对推出这些两层极限。

## 一　一般开片的三次式

在普通点 p 转**常**相使 \(q=q_1+iq_2,\ q_1(p)>0,\ q_2(p)=0\)。在 p 记
\[
 S=d\nu,\quad A=\operatorname{tr} S,\quad
 g=\nabla_\Gamma q_2/q_1,\quad T=\nabla_\Gamma^2 q_2/q_1,\quad
 \tau=g/|g|,\quad \sigma\perp\tau,\ |\sigma|=1 .
\]
S 在球的外法向下为正。g、T 在普通片上是解析张量，等于 \(\Im(\bar q\nabla q)/|q|^2,\ \Im(\bar q\nabla^2 q)/|q|^2\)。若 v 是 \(V=\log H\) 任一光滑下测试，\(w=\nabla_\Gamma v(p)\)，则
\[
\begin{split}
 6g\cdot w&=2T_{\sigma\sigma}-T_{\tau\tau},\\
 12g\cdot S w&=-2 S:T-2\nabla_\Gamma A\cdot g+
                S_{\sigma\sigma}(4T_{\sigma\sigma}+T_{\tau\tau}).    \tag{1}
\end{split}
\]
特别在 \(S\tau=\kappa\tau,\ S\sigma=\ell\sigma\) 的每一点，包括脐点，
\[
                 (4\kappa-2\ell)T_{\sigma\sigma}
                 -\ell T_{\tau\tau}+2\nabla_\Gamma A\cdot g=0 .       \tag{2}
\]

**场侧。** 令 h 为有号法距，外正，\(W=W_1+iW_2\) 为固定真场按同一常相旋转后的解析延拓。拉回平行面算子，
\[
 W_{hh}+A(h)W_h+\Delta_h W+k^2W=0,\qquad
  \dot\Delta_0 f=-2S:\nabla^2_\Gamma f-\nabla_\Gamma A\cdot\nabla_\Gamma f .
\]
末式用度量一阶变分 \(2S\)、面积变分 A 和 \(\operatorname{div}S=\nabla A\)。有 \(W_{hh}(0)=-Aq\)，而在 p
\[
 \frac{W_{2,hhh}}{q_1}=-\operatorname{tr}T,\qquad
 \frac{W_{2,hhhh}}{q_1}=2A\operatorname{tr}T+4S:T+4\nabla A\cdot g .
\]
二次微分后留下
\(-A W_{2,hhh}+\Delta_\Gamma(A q_2)-2\dot\Delta_0 q_2\)，其余均含 \(q_2(p)=0\)。除以 \(W_1=h q_1(1-Ah/2+O(h^2))\)，故
\[
 b(p+h\nu)=W_2/W_1
       =-\tfrac16 h^2\operatorname{tr}T
                    +\tfrac16 h^3(S:T+\nabla A\cdot g)+O(h^4).      \tag{3}
\]
这里 \(A\operatorname{tr}T\) 完全抵消。

**接触侧。** 写 \(a=\epsilon H(p)\)，\(y=p-a\nu\)。按 [1403 第二节](depth-1403.md)，测试图 \(p'-\epsilon e^{v(p')}\nu(p')\) 的外法 n 满足
\[
 n=\frac{\nu+a(I-aS)^{-1}w}{|\nu+a(I-aS)^{-1}w|}.
\]
有实单位 \(\theta\perp n\)，使 \(Z=y+t(n+i\theta)\in\Gamma_{\mathbb C}\)，
\(\beta(Z)=b(y),\ \beta=q_2/q_1\)。P 表示正交切投影，原点取 p。由旧稿虚部估计，\(g\cdot P\theta=O(a^2)\)，故取共轭调整符号后 \(P\theta=\sigma+O(a^2)\)，\(\nu\cdot\theta=-a w_\sigma+O(a^2)\)。壁图二次项为 \(-S[x,x]/2\)，代入得
\[
 t=a+a^2(S_{\sigma\sigma}/2+iw_\sigma)+O(a^3).
\]
设 \(PZ=X+iY\)。只需
\[
 \begin{split}
 g\cdot X&=a^2 g\cdot w+
        a^3(g\cdot S w+S_{\sigma\sigma}g\cdot w/2)+O(a^4),\\
 Y&=a\sigma+a^2 S_{\sigma\sigma}\sigma/2+O(a^3),\qquad X=O(a^2).
 \end{split}
\]
因 \(\Im t\cdot g\cdot P\theta=O(a^4)\)。在此图中原点的内蕴 Hessian 就是坐标二导，\(\beta_{\sigma\sigma}=T_{\sigma\sigma}\)。纯虚主位移的三次项没有实部贡献。故
\[
 \Re\beta(Z)=a^2(g\cdot w-T_{\sigma\sigma}/2)
 +a^3(g\cdot S w+S_{\sigma\sigma}(g\cdot w-T_{\sigma\sigma})/2)+O(a^4).
\]
以 (3) 取 \(h=-a\)，逐次比较即得 (1)。同一个下测试对所有充分小而构造成立的深度有效，不对粗糙逐级包络减去一个未知精度的一阶余式。

## 二　连续 H 和退化方向

设 (1) 右侧除以左边数字后依次为 F、G。若 \(Sg=\kappa g\) 在 p，仅需在局部坐标小闭盘上极小化 \(V(x)+|x-p|^2/\delta\)。内点 \(x_\delta\to p\)，且 \(|x_\delta-p|^2/\delta\to0\)，由连续性即得。用相应下测试在 \(x_\delta\) 将第二式减去固定 \(\kappa\) 乘第一式（均已去数字）。向量 \(Sg-\kappa g\) 为 \(O(|x_\delta-p|)\)，乘测试梯度仍趋零，得 \(G(p)=\kappa F(p)\)，展开即 (2)。不必假设 p 有下支撑或将主方向条件延至邻点。

还有一个正则性结论。在连通普通片上，若 \(g,Sg\) 不恒共线，则 V 实解析，(1) 处处以经典意义成立。取解析流盒使 \(g=\partial_s\)，如 [1403 流线积分](rough-1403.md)，得 \(V(s,t)=P(s,t)+C(t)\)，其中 P 是 F 沿 s 的解析原函数，C 连续。写 \(Sg=\alpha\partial_s+\gamma\partial_t\)，则 C 的每份光滑下测试 \(\phi\) 都有
\[
              \gamma(s,t)\phi'(t)=G(s,t)-(Sg)P(s,t)
\]
对同一 t 的所有 s 成立，因为 \(P+\phi\) 本身就是下测试。若 \(\gamma\) 不恒零，固定 \(s_*\) 使 \(\gamma(s_*,\cdot)\) 非恒零。零点孤立，删去后 C 的导数由同一流线论证等于右侧除 \(\gamma\)。该商仅可能有整阶极点，任何真极点的原函数从单侧即不可能连续，故奇性可去。再由 C 连续，局部就是同一解析原函数加常数。若两方向处处平行，只有沿 g 的积分等式和 (2)，不推出横向可微。

## 三　旋转壁任意一片的子午恒等式

取 [旋转稿](meridian-1493.md) 的解析旋转真件和轴向入射。用弧长 s 记 \(\rho>0\) 子午曲线 \(p=(\rho,z)\)，单位切向 \(T_0=p'\)，\(\nu'=\kappa T_0,\ \ell=\nu_\rho/\rho\)。令
\[
       J=\Im(\bar q q'),\qquad
       L=\tfrac16(2\rho'/\rho-J'/J).
\]
J 不恒零，否则某实投影有零 Cauchy 数据而沿外域延拓至无穷与纯束矛盾。故任意开片都含普通点。在普通点 \(g=(J/|q|^2)T_0\)，\(T_{\tau\tau}/(g\cdot T_0)=J'/J,\ T_{\sigma\sigma}/(g\cdot T_0)=\rho'/\rho\)。由 (1) 下测试的子午导数必为 L，而 (2) 结合 \(\ell'=(\kappa-\ell)\rho'/\rho\) 得
\[
             \ell J'=(2\ell\rho'/\rho+6\ell'+2\kappa')J.            \tag{4}
\]
两侧解析，延至整条 \(\rho>0\) 子午曲线。特别 J 的零点只能在 \(\ell=0\)。

若子午曲线碰轴，按 \(\rho\) 写端点精确图形为 \(z=z_0+c\rho^j+O(\rho^{j+2})\)，j 偶且至少二，c 非零。若恒为平面则解析延拓与紧闭曲面矛盾。于是 \(\ell\) 恰 \(j-2\) 阶，\(\kappa/\ell\to j-1\)，由 (4)
\[
               \operatorname{ord}_0 J=2+(6+2(j-1))(j-2)=2j^2-6.
\]
计算可在邻近开弧先除以 \(\ell J\)，再乘 \(\rho/\rho'\) 取极限。q 关于穿轴有号弧长偶解析，J 为奇解析，矛盾。

下面设子午曲线为闭圆。任一普通点的一份下测试，仍有第一节的接触 Z。写 \(h=-a\)，\(y=p+h\nu=(\rho_y,z_y)\)，选该点方位角为零。把 Z 的复笛氏坐标写成 \((X,Y,Z_3)\)。旋转解析延拓使
\[
                 (\sqrt{X^2+Y^2},Z_3)=(\rho_*,z_*)=p(s_*)
\]
其中 \(s_*\) 近 s，先允许为复。因 \(\beta(s_*)=b(y)\) 实，且 \(\beta'(s)\ne0\)，局部解析逆使 \(s_*\) 为实。由复双线性零锥 \((Z-y)^2=0\) 得
\[
 D=X-\rho_y=\frac{\rho_*^2-\rho_y^2+(z_*-z_y)^2}{2\rho_y},
 \qquad E=z_*-z_y,\qquad Y^2=-(D^2+E^2).
\]
于是 \(\Re(Z-y)\) 在子午面，\(\Im(Z-y)\) 沿纬向。由于 \(n=\Re((Z-y)/t)\)，n 的子午投影平行于 \((D,E)\)。另一方面该投影平行于 \((1+h\kappa)\nu-hL T_0\)。这里无论下测试的方位导数是多少都成立，**不必选择沿纬圈极小的方位**。

由此得到两条纯子午式
\[
\begin{split}
  G(s_*,s,h)&=(1+h\kappa)(D,E)\cdot T_0+hL(D,E)\cdot\nu=0,\\
     &\Im\{\overline{q(s_*)} W(p(s)+h\nu(s))\}=0.                  \tag{5}
\end{split}
\]
在 \(s_*=s,\ h=0\) 有 \(G=0,\ \partial_{s_*}G=1\)，第一行给唯一实解析芽 \(s_*(s,h)\)。第二行沿 \(h=-\epsilon H(p)\to0\) 成立，所以作为 h 的解析芽恒零。

代入隐根后，第二行每个 h 的 Taylor 系数是 s 的亚纯函数，至多在 \(J=0\) 有有限阶极点。逐级求导只需除以 \(\partial_{s_*}G|_{h=0}=1\)，其余由 L、\(\rho^{-1}\) 和解析数据给出。即使某点没有下测试，第二节的极小化使有下测试的点在开片稠密。因此各系数先在开片的普通弧上为零，再乘去有限分母，沿整圆解析延拓为零。结论是 (5) 作为局部 h 恒等式在**每个** \(J\ne0\) 的点成立。并未延拓 H 或外层材料。

## 四　J 的零点经约去单零后仍为普通方向

取 \(J(s_0)=0\)，在 \(s=s_0+x\) 转常相，令
\[
 q_1=c x^d+O(x^{d+1}),\qquad q_2=c' x^{d+m}+O(x^{d+m+1}),
 \quad cc'\ne0,\ d\ge0,\ m\ge1.
\]
m 有限因 J 不恒零。于是 \(N=2d+m-1=\operatorname{ord}_{s_0}J>0\)，\(L=-N/(6x)+O(1)\)。在 (5) 取
\[
                    h=\lambda x,\qquad s_*=s_0+x u .
\]
因 \((D,E)=x[(u-1)T_0-\lambda\nu]+O(x^2)\)，\(G/x\) 是 \((x,\lambda,u)\) 在 \((0,0,1)\) 附近解析的函数，首项
\[
                        u-1+N\lambda^2/6 .
\]
故有解析 \(u(x,\lambda)\)，\(u(0,\lambda)=1-N\lambda^2/6\)。固定小非零 x，\(\lambda=0\) 时取的根就是原来的 \(s_*=s\)，因此 (5) 第二式作为 \(\lambda\) 恒等式在此统一小盒成立。没有假设原来 h 的隐根盘在压力零点附近一致。

在 \((x,h)\) 坐标，轴对称方程最高阶部分于原点为平面 Laplace。给定壁值零、法导首项 \(c x^d\) 时，场首项恰为 \(c\Im(x+i h)^{d+1}/(d+1)\)。由各阶最低齐次项调和及平面零 Cauchy 数据的唯一性即知。第二列用 \(d+m,c'\)。记 \(P_j(\lambda)=\Im(1+i\lambda)^j/j\)，比较 (5) 中 \(x^{2d+m+1}\) 系数，除去 \(cc' u(0,\lambda)^d\) 得多项式恒等式
\[
              P_{d+m+1}(\lambda)
                 =(1-N\lambda^2/6)^m P_{d+1}(\lambda).               \tag{6}
\]
若 \(m\ge2\)，右边次数至少 \(2m+d\)，左边至多 \(d+m+1\)，矛盾。若 \(m=1\)，则 \(d\ge1\)。若 \(d\ge2\)，取 \(\lambda=\tan(\pi/(d+1))\)，右边为零，左边非零。故唯一可能为
\[
                          d=1,\qquad m=1,\qquad N=2 .
\]
该组确通过 (6)。真压力在每个 J 零点都有一阶公共实参数因子，约去后压力射影方向仍为解析局部微分同胚。于是整条子午圆的
\(\mathcal Q=[\Re q:\Im q]\) 按此约去后构成到 \(\mathbb{RP}^1\) 的有限覆盖。这里不要求 q 本身处处非零。

## 五　水平最远射线

取子午线上最大半径点 \(p_0=(\rho_0,z_0)\)，有 \(\nu=e_\rho,\ T_0=\sigma e_z,\ \sigma=\pm1\)。由 (4) 此处 \(J\ne0\)，因 \(\ell=1/\rho_0\)。所以 (5) 在此是有效的 h 恒等式，即使原来只给了另一张很小的开片。第一式成为
\[
 \sigma hL\{\rho_*^2+(z_*-z_0)^2-(\rho_0+h)^2\}
       +2(\rho_0+h)(1+h\kappa)(z_*-z_0)=0 .                         \tag{7}
\]
沿 \(p_0+h e_\rho,\ h\ge0\) 的 W 给一条实解析射影路径，孤立零点按共同实参数幂约去。路径起值为 \(\mathcal Q(s_0)\)，此处 \(p(s_0)=p_0\)。按上节的覆盖提升到子午圆，初段由 (5) 及局部唯一性就是 \(s_*(h)\)。取提升点的 \((\rho_*,z_*)\) 代入 (7)，解析性使其沿整条射线成立。除以 \(h^3\) 令 h 趋无穷，子午圆有界给 \(L=0\)。于是初段 \(z_*=z_0\)，由 \(z'(s_0)=\sigma\) 得 \(s_*=s_0\)，射影相位恒定。

这违反 [旋转稿第三节](meridian-1493.md) 的水平射线判别。具体地，实射线上入射为不变的非零常数，散射项为 \(e^{ikR}F(1/R)/R\)，F 在零全纯，R 为柱半径。恒相只能是入射所在的实直线，若 F 有首个非零 Taylor 系数，用相差四分之一周期的两列远距离即矛盾。故 F 恒零，解析延至壁上与总场零值矛盾。证毕。

本结论依赖 1403 的内层接触定理和旋转对称的真实纯束，不适用于把首层当作自由有效势的任意逼近。虽只要求一片，H 仍须对所考察的全部 \(\epsilon\) 固定。

## 六　不要求旋转的主方向分支

若连通解析真壁上 \(g,Sg\) 在任一普通开片恒共线，且某个非空开片有上述实现（两片可以不同），则**每个 q 非零的压力相位临界点都必须有零高斯曲率**。这里不要求临界点在给定开片内。特别在处处非零高斯曲率且 q 无零、相位有实提升时，主方向分支已全排除。一般解析外件的非共线判别见 [三阶旋度稿](curl-1493.md)。

事实上 \(\det(J_0,SJ_0)\) 全壁解析，其中 \(J_0=\Im(\bar q\nabla q)\)，故在一片恒零后全壁恒零。用 \(J_0\) 和 \(\Im(\bar q\nabla^2 q)\) 代 g、T，把 \(\tau\otimes\tau,\sigma\otimes\sigma\) 及 \(\kappa,\ell\) 都按 \(J_0\) 的正交投影写出，乘去 \(|J_0|^2\) 的足够高次，(2) 也从实现片的普通点开集解析延拓到全壁，再在全部普通点还原。任一开片确有普通点，否则某一实相的 Cauchy 数据在开片为零，和纯束矛盾。

在所述临界点取相位的局部实解析提升，设减常数后的齐次首项为 \(P_m,\ m\ge2\)。沿每条 \(\nabla P_m(e)\ne0\) 的射线趋于该点，\(g\) 首项为 \(\nabla P_m\)，T 首项为 \(\nabla^2P_m\)，\(\nabla A\cdot g\) 高一阶。设该点的 S 可逆。如果 S 两根不同，\(\nabla P_m\) 只能在两条固定特征直线上取值。两个方向分量的多项式乘积恒零，故其中一个恒零。于是 \(P_m\) 是单一特征坐标的幂乘非零常数，(2) 首项只剩另一非零主曲率乘其对应沿梯度的二导，矛盾。若 S 为非零标量，(2) 首项化成
\(2(P_m)_{\sigma\sigma}=(P_m)_{\tau\tau}\)
在所有普通射线上成立，违反 [1403 第四节](depth-1403.md) 的齐次多项式排除。这个论证也覆盖非零主曲率的鞍点，不依赖 H 在临界点附近有定义。

**交叉核对。** [独立子午推导](localfront-1493.md) 式 (7) 乘二并代入 L 与本文 (4) 完全相同。该稿的实子午位移参数消去后给本文 (5) 首行，其零点处的多项式检验及水平射线论证亦一致。
