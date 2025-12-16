function [Xnew,fnew]=current(X,f,Xnew,fnew)
% global pop
pacc=f<=fnew;
Xnew(pacc,:)=X(pacc,:);
fnew(pacc,:)=f(pacc,:);

