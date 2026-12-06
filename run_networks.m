function run_networks(whichCase, outDir)
% Ten adaptations by Sheriff Akeeb from Spring 2025 neuroscience course examples.
% Cases 4 and 5 require fsolve (Optimization Toolbox).
% Run run_networks for the complete set or pass a case number.
% Each case uses its own local variables. Existing figures are left open.
if nargin < 2, outDir = fullfile(pwd, 'results', 'run_networks'); end
if ~exist(outDir, 'dir'), mkdir(outDir); end
jobs = {@experiment_13, @experiment_14, @experiment_15, @experiment_17, @experiment_19, @experiment_32, @experiment_33, @experiment_34, @experiment_35, @experiment_36};
names = {'FHN_2cells_euler_chem_syn', 'FHN_2cells_euler_chem_syn_PIR', 'FHN_2cells_euler_elec', 'FN_saddle_node', 'FN_sup_Hopf', 'pair_FNs_exc_sigm', 'pair_FNs_inh_line', 'pair_FNs_inh_sign', 'pair_FNs_inh_sign_alpha', 'pair_NO_Hyst_FNs_inh_alpha'};
if nargin < 1, whichCase = 1:numel(jobs); end
for i = whichCase(:)'
    fprintf('Running %s\n', names{i});
    before = findall(groot,'Type','figure');
    jobs{i}();
    drawnow
    figs = setdiff(findall(groot,'Type','figure'), before);
    for j = 1:numel(figs)
        filename = sprintf('%s_%02d.png', names{i}, j);
        print(figs(j), fullfile(outDir, filename), '-dpng', '-r160');
    end
end
end

% Source: FHN_2cells_euler_chem_syn.m
function experiment_13()
tic
tmax=2000; % max time in seconds
step=0.2;       % time step in msec

%-----Cellular parameters ---------------
eps=0.02;
Vshift=0.;
alpha=1;
beta=0.01;

% Constant stimuli if any
gsyn12=0.02;
gsyn21=0.02;

Erev=-2;

Iext=-0.1;
t1=600; % this time is in msec
t2=650; % this time is in msec

time=zeros(tmax/step,1);vv1=time;vv2=time;Caa1=time;Caa2=time;
ss1=time;ss2=time;

V1= 2; V2= -2; Ca1=.61; Ca2=-0.6; s1=0; s2=0;

tt=0;
i=0;
while (tt < tmax)
%pulse
 if tt>t1 && tt<t2
 Iapp=Iext;
 else
      Iapp=0.;
 end
    
V1 =V1 +step*( V1-V1.^3 - Ca1 + Iapp -gsyn21*s2*(V1-Erev));
V2 =V2 +step*( V2-V2.^3 - Ca2        - gsyn12*s1*(V2-Erev));
Ca1=Ca1+step*(eps*(V1-Vshift-Ca1 ));
Ca2=Ca2+step*(eps*(V2-Vshift-Ca2));
s1=s1  +step*(alpha*(1-s1)/(1+exp(-50*(V1))))-beta*s1;
s2=s2  +step*(alpha*(1-s2)/(1+exp(-50*(V2))))-beta*s2;
tt=tt+step;
i=i+1;
time(i)=tt;
vv1(i)=V1;
vv2(i)=V2;
Caa1(i)=Ca1;
Caa2(i)=Ca2;

%plot (tt,V1,'.','Color','blue');
%hold on
%drawnow; 

ss1(i)=s1;
ss2(i)=s2;

end  
 
toc     

figure;

subplot(4,1,1)
plot(time,vv1,'Color',[0 0  .7],'LineWidth',1.5)
hold on
xlim([0 tmax]) 
ylim([-2 2])
xlabel('Time'),ylabel('Voltage')
 
subplot(4,1,2)
plot(time,vv2,'Color',[0 .7 0],'LineWidth',1.5)
hold on
xlabel('Time'),ylabel('Voltage')
xlim([0 tmax]) 
ylim([-2 2])

