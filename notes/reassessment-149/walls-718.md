# 第 718 轮　用光滑原壁完成任意接缝的三组投影

[38 完整装配](../../experiments/danus/signed-runs/round38-joint/d2bdc43b5f38550b.md) · [41](../audit-20261212/round-forty-one-cross.md) · [402](wedge-402.md) · [454](quotient-454.md) · [717](split-717.md)

## 一　去掉公开横截假设

沿用第 38 轮适用范围。\(D_i\) 为两件，\(\Gamma_i=\partial D_i,\ X_i=\mathbb R^3\setminus\bar D_i\)，\(G\) 为无界公共分量，\(D=\mathbb R^3\setminus\bar G\) 连通，无公开重合开片。另两种已由 38 排除。不要求 \(\partial G\) 为 Lipschitz。置 \(P=-\Delta-k^2,\ Q_i=D\cap X_i\)。本文的 \(E\) 固定是 38 的光滑原壁完整装配，不把弱室模直和当作它。

每列 \(e\) 有 \(W_i^e\)（\(Q_i\) 内 \(H^1_0\) Dirichlet 模的零延拓）、光滑荷 \(q_i^e\) 和
\[
 F_e=W_i^e+S_i q_i^e,\qquad
 \mathcal Q_e=PF_e=PW_i^e+q_i^e\delta_{\Gamma_i}.
\]
二者均与 \(i\) 无关，且 \(PF_e=0\) 于 \(D\)。\(T\) 是单层共同远幅的像。实解空间 \(M_j\) 取全空间 \(H^1_{\rm loc}\) 函数在 \(D\) 的限制 \(u\)，满足
\[
      Pu=0\text{ 于 }D,\qquad
      u|_{D_i}\in C^\infty(\bar D_i)\ (i=1,2),\qquad u|_{\Gamma_j}=0.
\]
限制到 \(D_j\) 单射，故有限维。记 \(K=M_1\cap M_2\)。以下复化。对 \(j\ne i,\ u\in M_j\)，取 \(X_i\) 中迹为 \(u\) 的出射解 \(V_i(u)\)，远幅 \(B_i(u)\)，像记 \(\mathcal B_i\)，核为 \(K\)。N 中正好是 717 两侧的空间。

## 二　无需在填充壁取迹的读数

在 \(G\) 上看能取全空间光滑代表 \(Z\) 的出射解。只需在 \(G\) 内齐次。光滑原壁上的光滑 Dirichlet 数据给光滑至壁的外场，向实体内作光滑延拓即可。定义
\[
 \ell_T(Z;a)=\langle\mathcal Q_a,Z\rangle,\qquad
 \ell_i(Z;u)=-\int_D u PZ\quad (u\in M_j,\ j\ne i).
\]
紧支分布配对均双线性。代表差 \(z\) 在 \(\bar G\) 处所有阶平坦，紧支且在 \(D\) 属 \(H^1_0(D)\)。用到 \(\bar G\) 距离的 Lipschitz 截断，导数代价 \(O(1/\epsilon)\)，平坦性给任意次幂衰减，再内磨光。于是 \(\int_D u Pz=0\)，用全空间延拓分部一次再以 \(z\) 测弱方程即可。第一行由 \(\mathcal Q_a\) 支于 \(\partial G\) 也与代表无关。Rellich 保证均为远幅的函数。

若 \(Z\) 从第 \(l\) 件外域延来，\(l=1,2\)，则
\[
 \ell_T(Z;a)=\int_{\Gamma_l}q_l^a Z,\qquad
 \ell_i(Z;u)=\int_{\Gamma_l}(u\partial_{\nu_l} Z-Z\partial_{\nu_l}u).
\]
第一式用 \(W_l^a\) 的支集，第二式只须在 \(D_l\) 内分部。另对任何 \(u\in M_j\) 有
\[
 \int_{\Gamma_1}q_1^a u=\int_{\Gamma_2}q_2^a u=0.                 \tag{1}
\]
因 \(W_i^a\in H^1_0(D)\)，用 \(u\) 的同一全空间延拓配 \(\mathcal Q_a\) 即可，且第 \(j\) 张壁上 \(u\) 为零。

## 三　代数直和与真实幅

在三行中分别取去核补基，第一行去掉 \(E\) 的非辐射核，另两行各去掉 \(K\)。一般外场不必消去核行。对三列 \(T,\mathcal B_1,\mathcal B_2\) 的矩阵是块对角。

