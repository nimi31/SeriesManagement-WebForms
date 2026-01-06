-- Create Database
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'SeriesDB')
BEGIN
    CREATE DATABASE SeriesDB;
END
GO

USE SeriesDB;
GO

-- Create Table
IF OBJECT_ID('dbo.tbl_Series', 'U') IS NOT NULL
    DROP TABLE dbo.tbl_Series;
GO

CREATE TABLE dbo.tbl_Series (
    SeriesId INT IDENTITY PRIMARY KEY,
    SeriesApiId INT,
    SeriesName VARCHAR(250),
    SeriesType VARCHAR(50),
    Gender VARCHAR(20),
    MatchFormat VARCHAR(20),
    [Year] INT,
    StartDate DATE,
    EndDate DATE,
    IsActive BIT,
    Description VARCHAR(500)
);
GO

-- Insert Procedure
IF OBJECT_ID('dbo.prcTblSeriesInsert', 'P') IS NOT NULL
    DROP PROC dbo.prcTblSeriesInsert;
GO

CREATE PROC dbo.prcTblSeriesInsert
(
 @SeriesName VARCHAR(250),
 @SeriesType VARCHAR(50),
 @Year INT
)
AS
BEGIN
 INSERT INTO dbo.tbl_Series(SeriesName, SeriesType, [Year])
 VALUES(@SeriesName, @SeriesType, @Year)
END
GO

-- Update Procedure
IF OBJECT_ID('dbo.prcTblSeriesUpdate', 'P') IS NOT NULL
    DROP PROC dbo.prcTblSeriesUpdate;
GO

CREATE PROC dbo.prcTblSeriesUpdate
(
 @SeriesId INT,
 @SeriesName VARCHAR(250),
 @SeriesType VARCHAR(50),
 @Year INT
)
AS
BEGIN
 UPDATE dbo.tbl_Series
 SET SeriesName=@SeriesName,
     SeriesType=@SeriesType,
     [Year]=@Year
 WHERE SeriesId=@SeriesId
END
GO

-- Search Procedure
IF OBJECT_ID('dbo.prcTblSeriesSearch', 'P') IS NOT NULL
    DROP PROC dbo.prcTblSeriesSearch;
GO

CREATE PROC dbo.prcTblSeriesSearch
(
 @SeriesName VARCHAR(250) = NULL
)
AS
BEGIN
 SELECT *
 FROM dbo.tbl_Series
 WHERE (@SeriesName IS NULL OR SeriesName LIKE '%' + @SeriesName + '%')
END
GO