subplot(4,1,3)
plot(time,Caa1,'Color',[0 0  .7],'LineWidth',1.5)
hold on
plot(time,Caa2,'Color',[0 .7  0],'LineWidth',1.5)
hold on
%ylim([0.5 1.05])
xlim([0 tmax])
xlabel('Time'),ylabel('[Ca]','Fontsize', 16)

subplot(4,1,4)
   plot(time,ss1,'Color',[0.0 0.0 0.7],'LineWidth',1.5)
   hold on
   plot(time,ss2,'Color',[0.0 0.6 0.0],'LineWidth',1.5)
   hold on
   ylim([0 1.1])
   xlim([0 tmax])
%   

figure;

plot(Caa1,vv1,'Color',[0 0  1],'LineWidth',1.5)
hold on
  
V = [-2:0.1:2];
VN =V - V.^3 + -gsyn12*(V1-Erev);   % V-nullcline
plot (VN,V,'Color',[0.5 0.5 0.5])
hold on
VN = V - V.^3 + 0*Iext;   % V-nullcline
plot (VN,V,'Color',[0.2 0.2 0.2])
hold on
CaN=(V-Vshift); % Ca-nullcline
plot (CaN,V,'Color',[0.8 0.2 0.2])
hold on 
xlim([-1 1]) 
ylim([-2 2])
 xlabel('[Ca]-variable','Fontsize', 16),ylabel('Voltage','Fontsize', 16)
end

% Source: FHN_2cells_euler_chem_syn_PIR.m
function experiment_14()
tic
tmax=2000; % max time in seconds
step=0.2;       % time step in msec

%-----Cellular parameters ---------------
eps=0.02;
Vshift=-0.2;
alpha=1;
beta=0.01;

% Constant stimuli if any
gsyn12=0.01;
gsyn21=0.01;

Erev=-2;

Iext=-0.01;
t1=600; % this time is in msec
t2=650; % this time is in msec

time=zeros(tmax/step,1);vv1=time;vv2=time;Caa1=time;Caa2=time;
ss1=time;ss2=time;

V1= 2; V2= -2; Ca1=.61; Ca2=-0.6; s1=0; s2=0;

tt=0;
i=0;
while (tt < tmax)
%pulse
 if tt>t1 && tt<t2
 Iapp=Iext;
 else
      Iapp=0.;
 end
    
V1 =V1 +step*( V1-V1.^3 - Ca1 + Iapp -gsyn21*s2*(V1-Erev));
V2 =V2 +step*( V2-V2.^3 - Ca2        - gsyn12*s1*(V2-Erev));
Ca1=Ca1+step*(eps*(V1-Vshift-Ca1 ));
Ca2=Ca2+step*(eps*(V2-Vshift-Ca2));
s1=s1  +step*(alpha*(1-s1)/(1+exp(-50*(V1))))-beta*s1;
s2=s2  +step*(alpha*(1-s2)/(1+exp(-50*(V2))))-beta*s2;
tt=tt+step;
i=i+1;
time(i)=tt;
vv1(i)=V1;
vv2(i)=V2;
Caa1(i)=Ca1;
Caa2(i)=Ca2;

%plot (tt,V1,'.','Color','blue');
%hold on
%drawnow; 

ss1(i)=s1;
ss2(i)=s2;

end  
 
toc     

figure;

subplot(4,1,1)
plot(time,vv1,'Color',[0 0  .7],'LineWidth',1.5)
hold on
xlim([0 tmax]) 
ylim([-2 2])
xlabel('Time'),ylabel('Voltage')
 
subplot(4,1,2)
plot(time,vv2,'Color',[0 .7 0],'LineWidth',1.5)
hold on
xlabel('Time'),ylabel('Voltage')
xlim([0 tmax]) 
ylim([-2 2])

subplot(4,1,3)
plot(time,Caa1,'Color',[0 0  .7],'LineWidth',1.5)
hold on
plot(time,Caa2,'Color',[0 .7  0],'LineWidth',1.5)
hold on
%ylim([0.5 1.05])
xlim([0 tmax])
xlabel('Time'),ylabel('[Ca]','Fontsize', 16)

