function m=Spanomaly(k,D,z,thetha,q,select)
%% Spanomaly (Single Source Calculation)
% Purpose: Computes the magnetic anomaly (ΔT) at all measurement points (x) 
% for a single magnetic source with specified parameters.

%% Input Parameters
% k: Amplitude coefficient (related to magnetization strength in nano Tesla).
% D: Horizontal position (distance along the profile in meter).
% z: Depth of the source (iin meter).
% theta: Effective magnetization angle (in degrees).
% q: Shape factor (defines the geometry, e.g., sphere(2.5), cylinder(2), sheet(1)).
% select: Determines the source geometry (1 = sphere/cylinder, ≠1 = inclined sheet).

%% Output
% m: A vector of magnetic anomalies (ΔH values) 
% at all measurement points (x).

global x
the=thetha*pi/180;
m=zeros(length(x),1);
% P = k
% h = z
% v = m
if select==1
    % sphere
    for ii=1:length(x) % length(x) =202
        xd = x(ii) - D;
        num = (2*z^2-xd^2)*sin(the)-3*z*xd*cos(the);
        den = (xd^2+z^2)^q;
        m(ii)=k*(z^3)*(num/den);
    end
else 
    % horizontal cylinder
    for ii=1:length(x)
        xd = x(ii) - D;
        num = (z^2-xd^2)*cos(the)+2*z*xd*sin(the);
        den = (xd^2+z^2)^q;
        m(ii)=k*num/den;
    end
end
    