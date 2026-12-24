* Solar power measurement (100 W = 1 V)
Bpower p_meas 0 V=V(pv)*I(B1)/100

* Connect the MPPT controller
XMPPT p_meas duty_cmd PO_MPPT

.subckt PO_MPPT p_in duty_out

* Power measurement filter
Ravg p_in p_avg 1k
Cavg p_avg 0 500n

* Sampling and update clocks
Vsample clk_sample 0 PULSE(0 1 4.999m 10n 10n 200n 5m)
Vupdate clk_update 0 PULSE(0 1 5m 10n 10n 200n 5m)

* P&O decision
Bnextdir dir_next 0 V=if(time<5m,1,if(V(p_avg)<V(p_prev),-V(dir),V(dir)))
Bnextduty d_next 0 V=limit(V(duty_out)+0.02*V(dir_next),0.05,0.8)

* Sample new values
A1 p_avg 0 clk_sample 0 0 0 p_temp 0 SAMPLEHOLD
A2 dir_next 0 clk_sample 0 0 0 dir_temp 0 SAMPLEHOLD
A3 d_next 0 clk_sample 0 0 0 d_temp 0 SAMPLEHOLD

* Store values for next iteration
A4 p_temp 0 clk_update 0 0 0 p_prev 0 SAMPLEHOLD
A5 dir_temp 0 clk_update 0 0 0 dir_hold 0 SAMPLEHOLD
A6 d_temp 0 clk_update 0 0 0 d_hold 0 SAMPLEHOLD

* Initial conditions and controller output
Bdir dir 0 V=if(time<5.001m,1,V(dir_hold))
Bduty duty_out 0 V=if(time<5.001m,0.498,V(d_hold))

.ends PO_MPPT