subplot(4,1,4)
   plot(time,ss1,'Color',[0.0 0.0 0.7],'LineWidth',1.5)
   hold on
   plot(time,ss2,'Color',[0.0 0.6 0.0],'LineWidth',1.5)
   hold on
   ylim([0 1.1])
   xlim([0 tmax])
%   

figure;

plot(Caa1,vv1,'Color',[0 0  1],'LineWidth',1.5)
hold on
  
V = [-2:0.1:2];
VN =V - V.^3 + -gsyn12*(V1-Erev);   % V-nullcline
plot (VN,V,'Color',[0.5 0.5 0.5])
hold on
VN = V - V.^3 + 0*Iext;   % V-nullcline
plot (VN,V,'Color',[0.2 0.2 0.2])
hold on
CaN=(V-Vshift); % Ca-nullcline
plot (CaN,V,'Color',[0.8 0.2 0.2])
hold on 
xlim([-1 1]) 
ylim([-2 2])
 xlabel('[Ca]-variable','Fontsize', 16),ylabel('Voltage','Fontsize', 16)
end

% Source: FHN_2cells_euler_elec.m
function experiment_15()
tic
tmax=2000; % max time in seconds
step=0.2;       % time step in msec

%-----Cellular parameters ---------------
eps=0.02;
Vshift=-0.2;
alpha=.1;
beta=0.01;

% Constant stimuli if any
gsyn=-0.04;

Iext=0.2;
Iapp=Iext;
t1=100; % this time is in msec
t2=2000; % this time is in msec

time=zeros(tmax/step,1);vv1=time;vv2=time;Caa1=time;Caa2=time;

V1= -2; V2= -2; Ca1=-.8; Ca2=-0.89; 

tt=0;
i=0;
while (tt < tmax)
    
V1 =V1 +step*( V1-V1.^3 - Ca1 + Iapp - gsyn*(V1-V2));
V2 =V2 +step*( V2-V2.^3 - Ca2 + Iapp  -gsyn*(V2-V1));
Ca1=Ca1+step*(eps*(V1-Vshift-Ca1 ));
Ca2=Ca2+step*(eps*(V2-Vshift-Ca2));
tt=tt+step;
i=i+1;
time(i)=tt;
vv1(i)=V1;
vv2(i)=V2;
Caa1(i)=Ca1;
Caa2(i)=Ca2;

%plot (tt,V1,'.','Color','blue');
%hold on
%drawnow; 

end  
 
toc     

figure;

subplot(4,1,1)
plot(time,vv1,'Color',[0 0  .7],'LineWidth',1.5)
hold on
plot(time,vv2,'Color',[0 .7 0],'LineWidth',1.5)
hold on
xlim([0 tmax]) 
ylim([-2 2])
xlabel('Time'),ylabel('Voltage')
 
subplot(4,1,2)
plot(time,vv2,'Color',[0 .7 0],'LineWidth',1.5)
hold on
xlabel('Time'),ylabel('Voltage')
xlim([0 tmax]) 
ylim([-2 2])

subplot(4,1,3)
plot(time,Caa1,'Color',[0 0  .7],'LineWidth',1.5)
hold on
plot(time,Caa2,'Color',[0 .7  0],'LineWidth',1.5)
hold on
%ylim([0.5 1.05])
xlim([0 tmax])
xlabel('Time'),ylabel('[Ca]','Fontsize', 16)

% subplot(4,1,4)
%    plot(time,ss1,'Color',[0.0 0.0 0.7],'LineWidth',1.5)
%    hold on
%    plot(time,ss2,'Color',[0.0 0.6 0.0],'LineWidth',1.5)
%    hold on
% %   %ylim([0 .02])
%    xlim([0 tmax])
%   

figure;

