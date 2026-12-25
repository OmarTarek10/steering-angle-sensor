%In this model the opt of the magneto resistive sensor is displayed
clear;
clc;

%We Have 3 Gears which are steering column gears and 2 corresponding gears
%carrying sensor where one has gears n and other has gears n-1

Main_ShaftGear = 24; %24 teeth
Sensor1_ShaftGear = 6; %6 Teeth
Sensor2_ShaftGear = Sensor1_ShaftGear-1; %Has N-1 teeth

%Now We need to find Opt of both 2 sensors in order to find intersection
%Point between both and decide exact angle
OptLogicValue = 3.3; %Volt

%Set Target Voltages
%for Sensor 1 we want voltage to be 2.7Volts
Sensor1_TargetVoltage = 2.7; %Sensor 1 target voltage = 2.7 Volts

%for Sensor 1 we want voltage to be 1.8 Volts
Sensor2_TargetVoltage = 1.8; %Sensor 2 target voltage = 1.8 Volts

%Set a random Array for mainshaft to rotate within to be able to find later
%the target voltage and also set that for the sensor shafts too

Main_Shaft_RotationRange = 0:750; %Array From 0Degrees to 360Degrees

Sensor1_Shaft_RotationRange = Main_Shaft_RotationRange*(Main_ShaftGear/Sensor1_ShaftGear);
Sensor2_Shaft_RotationRange = Main_Shaft_RotationRange*(Main_ShaftGear/Sensor2_ShaftGear);

%Define The Voltage over the rotation range
%Mod Function is used to prevent voltage from crossing over the 3.3 volts
%which is the max value
Sensor1_Voltage_opt = mod(Sensor1_Shaft_RotationRange*(OptLogicValue/360),OptLogicValue);
Sensor2_Voltage_opt = mod(Sensor2_Shaft_RotationRange*(OptLogicValue/360),OptLogicValue);

%Now Find in that range the nearest opt voltage to the needed target
%voltage
%Find difference between target and every Voltage in the rotation range
TargetDiff1 = (Sensor1_Voltage_opt-Sensor1_TargetVoltage);
TargetDiff2 = (Sensor2_Voltage_opt-Sensor2_TargetVoltage);

%Now Find the min difference is each to find the nearest value
NearestV1 = abs(TargetDiff1);
NearestV1_Index = find(NearestV1 < 0.09);

NearestV2 = abs(TargetDiff2);
NearestV2_Index = find(NearestV2 <= 0.09);

%Now We need to find the intersection between both curves
Intersection_Indices = intersect(NearestV1_Index,NearestV2_Index);

%Represent Reference Line
intersection_Point_Angle = Main_Shaft_RotationRange(Intersection_Indices(1));

%Done For Scatter
x = Main_Shaft_RotationRange(Intersection_Indices(1));
intersection_Point_Angle(end+1) = intersection_Point_Angle;
intersection_Point_Voltage = 0;
intersection_Point_Voltage(end+1) = 4.5;

Voltage_Intersection = [Sensor1_TargetVoltage,Sensor2_TargetVoltage];
Voltage_Intersection_Angle = [x,x];

% Display the intersection angle
disp(['Intersection angles: ', num2str(intersection_Point_Angle(1))]);
disp(['No Of steering wheel Turns: ', num2str(intersection_Point_Angle(1)/360)]);
%Plot Voltages and intersection point
plot(Main_Shaft_RotationRange, Sensor1_Voltage_opt, 'DisplayName', 'Sensor1_Voltage_opt','Color',[1,0,0]);
hold on;
plot(Main_Shaft_RotationRange, Sensor2_Voltage_opt, 'DisplayName', 'Sensor1_Voltage_opt','Color',[0,0,1]);
hold on;
plot(intersection_Point_Angle, intersection_Point_Voltage, 'DisplayName', 'IntersectionPoints','Color',[0,0.2,0],'LineStyle','-');
hold on;
scatter(Voltage_Intersection_Angle,Voltage_Intersection,'filled');
hold off;
legend('Sensor1 Voltage','Sensor2 Voltage','Intersection Voltage Reference','Intersection Voltages');

