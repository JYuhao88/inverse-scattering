# 第 1389 轮　曲率平方代价在极限可见壁上的局部下半连续

[外壁稿](outer-1389.md) · [面积界](bend-1380.md)

结论成立，系数恰为一。下面直接证明，不需要逐层收敛、整性闭包、极限每处有唯一切面或 Menne 的二阶整流性。特别能保留完整第二基本形式，单独识别平均曲率不够。

## 一　结论

设 \(\Sigma_j\) 是固定球中光滑紧嵌入无边界曲面，按 Hausdorff 距离趋于 T，且
\[
             \sup_j\int_{\Sigma_j}|\mathrm{II}_j|^2\,dS\le E.
\]
设 \(S\subset T\) 是紧 \(C^1\) 嵌入闭曲面，除闭的面零集 N 外为 \(C^2\)，特别可取外壁稿的有限例外集。则对任意非负连续权 w，
\[
       \int_{S\setminus N} w |\mathrm{II}_S|^2\,dS
       \le\liminf_j\int_{\Sigma_j} w |\mathrm{II}_j|^2\,dS.           \tag{1}
\]
不要求 \(S=T\)。事实上任一极限曲率平方测度都支配左侧测度。若 N 有限，\(C^1\) 局部图函数还属于 \(W^{2,2}_{\rm loc}\)，其弱第二基本形式与 (1) 采用的量几乎处处相同。

## 二　保住一整份面积

记 \(\lambda_j=dS_{\Sigma_j},\ \kappa_j=|\mathrm{II}_j|^2\lambda_j\)，\(P_j\) 是切面正交投影。由[面积稿第一节](bend-1380.md)，对中心 a 及一般半径 \(\delta\) 有
\[
 \lambda_j(B_\delta(a))/\delta^2+
 \int_{|y|\ge\delta}\frac{|(1-P_j)y|^2}{|y|^4}\,d\lambda_j\le E/2,
 \qquad y=x-a .
\]
因此总面积一致有界，抽取 \(\lambda_j\rightharpoonup\lambda,\ \kappa_j\rightharpoonup\kappa\)。面积稿中下界常数未必是所需的 \(\pi\)，这里在非原子点恢复它。令 a 是曲面点，\(0<\delta<R\)，把上式左端中第二项截到 \(|y|<R\)，记和为 L。用切向散度公式测试
\[
                      y\big(\max(\delta,|y|)^{-2}-R^{-2}\big)_+
\]
得
\[
    2L-2\lambda_j(B_R(a))/R^2
      \le (2\kappa_j(B_R(a))L)^{1/2}.
\]
左式是内球常系数项和环带法投影项，右式用平均曲率平方至多 \(2|\mathrm{II}_j|^2\) 及向量场法分量平方积分至多 L。令 \(\delta\downarrow0\)，由光滑曲面在 a 的密度一和 \(L\le E/2\) 得
\[
 \lambda_j(B_R(a))/R^2\ge\pi-\tfrac12\sqrt{E\kappa_j(B_R(a))}.
\]
可由一般半径从下逼近任意 R。任取 \(x\in T\) 及 \(a_j\in\Sigma_j\) 趋于 x。对 \(0<R<r\) 用 \(B_R(a_j)\subset\bar B_r(x)\)，用弱收敛的闭集上界，再令 R 趋于 r，得到
\[
          \lambda(\bar B_r(x))/r^2
             \ge\pi-\tfrac12\sqrt{E\kappa(\bar B_r(x))}.             \tag{2}
\]
只有可数个原子，故对 S 面积几乎处处 (2) 右侧趋于 \(\pi\)。

从而 \(\lambda|_S\ge dS\)。具体地，非负连续 h 乘 (2)，用 Fatou 和 Fubini 得
\[
 \int_S h\,dS\le
 \liminf_{r\downarrow0}\int
 \frac1{\pi r^2}\int_{S\cap\bar B_r(y)}h(x)\,dS_x\,d\lambda(y)
 =\int_S h\,d\lambda.
\]
最后一步由紧 \(C^1\) 图的统一二次面积上界和逐点密度一。这样即使有附加层，也不会把一份可见面积降到小于一份。

## 三　把切面投影当作附加变量，直接识别全曲率

在位置和实 \(3\times3\) 矩阵的乘积空间上取
\[
 \mu_j=(x,P_j(x))_\#\lambda_j,\qquad
 A^j_{i,ab}=(P_j\nabla (P_j)_{ab})_i .
\]
后式只取曲面上的切向导数，任意平滑延拓均可。由 \(P_j=1-n_j\otimes n_j\) 和 \(\nabla_\Sigma n_j\) 的各列垂直 n，得
\[
                           |A^j|^2=2|\mathrm{II}_j|^2 .
\]
沿子列 \(\mu_j\rightharpoonup\mu\)，其位置投影为 \(\lambda\)，且 \(A^j\mu_j\rightharpoonup A\mu\)，其中 \(A\in L^2(\mu)\)。确实极限线性泛函对任意连续张量 \(\Phi\) 受 \(\sqrt{2E}\|\Phi\|_{L^2(\mu)}\) 控制。对非负连续权 w 用平方配方并对连续 \(\Phi\) 取上确界，得到
\[
 \tfrac12\int w(x)|A|^2\,d\mu
   =\sup_\Phi\int w(x)(A:\Phi-\tfrac12|\Phi|^2)\,d\mu
   \le \int w\,d\kappa.                                               \tag{3}
\]

