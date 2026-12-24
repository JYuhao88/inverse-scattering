# 第 1482 轮　单行真实入射恒等式、光学与压力矩仍不能控制 Hessian 配对

[整解与乘积](product-1297.md) · [四相界](holder-1317.md) · [平移矩](finite-518.md) · [临界曲率](innerlog-1480.md)

**纸笔反模型，待独立复核。** K 固定为闭单位球，k 为一个固定正数，\(d=e_3\)。能令一对球面实密度满足单束的一行完整单层等式、光学定理、一阶实复合力及二阶实通量，并通过 [1317](holder-1317.md) 的压力方向、局部积分和二次角差估计，仍使 [1297](product-1297.md) 的横向 Hessian 配对除以 ab 发散。K 在所有边点每个 \(0<r\le1\) 内都有半径 \(r/2\) 的内球，容量和体积密度均无损。

这些密度在**指定纯束下不是真压力**。第七节把同一构造的极高奇阶补齐，可使密度成为指定方向的唯一原子加光滑 Herglotz 修正下的真球压，且在两侧 \(c\log N/N\) 的薄层内有真实四相能量。仍缺少纯束互补的单层等式、完整内侧室模与由其给出的逐尺度真实能量。特别不能用本稿反驳对实际同测异对的几何无关界。反查的目的是判别单靠已经压缩出的读数够不够。

## 一　保留的各式

写 \(\Gamma=\partial K\)，\(\nu(x)=x\)，dS 及 \(d\omega\) 均用通常面积。\(S=R+iJ\) 表示核为 \(e^{ik|x-y|}/(4\pi |x-y|)\) 的单层，R、J 为两实核。写
\[
 q=\mu+i\chi,\quad A(\omega)=-\widehat q(k\omega)/(4\pi),\quad
 F(x)=\cos(kd\cdot x)+J\chi(x),\qquad
 J\chi(x)=\frac{k}{16\pi^2}\int e^{ik\omega\cdot x}\widehat\chi(k\omega)d\omega .
\]
帽为负号 Fourier 变换，面密度按面荷。取 [1317](holder-1317.md) 的 \(1/2<\beta<1\)，以下任意固定这样的 \(\beta\) 均可。沿四的倍数 N 趋无穷，有 \(a\to0,\ b\to\infty,\ ab\asymp N^\beta\)。精确有
\[
                   F=R\mu\quad\text{在整个 } K .                        \tag{1}
\]
特别 \(F\) 是实整解。若以 \(p=e^{ikd\cdot x}\) 为指定平面波，(1) 正是 \(\Re(p-Sq)=0\) 于 K。
记 \(T=\int |A|^2,\ M=\int\omega |A|^2,\ C_A=\int\omega\omega^t |A|^2\)。则
\[
 \begin{split}
 kT&=4\pi\Im A(d),\\
 \int_\Gamma \nu q^2&=-8\pi ik d A(-d),\qquad
 \int_\Gamma \nu |q|^2=2k^2(M-Td),\\
 \int_\Gamma\operatorname{sym}[\nu\otimes\Im(\bar q\nabla_\Gamma q)]
                  &=k^3(C_A-Tdd^t).                                    \tag{2}
 \end{split}
\]
\(\operatorname{sym}\) 取对称平均。这里是 [518 第七节](finite-518.md) 的物理压力等式恢复 k 后的常数。由 (1) 有 \(\|F\|_{L^\infty(K)}\le C a\)，还有
\[
  \|\mu\|_\infty\le C a,\quad
  \|\chi\|_\infty\le C b N^{-\beta},\quad
  \|q\|_{C^{0,\beta}(\Gamma)}\le C b .                                  \tag{3}
\]
两测度都有 [1297](product-1297.md) 的相应 Newton 界，甚至可用非负紧支函数 \(m_a,m_b\) 做该文的分布上界。对任意横向单位 e，
\[
    \boxed{\quad \int_\Gamma\chi(-\partial_{ee}F)
       =\frac{k^3}{16\pi^2}\int(\omega\cdot e)^2|\widehat\chi(k\omega)|^2d\omega
       \sim\pi k N,\qquad k^3 e^t C_A e\sim\pi kN. \quad}                  \tag{4}
\]
因而即使 (1) 至 (3) 全部精确保留，仍不能把 (4) 上界为 \(C ab\)。

