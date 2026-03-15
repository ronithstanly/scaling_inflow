close all
clear all

ReTheta="2240"; %"8000"; %"4430"; %"2240";%"4430"; %"8000";%"4430"; %"8000";%
%info=load('/proj/kthmech/vagn/vagn1/x_phisc/bl_re8000/spec/full/coords_8000_116-338.mat');
%info=load('/proj/kthmech/vagn/vagn1/x_phisc/bl_re8000/spec/full/coords_'+ReTheta+'_116-338.mat');
info=load('/scratch/ronith/inflow_POD/tbl_data/from_tetralith/coords_'+ReTheta+'_116-338.mat');
info.ll;info.yy(end);
d=1.0;
npl=19410;%15000;%19410;%1400;
%scale=3.5714; %1.8059;%3.5714; %1.8059;%2; % To go to higher Re % 1.8059 to go to Re=8000 from 4430 % 0.1783 to go to 790 % 3.5714 to go to 8000 from 2240

%l_star = 0.0468; u_tau = 0.0475; d99=14.2173;
l_star = info.ll; u_tau = info.ut; d99=info.dd;
zl = info.zz(end);
yl = info.yy(end);

% Calculating the scaling factors for space and time in both inner and outer regions.
%d99_re8000    = 152.4826;
l_star_target = 0.0521; %0.0615;
u_tau_target  = 0.0410; %0.0362;
u_inf = 1.0;
v_inf_target = 0.00245; % Freestream wall-normal component; this is actually v_inf/U_inf
yuv_target = readmatrix('/scratch/ronith/inflow_POD/fourier_pod/fou_pod_uvw/higher_re_tetralith/clean_code/victor_expt_onSimson_yuvw.txt'); % y (on SIMSON grid),u,v,w

% scale values for space (sp) and time
% Inner region scales as how inner units grow and outer region scales w.r.t. outer units.
% Inner
sc_inner_sp = 1.0; %l_star_re8000 / l_star;
sc_inner_t  = 1.0; %(l_star_re8000 / u_tau_re8000) / (l_star/u_tau); 
% Outer
sc_outer_sp = 1.85; %d99_re8000 / d99;
sc_outer_t  = 1.85; %(d99_re8000 / u_inf) / (d99/u_inf); 


% compute mean flow:
%ny = size(uxy,2);-
ny = size(info.yy,1);

z = info.zz;
t = info.t;

% snapshot matrix:
y = info.yy;%y(1:ny);

nz=size(info.zz,2);
ny=size(info.yy,1);

for vel_comp=1:3
    for j=1:47
      if (j<10)
        %str='/proj/kthmech/vagn/vagn1/x_phisc/bl_re8000/spec/full/u1_8000_116-338_0';
        if vel_comp==1
            %str='/proj/kthmech/vagn/vagn1/x_phisc/bl_re8000/spec/full/u1_'+ReTheta+'_116-338_0';
            str='/scratch/ronith/inflow_POD/tbl_data/from_tetralith/u1_'+ReTheta+'_116-338_0';
        elseif vel_comp==2
            %str='/proj/kthmech/vagn/vagn1/x_phisc/bl_re8000/spec/full/u2_'+ReTheta+'_116-338_0';
            str='/scratch/ronith/inflow_POD/tbl_data/from_tetralith/u2_'+ReTheta+'_116-338_0';
        elseif vel_comp==3
            %str='/proj/kthmech/vagn/vagn1/x_phisc/bl_re8000/spec/full/u3_'+ReTheta+'_116-338_0';
            str='/scratch/ronith/inflow_POD/tbl_data/from_tetralith/u3_'+ReTheta+'_116-338_0';
        end
      else
        %str='/proj/kthmech/vagn/vagn1/x_phisc/bl_re8000/spec/full/u1_8000_116-338_';
        if vel_comp==1
            %str='/proj/kthmech/vagn/vagn1/x_phisc/bl_re8000/spec/full/u1_'+ReTheta+'_116-338_';
            str='/scratch/ronith/inflow_POD/tbl_data/from_tetralith/u1_'+ReTheta+'_116-338_';
        elseif vel_comp==2
            %str='/proj/kthmech/vagn/vagn1/x_phisc/bl_re8000/spec/full/u2_'+ReTheta+'_116-338_';
            str='/scratch/ronith/inflow_POD/tbl_data/from_tetralith/u2_'+ReTheta+'_116-338_';
        elseif vel_comp==3
            %str='/proj/kthmech/vagn/vagn1/x_phisc/bl_re8000/spec/full/u3_'+ReTheta+'_116-338_';
            str='/scratch/ronith/inflow_POD/tbl_data/from_tetralith/u3_'+ReTheta+'_116-338_';
        end
      end
      str2=strcat(str,num2str(j),'.mat')
      u_temp=cell2mat(struct2cell(load(str2)));
      if vel_comp==1
          uxym(j,1:npl,1:768)=u_temp(1:npl,1:768);
      elseif vel_comp==2
          vxym(j,1:npl,1:768)=u_temp(1:npl,1:768);
      elseif vel_comp==3
          wxym(j,1:npl,1:768)=u_temp(1:npl,1:768);
      end
    end
    if vel_comp==1
        uxym=permute(uxym,[3 1 2 ]); % To re-order/roll indices into (1:nz,1:ny,1:npl)
    elseif vel_comp==2
        vxym=permute(vxym,[3 1 2 ]); % To re-order/roll indices into (1:nz,1:ny,1:npl)
    elseif vel_comp==3
        wxym=permute(wxym,[3 1 2 ]); % To re-order/roll indices into (1:nz,1:ny,1:npl)
    end

