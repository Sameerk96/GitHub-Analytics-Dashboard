CREATE DATABASE GitHubAnalytics;

USE GitHubAnalytics;

CREATE TABLE GitHubRepositories (
    Repository VARCHAR(255),
    Owner VARCHAR(255),
    OwnerType VARCHAR(50),
    Language VARCHAR(100),
    Description NVARCHAR(MAX),
    Stars INT,
    Forks INT,
    Watchers INT,
    OpenIssues INT,
    SizeKB INT,
    CreatedAt DATETIME2,
    UpdatedAt DATETIME2,
    DefaultBranch VARCHAR(100),
    License VARCHAR(255),
    Visibility VARCHAR(50),
    URL VARCHAR(500),
    CreatedYear INT,
    CreatedMonth VARCHAR(20),
    CreatedDay INT,
    RepositoryAge INT,
    PopularityScore INT
);

EXEC sp_rename 'GitHubRepositories', 'Staging_GitHubRepositories';

CREATE TABLE DimOwner
(
    OwnerID INT IDENTITY(1,1) PRIMARY KEY,
    Owner VARCHAR(255),
    OwnerType VARCHAR(50)
);

CREATE TABLE DimRepository
(
    RepositoryID INT IDENTITY(1,1) PRIMARY KEY,
    Repository VARCHAR(255),
    Language VARCHAR(100),
    Description NVARCHAR(MAX),
    License VARCHAR(255),
    Visibility VARCHAR(50),
    DefaultBranch VARCHAR(100),
    URL VARCHAR(500),
    CreatedYear INT,
    CreatedMonth VARCHAR(20),
    CreatedDay INT,
    RepositoryAge INT
);

CREATE TABLE FactGitHubMetrics
(
    FactID INT IDENTITY(1,1) PRIMARY KEY,

    RepositoryID INT,
    OwnerID INT,

    Stars INT,
    Forks INT,
    Watchers INT,
    OpenIssues INT,
    SizeKB INT,

    CreatedAt DATETIME2,
    UpdatedAt DATETIME2,

    PopularityScore INT
);

INSERT INTO DimOwner (Owner, OwnerType)
SELECT DISTINCT
    Owner,
    [Owner Type]
FROM Staging_GitHubRepositories;

SELECT COUNT(*) FROM DimOwner;

INSERT INTO DimOwner (Owner, OwnerType)
SELECT DISTINCT
    Owner,
    [Owner Type]
FROM Staging_GitHubRepositories;

SELECT COUNT(*) AS TotalOwners
FROM DimOwner;

INSERT INTO DimRepository
(
Repository,
Language,
Description,
License,
Visibility,
DefaultBranch,
URL,
CreatedYear,
CreatedMonth,
CreatedDay,
RepositoryAge
)

SELECT DISTINCT

Repository,
Language,
Description,
License,
Visibility,
[Default Branch],
URL,
[Created Year],
[Created Month],
[Created Day],
[Repository Age]

FROM Staging_GitHubRepositories;

SELECT COUNT(*) AS TotalRepositories
FROM DimRepository;

INSERT INTO FactGitHubMetrics
(
RepositoryID,
OwnerID,
Stars,
Forks,
Watchers,
OpenIssues,
SizeKB,
CreatedAt,
UpdatedAt,
PopularityScore
)

SELECT

dr.RepositoryID,

do.OwnerID,

s.Stars,
s.Forks,
s.Watchers,
s.[Open Issues],
s.[Size(KB)],
s.[Created At],
s.[Updated At],
s.[Popularity Score]

FROM Staging_GitHubRepositories s

INNER JOIN DimRepository dr
ON s.URL = dr.URL

INNER JOIN DimOwner do
ON s.Owner = do.Owner;

SELECT COUNT(*) AS TotalFacts
FROM FactGitHubMetrics;

ALTER TABLE FactGitHubMetrics
ADD CONSTRAINT FK_Fact_Repository
FOREIGN KEY (RepositoryID)
REFERENCES DimRepository(RepositoryID);

