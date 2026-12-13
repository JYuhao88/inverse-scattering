# 第四十四轮　二重夹层中用单个实铅笔的谱增长识别实方向

[标量迹定理](round-forty-four-coupling.md) · [上一轮成对惯性](round-forty-three-inertia.md) · [双壁辅助远差](round-thirty-two-joint.md)

[Danus 事实 28e86db4540e3afb](../../experiments/danus/signed-runs/round44-growth/28e86db4540e3afb.md) · [文本核验 579f9071408d2094](../../experiments/danus/signed-runs/round44-growth/verification.json) · [回执](../../experiments/danus/signed-runs/round44-growth/receipt.json)。本稿未作 Lean 内核验证。

**结论。** 设严格嵌套两个光滑声软实体的完整夹层重数恰为二，已找到满足全阶复标量迹平衡且至少一相辐射的实基。只看固定一个实铅笔，例如全部阶数矩阵的实部，最大正特征值的 \(N\) 次方根就有极限。若这个极限大于一，则没有真实方向匹配。若等于一，就存在真实方向匹配。对指定方向，仍须核对恢复出的方向是否就是该束入射方向。

真实方向情形还须满足以下二择。反向入射在原方向的背散射差非零时，恰有一对正负分支按 \(N^2\) 增长。该背散射差为零时，恰有两对按 \(N\) 增长。其余特征值一致有界。这里使用固定的相位坐标及球面符号范数。任意改变基的归一化会改变常数。

本定理不保证有这样的平衡实基，也没有给出从有限个浮点数推断增长极限的办法。

## 1　符号与适用条件

设 \(k>0\)，\(I\Subset O\) 为三维非空有界连通光滑域，两个外域与夹层 \(Q=O\setminus\overline I\) 均连通。匹配要求同一束 \(e^{ikd\cdot X}\) 入射，\(d\) 为实单位向量，总场零 Dirichlet 迹，散射修正 Sommerfeld 出射，按 \(e^{ikr}/r\) 取完整复远场。

设 \(E\) 是 \(Q\) 上 \(k^2\) 的完整实 Dirichlet 本征空间，\(\dim E=2\)。取实基 \(x,y\)。用[标量迹定理](round-forty-four-coupling.md)中的记号，
\[
 \begin{split}
 N_i V&=\partial_{\nu_i}V-\Lambda_i\gamma_iV,\qquad
 F_w=S_O^+(\partial_{\nu_O} w)|_O,\qquad i=I,O,\\
 B(U,V)&=\int_{\Gamma_O}U N_O V-\int_{\Gamma_I}U N_I V,\\
 C(P,w;R,v)&=B(P F_w,R F_v) .
 \end{split}
\]
法向指向各实体外部，\(\Lambda_i\) 是同向的出射外 DtN，\(S^+\) 是正号出射单层势。所有配对均为复双线性。在两张壁上用 \(Pw\) 的值迹及法导直接计算 \(C\) 的等价式见前篇式 (1)。

假定 \(\Im F_x,\Im F_y\) 不同时为零，且对每个实常系数微分多项式 \(P\) 都有
\[
                     C(P,x;P,x)+C(P,y;P,y)=0.                       \tag{1}
\]
按[事实 e94927a9a859ca6d](../../experiments/danus/signed-runs/round44-coupling/e94927a9a859ca6d.md)，可能将 \(y\) 改为 \(-y\) 后，有
\[
 H=F_x+iF_y=c e^{\zeta\cdot X},\qquad L=F_x-iF_y,\qquad
 c\ne0,\quad \zeta\cdot\zeta=-k^2,\qquad E_{\rm st}=\mathbb C H .
\]
改号是正交合同变换，不改变下面的谱。若 \(\zeta=ikd\) 且 \(d\) 实，则 \(|d|=1\)。由层势拼接，\(-S_i^+q_i(x+iy)/c\) 是该束平面波的散射修正，两体同测。反过来任何匹配实方向给出的入射指数都属于 \(E_{\rm st}\)。所以恢复的方向只能是 \(\zeta/(ik)\)。

