USE Region71DB;
GO

INSERT INTO dbo.Подкатегории (НазваниеПодкатегории, КодКатегории)
SELECT N'Без уточнения', k.КодКатегории
FROM dbo.Категории k
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.Подкатегории p
    WHERE p.КодКатегории = k.КодКатегории
      AND p.НазваниеПодкатегории = N'Без уточнения'
);
GO

UPDATE t
SET t.КодПодкатегории = p.КодПодкатегории
FROM dbo.Товары t
INNER JOIN dbo.Подкатегории p ON p.КодКатегории = t.КодКатегории
WHERE t.КодПодкатегории IS NULL
  AND p.НазваниеПодкатегории = N'Без уточнения';
GO

ALTER TABLE dbo.Товары ALTER COLUMN КодПодкатегории INT NOT NULL;
GO

IF OBJECT_ID('dbo.FK_Товары_Категории', 'F') IS NOT NULL
    ALTER TABLE dbo.Товары DROP CONSTRAINT FK_Товары_Категории;
GO

ALTER TABLE dbo.Товары DROP COLUMN КодКатегории;
GO

SELECT name AS Столбец, is_nullable AS ДопускаетNULL
FROM sys.columns
WHERE object_id = OBJECT_ID('dbo.Товары')
ORDER BY column_id;
GO