## 二　取球面系数

记 \(j_l,y_l\) 为球 Bessel 和球 Neumann 函数，以下无自变量表示取在 k，令
\[
          s_l=-k j_l y_l,\qquad r_l=k j_l^2/s_l .
\]
在单位球面 R、J 对 \(P_l(d\cdot x)\) 的乘子为 \(s_l,k j_l^2\)。这是内径解 \(j_l(kr)\) 与外出射解 \(j_l(kr)+i y_l(kr)\) 连续、法导外减内为负密度的结果，由 Wronskian \(j_l y_l'-j_l' y_l=k^{-2}\) 直接算得。球面 Fourier 乘子为 \(4\pi(-i)^l j_l\)，由 Rodrigues 公式分部积分即可。固定 k 时
\[
 s_l\sim(2l+1)^{-1},\qquad j_l\sim k^l/(2l+1)!!,\qquad
                    j_{l+1}/j_l\sim k/(2l+3).
\]
例如在 \(j_l\) 的幂级数中，相邻项绝对比 \(k^2/[2m(2l+2m+1)]\)，\(m\ge1\)。对 \(y_l=(-1)^{l+1}j_{-l-1}\) 同理，分母取绝对值后对全部 \(m\ge1\) 至少 \(c l\)，给 \(y_l\sim-(2l-1)!!/k^{l+1}\)。

选 \(k>\pi\)，使所有 \(j_l,y_l\ne0\) 且
\[
       D_0=\frac{4\pi r_1}{3k}(-1/j_0+2/j_2)+4\pi k j_1\ne0 .           \tag{5}
\]
可取略大于 \(\pi\)，第一项在 \(\pi\) 有真极点，排除可数个离散零点即可。写 \(j=j_N>0\)。对各个函数用 \(P_l\) 展开的系数记下标 l。写 \(p_l\) 为球面余弦入射的实系数，偶阶 \(p_l=(2l+1)i^l j_l\)，奇阶零。任何一行给定 \(\chi_l\) 或 \(\mu_l\)，另一列总由
\[
              s_l\mu_l=p_l+k j_l^2\chi_l                               \tag{6}
\]
恢复，故 (1) 成立，因实单层及 F 在球内齐次、无 Dirichlet 根。

先记偶数阶 \(B_l=-p_l/(k j_l^2),\ B=B_N\sim-2N/(k j)\)。取四个有界实参数 \(t,s,u,v\)，按下表赋值，N 充分大。

* 偶阶 \(0\le l\le N\) 先取 \(\chi_l=B_l\)，即 \(\mu_l=0\)。
* 令 \(\chi_{N+2}=-B\)，记 \(D=\mu_{N+2}\)。由 (6)，\(D\sim-k^2 j\)。更高偶阶令 \(\chi_l=0\)。
* 覆盖先前的三行，使 \(\mu_N=tD,\ \mu_{N-2}=sD,\ \mu_{N-4}=-(s+t+1)D\)，相应 \(\chi_l=B_l+\mu_l/r_l\)。
* 奇阶令 \(\chi_{N-1}=u N^2j,\ \chi_1=v N^5 j^2\)，其余 \(\chi_l=0\)。奇阶 \(\mu_l=r_l\chi_l\)。

这里 \(a=C_* j/\sqrt N,\ b=C_* N^{\beta+1/2}/j\)，最后选固定大 \(C_*\)。以下渐近在参数的任一固定紧盒一致，包含各参数的一阶导，因待估量皆为次数至多二的多项式，一致估计可在稍大盒作有限点插值。

