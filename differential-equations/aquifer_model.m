%Chelsea Gemza
%Class Project
%December 2026

%% Aquifer Pump Model

% Background: I created this model for a project assigned in my Differential Equations class.
% The task was to create a real-world mathematical model using a first-order differential equation.
% We had recently had a lot of rain on our ranch and our gravel driveway turned into mud. I thought it would be fun to use a differential equation to describe our soil reaching a maximum saturation point.
% The equation models the rate of change of the soil saturation (via aqiuifer capacity) in gallons per minute.
% The corresponding solved equation s(t) describes the saturation at any given time "t" in minutes.

%Define and Initialize the Parameters

k = 100; %maximum saturation capacity in gallons
r = 0; %rainfall inflow rate in gallons per minute
W = 5; %pump removal rate of water in gallons per minute
s0 = 0; %initial soil saturation, assuming the soil is dry at the start, in gallons

%Define the Differential Equation

dsdt = @(t,s) r*(1-(s/k)) - W*(s/k); %rate of change of soil saturation over time "t"

%Test Run

dsdt(0,0) %Evaluates the equation at time zero and soil saturation of zero

%Define Simulation Time

tspan = [0 90]; %Time interval of the simulation in minutes

%Define Scenarios
%Columns represent r, W, and s0

scenarios = [
     0   5    0;
    10   0    0;
     0   5  100;
    10   5    0;
    10  20    0
];

%Run Scenarios and Plot Results

figure;
hold on; %To plot all scenarios on one graph

for i = 1:size(scenarios,1) %Using a loop to run scenarios

    r = scenarios(i,1);
    W = scenarios(i,2);
    s0 = scenarios(i,3);

    %Define the Differential Equation

    dsdt = @(t,s) r*(1-(s/k)) - W*(s/k);

    %Solve the Differential Equation

    [t,s] = ode45(dsdt,tspan,s0); %Using the built-in solver that uses Runge-Kutta method to approximate a solution

    %Plot Results

    plot(t,s);

end

xlabel('Time (minutes)');
ylabel('Soil Saturation (gallons)');
title('Aquifer Pump Model');
grid on;
ylim([0 k]);

legend('Baseline','Rainfall Only','Drainage Only', ...
    'Rainfall and Pumping','Stronger Pumping');

hold off;