plot(Caa1,vv1,'Color',[0 0  1],'LineWidth',1.5)
hold on
plot(Caa2,vv2,'Color',[0 1  0],'LineWidth',2.5)
hold on
  
V = [-2:0.01:2];
VN =V - V.^3  +Iext;   % V-nullcline
plot (VN,V,'.','Color',[0.5 0.5 0.5])
hold on
CaN=(V-Vshift); % Ca-nullcline
plot (CaN,V,'Color',[0.8 0.2 0.2])
hold on 
xlim([-1 1]) 
ylim([-2 2])
 xlabel('[Ca]-variable','Fontsize', 16),ylabel('Voltage','Fontsize', 16)
end

% Source: FN_saddle_node.m
function experiment_17()
%
%                     Fitzhugh-Nagumo Model
%          Subcritical and supercritical Hopf Bifurcations
%                
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

figure('Position',[1 200 1100 1000]); % Specify window size
%global I;   % Need this so that function "f" knows about variable I
eps=0.1;
shift=.1;
k=5;
I=0.1
%for I = [1.4:-0.01:0.6];  % Loop over different values of applied current I

    for I = [.68:0.0001:.7];
f = @(t,y) [ y(1) - y(1).^3/3 - y(2) + I; eps*(1/(1+exp(-k*(y(1)+shift)))- 0.5*y(2)) ];
g = @(y) f(0,y);

                      % Eigenvalues of Jacobian

V = [-3:0.02:3];
WN = 1./(1+exp(-k*(V+shift)))/0.5;  % W-nullcline
VN = V - V.^3/3 + I;   % V-nullcline

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  1     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,2,1);
hold off;
plot(WN,V, 'r-.', 'linewidth', 1);    % plot the W-nullcline
hold on;
plot(VN,V, 'k', 'linewidth', 1);   % plot the V-nullcline
hold on 

[T Y] = ode45(f, [0 2200], [-1, 2]);
plot(Y(:,2), Y(:,1), 'b-', 'linewidth', 1.5);

opts = optimset('Display','off');
fp = fsolve(g, [Y(end,1), Y(end,2)],opts); 
%fp = fsolve(g, [0, -1.5],opts); 
%fp = fsolve(g, [0, -2],opts); % Find the fixed point

Vss = fp(1); Wss = fp(2);   % Get the steady-state V and W values from "fp"
J = [ [1 - Vss^2, -1]; [eps*(exp(-k*(Vss+shift)))*k./(1+exp(-k*(Vss+shift)))^2,  -0.5*eps ]];  % The Jacobian
Lambda = eig(J);    
plot(Wss,Vss, '*', 'color','g');
hold on 
plot(Y(end,2),Y(end,1), '*', 'color','b');
hold on 

title(['Phase plane, I=', num2str(I)], 'fontsize', 16);
xlabel('gating variable h(t)'); ylabel(' voltage V(t)');
axis([-0.5 2.5 -2.5 2.5]);

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  2     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,2,2); hold off;
plot(T, Y(:,1), 'b-', 'linewidth', 1.5); hold on;
plot([0 2000],[Vss Vss],'b:', 'linewidth', 1.5);
title('Voltage vs time', 'fontsize', 16);
xlabel('time'); ylabel('V(t)');
axis tight;

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  3     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,2,3); hold on;

%if real(Lambda(1)) > 0
    color1 = [1 0 1];   % Red color  ([R G B] values)
%else 
    color2 = [0 1 1];   % Blue color ([R G B] values)
%end;
plot(real(Lambda(1)),imag(Lambda(1)), '*', 'color', color1);
plot(real(Lambda(2)),imag(Lambda(2)), '*', 'color', color2);
title(['Real(\lambda)=',num2str(real(Lambda(2)))], 'fontsize', 12);
axis tight;

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  4     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,2,4); hold on;
[T Y] = ode45(f, [0 200], Y(length(T),:) );  % Run some more in order;  % to settle at equilibrium
plot(I, min(Y(:,1)), 'g.');       % minimum of V(t): 
plot(I, max(Y(:,1)), 'b.');       % maximum of V(t): 
plot(I,Vss,'color',color2);    % Fixed point: a red or blue point
title('Bifurcation diagram (V_{min}, V_{max}, V*)', 'fontsize', 12);
xlabel('I'); ylabel('V equilibrium');
axis tight;
drawnow;

