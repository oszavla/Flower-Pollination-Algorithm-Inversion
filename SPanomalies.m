function v=SPanomalies(X)
% The functions SPanomalies and Spanomaly work together 
% to compute the synthetic magnetic anomaly profile (theoretical Total Magnetic Intensity, TMI) 
% caused by one or more magnetic sources. 

%% SPanomalies (Multi-Source Aggregation)
% Purpose: Computes the total magnetic anomaly 
% when multiple sources are present by summing contributions 
% from each source.

global select
%% Slpit Parameter
% Restructures the parameter matrix X into separate arrays for each parameter type (P, D, h, etc.).
[P,D,h,thetha,q]=pisah(X); 

%% In SPanomalies, 
% after splitting parameters with pisah, 
% the code computes the anomaly for each source individually (in Spanomaly) and sums them

for jj=1:length(P) 
     % Spanomaly(k,D,z,thetha,q,select) 
     V(:,jj)=Spanomaly(P(jj),D(jj),h(jj),thetha(jj),q(jj),select(jj));  
end

% Measure the size of source magnetization
[~,n]=size(V); 
if n==1
    v=V;
else
    % sum all multiple sources of magnetization
    v=sum(V');
end