## 三　极点峰、差角和整解

\(\sum_{l\le N-2,\ l\ {\rm even}}|B_l|=O(|B|N^{-2})\)，三个覆盖改变量分别至多 \(C|B|N^{-2},C|B|N^{-6},C|B|N^{-10}\)。高尾 \(\sum_{l>N+2}|\mu_l|=O(j/N^2)\)，且多乘 l 后至多 \(C j/N\)。这些均由相邻两级的阶乘比，先对足够高阶取统一的 \(C/l^2\) 界并将低阶有限部分另计。奇阶 \(\mu_{N-1}=O(N^5 j^3)\)，\(\mu_1=O(N^5j^2)\)。两份密度的主项因此是
\[
  B(P_N-P_{N+2}),\qquad
  D\big[P_{N+2}+tP_N+sP_{N-2}-(s+t+1)P_{N-4}\big]
\]
分别对应 \(\chi,\mu\)。两个括号的系数和均为零。对 \(l=N+O(1)\)，有
\[
     \|P_l-P_{l+2}\|_\infty\le C/\sqrt N,\qquad
     \|\nabla_\Gamma(P_l-P_{l+2})\|_\infty\le C\sqrt N .                \tag{7}
\]
确实以余纬 \(\theta\) 写 \(Z=\cos\theta+i\sin\theta\cos w\)，\(P_l=\int_0^\pi Z^l\,dw/\pi\)（对几何级数积分得 Legendre 生成函数）。利用 \(|1-Z^2|\le C\sin\theta\)，\(\int |Z|^{l-1}dw\le C/(1+\sqrt N\sin\theta)\)，微分一次同得第二式。余项用 \(\|P_l\|_\infty\le1,\ \|\nabla_\Gamma P_l\|_\infty\le l\) 即可。故 (3) 成立，且 \(\|\nabla_\Gamma q\|_\infty\le C b N^{1-\beta}\)。

固定球面上 (3) 直接蕴含 [1317 式 (1)](holder-1317.md) 的数值界，右侧 M 用 \(C b\)，参考半径取固定正数。每个单位实投影如在半径 r 的球片上变号，两号的上确界均至多 \(C b r^\beta\)，局部面积至多 \(C r^2\)，不变号时乘积为零。又
\[
 |q(x)||q(y)|-\Re(\overline{q(x)}q(y))
                    \le |q(x)-q(y)|^2/2\le C b^2 |x-y|^{2\beta}.
\]
所以该文 (11) 的二阶核界连对数都无需。这里给出的是固定参考尺度以下所有 r 的读数，并未构造产生这些读数的两侧四份正部能量。

球面上 \(1/|x-y|\) 对 y 积分一致有界，给所需 Newton 界。若 \(\phi>0\) 为单位球二范数归一首模，补零后
\[
   (\Delta+k^2)\phi=(k^2-\pi^2)\phi+|\partial_\nu\phi|dS .
\]
法导模为正常数，故 \(m_a=a\phi,\ m_b=b\phi\) 在 \(C_*\) 足够大时同时支配两相荷的绝对值（指上式左端作用于 m）。这里只保留测度不等式。

## 四　光学与二阶矩

令 \(w=d\cdot\omega\)。由 Fourier 乘子及系数表
\[
 A=\frac{i}{k}\sum_{0\le l\le N,\ l\ {\rm even}}(2l+1)P_l(w)+O(N^{-1})
    =\frac{i}{k}P_{N+1}'(w)+O(N^{-1}).                                  \tag{8}
\]
误差在整球一致，尤其 \(j_{N+2}B=O(N^{-1})\)；只用 \(-i\widehat\chi/(4\pi)\) 也有同式。故 \(T\sim 2\pi N^2/k^2,\ M=o(N^2)\)，且 \(\Im A(\pm d)\sim N^2/(2k)\)。对 \(e\perp d\)，由
\[
     \int(\omega\cdot e)^2 P_{N+1}'(w)^2d\omega
          =\pi\int_{-1}^1 (1-w^2)P_{N+1}'(w)^2dw
          =\frac{2\pi(N+1)(N+2)}{2N+3}
\]
和横导消去余弦即得 (4)。

