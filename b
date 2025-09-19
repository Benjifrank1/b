#include <iostream>
#include <cmath>
#include <iomanip>
#include <string>
#include <fstream>
#define PI 3.14159265358979323846
#define EARTH_RADIUS_MI 3958.8 // in miles

// Function to convert degrees to radians
double toRadians(double degree) {
 return degree * (PI / 180.0);
}
// Haversine formula to compute real-world distance between two lat/lon points
double haversine(double lat1, double lon1, double lat2, double lon2) {
 lat1 = toRadians(lat1);
 lon1 = toRadians(lon1);
 lat2 = toRadians(lat2);
 lon2 = toRadians(lon2);
 double dLat = lat2 - lat1;
 double dLon = lon2 - lon1;
 double a = pow(sin(dLat / 2), 2) +
 cos(lat1) * cos(lat2) * pow(sin(dLon / 2), 2);
 double c = 2 * atan2(sqrt(a), sqrt(1 - a));
 return EARTH_RADIUS_MI * c;
}

int main()
 {
 std::cout << std::fixed << std::setprecision(2);
 // ----------------------------
 // PART 1: 2D DISTANCE MEASURES
 // ----------------------------
 std::cout << "=== Part 1: 2D Distance Measures ===\n";
 int x1 = 0, y1 = 0;
 int x2 = 6, y2 = 6;
 double pythagoreanDistance = sqrt(pow(x2 - x1, 2) + pow(y2 - y1, 2));
 int manhattanDistance = abs(x2 - x1) + abs(y2 - y1);
 std::cout << "Pythagorean distance between (" << x1 << "," << y1 << ") and (" 
<< x2 << "," << y2 << "): "
 << pythagoreanDistance << std::endl;
 std::cout << "Manhattan distance: " << manhattanDistance << std::endl;
 // ----------------------------
 // PART 1 BONUS: EARTH DISTANCE
 // ----------------------------
 std::cout << "\n=== Bonus: Real-World Earth Distance ===\n";
 // Tyler Pounds Regional Airport
 double lat1 = 32.35, lon1 = -95.40;
 // DFW Airport
 double lat2 = 32.8998, lon2 = -97.0403; 
double earthDistance = haversine(lat1, lon1, lat2, lon2);
 std::cout << "Distance from Tyler Pounds Regional to DFW Airport: "
 << earthDistance << " miles" << std::endl;
 // ----------------------------
 // PART 2: TWEET LENGTH CHECK
 // ----------------------------
 std::cout << "\n=== Part 2: Tweet Length Checker ===\n";
 std::cin.ignore(); // Flush input buffer
 std::string tweet;
 std::cout << "Enter your tweet: ";
 std::getline(std::cin, tweet);
 size_t tweetLength = tweet.length();
 std::cout << "Tweet length: " << tweetLength << " characters." << std::endl;
 if (tweetLength > 280) {
 std::cout << " Your tweet exceeds Twitter's 280-character limit!\n";
 }
 else {
 std::cout << " Your tweet is within the character limit.\n";
 }
 // Output tweet and length to a file
 std::ofstream outFile("tweet_output.txt");
 if (outFile.is_open()) {
 outFile << "Tweet: " << tweet << "\n";
 outFile << "Length: " << tweetLength << " characters\n";
 outFile.close();
 std::cout << "Tweet successfully written to tweet_output.txt\n";
 }
 else {
 std::cerr << " Error: Could not write to tweet_output.txt\n";
}

return 0;
}
