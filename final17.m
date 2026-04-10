
  a = 2; %the parameter 'a' from the equations, here a=2
  phi = linspace(0,pi,40); %this defines the scope of phi, from 0 to pi, the '40' indicates 40 increments between the bounds
  theta = linspace(0,2*pi,50); %this defines the scope of theta
  [phi,theta] = meshgrid(phi,theta); %creates a grid of (phi,theta) ordered pairs
  %the parametric equation for the sphere:
  x=2*a*sin(phi).*cos(theta); %use a '.' before the operator, this is an array operation
  y=2*a*sin(phi).*sin(theta); %the . indicates that this operation goes element by element
  z=2*a*cos(phi); %note: always suppress data using a semicolon


  %Plotting the sphere:
  mhndl1=mesh(x, y, z); %'mhndl' plots and stores a handle of the meshgrid
  set(mhndl1,... % formats 'mhndl'
  'EdgeColor',[0,0,1]) %gives the surface color, [0,0,1] is a color triple, vary the combination to get different color
  axis equal %controls axis equality, this is very important for ensuring the sphere looks perfectly round
  axis on %controls whether axes are 'on' or 'off'


%For the cylinder:
  t=linspace(0,2*pi,50); %defines the scope of 't'
  z=linspace(-2*a,2*a,30); %defines the scope of 'z', the bounds for the top and bottom of the cylinder
  [t,z]=meshgrid(t,z); %creates pairs of (t,z)
x=a+a*cos(t); %the parametrized cylinder
  y=a*sin(t);
  z = 1*z;
%Plotting the cylinder
  hold on %prevents override of plot data, so both the cylinder and sphere can occupy the same plot
  mhndl2=mesh(x, y, z); %notice 'mhndl' is numbered, mhndl2=mesh(x,y,z) plots the cylinder
  set(mhndl2,...
  'EdgeColor',[1,0,0]) %[1,0,0] gives the color red
  view(50,20)
%view(horizontal_rotation,vertical_elevation) sets the angle of view,
%both parameters used are measured in degrees


%For the actual Vivani's Curve:
  t=linspace(0,4*pi,200); %scope of the 't' values
  x= a+a*cos(t); %parametrized Viviani's Curve
  y= a*sin(t);
  z = 2*a*sin(t/2);
  %To plot the Viviani's Curve:
  vhndl = line( x,y,z); %here 'vhndl' is used to plot the curve and record the handle
  set(vhndl, ...
  'Color', [0,0,0],... % here [0,0,0] gives the color black
  'LineWidth',3) %line width of the line
  view(50,20);
%similar to before, this indicates 50 degrees horizontal rotation, 20 degrees vertical elevation


%Adding a title
  title('Viviani Curve') %to add a title, use title('Title'