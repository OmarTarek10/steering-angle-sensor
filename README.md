# Steering angle sensor simulation

A MATLAB model of the magnetoresistive sensor that tells a car how far its steering wheel has turned, even past one full turn.

## How it works

One sensor repeats itself several times per turn, so a single reading could mean many angles. The trick is two sensors on gears that differ by one tooth. Their signals drift apart as the wheel turns, so each pair of readings points to one angle.

| Part | Teeth |
| --- | --- |
| Steering column gear | 24 |
| First sensor gear | 6 |
| Second sensor gear | 5 |

The script builds both 0 to 3.3 V signals over 0 to 750 degrees, finds where both match the measured voltages, and plots the result.

**Example:** readings of 2.7 V and 1.8 V mean the wheel is at 342 degrees, or 0.95 turns.

## Run it

Open the folder in MATLAB and run `steering_angle_sensor`. Change `Sensor1_TargetVoltage` and `Sensor2_TargetVoltage` to try other readings.

University project for the Autotronics course at Ain Shams University, 2024.
