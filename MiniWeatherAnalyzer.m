%Mini Weather Data Analyzer

% Prompt user to select the CSV file
[fileName, filePath] = uigetfile('*.csv', 'Select the weather data CSV file');
if isequal(fileName,0)
    disp('User canceled file selection.');
    return;
end

fullFileName = fullfile(filePath, fileName);

% Load the temperature data from CSV (assumes one column)
data = readmatrix(fullFileName);

% Check if data is valid
if isempty(data)
    error('No data loaded. Check the CSV file format.');
end

% Assume data is a column vector of temperatures
temps = data(:,1);

% Compute statistics
avgTemp = mean(temps);
maxTemp = max(temps);
minTemp = min(temps);

fprintf('Average Temperature: %.2f\n', avgTemp);
fprintf('Maximum Temperature: %.2f\n', maxTemp);
fprintf('Minimum Temperature: %.2f\n', minTemp);

% Plot original temperature data
figure;
plot(temps, '-o', 'DisplayName', 'Original Temperature');
hold on;
xlabel('Day');
ylabel('Temperature');
title('Temperature Over Days');

% Bonus: Moving Average Filter
windowSize = 5; % You can change the window size here
movAvgTemp = movmean(temps, windowSize);

% Plot moving average
plot(movAvgTemp, '-r', 'LineWidth', 2, 'DisplayName', ['Moving Average (Window=' num2str(windowSize) ')']);

legend;
grid on;
hold off;