用球面面积 \(dS\) 赋予次数至多 \(N\) 的符号
\(\sigma_P(\theta)=P(ik\theta)\)
以 \(L^2(S^2)\) 范数。符号为零的算子在 Helmholtz 解上为零。这可将多项式除以球面二次式，再在第三坐标取正负两根验证余项为零。实系数微分符号满足 \(\sigma_P(-\theta)=\overline{\sigma_P(\theta)}\)，故其内积为实，复化即全体次数至多 \(N\) 的球面多项式。取该实空间的正交归一基，对两相依次取相同的基，写 \(C_N\) 为式 (1) 所用双线性配对的完整矩阵。定义
\[
             H_N(\phi)=\Re(e^{-i\phi} C_N),\qquad \phi\in\mathbb R .
\]
实部按矩阵元取。记其从大到小的正特征值为 \(\lambda_j\)，不足补零。

## 2　每一个实铅笔都给出同一份正负谱

记 \(D_N\) 为 \(C_N\) 的 \(x,x\) 块。按前篇结论，\(B\) 在任一个槽都消去 \(E_F\) 中的元。\(H\) 的每个导数都在其中。因此
\[
 C_N=\begin{pmatrix}D_N&iD_N\\ iD_N&-D_N\end{pmatrix},\qquad
                  4D_N(P,R)=B(PL,RL).                               \tag{2}
\]
若 \(e^{-i\phi}D_N=X+iY\)，则实铅笔矩阵为
\[
              \begin{pmatrix}X&-Y\\-Y&-X\end{pmatrix}.
\]
把两个实块合写成复向量，这就是反线性映射
\(v\mapsto\overline{e^{-i\phi}D_N v}\)。其平方因 \(D_N\) 对称而为 \(D_N^*D_N\)，又与乘 \(i\) 反交换。故正、负谱恰为 \(D_N\) 的非零奇异值及其相反数，含重数，与 \(\phi\) 无关。

## 3　明确分离增长项和有界项

由虚部正弦核表示，
\[
             L=\overline H+H_h,\qquad
             H_h(X)=\int_{S^2}e^{ik\theta\cdot X}h(\theta)\,dS_\theta .
\]
这里 \(h\) 光滑且非零，因为 \(L-\overline H=2i(\Im F_x-i\Im F_y)\)。另外 \(\overline H\notin E_F\)。否则这又是一条稳定指数线，而 \(\zeta\) 不能为实向量，因而 \(\overline H\) 和 \(H\) 独立，与稳定核一维矛盾。

定义常数和线性泛函
\[
 a=B(\overline H,\overline H),\qquad
 e(P)=P(\overline\zeta),\qquad
 \mathfrak b(P)=B(\overline H,H_{\sigma_P h}).
\]
在第 \(N\) 阶的正交坐标中，把两个泛函的系数写为列 \(e_N,b_N\)，使用转置求值。置 \(M_N=\|e_N\|_2\)，\(b=\|\mathfrak b\|_{(L^2)^*}\)。因 \(h\) 光滑、Herglotz 合成在有界域上有界，\(\mathfrak b\) 延伸到全角向 \(L^2\)，\(\|b_N\|\to b\)。

关键是 \(b>0\)。若为零，解析函数 \(\theta\mapsto B(\overline H,e^{ik\theta\cdot X})\) 乘非零密度 \(h\) 后消去全部球面多项式，故该解析函数恒零。由[前篇式 (4)](round-forty-four-coupling.md)得到 \(\overline H\in E_F\)，矛盾。

把 \(PL=e(P)\overline H+H_{\sigma_P h}\) 代入 (2)，得到
\[
        4D_N=a e_Ne_N^{\mathsf T}
                +e_N b_N^{\mathsf T}+b_Ne_N^{\mathsf T}+K_N,
                          \qquad \sup_N\|K_N\|<\infty .               \tag{3}
\]
有界余项是两个 Herglotz 输入的 \(B\) 配对。转置很重要，(3) 本身不作厄米配对。

## 4　单铅笔增长率