end


% 
% for j=1:47
%   if (j<10)
%     %str='/proj/kthmech/vagn/vagn1/x_phisc/bl_re8000/spec/full/u1_8000_116-338_0';
%     str='/proj/kthmech/vagn/vagn1/x_phisc/bl_re8000/spec/full/u1_4430_116-338_0';
%   else
%     %str='/proj/kthmech/vagn/vagn1/x_phisc/bl_re8000/spec/full/u1_8000_116-338_';
%     str='/proj/kthmech/vagn/vagn1/x_phisc/bl_re8000/spec/full/u1_4430_116-338_';
%   end
%   str2=strcat(str,num2str(j),'.mat')
%   u_temp=cell2mat(struct2cell(load(str2)));
%   uxym(j,1:npl,1:768)=u_temp(1:npl,1:768);
% end
% uxym=permute(uxym,[3 1 2 ]); % To re-order/roll indices into (1:nz,1:ny,1:npl)


%pcolor(info.zz/info.ll,info.yy/info.ll,uxym(:,:,1)')
%shading flat
%axis equal;
%xlabel('z^{+}')
%ylabel('y^{+}')

fprintf('Scale factor for inner region in space = %f \n',sc_inner_sp)
fprintf('Scale factor for inner region in time = %f \n',sc_inner_t)
fprintf('Scale factor for outer region in space = %f \n',sc_outer_sp)
fprintf('Scale factor for outer region in space = %f \n',sc_outer_t)


%% For Re2240 and Re4430 increase the y grid since it is way shorter than Re8000 (this avoids problems when later copying mean U from Re8000)
% This will OVER-WRITE y, an velocities

disp('*** Over-writing y,ny,yl,uxym,vxym,wxym to increase y grid for Re2240 and Re4430 ***')
%y_uy_mean_re8000(1:2,:) = readmatrix('/scratch/ronith/inflow_POD/fourier_pod/fou_pod_uvw/higher_re_tetralith/y_u_mean_re8000.txt'); % For y grid of re8000 and Umean, if needed

%if (y_uy_mean_re8000(1,end) - yl > 5) % Checking if the diff is big
[ss_1, ss_2]=size(yuv_target);
if (   yuv_target(1,end) - yl > 5) % Checking if the diff is big
    ind_ab = find(yuv_target(1,:) < yl);  % Find the Re8000 indices whose hts are within the current y grid
    new_entries = abs(ss_2 - (ind_ab(end)+1)); % Adding 1 bcs ind_ab(end) gives the value which is already included in the current y grid. So the new values start from the +1.
    y(ny+1 : ny+1+new_entries,1) = yuv_target(1,ind_ab(end)+1:end);
 %   y(ny+1 : ny+1+new_entries) = y_uy_mean_re8000(1,ind_ab(end)+1:end); %To use when scaling from Re790

    % Over-writing other stuff
    ny = new_entries + 47 + 1;
 % %   ny = new_entries + 201 + 1;  %To use when scaling from Re790
 %   ny = new_entries + 200 + 1;  %To use when scaling from Re790
 
    yl = y(end,1);
 %   yl = y(end);  %To use when scaling from Re790

    uxym(:,48:ny,:) = 1.0; %uxym(1,48:ny,1) = 1.0;
    vxym(:,48:ny,:) = v_inf_target; %1.526e-3; %3.223e-3; % vxym(1,48:ny,1) = 1.526e-3; %3.223e-3; 
    wxym(:,48:ny,:) = 0.0; % wxym(1,48:ny,1) = 0.0;
  %  uxym(1,202:ny,1) = 1.0;  %To use when scaling from Re790
  %  vxym(1,202:ny,1) = 1.526e-3; %3.223e-3;  %To use when scaling from Re790
  %  wxym(1,202:ny,1) = 0.0;     %To use when scaling from Re790
 %   uxym(:,201:ny,:) = 1.0;  %To use when scaling from Re790
 %   vxym(:,201:ny,:) = 1.526e-3; %3.223e-3;  %To use when scaling from Re790
 %   wxym(:,201:ny,:) = 0.0;     %To use when scaling from Re790
end
disp('Done expanding y-grid')

%%
% this code computes the POD modes using Fourier in z and POD in y.
% SVD is done for each Fourier mode independently. The resulting
% singular values and vectors contain the POD modes as complex
% Fourier modes. Here, however, everything is then transformed back
% to physical space, and the two modes corresponding to one Fourier
% mode are stored as independent POD mode. In the end one gets a
% normal series of POD modes which can then be used very much in
% the same way as POD modes without Fourier.



%uxym = uxy;
%vxym = vxy;
%wxym = wxy;
%npl=5000;%1400;%5000;%250;
uxym = single(uxym(1:nz,1:ny,1:npl));
vxym = single(vxym(1:nz,1:ny,1:npl));
wxym = single(wxym(1:nz,1:ny,1:npl));

%Y_min=0; Y_max=45;
%Y_scale=(Y_max-Y_min)/2;% Divide by 2 bcs standard is -1 to +1
dz = z(2)-z(1);
% Creating the mass/weight matrix including weights in Y and Z
% Starting with weights in Y (NOT scaled to the domain size Y_min, Y_max)
%[nodes_y, wts_y_vec] = GLC_pwts(ny); % Vector
%wts_y_vec = Y_scale*dz*wts_y_vec;
% Mass matrix using the spacing in Y
wts_y_vec = y; %info.yy;
wts_y_vec = wts_y_vec'; % Taking transposeso as to make the array 1xny (just as in the other data from Philipp) instead of nyx1
wts_y = diag(wts_y_vec); % Diagonal matrix
wts_y_vec_uvw = repmat(wts_y_vec,1,3);
wts_y_uvw = diag(repmat(wts_y_vec,1,3)); % Diagonal matrix, repeat wts 3 times for u,v,w
%wts_y_uvw(ny+1:end,ny+1:end)=0;
% Next weights in Z (Scaled to the domain size in Z)
dz = z(2)-z(1); % Assuming all Z points are equally spaced
% wts_z = dz*eye(nz); % Identity matrix multiplied by dz
% % Hence the mass/weight matrix (yz) with diagonal entries of size ny*nz (whole size of matrix is ny*nz X ny*nz)
% M_yz = kron(wts_z,wts_y);
% 
% 
% % Another way is to create a mass matrix as a vector to save space (ny*nz X 1, instead of ny*nz X ny*nz)
% k = 1;
% M_yz_vec = zeros(ny*nz,1);
% for j=1:nz
%     for i=1:ny
%         M_yz_vec(k,1) = dz*wts_y_vec(i);
%         k=k+1;
%     end
% end
% 
% Weights in time
 dt = t(2)-t(1); % Assuming planes are saved at equal dts
% %wts_t_vec = dt*ones(npl,1); % Unit vector multiplied by dt
% % Mass/weight vector with YT
% k = 1;
% M_yt_vec = zeros(ny*npl,1);
% for j=1:npl
%     for i=1:ny
%         M_yt_vec(k,1) = dt*wts_y_vec(i);
%         k=k+1;
%     end
% end
 %Mass/Weight vector T (to add time coeffs. for energy)
 M_t_vec = dt*ones(npl,1); 

% cal_sum=0;
% for j=1:nz
%     %for i=1:ny
%     for i=1:ny        
%         %cal_sum=cal_sum+podd(j,i,1,101)*podd(j,i,1,101)*wts_y_vec(i);   
%         cal_sum=cal_sum+uxym(j,i,1)*uxym(j,i,1)*wts_y_vec(i);           
%     end
% end
% cal_sum
% 


disp('Compute FFT and POD');
tic
% do the FFT in z
% --> Fourier-transformed snaphots \hat{f}_k(y) COMPLEX

uxyf = single(fft(uxym,[],1)/sqrt(nz/2));
vxyf = single(fft(vxym,[],1)/sqrt(nz/2));
wxyf = single(fft(wxym,[],1)/sqrt(nz/2));

%For each plane and wave number, arranging u,v,w one after the other
%So that I can do POD(SVD) on all 3 components together
U = single(zeros(nz,3*ny,npl));
U(1:nz,1:ny,1:npl)         = uxyf(1:nz,1:ny,1:npl);
U(1:nz,ny+1:2*ny,1:npl)    = vxyf(1:nz,1:ny,1:npl);
U(1:nz,2*ny+1:3*ny,1:npl)  = wxyf(1:nz,1:ny,1:npl);   



% do POD of \hat{f]_k(y) in y
% % --> modes phipod(k,ny,m) COMPLEX
% % --> time coefficient: tt(time,m,k) COMPLEX % This is wrong, tt is npl,npl,nz
% phipod=single(zeros(nz,ny,npl));
% %spod=zeros(npl,npl);
% spod=zeros(nz,npl);
% %wpod=single(zeros(ny,npl,npl)); % wpod should be (nz,npl,npl)
% wpod=single(zeros(nz,npl,npl));
% %tt=single(zeros(npl,npl,ny));
% tt=single(zeros(npl,npl,nz));
% for k=1:nz
%   %Xr = reshape(squeeze(uxyf(k,1:ny,1:npl)),ny,npl);
%   Xr = reshape(squeeze(U(k,1:3*ny,1:npl)),3*ny,npl);  
%   %Xr_hat = (wts_y^0.5)*Xr;
%   Xr_hat = (wts_y_uvw^0.5)*Xr;
%   disp(sprintf('SVD of wavenumber=%i out of %i',k,nz));
%   [Upod_hat,Spod,Wpod] = svd(Xr_hat,'econ');
%   %Upod = (wts_y^(-0.5))*Upod_hat; % Removing the weights
%   Upod = (wts_y_uvw^(-0.5))*Upod_hat; % Removing the weights  
%   phipod(k,1:size(Upod,1),1:size(Upod,2)) = Upod;
%   spod(k,1:size(Spod,1)) = diag(Spod);
%   wpod(k,1:size(Wpod,1),1:size(Wpod,2)) = Wpod;
%   tt(:,:,k) = (diag(spod(k,:))*squeeze(wpod(k,:,:))').';
% end


% From Shiyu
% --> modes phipod(k,3*ny,3*ny) COMPLEX
% --> time coefficient: tt(npl,3*ny,k) COMPLEX phipod=zeros(nz,3*ny,3*ny,'single');
spod=zeros(nz,3*ny);
wpod=zeros(nz,npl,3*ny,'single');
tt=zeros(3*ny,npl,nz,'single');
phipod= zeros(nz,3*ny,3*ny);
for k=1:nz
  Xr = reshape(squeeze(U(k,1:3*ny,1:npl)),3*ny,npl);  
  Xr_hat = ((wts_y_uvw)^(0.5))*Xr;%From Shiyu (abs(wts_y_uvw)^0.5)*Xr;
  fprintf('SVD of wavenumber=%i out of %i \n',k,nz)
  [Upod_hat,Spod,Wpod] = svd(Xr_hat,'econ');
  % disp(sum(Wpod(:,1).*conj(Wpod(:,2))))
  Upod = (wts_y_uvw^(-0.5))*Upod_hat; % Removing the weights 
  phipod(k,:,:) = Upod;
  spod(k,:) = diag(Spod);
  wpod(k,:,:) = Wpod;
  tt(:,:,k) = Spod*(Wpod'); %% Wpod should be conjugate transposed
end
% End From Shiyu


% Finding wave-number corresponding to a particular physical size of
% structure in Z or wave-length(:
% zl = width of domain, obtained when reading in the planes
% kk(0:nz/2) = Array of wave-numbers in physical units
% lambda(0:nz/2) = Array of wave-lengths in physical units
% lambda_plus(0:nz/2) = Arrya of wave-lengths in + units
% Since kk starts with 0, the first entry in lambda and lambda_plus are
% infty, which we skip when using it or plotting it by choosing k+1
% So if we enter k=0 and choose k+1=1, that is the mean
kk = (2*pi)/zl*(0:nz/2);
lambda = (2*pi)./kk;
lambda_plus = lambda/l_star;

%%
%From Shiyu
% % ---- compute all the POD modes, split into individual real modes
% % podd(z,y,m,k):  mode for m=1..npl*2 and k=1:nz/2+1
% % bb(t,m,k):      time coefficient for m=1..npl*2 and k=1:nz/2+1
% % spod(m,k):      sqrt(energy) for m and k
% % 
bb=zeros(6*ny,npl,nz/2+1,'single');% Compared to mine Shiyu just fliped 2nd and 1st indices. He assumes size of modes is 2*3*ny (instead of 2*npl) and others are 0s)
bb(1:2:3*ny*2-1,:,:) = real(tt(:,:,1:nz/2+1));
bb(2:2:3*ny*2,:,:) = imag(tt(:,:,1:nz/2+1));
bb(:,:,1) = bb(:,:,1)/sqrt(2);
bb(:,:,end) = bb(:,:,end)/sqrt(2);
%End From Shiyu


per=3;%0.4;%0.4;%1; %Percent of strongest modes to be used
percent=40;%30;%5;%1; %floor((per/100)*npl);

%podd = zeros(nz,ny,2*npl,(nz/2)+1);
%podd = zeros(nz,3*ny,2*npl,(nz/2)+1);
podd = single(zeros(nz,3*ny,2*percent,(nz/2)+1));
%% Scaling wave number corr. to inner and outer regions (before iFFT) to go to hihger Re
pod=zeros(nz,3*ny,'single');
A=zeros(nz,3*ny,'single');
temp=zeros(nz,3*ny,'single');

%aaa_mean=zeros(percent,3*ny,'single'); % array to save mean flow of 8000 to be used while scaling re4430 to 8000 as the mean should be taken from 8000. Save this for k=0, m=0:percent-1
%aaa_mean = readmatrix('/scratch/ronith/inflow_POD/fourier_pod/fou_pod_uvw/higher_re_tetralith/aaa_mean_8000.txt'); % size (1:percent,1:3*ny) ie for k=0, m=1:percent

% Indices of outer and inner region to keep
out_beg = 8; %11; %4; %8; %4;%8;%4;%8;%4;%4;%6; % Remember that while it is good to include as low (bigger strcuture) as close to the mean as possible 
% (also after looking at the initial spectra to see the biggest wave length of intrest), 
% but this is limited by the domain width. This is bcs if we include 6 as % the lowest, then after scaling it 2x it moves 
% to the location 3. That is fine. But if I choose 1 as the lowest, then it
% cannot go to the location 0 as it belongs to the mean. If we have a wider
% domain then the largest wave length of interest will be more away from 0.
out_end = 20; %16; %13; %20; %13;%20;%13;%20;%29;%13; 
inn_beg = 21; %17; %19; %21; %19;%21;%19;%21;%32;%35;%32;
inn_end = 315; %279; %303; %315; %303;%315;%303;%315;%303;%384;%303;
sc_outer_energy = 1.25; %1.3; %1.5; %1.3; %2.6;  %1.8; %1.5; %1.3; %1.5; %1; % 1.5  to scale outer urms from Re2240 to Re8000, 1.3 to scale from Re4430 to 8000, 1.8 to scale from Re 790 to 8000.

% % Scaling from Re 4430 to 8000 (1.8059x) use the below:
% out_beg = 4;
% out_end = 13; 
% inn_beg = 19;%32;
% inn_end = 303;
%sc_outer_energy = 1.3;
% % Scaling from Re 2240 to 8000 (3.5714x) use the below:
% out_beg = 8;%4;
% out_end = 20;%29;%13; 
% inn_beg = 21;%35;%32;
% inn_end = 315;%303;
%sc_outer_energy = 1.5;
% To keep inner and outer regions in Re8000 for re8000_onlyIO case
%out_beg = 3;
%out_end = 7;
%inn_beg = 18;
%inn_end = 294;
%sc_outer_energy = 1.0;
% To go from Re 790 to 8000
%out_beg = 11;
%out_end = 16;
%inn_beg = 17;
%inn_end = 279;
%sc_outer_energy = 2.6; %2.5; %1.8;

% inverse FFT
%for k=[0 6:13]%[0 50:350 6:13]%0:12%nz/2 %12 
for k=[0 out_beg:out_end inn_beg:inn_end]%[0 6:13]%[0 50:350 6:13]%0:12%nz/2 %12     
  disp(sprintf('Computing modes with k=%i of %i',k,nz/2))  
  mask = zeros(nz,1);mask(k+1) = 2;

      k

  for m=0:percent-1%npl-1 

      aaa=zeros(nz,3*ny);
      aaa(:,:) = phipod(:,:,m+1).*repmat(mask,1,3*ny);
      %aaa_mean(m+1,:)=aaa(1,:); % array to save mean flow of 8000 to be used while scaling re4430 to 8000 as the mean should be taken from 8000.Save this for k=0, m=0:percent-1
      
      % Scaling outer wave numbers
      if (ismember(k,[0 out_beg:out_end]))% Outer region
          % Comment out the following two lines if I do not want to do any scaling
          %aaa(round((k+1)/scale),:)=aaa(k+1,:); % Moving to new wave number spot
          aaa(ceil((k+1)/sc_outer_sp),:)=aaa(k+1,:); % Moving to new wave number spot % Using ceil here when scaling 3.57 times from Re2240 as round will give 0 and Matlab starts from 1. In any case, we are filling the mean here, so this shld work for other cases as well as long as we are scaling to higher Re.
          if (k~=0 && sc_outer_sp~=1.0) % if k==0 then that is not shifted with scaling bcs it is the mean and so I should not set the one before scaling to 0.
            aaa(k+1,:)=0; % Setting the old wave number to zero
        %  elseif (k==0 && m==0)% if k==0, not shifted but use from 8000.
        %  %elseif (k==0)% && m==0)% if k==0, not shifted but use from 8000   
        %    aaa(k+1,:)=aaa_mean(m+1,:); % Use the mean from 8000. size (1:percent,1:3*ny) ie for k=0, m=1:percent
          end
      end

      %Scaling inner wave numbers
      if (ismember(k,inn_beg:inn_end))% Outer region
          % Comment out the following two lines if I do not want to do any scaling
          %aaa(round((k+1)/scale),:)=aaa(k+1,:); % Moving to new wave number spot
          aaa(round((k+1)/sc_inner_sp),:)=aaa(k+1,:); % Moving to new wave number spot % Using ceil here when scaling 3.57 times from Re2240 as round will give 0 and Matlab starts from 1. In any case, we are filling the mean here, so this shld work for other cases as well as long as we are scaling to higher Re.
          if (k~=0 && sc_inner_sp~=1.0) % if k==0 then that is not shifted with scaling bcs it is the mean and so I should not set the one before scaling to 0.
            aaa(k+1,:)=0; % Setting the old wave number to zero
        %  elseif (k==0 && m==0)% if k==0, not shifted but use from 8000.
        %  %elseif (k==0)% && m==0)% if k==0, not shifted but use from 8000   
        %    aaa(k+1,:)=aaa_mean(m+1,:); % Use the mean from 8000. size (1:percent,1:3*ny) ie for k=0, m=1:percent
          end
      end      


     pod = ifft(aaa(:,:),[],1)*sqrt(nz/2); % Commenting this when I brought the new line above for pod using aaa_new to do interp1 for inner instead of just rounding



    podd(:,:,m*2+1,k+1) = real(pod);
    podd(:,:,m*2+2,k+1) = imag(pod);
  end
end
podd(:,:,:,1) = podd(:,:,:,1)/sqrt(2);
podd(:,:,:,end) = podd(:,:,:,end)/sqrt(2);

%writematrix(aaa_mean,'aaa_mean_8000.txt');% array to save mean flow of 8000 to be used while scaling re4430 to 8000 as the mean should be taken from 8000.Save this for k=0, m=0:percent-1

%spod = spod(1:nz/2+1,1:npl)';
%spod = spod(1:nz/2+1,:)'; % To align with Shiyu's code
%spod(:,1) = spod(:,1)/2;
%spod(:,end) = spod(:,end)/2;
% 
%% Scaling outer modes in y (podd) to go to higher Re
% % Check by plotting before scaling. Remember that in the next set of for
% %loops podd will be overwritten to contain only scaled modes.
% m=1;
% m=m-1;
% k=10;
% figure()
% pcolor(z/l_star,y/l_star,podd(:,1:ny,m*2+1,k+1)')
% %surf(z/l_star,y/l_star,podd(:,1:ny,m*2+1,k+1)')
% shading interp
% colorbar
% xlabel('z^+')
% ylabel('y^+')
%title(sprintf('POD Mode m=%i k=%i',m+1,k))


[val,idx]=min(abs(y-(y(end)/sc_outer_sp))); % Since the y mesh is not uniform, find the index corr. to y_max/scale
yy=sc_outer_sp*y(1:idx);% Scale the y to go to higher Re
[ZZ,YY]=meshgrid(z,yy);
[ZZ2,YY2]=meshgrid(z,y'); % This uses the initial y dist. with wall refinement
 
for vel_comp=1:3
    for k=[0 out_beg:out_end]%0:nz/2  
      for m=0:percent-1%npl-1
        disp(sprintf('Scaling y for 3 vel.comp. for m=%i out of %i and for modes with k=%i of %i',m+1,percent,k,nz/2)) 
        if (vel_comp==1) % u comp.
            aa1=podd(:,1:idx,m*2+1,k+1)'; % Crop down the mode array
            AA1=interp2(ZZ,YY,aa1,ZZ2,YY2,'spline'); %spline interpolation
            podd(:,1:ny,m*2+1,k+1)=AA1'; % This overwrites podd be careful!
        elseif(vel_comp==2) % v comp.
            aa2=podd(:,ny+1:ny+idx,m*2+1,k+1)'; % Crop down the mode array
            AA2=interp2(ZZ,YY,aa2,ZZ2,YY2,'spline'); %spline interpolation
            podd(:,ny+1:2*ny,m*2+1,k+1)=AA2'; % This overwrites podd be careful!
        elseif(vel_comp==3) % w comp.
            aa3=podd(:,2*ny+1:2*ny+idx,m*2+1,k+1)'; % Crop down the mode array
            AA3=interp2(ZZ,YY,aa3,ZZ2,YY2,'spline'); %spline interpolation
            podd(:,2*ny+1:3*ny,m*2+1,k+1)=AA3'; % This overwrites podd be careful!
        end % if (vel_comp)
      end %for m=0:percent-1%npl-1
    end %for k=[0 6:13]%0:nz/2 
end %for vel_comp=1:3

% % Check by plotting after scaling. Remember that podd now only has scaled mode, as it has been overwritten just above.  
%m=1;
%m=m-1;
%k=10;
%figure();
%%surf(z/l_star,y/l_star,podd(:,1:ny,m*2+1,k+1)')%AA)%podd(:,1:ny,m*2+1,k+1)'
%pcolor(z/l_star,y/l_star,podd(:,1:ny,m*2+1,k+1)')%AA)%podd(:,1:ny,m*2+1,k+1)'
%shading interp
%colorbar
%%xticks(min(z(:)/l_star): 2000 :max(z(:)/l_star));
%%yticks(ceil((min(y(:)/l_star))/100)*100: 2000 :floor((max(y(:)/l_star))/100)*100;
% xlabel('z+')
% ylabel('y+')
% title(sprintf('POD Mode m=%i k=%i after scaling in y',m+1,k))

disp('Done scaling outer structures in y')

%% Scaling the inner region in y (run this only if scaling the inner modes, otherwise it might just be fine as well as sc_inner_sp=1)

% % Check by plotting before scaling. Remember that in the next set of for
% %loops podd will be overwritten to contain only scaled modes.
% m=1;
% m=m-1;
% k=30;
% figure()
% surf(z/l_star,y/l_star,podd(:,1:ny,m*2+1,k+1)')
% shading interp
% colorbar
% xlabel('z+')
% ylabel('y+')
% title(sprintf('POD Mode m=%i k=%i',m+1,k))

[val,idx]=min(abs(y-(y(end)/sc_inner_sp))); % Since the y mesh is not uniform, find the index corr. to y_max/scale
yy=sc_inner_sp*y(1:idx);% Scale the y to go to higher Re
[ZZ,YY]=meshgrid(z,yy);
[ZZ2,YY2]=meshgrid(z,y'); % This uses the initial y dist. with wall refinement
 
for vel_comp=1:3
    for k=[inn_beg:inn_end]%0:nz/2  
      for m=0:percent-1%npl-1
        disp(sprintf('Scaling y for 3 vel.comp. for m=%i out of %i and for modes with k=%i of %i',m+1,percent,k,nz/2)) 
        if (vel_comp==1) % u comp.
            aa1=podd(:,1:idx,m*2+1,k+1)'; % Crop down the mode array
            AA1=interp2(ZZ,YY,aa1,ZZ2,YY2,'spline'); %spline interpolation
            podd(:,1:ny,m*2+1,k+1)=AA1'; % This overwrites podd be careful!
        elseif(vel_comp==2) % v comp.
            aa2=podd(:,ny+1:ny+idx,m*2+1,k+1)'; % Crop down the mode array
            AA2=interp2(ZZ,YY,aa2,ZZ2,YY2,'spline'); %spline interpolation
            podd(:,ny+1:2*ny,m*2+1,k+1)=AA2'; % This overwrites podd be careful!
        elseif(vel_comp==3) % w comp.
            aa3=podd(:,2*ny+1:2*ny+idx,m*2+1,k+1)'; % Crop down the mode array
            AA3=interp2(ZZ,YY,aa3,ZZ2,YY2,'spline'); %spline interpolation
            podd(:,2*ny+1:3*ny,m*2+1,k+1)=AA3'; % This overwrites podd be careful!
        end % if (vel_comp)
      end %for m=0:percent-1%npl-1
    end %for k=[0 6:13]%0:nz/2 
end %for vel_comp=1:3

% % Check by plotting after scaling. Remember that podd now only has scaled mode, as it has been overwritten just above.  
% m=1;
% m=m-1;
% k=30;
% figure();
% surf(z/l_star,y/l_star,podd(:,1:ny,m*2+1,k+1)')%AA)%podd(:,1:ny,m*2+1,k+1)'
% shading interp
% colorbar
% xlabel('z+')
% ylabel('y+')
% title(sprintf('POD Mode m=%i k=%i after scaling in y',m+1,k))

disp('Done scaling inner and outer structures in y')


%%
% Reconstructing velocity fields with scaled outer peak and unscaled inner
% peak for Re8000 from Re4430 or 2240 to 8000 (just change the mode nos. and energy scaling accordingly in the top of this code.)


% Using mean from re8000
% bb_mean_re8000 = zeros(2,47);
% podd_mean_re8000 = zeros(nz,3*47); 
% y_uy_mean_re8000 =zeros(2,47);
% bb_mean_re8000   = readmatrix('/scratch/ronith/inflow_POD/fourier_pod/fou_pod_uvw/higher_re_tetralith/bb_mean_re8000.txt'); % Size of 1:npl
% podd_mean_re8000 = readmatrix('/scratch/ronith/inflow_POD/fourier_pod/fou_pod_uvw/higher_re_tetralith/podd_mean_re8000.txt'); % Size of 1:nz, 1:3*ny
% y_uy_mean_re8000(1:2,:) = readmatrix('/scratch/ronith/inflow_POD/fourier_pod/fou_pod_uvw/higher_re_tetralith/y_u_mean_re8000.txt'); % For y grid of re8000 and Umean, if needed
% % Removing duplicates present on 30, 31 y locations
% podd_mean_re8000(:,30) = [];  podd_mean_re8000(:,30+47) = [];  podd_mean_re8000(:,30+2*47) = [];  
% y_uy_mean_re8000(:,30) = [];
% % Since re8000 and re4430 have different y grids (especially in the outer region), interpolating from 8000 to 4430 grid
% podd_u_interp=zeros(nz,ny);
% podd_v_interp=zeros(nz,ny);
% podd_w_interp=zeros(nz,ny);

% Using mean from target
%[ss_1,ss_2]=size(yuv_target);
uvw_target = zeros(nz,3*ny);
for jj=1:nz
    sprintf('Interpolating at z station %i',jj)
    uvw_target(jj, 1:ny) = interp1(yuv_target(1,:)/l_star_target, yuv_target(2,:), y/l_star_target); % U
    uvw_target(jj, ny+1:2*ny) = interp1(yuv_target(1,:)/l_star_target, yuv_target(3,:), y/l_star_target);  % V
    uvw_target(jj, 2*ny+1:3*ny) = interp1(yuv_target(1,:)/l_star_target, yuv_target(4,:), y/l_star_target);  % W
end

%for jj=1:nz
%    sprintf('Interpolating at z station %i',jj)
%    podd_u_interp(jj,:) = interp1(y_uy_mean_re8000(1,:)/l_star_re8000,podd_mean_re8000(jj,1:47-1), y/l_star_re8000);
%    podd_v_interp(jj,:) = interp1(y_uy_mean_re8000(1,:)/l_star_re8000,podd_mean_re8000(jj,47:2*(47-1)), y/l_star_re8000);
%    podd_w_interp(jj,:) = interp1(y_uy_mean_re8000(1,:)/l_star_re8000,podd_mean_re8000(jj,2*47-1:3*(47-1)), y/l_star_re8000);
%    podd_mean_re8000(jj,1:ny)        = podd_u_interp(jj,:);
%    podd_mean_re8000(jj,ny+1:2*ny)   = podd_v_interp(jj,:);
%    podd_mean_re8000(jj,2*ny+1:3*ny) = podd_w_interp(jj,:);
%end


%if isempty(gcp('nocreate'))
%    parpool(12);
%end


% Interpolating time coefficients for the scaled case to slow down outer
% structures approriately
% Outer region
new_t       = 0+(0:npl-1)*dt;
new_t_sc    = 0+(0:npl-1)*(dt/sc_outer_t);
bb_sc_out       = zeros(size(bb)); % Scaled time coeffs, to be used only for outer structures 
for k=[0 out_beg:out_end]
    for m=0:percent-1
        orig_tcoeff1          = bb(m*2+1,:,k+1);
        orig_tcoeff2          = bb(m*2+2,:,k+1);
        bb_sc_out(m*2+1,:,k+1)    = interp1(new_t, orig_tcoeff1, new_t_sc, 'linear');
        bb_sc_out(m*2+2,:,k+1)    = interp1(new_t, orig_tcoeff2, new_t_sc, 'linear');
    end
end

% figure()
% plot(new_t,bb(2,:,out_beg+1),'-o') % Original time coeffs
% hold on
% plot(new_t_sc,bb_sc_out(2,:,out_beg+1),'-*') % Scaled time coeffs for outer region


% Inner region
clear new_t_sc;
clear orig_tcoeff1;
clear orig_tcoeff2;
new_t_sc    = 0+(0:npl-1)*(dt/sc_inner_t);
bb_sc_inn       = zeros(size(bb)); % Scaled time coeffs, to be used only for outer structures 
for k=[inn_beg:inn_end]
    for m=0:percent-1
        orig_tcoeff1          = bb(m*2+1,:,k+1);
        orig_tcoeff2          = bb(m*2+2,:,k+1);
        bb_sc_inn(m*2+1,:,k+1)    = interp1(new_t, orig_tcoeff1, new_t_sc, 'linear');
        bb_sc_inn(m*2+2,:,k+1)    = interp1(new_t, orig_tcoeff2, new_t_sc, 'linear');
    end
end

% figure()
% plot(new_t,bb(2,:,inn_beg+1),'-o') % Original time coeffs
% hold on
% plot(new_t_sc,bb_sc_inn(2,:,inn_beg+1),'-*') % Scaled time coeffs for inner region

%% Reconstruct velocity fields

urec3 = single(zeros(nz,3*ny,npl));%single(zeros(nz,3*ny,1400));
for j=0:npl-1%1400-1%npl-1
    disp(sprintf('Reconstructing outer peak, plane j=%i out of %i',j+1,npl))
 for k=[0 out_beg:out_end inn_beg:inn_end]%[0 6:13]%3:6]%[0 6:13]%[0 3:10]%[0 7:10] % Outer Peak %0:nz/2 
    %   if (ismember(k,[0 out_beg:out_end]))%(k==10) % Scaling time coefficients to go to higher Re
    % %  %if (ismember(k,[0 3:6]))%(k==10) % Scaling time coefficients to go to higher Re    
    %    loc_scale=1;%(1/sqrt(2))*scale;%1;%1.4;%1;%scale;%1.2;%1.0;%1.4;%1.0;%1.48;%0.5;%1; % Scaling wavenumbers to go to higher Re. To go to twice higher Re, give 2 here. But now it is initialised in the begining
    %  else
    %    loc_scale=1;
    %   end
  %    loc_scale=1;
     %for k=14:28 %Inner Peak    
      for m=0:percent-1%0%0:percent-1%npl-1
        %urec3(:,:,j+1) = urec3(:,:,j+1) +
        %bb(j+1,m*2+1,k+1)*podd(:,:,m*2+1,k+1); 
        %urec3(:,:,j+1) = urec3(:,:,j+1) + bb(j+1,m*2+2,k+1)*podd(:,:,m*2+2,k+1);  
        % For size comp. from Shiyu's code % Compared to mine Shiyu just fliped 2nd and 1st indices. He assumes size of modes is 2*3*ny (instead of 2*npl) and others are 0s)
        if (k==0 && m==0)
            %disp('Using mean from Re8000');
            loc_scale=1;
            urec3(:,:,j+1) = urec3(:,:,j+1) + loc_scale*uvw_target(:,:);            
          %  urec3(:,:,j+1) = urec3(:,:,j+1) + loc_scale*bb_mean_re8000(j+1)*podd_mean_re8000(:,:);
        % elseif (ismember(k,[0 inn_beg:inn_end])) % Use existing time coeff for inner region
        %     urec3(:,:,j+1) = urec3(:,:,j+1) + loc_scale*bb(m*2+1,j+1,k+1)*podd(:,:,m*2+1,k+1);
        %     urec3(:,:,j+1) = urec3(:,:,j+1) + loc_scale*bb(m*2+2,j+1,k+1)*podd(:,:,m*2+2,k+1);
        % elseif (ismember(k,[0 out_beg:out_end inn_beg:inn_end])) % Use interpolated time coeff for inner & outer region
        %    % urec3(:,:,j+1) = urec3(:,:,j+1) + loc_scale*bb_sc(m*2+1,j+1,k+1)*podd(:,:,m*2+1,k+1);
        %    % urec3(:,:,j+1) = urec3(:,:,j+1) + loc_scale*bb_sc(m*2+2,j+1,k+1)*podd(:,:,m*2+2,k+1);     
        % 
        %     urec3(:,:,j+1) = urec3(:,:,j+1) + loc_scale*bb(m*2+1,j+1,k+1)*podd(:,:,m*2+1,k+1);
        %     urec3(:,:,j+1) = urec3(:,:,j+1) + loc_scale*bb(m*2+2,j+1,k+1)*podd(:,:,m*2+2,k+1); 

        elseif (ismember(k,[0 out_beg:out_end])) % Use interpolated time coeff for inner & outer region
            %  Scaling fluctuations in u,v,w using energy scaling of urms
           loc_scale= sc_outer_energy; %1.3; %1.5; %1; % 1.5  to scale outer urms from Re2240 to Re8000 and 1.3 to scale from Re4430 to 8000.
           urec3(:,:,j+1) = urec3(:,:,j+1) + loc_scale*bb_sc_out(m*2+1,j+1,k+1)*podd(:,:,m*2+1,k+1);
           urec3(:,:,j+1) = urec3(:,:,j+1) + loc_scale*bb_sc_out(m*2+2,j+1,k+1)*podd(:,:,m*2+2,k+1);
          
          % % To scale only energy of u component of fluctuations splitting
          %  % between u comp (1:ny) and v,w (ny+1:end)
          % loc_scale = sc_outer_energy; %1.3; %1.5; %1; % 1.5  to scale outer urms from Re2240 to Re8000 and 1.3 to scale from Re4430 to 8000.
          % urec3(:,1:ny,j+1) = urec3(:,1:ny,j+1) + loc_scale*bb_sc_out(m*2+1,j+1,k+1)*podd(:,1:ny,m*2+1,k+1);
          % urec3(:,1:ny,j+1) = urec3(:,1:ny,j+1) + loc_scale*bb_sc_out(m*2+2,j+1,k+1)*podd(:,1:ny,m*2+2,k+1);
          % loc_scale=1;
          % urec3(:,ny+1:end,j+1) = urec3(:,ny+1:end,j+1) + loc_scale*bb_sc_out(m*2+1,j+1,k+1)*podd(:,ny+1:end,m*2+1,k+1);
          % urec3(:,ny+1:end,j+1) = urec3(:,ny+1:end,j+1) + loc_scale*bb_sc_out(m*2+2,j+1,k+1)*podd(:,ny+1:end,m*2+2,k+1);
        elseif (ismember(k,[inn_beg:inn_end])) % Use interpolated time coeff for inner & outer region
           loc_scale=1;
           urec3(:,:,j+1) = urec3(:,:,j+1) + loc_scale*bb_sc_inn(m*2+1,j+1,k+1)*podd(:,:,m*2+1,k+1);
           urec3(:,:,j+1) = urec3(:,:,j+1) + loc_scale*bb_sc_inn(m*2+2,j+1,k+1)*podd(:,:,m*2+2,k+1);   
           % urec3(:,:,j+1) = urec3(:,:,j+1) + loc_scale*bb(m*2+1,j+1,k+1)*podd(:,:,m*2+1,k+1);
           % urec3(:,:,j+1) = urec3(:,:,j+1) + loc_scale*bb(m*2+2,j+1,k+1)*podd(:,:,m*2+2,k+1);             
        end
      end
 end 
end