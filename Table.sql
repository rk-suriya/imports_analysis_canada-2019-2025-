CREATE TABLE imports_raw (
  REF_DATE              VARCHAR(7),
  GEO                   VARCHAR(100),
  DGUID                 VARCHAR(20),
  Prices                VARCHAR(100),
  `Seasonal adjustment` VARCHAR(100),
  Trade                 VARCHAR(50),
  Estimates             VARCHAR(255),
  UOM                   VARCHAR(50),
  UOM_ID                INT,
  SCALAR_FACTOR         VARCHAR(50),
  SCALAR_ID             INT,
  VECTOR                VARCHAR(20),
  COORDINATE            VARCHAR(20),
  VALUE                 BIGINT,
  STATUS                VARCHAR(10),
  SYMBOL                VARCHAR(10),
  `TERMINATED`          VARCHAR(10),
  DECIMALS              INT
);
SET GLOBAL local_infile = 1;
LOAD DATA LOCAL INFILE '/Users/suriya/Documents/Data Analytics/Data Analysis portfolio project/Import : Export CA/Canada Exports Imports Data 1.csv'
INTO TABLE imports_raw
CHARACTER SET utf8
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;
