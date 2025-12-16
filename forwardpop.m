
function V=forwardpop(X)
% This function generates synthetic magnetic data for all candidate models in the population. 
% For each set of parameters (stored in the matrix X), 
% it calls SPanomalies to compute the total magnetic anomaly profile across all measurement points (x).
global pop
for ii=1:pop
    V(:,ii)=SPanomalies(X(ii,:));
end