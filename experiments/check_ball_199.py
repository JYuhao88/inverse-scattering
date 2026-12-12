"""All angles of the sound-soft unit ball field at k=pi, r>=199/100.

Uses the integer interval arithmetic and the B channel of the round-13
checker. Its ef is valid even on 0<=x<=1 for this channel: |Z_l(x)|
<=exp(pi)<24, |Z_l(1)|>=1 and (2l+1)|j_l(pi)|<=1/C_l. For l>=24
the ratios of 1/C_l are <=pi/49<1/8, so 24*(8/7)/C_24 < ef.
No P channel is used. Bounds in the output are in units of 2**(-192).
"""
import csv
import sys

from check_window_dyadic import D, K, Q, channel, far_upper, phase_box, scalar


def run(out):
    out.writerow(["x_min","x_max","eta_min","eta_max","test",
                  "lower_F_D","upper_x_over_pi_D","gap_floor_1e6"])
    x0, x1 = Q(1,16), Q(100,199)
    low = 1-far_upper(1)
    target = scalar(x0)/K
    assert low.l>target.h
    g = (low.l-target.h)*10**6//D
    print("far", "floor 1e6",g)
    out.writerow([0,x0,-1,1,"far",low.l,target.h,g])
    cells = [(x0,x1,Q(-1),Q(1),0)]
    area, bound, count, phase_count, depth = Q(0), D, 0, 0, 0
    while cells:
        xl,xr,yl,yr,j = cells.pop()
        x,dx,y,dy = (xl+xr)/2,(xr-xl)/2,(yl+yr)/2,(yr-yl)/2
        ball = channel(1,x,dx,y,dy)
        upper = (scalar(xr)/K).h
        for tag in ("unit","phase"):
            if tag=="unit":
                lower = D-abs(ball).h
            else:
                lower = abs(phase_box(1,x,dx,y,dy)-ball).l
            gap = lower-upper
            if gap>0:
                area += (xr-xl)*(yr-yl)
                bound = min(bound,gap)
                count += 1
                depth = max(depth,j)
                phase_count += tag=="phase"
                out.writerow([xl,xr,yl,yr,tag,lower,upper,gap*10**6//D])
                break
        else:
            assert j<15,(xl,xr,yl,yr)
            cells.extend((l,r,a,b,j+1) for l,r in ((xl,x),(x,xr)) for a,b in ((yl,y),(y,yr)))
    assert area==2*(x1-x0)
    print("bounded", "floor 1e6",bound*10**6//D,"boxes",count,"phase",phase_count,
          "depth",depth,"area",area)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Assertion checking must be enabled")
    with open(sys.argv[1],"w",newline="") as file:
        run(csv.writer(file,lineterminator="\n"))
    print("PASS strict all-angle lower bound")