end;
end

% Source: FN_sup_Hopf.m
function experiment_19()
%
%                     Fitzhugh-Nagumo Model
%          Subcritical and supercritical Hopf Bifurcations
%                
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

figure('Position',[1 200 1200 1000]); % Specify window size
%global I;   % Need this so that function "f" knows about variable I
eps=0.2;
for I = [0.52:0.0006:.8];  % Loop over different values of applied current I

f = @(t,y) [ (y(1) - y(1).^3 - y(2) + I); eps*(y(1) + 0.7 - y(2)) ];
g = @(y) f(0,y);

fp = fsolve(g,[0 1],optimset('Display','off'));       % Find the fixed point
Vss = fp(1); Wss = fp(2);   % Get the steady-state V and W values from "fp"
J = [ [1 - 3*Vss^2, -1]; [eps, -eps]];  % The Jacobian
Lambda = eig(J);                          % Eigenvalues of Jacobian

V = [-3:0.05:3];
WN = (V + 0.7) ;  % W-nullcline
VN = V - V.^3 + I;   % V-nullcline

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  1     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,2,1);
hold off;
plot(WN,V, 'k-', 'linewidth', 1);    % plot the W-nullcline
hold on;
plot(VN,V, 'k-.', 'linewidth', 1);   % plot the V-nullcline
hold on 
plot(Wss,Vss, '*', 'color','g');
hold on 

options = odeset('RelTol',1e-6,'AbsTol',[1e-8 1e-8]);
[T,Y] = ode15s(f,(0:0.1:450),[-0.53,.45],options);
plot(Y(:,2), Y(:,1), 'b-', 'linewidth', 1.5);
hold on
%plot(Y1(:,2), Y1(:,1), 'r-', 'linewidth', 1.5);
title(['Phase plane, I=', num2str(I)], 'fontsize', 16);
xlabel('V(t)'); ylabel('W(t)');
axis([-.1 1.5 -1.5 1.5]);

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  2     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,2,2); hold off;
plot(T, Y(:,1), 'b-', 'linewidth', 1.5); hold on;
plot([0 90],[Vss Vss],'k:', 'linewidth', 1.5);
title('Voltage vs time', 'fontsize', 16);
xlabel('time'); ylabel('V(t)');
axis tight;

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  3     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,2,3); hold on;

%if real(Lambda(1)) > 0
    color1 = [1 0 1];   % Red color  ([R G B] values)
%else 
    color2 = [0 1 1];   % Blue color ([R G B] values)
%end;
plot(real(Lambda(1)),imag(Lambda(1)), '*', 'color', color1);
plot(real(Lambda(2)),imag(Lambda(2)), '*', 'color', color2);
title(['Real(\lambda)=',num2str(real(Lambda(1)))], 'fontsize', 16);
axis tight;

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  4     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,2,4); hold on;
[T Y] = ode15s(f, [0 400], Y(length(T),:) );  % Run some more in order to settle at equilibrium
plot(I, min(Y(:,1)), 'b.');       % minimum of V(t): a magenta point
plot(I, max(Y(:,1)), 'b.');       % maximum of V(t): a magenta point
plot(I,Vss,'color','b');    % Fixed point: a red or blue point
title('Bifurcation diagram (V_{min}, V_{max}, V*)', 'fontsize', 12);
xlabel('I'); ylabel('V equilibrium');
axis tight;
drawnow;

end;
end

% Source: pair_FNs_exc_sigm.m
function experiment_32()
figure;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%close all 

%figure('Position',[1 200 1000 1000]); % Specify window size
%global I;   % Need this so that function "f" knows about variable I
eps=0.003;
shift=0.08;
k=10;
k2=7;
I=0.42;
g12=0.002;
g21=0.002;