置 \(\sigma=\operatorname{arsinh}(|\Re\zeta|/k)\)。\(M_N\) 是在复角点 \(z=\overline\zeta/(ik)\) 的球面多项式求值范数。因 \(z\cdot z=1\)，其实虚部垂直，长度为 \(\cosh\sigma,\sinh\sigma\)。若 \(\sigma=0\)，由球谐加法公式，
\[
                     M_N=(N+1)/\sqrt{4\pi}.
\]
若 \(\sigma>0\)，取正交实单位向量 \(v,w\) 使
\(z=v\cosh\sigma+i w\sinh\sigma\)。将多项式限到大圆 \(v\cos t+w\sin t\)，它是次数至多 \(N\) 的三角多项式。在 \(t=i\sigma\) 求值，球谐加法公式和傅里叶系数估计给
\[
 M_N\le (2N+1)e^{N\sigma}(N+1)/\sqrt{4\pi}.
\]
另一方面 \(T_N(v\cdot\theta)\) 是实球上模至多一的 Chebyshev 多项式，在 \(z\) 处取 \(\cosh(N\sigma)\)。因而
\[
                              M_N^{1/N}\to e^\sigma .
\]
选随 \(N\) 递增的一致正交基，将有限列补零。由于 \(M_N\to\infty\)，每个固定多项式的求值是固定数，故 \(e_N/M_N\rightharpoonup0\)，而 \(b_N\) 强收敛。因此 \(|e_N^*b_N|=o(M_N)\)。

* 若 \(a\ne0\)，将 (3) 的前三项配成
  \(a(e_N+b_N/a)(e_N+b_N/a)^{\mathsf T}\) 加一个有界矩阵。故
  \[
                    \lambda_1\sim |a|M_N^2/4,\qquad\lambda_2=O(1).
  \]
* 若 \(a=0\)，将 \(b_N\) 正交化到 \(e_N\) 的正交补。两个交叉项只改变 \(o(M_N)\)。当两列正交时，由酉合同变换，交叉项的和恰有两个相等的非零奇异值，都是两列范数的乘积。原交叉和的秩本来就至多为二，故
  \[
                    \lambda_1\sim\lambda_2\sim b M_N/4,\qquad
                    \lambda_3=O(1).
  \]

合并后，任取固定 \(\phi\)，有
\[
 \boxed{\qquad
 \lim_{N\to\infty}\lambda_1(H_N(\phi))^{1/N}=
 \begin{cases}
 e^{2\sigma},&a\ne0,\\
 e^\sigma,&a=0.
 \end{cases}\qquad}                                                   \tag{4}
\]
在全阶标量迹平衡与非零辐射前提下，极限等于一恰好对应存在实方向匹配。

## 5　实轴上由反向背散射决定增长分支

现在 \(\zeta=ikd\)，\(d\) 实。记 \(A(\omega)\) 为原方向的共同散射远幅，
\(F_-(\omega)=A_I(\omega;-d)-A_O(\omega;-d)\) 为反向入射时的远幅差。记 \(\tau=ik/(2\pi)\)。按[前篇正负号勘误](round-forty-four-coupling.md)，实际散射修正为负单层势。由正弦核公式及 \(q_i(x+iy)\) 是真实法导的 \(c\) 倍，得
\[
 h(\theta)=-\tau\overline c\,\overline{A(-\theta)},\qquad
 B(\overline H,e^{ik\theta\cdot X})=4\pi\overline c\,F_-(-\theta).
\]
故
\[
        a=4\pi\overline c^{\,2} F_-(d),\qquad
        b=4\pi |c|^2|\tau|\,\|A F_-\|_2>0.
\]
若 \(F_-(d)\ne0\)，有
\[
              \lambda_1\sim\frac{|c|^2|F_-(d)|}{4}(N+1)^2.
\]
若 \(F_-(d)=0\)，则反向不可能全方向也匹配，且
\[
              \lambda_1\sim\lambda_2
                \sim\frac{k|c|^2}{4\sqrt{\pi}}\,\|A F_-\|_2(N+1).
\]

这里的反向远幅差是从两张候选壁定义的辅助物理量。没有把第二束实测波添加到原问题。只要在任一候选平衡基中恢复出稳定指数，频率和方向仍必须与原题对应。对未经证明的有限阶近似平衡，以上极限论证不能推出真实匹配。
