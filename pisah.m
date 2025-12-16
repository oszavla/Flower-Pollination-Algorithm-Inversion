function [P,D,h,thetha,q]=pisah(X)
%% The pisah function 
% is responsible for extracting and organizing the parameters 
% for multiple magnetic sources from the optimization matrix X. 

%% Purpose
% The function restructures the parameter matrix X 
% into separate variables for each parameter type (P, D, h, thetha, q), 
% making it easier to compute magnetic anomalies for individual sources. 
% This is critical when the inversion involves multiple magnetic sources.

%% Input 
% X: A matrix of size pop × nvar, 
% where each row represents a candidate solution (a set of parameters for all sources).

%% Output
% Five arrays, each containing values for a specific parameter across all sources:
% P: Amplitude coefficients for all sources.
% D: Horizontal positions for all sources.
% h: Depths for all sources.
% thetha: Magnetization angles for all sources.
% q: Shape factors for all sources.

%% Example
% Suppose X for a single candidate solution is:
% X = [P1, P2, D1, D2, h1, h2, thetha1, thetha2, q1, q2] (10 columns for 2 sources).
% After applying pisah:
% P = [P1, P2]
% D = [D1, D2]
% h = [h1, h2]
% thetha = [thetha1, thetha2]
% q = [q1, q2]

[m n]=size(X);
% Determine Number of Sources:
nm=fix(n/5); % n = total columns in X

% Extract Parameters by Type:
for ii=1:nm
    P(ii)=X(ii);  % Amplitude coefficients (1st, 6th, 11th... columns)
    D(ii)=X(ii+nm); % Horizontal positions (2nd, 7th, 12th... columns)
    h(ii)=X(ii+2*nm); % Depths (3rd, 8th, 13th... columns)
    thetha(ii)=X(ii+3*nm); % Magnetization angles (4th, 9th, 14th... columns)
    q(ii)=X(ii+4*nm); % Shape factors (5th, 10th, 15th... columns)
end
