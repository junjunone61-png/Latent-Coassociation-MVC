function CCA_CL=compute_CCA(BP)
% input the base partition, where each column BP is a base partitions
n= size(BP,1); % number of samples
m=size(BP,2); % number of the BPs


CCA_CL=zeros(n);
for i=1:n
    for j=1:n
        if BP(i,:)~=BP(j,:)
            CCA_CL(i,j)=0;
        end
    end
end
