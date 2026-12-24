# Solar-MPPT-under-changing-sunlight
MATLAB and LTspice simulation of a solar boost converter comparing fixed-duty control with Perturb and Observe MPPT.
# Solar Panel Maximum Power Point Tracking Under Changing Sunlight

This simulation project compares fixed-duty control with Perturb and
Observe (P&O) MPPT for a solar boost converter. The simulated irradiance
changes from 1,000 to 500 W/m² and back to 1,000 W/m² over 300 ms.

## Results

| LTspice measurement | Fixed duty | P&O MPPT |
|---|---:|---:|
| Average panel power near the end of the cloud, 180–200 ms | 14.2985 W | 23.4751 W |
| Total energy drawn from the panel, 0–300 ms | 11.3413 J | 11.6093 J |

P&O MPPT collected 2.36% more energy over the full simulated test.
The model uses a nominal 50 W panel and idealized switching components.

![LTspice panel power and MPPT duty cycle](mppt-cloud-results.png)

## How to run

1. In MATLAB, open the project folder and run `pv_curves.m` to plot the
   panel characteristics. Run `boost_design.m` for the converter
   calculations and `mppt_controller.m` for the controller comparison.
2. In LTspice, run `solar_boost_fixed.asc` and `solar_mppt_cloud.asc`.
   Keep `po_controller.inc` beside the MPPT schematic.
3. After each LTspice run, press Ctrl + L to see the power and energy measurements.