为使光学**精确**成立，令 \(\mathcal O=kT-4\pi\Im A(d)\)。含奇阶时要保留
\(\widehat\mu(kd)\) 的虚部，即 \(-\int\mu\sin(kd\cdot x)\)。完整式为
\[
 \mathcal O=4\pi\sum_l
         \frac{s_l\mu_l\chi_l+k j_l^2\mu_l^2}{2l+1}
                    -\int_\Gamma\mu\sin(kd\cdot x)\,dS .
\]
混合辐射项在整球因实密度的共轭反足性而消失。奇阶的所有贡献及 \(\mu J\mu\) 以任意 N 负幂计均可忽略。因此
\[
       \frac{\mathcal O}{4\pi B D s_N/(2N+1)}
                                = t-1+o(1),                             \tag{9}
\]
仅 N 和 \(N+2\) 两阶主导，分母 \(\sim 2\pi k/N\)。

再记 W 为 (2) 末行左端。两端都绕 d 不变且迹为零，故只需考察一个 \(W_{ee}\)。有
\[
 \begin{split}
 W_{ee}&=\sum_l J_{l,l+2}(\mu_l\chi_{l+2}-\mu_{l+2}\chi_l),\\
 J_{l,m}&=-\pi\int_{-1}^1 w(1-w^2)(P_lP_m'-P_mP_l')\,dw\\
        &=-\frac{\pi}{2}(m(m+1)-l(l+1))\int_{-1}^1 w^2P_lP_m\,dw .
 \end{split}
\]
第一步用 \(\nu_e \partial_{e_T}P_m=-w \nu_e^2 P_m'\)，第二步用 Legendre 方程。故不同阶仅相差二的有贡献，且
\(\int w^2 P_l P_{l+2}=2(l+1)(l+2)/[(2l+1)(2l+3)(2l+5)]\)，于是 \(J_{l,l+2}\to-\pi/2\)。系数表中 \(l=N-2,N\) 给主项
\[
       W_{ee}=-\tfrac{\pi}{2}BD(s-t-1)+o(N),\qquad
       \frac{W_{ee}-k^3 e^t C_A e}{\pi kN}=t-s+o(1),                    \tag{10}
\]
因 \(BD\sim2kN\)。故二阶矩也可用有界参数校准。

## 五　两个奇阶和一阶全配平

所有向量均沿 d。先有自动式
\[
 \int_\Gamma \nu\mu^2
   = 2\int_\Gamma \mu\nabla F
   = -2k d\int_\Gamma \mu\sin(kd\cdot x)+k^2 M.                        \tag{11}
\]
确实由 (1) 内侧梯度的半跳和实核梯度的反对称，第一式成立。第二式中 \(2\int \mu\nabla J\chi\) 用其球面积分即 \(k^2 M\)。一旦光学成立，(11) 等于
\(k^2(M-Td)+4\pi k d\Im A(-d)\)，由两反足点幅值相减即得。因此只须令
\[
 \begin{split}
  \mathcal B &=\int_\Gamma (\nu\cdot d)\chi^2
           - k^2(d\cdot M-T)+4\pi k\Im A(-d)=0 ,\\
  \mathcal C &=\int_\Gamma (\nu\cdot d)\mu\chi+4\pi k\Re A(-d)=0 .
 \end{split}
\]
用
\(\int_\Gamma(\nu\cdot d)P_lP_{l+1}=4\pi(l+1)/[(2l+1)(2l+3)]\sim\pi/l\)
及其它非相邻项为零，得
\[
         \frac{\mathcal B}{4\pi N^2}=1-u/k+o(1) .                        \tag{12}
\]
这里首项来自 \(2(\pi/N)\chi_{N-1}B\sim-4\pi u N^2/k\) 的量级，\(N-2\) 处的 \(\chi\) 比 B 小两个 N 次幂。

另有
\[
        \frac{\mathcal C}{N^5 j^2}
                   =-\frac{16\pi}{k^2}u + D_0 v + o(1).                \tag{13}
\]
高阶主项是
\((\pi/N)\mu_{N-1}B\)，因
\(r_{N-1}\sim(8/k)N^3 j^2\)，给 u 项。低阶 \(\mu_1\) 与 \(\chi_0,\chi_2\) 的积分给
\(4\pi r_1(\!-1/j_0+2/j_2)v/(3k)\) 乘归一因子。又
\[
          4\pi k\Re A(-d)
            =-k\int_\Gamma(\mu\cos(kd\cdot x)-\chi\sin(kd\cdot x))\,dS.
\]
其偶阶 \(\mu\) 至多 \(O(N^4 j^2)\)，最大阶乘比来自 \(N-4\) 与 N。奇阶 \(\chi_{N-1}\) 的贡献至多 \(O(N^3 j^2)\)，故只留 \(4\pi k j_1 v\) 乘归一因子，即 (5) 的剩余项。

方程 (9)(10)(12)(13) 归一后的左端在每一固定参数盒中 \(C^1\) 收敛到非退化仿射映射，其唯一零点为 \(t=s=1,\ u=k,\ v=16\pi/(kD_0)\)。在该点的固定闭小球上用极限线性部作逆乘子的一步固定点映射，大 N 时映入自身且为压缩，故四式有同时真零点，参数趋上述值。这给完整的 (2)，不是各自渐近地通过。

## 六　哪一步必然失败

若真为球面的纯束压力，还须有
\[
        \sin(kd\cdot x)=J\mu+R\chi\qquad(x\in K).
\]
这在球面 N 阶即失败。左边该阶为零，右边 \(k j_N^2\mu_N+s_N\chi_N\) 的模长 \(\sim 1/(k j)\)。所以本例完全不主张球的纯束双场有这些压力，也没有证明在实际异对中四相能量给不出更强结论。它区分了能在单行、全尺度容量厚度和压力矩上通过的高阶响应，及必须额外使用的互补行或室内真实相。如果一个估计还用了固定大尺度的局部真实 \(L^2\) 质量和全部正部之间的联合关系，不能以此例否决。

## 七　保留原子，使之成为混束真球压，且在薄层保持真实能量

上述第二节仅作如下改动。对所有奇数 \(l>2N\)，令
\[
      \chi_l=\frac{(2l+1)i^{l-1}j_l}{s_l},\qquad \mu_l=r_l\chi_l .
\]
这保持 (6)，且对球面正弦入射逐个准确满足高奇阶
\((R\chi)_l=(\sin(kd\cdot x))_l\)。对任意固定 m，在这些阶上
\[
        \sum_{l>2N,\ l\ {\rm odd}} l^m(|\mu_l|+|\chi_l|)
                          \le C_m N^{m+2}|j_{2N+1}|
                          \le C_m e^{-cN}j^2 .                          \tag{14}
\]
因 \(j_{2N+1}/j_N^2=\exp(-2N\log 2+O(\log N))\)。所有归一残差的极限不变。具体地，(9)(10)(12) 的改变量即使用 \(\|q\|_{C^1}\le C N^C/j\) 乘 (14) 也可忽略。(13) 分母更小，但 \(\nu\cdot d\) 只耦合相邻阶，新增的奇阶与 \(l\le N+2\) 的偶阶不发生作用。相邻的高偶阶只有 \(\mu_l\)，至多 \(C N^2|j_{2N}|\)，远幅线性项亦由 (14) 足以控制。故重新用第五节的四个参数同时调到精确零。以下用同一记号表示这组改后的密度。

在球内 \(R\chi-\sin(kd\cdot x)\) 已是有限个正则球波的和。确实边界尾已消去，且 k 不在 Dirichlet 谱上。将其按各阶 \(j_l(kr)/j_l(k)\) 延至全空间，记为 \(H_0\)。令
\[
     H=H_0+J\mu,\qquad p_{\rm mix}=e^{ikd\cdot x}+iH,\qquad
                    U_{\rm mix}=p_{\rm mix}-S q\quad(|x|>1).
\]
H 为实整解，且是光滑球密度的 Herglotz 波，因每个有限正则球波及 J 都有此性质。所以 \(p_{\rm mix}\) 的方向分布只含一颗原子，恰为指定 d 处的单位原子。由 (1) 及 H 的定义，球内 \(p_{\rm mix}=Sq\)。故 \(U_{\rm mix}\) 是单位球的真实声软外域总场，法导由单层跳跃恰为 q，散射远幅恰为 A。混束虽有自己的通量恒等式，却还通过了相对于指定**纯束**列出的全部 (2)。第六节 N 阶强迫 \(H\ne0\)，其 Herglotz 密度没有统一上界。

还可在整个球面向内作真实的 Cauchy 延拓。令 \(Z_l\) 解
\[
  Z_l''+2r^{-1}Z_l'+(k^2-l(l+1)/r^2)Z_l=0,\qquad
                 Z_l(1)=0,\quad Z_l'(1)=1.
\]
在 \(1/2<r<3/2\)，对 \(((l+1)Z_l,Z_l')\) 的一阶系统作 Grönwall 得
\[
          (l+1)|Z_l(r)|+|Z_l'(r)|
                         \le C e^{C(l+1)|r-1|}.                        \tag{15}
\]
由真实球面 Cauchy 数据，外侧场逐阶恰为
\(\sum_l q_l Z_l(r)P_l(d\cdot x/r)\)。固定 N 后各尾有阶乘衰减，(15) 和方程给两侧局部光滑收敛。向内延出的同一个场仍记 U，不能把它与 \(p_{\rm mix}-Sq\) 在球内的零延拓混为一谈。

取 \(\delta_N=c_0\log N/N\)，\(c_0\) 为足小固定常数。于 \(\mathcal A_N=\{1-\delta_N<|x|<1+\delta_N\}\) 有
\[
                \|\Re U\|_{H^1(\mathcal A_N)}\le C a,\qquad
                \|\Im U\|_{H^1(\mathcal A_N)}\le C b .               \tag{16}
\]
对 \(l\le 2N\)，(15) 右端至多 \(C N^{1/4}\)。用球面与角梯度正交性，壳上一阶范数至多 \(C\sqrt{\delta_N}N^{1/4}\) 乘各自球压的二范数，(3) 给所需界。高尾的系数连同 (15) 的指数后仍由首个尾项乘固定 N 幂控制，因为 \(j_{l+1}/j_l=O(1/l)\) 而每阶多付 \(e^{C\delta_N}\)。即使计入高偶阶 \(\mu_l=O(l^2j_l)\)，也有 \(o(a)\) 的一阶范数界。因此在 \(\Gamma\) 任一中心、参考球半径不超过 \(\delta_N/2\) 时，可用真实双侧解的实际局部范数作 [1317](holder-1317.md) 的四相估计。在薄层中这一步只需两侧齐次方程、零迹和法导匹配。

**不能拉至固定尺度。** 对固定 \(0<\rho<1/2\)，径向公式
\[
     Z_N(r)=k[j_N(k)y_N(kr)-y_N(k)j_N(kr)]
\]
在 \(1+\rho/2\le r\le 1+\rho\) 有
\(Z_N(r)=(1+o(1))r^N/(2N+1)\)，由第二节径因子估计一致成立。因 \(\chi_N\sim B\)，该带上 \(\|\Im U\|_2/b\) 呈指数发散。第七节没有给出从固定半径出发的真实能量界，也没有给出第二张闭合零壁。实质限制恰在纯束和大尺度到薄层的传递两处。