f = @(t,y) [y(1)-y(1).^3 - y(2) + I-g21*(y(1)-1.5)./(1+exp(-k*(y(3)))); eps*(1/(1+exp(-k2*(y(1)+shift)))-y(2));  y(3)-y(3).^3 - y(4) + I-g12*(y(3)-1.5)./(1+exp(-k*(y(1)))); eps*(1./(1+exp(-k2*(y(3)+shift)))- y(4)) ];

V1 =[-3:0.01:3];
WN = 1./(1+exp(-k2*(V1+shift)));  % W-nullcline
VN = V1 - V1.^3 + I;             % V-nullcline
VP = V1 - V1.^3 + I -g12*(V1-1.5);

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  1     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,1,1);
hold off;
plot(WN,V1, 'Color', [.5 .5 .5], 'linewidth', 1);    % plot the W-nullcline
hold on;
plot(VN,V1, 'Color', [.5 .5 .5], 'linewidth', 1);   % plot the V-nullcline
hold on 
plot(VP,V1, '--', 'Color', [.5 .0 .0], 'linewidth', 1);   % plot the V-nullcline
hold on 
axis([-0.1 1.1 -1.3 1.3]);


[T,Y] = ode45(f,(0:0.1:12000),[-0.5; -.1; -.5; 0.8]);

plot(Y(:,2), Y(:,1), 'b', 'linewidth', 2);
hold on
plot(Y(:,4), Y(:,3), 'g', 'linewidth', 2);
hold on 

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  2     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,1,2); hold off;
plot(T, Y(:,1), 'b', 'linewidth', 2); hold on;
hold on

plot(T, Y(:,3), 'g', 'linewidth', 2); hold on;
hold on

title('Voltage vs time', 'fontsize', 16);
xlabel('time'); ylabel('V(t)');
axis tight;
end

% Source: pair_FNs_inh_line.m
function experiment_33()
figure;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%close all 

%figure('Position',[1 200 1000 1000]); % Specify window size
%global I;   % Need this so that function "f" knows about variable I
eps=0.005;
k=10;
I=0.7;
%0.6
g12=.06;
g21=.01;

f = @(t,y) [y(1)-y(1).^3-y(2)+I-g21*(y(1)+1.5)./(1+exp(-k*(y(3))));...
    eps*(y(1)+0.7-0.8*y(2)); ...
            y(3)-y(3).^3-y(4)+I-g12*(y(3)+1.5)./(1+exp(-k*(y(1))));...
    eps*(y(3)+0.7-0.8*y(4)) ];

V1 =[-3:0.01:3];
WN = (V1 + 0.7) / 0.8;;  % W-nullcline
VN = V1 - V1.^3 + I;   % V-nullcline
VP = V1 - V1.^3 + I -g12*(V1+1.5);

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  1     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,1,1);
hold off;
plot(WN,V1, 'Color', [.5 .5 .5], 'linewidth', 1);    % plot the W-nullcline
hold on;
plot(VN,V1, 'Color', [.5 .5 .5], 'linewidth', 1);   % plot the V-nullcline
hold on 
plot(VP,V1,'--','Color', [.5 .0 .0], 'linewidth', 1);   % plot the V-nullcline
hold on 


[T,Y] = ode45(f,(0:0.1:6000),[0; .8; 0; .1]);

plot(Y(:,2), Y(:,1), 'b', 'linewidth', 2);
hold on
plot(Y(:,4), Y(:,3), 'g', 'linewidth', 2);
hold on 

title(['Phase plane, I=', num2str(I)], 'fontsize', 16);
xlabel('V(t)'); ylabel('W(t)');
axis([0. 1. -1.3 1.3]);

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  2     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,1,2); hold off;
plot(T, Y(:,1), 'b', 'linewidth', 2); hold on;
hold on

plot(T, Y(:,3), 'g', 'linewidth', 2); hold on;
hold on

