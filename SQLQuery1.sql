-- Ensure you are connected to the correct database before running this command.

-- Add Samsung Galaxy S24 with specific image URL
INSERT INTO dbo.Products (Name, Description, Price, Category, ImageURL, StockQuantity, IsActive)
VALUES
('Samsung Galaxy S24', 'Latest flagship Samsung phone with advanced AI camera features and powerful processor.', 1099.99, 'Smartphones', 'samsung.jpg', 75, 1); -- ImageURL changed to samsung.jpg

-- After running the insert, you can verify by selecting the data:
-- SELECT * FROM dbo.Products WHERE Name = 'Samsung Galaxy S24';