取光滑试验 \(f(x,P)\)。在每张闭光滑面上对切向场 \(f(x,P_j)P_j e_i\) 积分散度，链式法则给出极限等式
\[
 \int\left\{
    (P\nabla_x f)_i+
    \sum_{a,b} A_{i,ab}\partial_{P_{ab}}f+
    f\sum_a A_{a,ai}\right\}d\mu=0 .                                  \tag{4}
\]
它对紧支 \(C^1\) 试验也成立，P 的九个坐标在环境矩阵空间独立求导。无需预设 A 是某个极限面上的导数。

**零层上的链式法则。** 在任意局部盒中令 \(g=g(x,P)\) 为实 \(C^1\) 函数。取 \(\psi\in C_c^\infty(\mathbb R)\)，在零附近等于恒等函数。代入
\(f=\phi(x,P)\delta\psi(g/\delta)\)，其中 \(\phi\) 任意紧支光滑。含 \(\delta\psi\) 的项全部趋零，其余项中 \(\psi'(g/\delta)\) 一致有界且逐点趋于 \(1_{\{g=0\}}\)。由支配收敛和任意 \(\phi\)，
\[
       (P\nabla_x g)_i+\sum_{a,b} A_{i,ab}\partial_{P_{ab}}g=0
              \quad\mu\text{ 几乎处处于 }\{g=0\}.                     \tag{5}
\]
保留 \(\phi\) 对 P 的依赖，使不同切面标记之间不能相互抵消。

先以 S 的一个局部定义函数 \(g(x)\) 代入。得 \(P\nabla g=0\) 在 S 上 \(\mu\) 几乎处处，由 P 为二秩正交投影，故 \(P=P_S(x)\)。再在 \(S\setminus N\) 的每个 \(C^2\) 小图内，把 \(P_S\) 延拓成一份 \(C^1\) 矩阵函数 Q，例如保持底坐标不变。逐个取
\[
                              g=P_{ab}-Q_{ab}(x).
\]
由 (5)，在 \(x\in S\setminus N\) 的 \(\mu\) 几乎每一点，
\[
                       A_{i,ab}=(P_S\nabla Q_{ab})_i .
\]
用可数覆盖即可。于是 (3)、第二节的面积支配和 \(|\nabla_S P_S|^2=2|\mathrm{II}_S|^2\) 给
\[
 \int w\,d\kappa\ge \int_{S\setminus N} w|\mathrm{II}_S|^2\,d\lambda
                       \ge \int_{S\setminus N}w|\mathrm{II}_S|^2\,dS .
\]
初始沿 liminf 子列取极限就得 (1)。

若 N 有限，在任一紧子图内由梯度有界及第二基本形式公式，去掉 N 的经典 Hessian 已平方可积。对每个一阶导数在去掉半径 \(\delta\) 小圆盘后分部，内圆周项为 \(O(\delta)\)，故此 Hessian 正是全图的弱 Hessian，得到所述 \(W^{2,2}_{\rm loc}\) 结论。

**外部结果核查。** [Menne《Second order rectifiability of integral varifolds of locally bounded first variation》定理 1](https://arxiv.org/pdf/0808.3665) 提供可数个 \(C^2\) 面的几乎处处覆盖和广义平均曲率在相应覆盖片上的识别。设定为整变形体且一阶变分的总变差是 Radon 测度。同文 §3.8 又对 Mantegazza 意义的带边界曲率变形体给出完整第二基本形式的识别。只引用定理 1 的平均曲率一致不能把带系数一的完整第二基本形式平方代价转给 S。这里 S 已知在所需处为 \(C^2\)，(4)–(5) 直接完成识别，故无需借助这个定理或另外的曲率变形体紧性理论。

## 四　用于取上界时的光滑接回

若进一步如外壁稿，N 有限且 \(S\setminus N\) 光滑，则 (1) 也能以光滑逼近保值。取互不相交的异常点小柱，每柱内 S 是一张 \(C^1\cap W^{2,2}\) 图 h。用固定截断 \(\chi\) 在异常点邻域为一、支集紧含于底盘，将高度替换为
\[
                  (1-\chi)h+\chi(\rho_\delta*h).
\]
只在卷积有定义的较小盘用第二项。整张新壁光滑，在各小柱外不动。高度同时在 \(C^1\) 与 \(W^{2,2}\) 收敛，图的曲率平方积分是 Hessian 的二次型，系数连续依赖梯度且一致有界，故总积分收敛。小 \(C^1\) 改动可用柱内垂直截断平移给出趋恒等的环境 \(C^1\) 微分同胚，保持嵌入、内外连通与严格包围。真场在这些固定壁领内光滑，原零迹在新壁上一致趋零。若还需新件正问题连续，可把一阶弱形式拉回且在固定球使用外 DtN，系数算子在 \(H^1\to(H^1)^*\) 范数下收敛，逆连续给远幅及场稿 (4) 的体积分和球面积分收敛。这里仅保证代价取极限，若限制每级代价不超过给定常数且极限恰好饱和，不能擅自声称这些光滑近似都满足硬上界。
