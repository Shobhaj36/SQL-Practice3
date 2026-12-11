---1. Create a stored procedure to display the restaurant name, type and cuisine where the table booking is not zero.

CREATE PROCEDURE GetTableBookingRestaurants1
AS
BEGIN
    SELECT RestaurantName, RestaurantType, CuisinesType FROM dbo.Jomato WHERE TableBooking = 'Yes';
END;

EXEC GetTableBookingRestaurants1;

---2. Create a transaction and update the cuisine type ‘Cafe’ to ‘Cafeteria’. Check the result and rollback it.

BEGIN TRANSACTION;

UPDATE dbo.Jomato
SET CuisinesType = 'Cafeteria'
WHERE CuisinesType = 'Cafe';

-- Check the updated records
SELECT *
FROM dbo.Jomato
WHERE CuisinesType = 'Cafeteria';

-- Undo the update
ROLLBACK TRANSACTION;

-- Verify rollback
SELECT *
FROM dbo.Jomato
WHERE CuisinesType = 'Cafe';

---3. Generate a row number column and find the top 5 areas with the highest rating of restaurants.

WITH AreaRatings AS
(
    SELECT Area, AVG(TRY_CONVERT(DECIMAL(3,1), Rating)) AS AverageRating FROM dbo.Jomato GROUP BY Area
),
RankedAreas AS
(
    SELECT ROW_NUMBER() OVER (ORDER BY AverageRating DESC) AS RowNum, Area, AverageRating FROM AreaRatings
)
SELECT * FROM RankedAreas WHERE RowNum <= 5;

---4. Use the while loop to display the 1 to 50.

DECLARE @i INT = 1;
WHILE @i <= 50
BEGIN
    PRINT @i;
    SET @i = @i + 1;
END;

---5. Write a query to Create a Top rating view to store the generated top 5 highest rating of restaurants.

CREATE VIEW TopRating
AS
SELECT TOP 5 RestaurantName, RestaurantType, CuisinesType, Rating, Area FROM dbo.Jomato ORDER BY TRY_CONVERT(DECIMAL(3,1), Rating) DESC; 

SELECT * FROM TopRating;

---6. Create a trigger that give an message whenever a new record is inserted.

CREATE TRIGGER trg_AfterInsert ON dbo.Jomato
AFTER INSERT
AS
BEGIN
    PRINT 'New restaurant record inserted successfully!';
END;

INSERT INTO dbo.Jomato
(
    OrderId, RestaurantName, RestaurantType, Rating, No_of_Rating, AverageCost, OnlineOrder, TableBooking, CuisinesType, Area, LocalAddress, Delivery_time
)
VALUES
(
    99999, 'Test Restaurant', 'Cafe', '4.5', '100', '500', 'Yes', 'Yes', 'Cafe','HSR', 'HSR Layout','30'
);

DELETE FROM dbo.Jomato WHERE OrderId = 99999;