* 第一行在第一列为 \(\int_{\Gamma_l}q_l^a S_l q_l^e\)。虚部的 Hermitian 型是 \(k\) 倍球面 Gram，非辐射时单层外迹全零，故在商上可逆。(1) 消去另两列。
* 第 \(i\) 件的行在 \(T\) 上由单层跳跃得 \(-\int_{\Gamma_i}u q_i^e=0\)。在 \(\mathcal B_j\) 上用第 \(j\) 件取迹，\(u|_{\Gamma_j}=0\)，剩余 \(-\int_{\Gamma_j} v\partial_\nu u=0\)，因 \(v\in M_i\) 且两解在 \(D_j\) 齐次。
* 对角为 \(Z_i(v,u)=\int_{\Gamma_i}u(\partial_\nu V_i(v)-\partial_\nu v)\)，用内域 Green。按 717 此矩阵在商上可逆。

故三空间直和，且已给三份投影。真实散射远幅的分解为
\[
 A_i=A_0+B_i(u_j)+R_i,\qquad
 Z_i(u_j,v)=4\pi\xi B_i(v)(-d)\quad(v\in M_j).                    \tag{2}
\]
\(A_0\) 是用第一块和右端 \(-\langle\mathcal Q_a,p\rangle\) 算出的共同幅。证明为在 \(\Gamma_i\) 取迹，第一行用总场为零，第 \(j\) 件的行用 \(M_i\) 在该壁为零，第 \(i\) 件的行用混合互易。\(p\) 在后两行均给零。三类的核行在这些应用中都消失，余项消去全部读数。特别地任意一组 \(B_i(v)(-d)\) 非零即可排除此束。若两个真幅分别在 \(T\)，则两者都等于 \(A_0\)。反向由 38 得到，允许不同见证。

## 四　同余项迫使都无余项

若 \(R_1=R_2\)，取 \(\sigma=u_1+u_2\)。由 Rellich，\(U_i-V_i(u_j)\) 在 \(G\) 相等。置
\[
                    w_i=U_i-V_i(u_j)+\sigma\quad\text{于 }Q_i.
\]
这两份各自属于 \(H^1_0(Q_i)\)。确实取各项全空间延拓的和，整张 \(\Gamma_i\) 迹零，沿光滑原壁用一维 Hardy 截断。固定截断后其余边界只在 \(\partial G\cap X_i\)。在该处另一件壁的局部外侧连通且遇 \(G\)，故局部 \(Q_i\) 就是 \(D_j\)。从 \(G\) 取迹得 \(U_i-V_i(u_j)=-u_i\)，正消去 \(\sigma\)。剩下的边界紧集由有限个光滑图作零迹逼近即可。没有把两份场在任何公共口袋中认同。

在 \(D_i\) 取 \(p+\sigma\)，在 \(X_i\) 取 \(p-U_i+V_i(u_j)\)。二者同迹，拼成单层 \(S_i q_i\)，荷为内减外的法导差，在原壁光滑。于是
\[
  \tilde w_i+S_i q_i =
  \begin{cases}p+\sigma&\text{于 }D,\\ p-U_i+V_i(u_j)&\text{于 }G .\end{cases}
\]
两边给同一全空间 \(H^1_{\rm loc}\) 场，因为 \(\partial G\subset\Gamma_1\cup\Gamma_2\) 体积零。取 \(P\) 得 38 的两条装配等式，故 \(A_i-B_i(u_j)\in T\)，两余项全零。

若仅 \(R_i=0\)，取 \(A_0\) 的负单层代表 \(e\)，令 \(F=F_e-p\)。在 \(X_i\) 由 Rellich 有 \(U_i-V_i(u_j)=p-S_i q_i^e\)，于是 \(F-u_j\in M_i\)。这里 \(F_e|_{D_l}=S_l^-q_l^e\) 保证两件内闭包上的光滑性。回到第 \(j\) 张壁，\(F|_{\Gamma_j}=(F-u_j)|_{\Gamma_j}\)，得到 \(A_j-A_0\in\mathcal B_j\)。因此
\[
 R_1=0\iff R_2=0\iff R_1=R_2
 \iff A_1-A_2\in T\oplus\mathcal B_1\oplus\mathcal B_2 .
\]
任一单侧 \(A_i\in T\) 时，若 \(M_i=K\) 则必同测。特别 \(D_i\) 不共振即够。另一个充分条件是 \(\Gamma_i\) 在 \(D\) 内有非解析点，因非零 \(M_i\) 会给该片解析零壁。没有证明一个指定方向必不可能两件同时入像。内部解析证明，弱拼接和光滑装配经独立 AI 反查，未作外审。