ALTER TABLE FactGitHubMetrics
ADD CONSTRAINT FK_Fact_Owner
FOREIGN KEY (OwnerID)
REFERENCES DimOwner(OwnerID);

SELECT COUNT(*)
FROM Staging_GitHubRepositories;

SELECT COUNT(*)
FROM FactGitHubMetrics;

SELECT RepositoryID, OwnerID, COUNT(*) AS Total
FROM FactGitHubMetrics
GROUP BY RepositoryID, OwnerID
HAVING COUNT(*) > 1;

TRUNCATE TABLE FactGitHubMetrics;


SELECT COUNT(*)
FROM FactGitHubMetrics;

SELECT Owner, COUNT(*)
FROM DimOwner
GROUP BY Owner
HAVING COUNT(*) > 1;

TRUNCATE TABLE FactGitHubMetrics;
TRUNCATE TABLE DimRepository;

DELETE FROM FactGitHubMetrics;
DELETE FROM DimRepository;
DELETE FROM DimOwner;

INSERT INTO DimOwner (Owner, OwnerType)
SELECT DISTINCT
    Owner,
    [Owner Type]
FROM Staging_GitHubRepositories;

SELECT COUNT(*) FROM DimOwner;

INSERT INTO DimRepository
(
    Repository,
    Language,
    Description,
    License,
    Visibility,
    DefaultBranch,
    URL,
    CreatedYear,
    CreatedMonth,
    CreatedDay,
    RepositoryAge
)

SELECT DISTINCT
    Repository,
    Language,
    Description,
    License,
    Visibility,
    [Default Branch],
    URL,
    [Created Year],
    [Created Month],
    [Created Day],
    [Repository Age]
FROM Staging_GitHubRepositories;

SELECT
    URL,
    COUNT(*) AS Total
FROM DimRepository
GROUP BY URL
HAVING COUNT(*) > 1;

SELECT COUNT(*) FROM DimOwner;
SELECT COUNT(*) FROM DimRepository;

INSERT INTO FactGitHubMetrics
(
    RepositoryID,
    OwnerID,
    Stars,
    Forks,
    Watchers,
    OpenIssues,
    SizeKB,
    CreatedAt,
    UpdatedAt,
    PopularityScore
)
SELECT
    dr.RepositoryID,
    do.OwnerID,
    s.Stars,
    s.Forks,
    s.Watchers,
    s.[Open Issues],
    s.[Size(KB)],
    s.[Created At],
    s.[Updated At],
    s.[Popularity Score]
FROM Staging_GitHubRepositories s
INNER JOIN DimRepository dr
    ON s.URL = dr.URL
INNER JOIN DimOwner do
    ON s.Owner = do.Owner
    AND s.[Owner Type] = do.OwnerType;

CREATE TABLE DimDate
(
    DateKey INT PRIMARY KEY,
    FullDate DATE,
    Year INT,
    Quarter INT,
    MonthNumber INT,
    MonthName VARCHAR(20),
    DayNumber INT,
    DayName VARCHAR(20),
    WeekNumber INT,
    IsWeekend BIT
);

delete DimDate;
EXEC sp_fkeys 'FactGitHubMetrics';
ALTER TABLE FactGitHubMetrics
DROP CONSTRAINT FK_CreatedDate;

ALTER TABLE FactGitHubMetrics
DROP CONSTRAINT FK_UpdatedDate;

DROP TABLE DimDate;

SELECT COUNT(*) AS TotalRepositories
FROM DimRepository;

SELECT COUNT(*) AS TotalOwners
FROM DimOwner;

SELECT COUNT(*) AS TotalFacts
FROM FactGitHubMetrics;

SELECT TOP 10
    r.Repository,
    o.Owner,
    f.Stars,
    f.Forks,
    f.Watchers,
    f.PopularityScore
FROM FactGitHubMetrics f
JOIN DimRepository r
    ON f.RepositoryID = r.RepositoryID
JOIN DimOwner o
    ON f.OwnerID = o.OwnerID;