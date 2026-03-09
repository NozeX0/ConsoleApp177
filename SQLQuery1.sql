------------------------------------------------
-- Показать все товары
-- Я создал блок, в котором выводятся все товары из таблицы Products
------------------------------------------------
CREATE PROCEDURE GetAllProducts
AS
BEGIN
    SELECT * FROM Products
END
GO

------------------------------------------------
-- Показать товары определенного типа
-- Я сделал блок, где передаём тип товара, например обувь, и выводятся только они
------------------------------------------------
CREATE PROCEDURE GetProductsByType
    @ProductType NVARCHAR(100)
AS
BEGIN
    SELECT *
    FROM Products
    WHERE Type = @ProductType
END
GO

------------------------------------------------
-- Топ 3 самых старых клиентов
-- Я создал блок, который показывает трёх клиентов, зарегистрировавшихся раньше всех
------------------------------------------------
CREATE PROCEDURE GetTop3OldestClients
AS
BEGIN
    SELECT TOP 3 *
    FROM Clients
    ORDER BY RegistrationDate ASC
END
GO

------------------------------------------------
-- Самый успешный продавец
-- Я сделал блок, который считает, кто продал больше всего товаров за всё время
------------------------------------------------
CREATE PROCEDURE GetBestSeller
AS
BEGIN
    SELECT TOP 1 s.Name,
           SUM(sa.TotalPrice) AS TotalSales
    FROM Sellers s
    JOIN Sales sa ON s.Id = sa.SellerId
    GROUP BY s.Name
    ORDER BY TotalSales DESC
END
GO

------------------------------------------------
-- Проверка наличия товара производителя
-- Я создал блок, который проверяет, есть ли товары указанного производителя
-- Если есть, выводим 'yes', если нет — 'no'
------------------------------------------------
CREATE PROCEDURE CheckManufacturerProducts
    @Manufacturer NVARCHAR(100)
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM Products
        WHERE Manufacturer = @Manufacturer
        AND Quantity > 0
    )
        SELECT 'yes' AS Result
    ELSE
        SELECT 'no' AS Result
END
GO

------------------------------------------------
-- Самый популярный производитель
-- Я сделал блок, который показывает производителя, товары которого купили больше всего
------------------------------------------------
CREATE PROCEDURE GetMostPopularManufacturer
AS
BEGIN
    SELECT TOP 1 p.Manufacturer,
           SUM(s.TotalPrice) AS TotalSales
    FROM Products p
    JOIN Sales s ON p.Id = s.ProductId
    GROUP BY p.Manufacturer
    ORDER BY TotalSales DESC
END
GO

------------------------------------------------
-- Удалить клиентов после указанной даты
-- Я создал блок, который удаляет всех клиентов, зарегистрированных после указанной даты
-- Блок возвращает количество удалённых записей
------------------------------------------------
CREATE PROCEDURE DeleteClientsAfterDate
    @Date DATE
AS
BEGIN
    DELETE FROM Clients
    WHERE RegistrationDate > @Date

    SELECT @@ROWCOUNT AS DeletedClients
END
GO

------------------------------------------------
-- Показать все музыкальные диски
-- Я сделал блок, в котором выводятся все музыкальные диски из таблицы Disks
------------------------------------------------
CREATE PROCEDURE GetAllDisks
AS
BEGIN
    SELECT * FROM Disks
END
GO

------------------------------------------------
-- Диски определенного издателя
-- Я создал блок, который показывает все диски указанного издателя
------------------------------------------------
CREATE PROCEDURE GetDisksByPublisher
    @Publisher NVARCHAR(100)
AS
BEGIN
    SELECT *
    FROM Disks
    WHERE Publisher = @Publisher
END
GO

------------------------------------------------
-- Самый популярный стиль
-- Я сделал блок, который показывает стиль, дисков которого больше всего
------------------------------------------------
CREATE PROCEDURE GetMostPopularStyle
AS
BEGIN
    SELECT TOP 1 Style,
           COUNT(*) AS DiskCount
    FROM Disks
    GROUP BY Style
    ORDER BY DiskCount DESC
END
GO

------------------------------------------------
-- Диск с наибольшим количеством песен
-- Я создал блок, который показывает диск с максимальным количеством песен
-- Для выбранного стиля или для всех стилей, если передано 'all'
------------------------------------------------
CREATE PROCEDURE GetDiskWithMostSongs
    @Style NVARCHAR(100)
AS
BEGIN
    IF UPPER(@Style) = 'ALL'
        SELECT TOP 1 *
        FROM Disks
        ORDER BY SongCount DESC
    ELSE
        SELECT TOP 1 *
        FROM Disks
        WHERE Style = @Style
        ORDER BY SongCount DESC
END
GO

------------------------------------------------
-- Удалить диски определенного стиля
-- Я создал блок, который удаляет все диски выбранного стиля
-- Блок возвращает количество удалённых дисков
------------------------------------------------
CREATE PROCEDURE DeleteDisksByStyle
    @Style NVARCHAR(100)
AS
BEGIN
    DELETE FROM Disks
    WHERE Style = @Style

    SELECT @@ROWCOUNT AS DeletedDisks
END
GO

------------------------------------------------
-- Самый старый и самый новый альбом
-- Я сделал блок, который показывает старейший и самый новый альбом по дате выпуска
------------------------------------------------
CREATE PROCEDURE GetOldestAndNewestAlbum
AS
BEGIN
    SELECT TOP 1 *
    FROM Disks
    ORDER BY ReleaseDate ASC

    SELECT TOP 1 *
    FROM Disks
    ORDER BY ReleaseDate DESC
END
GO

------------------------------------------------
-- Удалить диски по слову в названии
-- Я создал блок, который удаляет все диски, в названии которых есть указанное слово
-- Блок возвращает количество удалённых дисков
------------------------------------------------
CREATE PROCEDURE DeleteDisksByWord
    @Word NVARCHAR(100)
AS
BEGIN
    DELETE FROM Disks
    WHERE Title LIKE '%' + @Word + '%'

    SELECT @@ROWCOUNT AS DeletedDisks
END
GO