title('Voltage vs time', 'fontsize', 16);
xlabel('time'); ylabel('V(t)');
axis tight;
end

% Source: pair_FNs_inh_sign.m
function experiment_34()
figure;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%close all 

%figure('Position',[1 200 1000 1000]); % Specify window size
%global I;   % Need this so that function "f" knows about variable I
eps=0.003;
shift=0.08;
k=10;
k2=7;
I=0.42;
g12=0.05;
g21=0.01;

f = @(t,y) [y(1)-y(1).^3 - y(2) + I-g21*(y(1)+1.5)./(1+exp(-k*(y(3)))); eps*(1/(1+exp(-k2*(y(1)+shift)))-y(2));  y(3)-y(3).^3 - y(4) + I-g12*(y(3)+1.5)./(1+exp(-k*(y(1)))); eps*(1./(1+exp(-k2*(y(3)+shift)))- y(4)) ];

V1 =[-3:0.01:3];
WN = 1./(1+exp(-k2*(V1+shift)));  % W-nullcline
VN = V1 - V1.^3 + I;             % V-nullcline
VP = V1 - V1.^3 + I -g12*(V1+1.5);

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  1     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,1,1);
hold off;
plot(WN,V1, 'Color', [.5 .5 .5], 'linewidth', 1);    % plot the W-nullcline
hold on;
plot(VN,V1, 'Color', [.5 .5 .5], 'linewidth', 1);   % plot the V-nullcline
hold on 
plot(VP,V1, '--', 'Color', [.5 .0 .0], 'linewidth', 1);   % plot the V-nullcline
hold on 
axis([-0.1 1.1 -1.3 1.3]);


[T,Y] = ode45(f,(0:0.1:12000),[-0.5; .81; -.5; 0.8]);

plot(Y(:,2), Y(:,1), 'b', 'linewidth', 2);
hold on
plot(Y(:,4), Y(:,3), 'g', 'linewidth', 2);
hold on 

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  2     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,1,2); hold off;
plot(T, Y(:,1), 'b', 'linewidth', 2); hold on;
hold on

plot(T, Y(:,3), 'g', 'linewidth', 2); hold on;
hold on

title('Voltage vs time', 'fontsize', 16);
xlabel('time'); ylabel('V(t)');
axis tight;
end

% Source: pair_FNs_inh_sign_alpha.m
function experiment_35()
figure;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%close all 

%figure('Position',[1 200 1000 1000]); % Specify window size
%global I;   % Need this so that function "f" knows about variable I
eps=0.003;
shift=0.08;
k=10;
k2=10;
I=0.42;
g12=0.02;
g21=0.02;

alpha=0.01;
beta= 0.005;

f = @(t,y) [y(1)-y(1).^3 - y(2) + I-g21*(y(1)+1.5)*y(6); ...
            eps*(1/(1+exp(-k2*(y(1)+shift)))-y(2)); ...
            y(3)-y(3).^3 - y(4) + I-g12*(y(3)+1.5)*y(5);...
            eps*(1./(1+exp(-k2*(y(3)+shift)))- y(4));...
           alpha*(1-y(5))./(1+exp(-k*(y(1))))-beta*y(5);...
           alpha*(1-y(6))./(1+exp(-k*(y(3))))-beta*y(6)];

V1 =[-3:0.01:3];
WN = 1./(1+exp(-k2*(V1+shift)));  % W-nullcline
VN = V1 - V1.^3 + I;             % V-nullcline
VP = V1 - V1.^3 + I -g12*(V1+1.5);

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  1     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(3,1,1);
hold off;
plot(WN,V1, 'Color', [.5 .5 .5], 'linewidth', 1);    % plot the W-nullcline
hold on;
plot(VN,V1, 'Color', [.5 .5 .5], 'linewidth', 1);   % plot the V-nullcline
hold on 
plot(VP,V1, '--', 'Color', [.5 .0 .0], 'linewidth', 1);   % plot the V-nullcline
hold on 
axis([-0.5 1.5 -1.3 1.3]);


