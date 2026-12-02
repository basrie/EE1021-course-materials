% EE1021 Lectures 12-13 worksheet: starter file.
%
% Run this file one time first: click Run, or press F5.
% If MATLAB asks about the folder, choose "Change Folder".
%
% The file creates the data file of the worksheet, measurements.csv, in the
% Current Folder. Then it shows the path of the Current Folder.
%
% Do not change this file. Write each Part D program in its own new .m file
% in the same folder.

% Eight measurements of a 5 V source, one measurement each second.
% Every run writes the file again, so it always has the same content.
starter_volts = [4.92 5.01 4.98 5.10 4.87 5.03 4.95 5.06];

starter_file = fopen("measurements.csv", "w");
fprintf(starter_file, "time,volts\n");
for starter_k = 1:numel(starter_volts)
    fprintf(starter_file, "%d,%.2f\n", starter_k - 1, starter_volts(starter_k));
end
fclose(starter_file);

fprintf("current folder: %s\n", pwd)
fprintf("measurements.csv is ready: 1 header line and %d measurements\n", numel(starter_volts))

% Delete the variables of this file, so the Workspace is empty for your work.
clear starter_volts starter_file starter_k
