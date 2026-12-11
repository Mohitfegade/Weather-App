
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Weather App</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #74ebd5, #9face6);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .weather-card {
            width: 350px;
            padding: 35px;
            border-radius: 20px;
            background: white;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }

        h1 {
            color: #333;
            margin-bottom: 25px;
        }

        h2 {
            color: #656363;
            margin-bottom: 15px;
        }

        .city {
            font-size: 28px;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }

        .temperature {
            font-size: 48px;
            font-weight: bold;
            color: #4a90e2;
            margin: 15px 0;
        }

        .condition {
            font-size: 20px;
            color: #666;
            margin-bottom: 25px;
        }

        .details {
            text-align: left;
            line-height: 2.2;
            color: #444;
        }

        .error {
            color: #d93025;
            margin-top: 15px;
        }

        .search-again {
            display: inline-block;
            margin-top: 20px;
            padding: 12px 20px;
            background: #4a90e2;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }
    </style>
</head>

<body>

    <div class="weather-card">

        <h1>Weather Report</h1>
          <h2>${city}</h2>

        <% if (request.getAttribute("error") != null) { %>

            <p class="error">
                <%= request.getAttribute("error") %>
            </p>

        <% } else if (request.getAttribute("temperature") != null) { %>

            <div class="getcity">
                ${getcity}
            </div>

            <div class="temperature">
                ${temperature}°C
            </div>

            <div class="condition">
                ${weatherCondition}
            </div>

            <div class="details">
                <p>💧 Humidity: ${humidity}%</p>
                <p>💨 Wind Speed: ${windSpeed} m/s</p>
                <p>📅 Date: ${date}</p>
            </div>

        <% } else { %>

            <p>Search for a city to see its weather.</p>

        <% } %>

        <a href="index.html" class="search-again">
            Search Another City
        </a>

    </div>

</body>
</html>