[T,Y] = ode45(f,(0:0.1:3200),[-0.5; .84; -.5; 0.8; 0;0]);

plot(Y(:,2), Y(:,1), 'b', 'linewidth', 2);
hold on
plot(Y(:,4), Y(:,3), 'g', 'linewidth', 2);
hold on 

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  2     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(3,1,2); hold off;
plot(T, Y(:,1), 'b', 'linewidth', 2); hold on;
hold on
plot(T, Y(:,3), 'g', 'linewidth', 2); hold on;
hold on
title('Voltage vs time', 'fontsize', 16);
xlabel('time'); ylabel('V(t)');
axis tight;

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  3     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(3,1,3); hold off;
plot(T, Y(:,5), 'b', 'linewidth', 2); hold on;
hold on

plot(T, Y(:,6), 'g', 'linewidth', 2); hold on;
hold on

title('Synaptic probability vs time', 'fontsize', 16);
xlabel('time'); ylabel('s(t)');
axis tight;
end

% Source: pair_NO_Hyst_FNs_inh_alpha.m
function experiment_36()
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%close all 

figure;

%figure('Position',[1 200 1000 1000]); % Specify window size
%global I;   % Need this so that function "f" knows about variable I
eps=0.0003;
shift=0.0;
k=100;
k2=10;
I=0.42;

g12=3;
g21=3;

alpha=0.01;
beta= 0.05;

%for s=1.4:-0.1:0

f = @(t,y) [-y(1).*y(1).*(y(1)+g21*y(6)) - y(2) + I; eps*(1./(1+exp(-k2*(y(1)+shift)))-y(2)); ...
            -y(3).*y(3).*(y(3)+g12*y(5)) - y(4) + I; eps*(1./(1+exp(-k2*(y(3)+shift)))-y(4));...
           alpha*(1-y(5))./(1+exp(-k*(y(1)+0.)))-beta*y(5);...
           alpha*(1-y(6))./(1+exp(-k*(y(3)+0.)))-beta*y(6)];

V1 =[-3:0.01:3];
WN = 1./(1+exp(-k2*(V1+shift)));  % W-nullcline
% V-nullcline
VU = - V1.*(V1-0).*(V1+0) + I;
VP = - V1.*(V1-0).*(V1+.5) + I;

% VU = - V1.^3 + I;
% VP = - V1.^3+0.1*V1 + I;

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  1     %%%%%%%%%%%%%%%%%%%%%%%%
%subplot(3,1,1);
%hold off;
plot(WN,V1, '--', 'Color', [.5 .1 .1], 'linewidth', 2);    % plot the W-nullcline
hold on;
plot(VP,V1, 'linewidth', 3);   % plot the V-nullcline
hold on 
plot(VU,V1, 'linewidth', 3);   % plot the V-nullcline
hold on 

axis([0.37 .46 -.65 .6]);


 [T,Y] = ode45(f,(0:0.1:3020),[.1; .44; .38; 0.38; 0;0]);
% 

plot(Y(:,2), Y(:,1),'Color','b','linewidth', 1.5);
hold on
plot(Y(:,4), Y(:,3), 'g', 'linewidth', 2);
hold on 

%end

figure;

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  2     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,1,1); hold off;
plot(T, Y(:,1), 'b', 'linewidth', 2); hold on;
hold on
plot(T, Y(:,3), 'g', 'linewidth', 2); hold on;
hold on
title('Voltage vs time', 'fontsize', 16);
xlabel('time'); ylabel('V(t)');
axis tight;

%%%%%%%%%%%%%%%%%%%%%%%     PANEL  3     %%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,1,2); hold off;
plot(T, Y(:,5), 'b', 'linewidth', 2); hold on;
hold on

plot(T, Y(:,6), 'g', 'linewidth', 2); hold on;
hold on

title('Synaptic probability vs time', 'fontsize', 16);
xlabel('time'); ylabel('s(t)');
axis tight;
end
