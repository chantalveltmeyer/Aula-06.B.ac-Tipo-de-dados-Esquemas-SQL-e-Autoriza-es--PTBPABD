-- Exercício 1
GRANT SELECT (ID, name, dept_name)
ON instructor
TO User_B;
GRANT SELECT (ID, course_id, sec_id, semester, year)
ON takes
TO User_B;

-- Exercício 2
GRANT SELECT, UPDATE (course_id, sec_id, semester, year)
ON section
TO User_C;

-- Exercício 3
GRANT SELECT
ON instructor
TO User_D;

GRANT SELECT
ON student
TO User_D;

GRANT SELECT
ON grade_points
TO User_D;

-- Exercício 4
CREATE VIEW student_civil_eng AS
SELECT *
FROM student
WHERE dept_name = 'Civil Eng.';
GRANT SELECT
ON student_civil_eng
TO User_E;

-- Exercício 5
REVOKE SELECT
ON student_civil_eng
TO User_E;

-- Exercício 6
SELECT  
    princ.name,
    princ.type_desc,
    perm.permission_name,
    perm.state_desc,
    perm.class_desc,
    OBJECT_NAME(perm.major_id) AS objeto
FROM sys.database_principals princ
LEFT JOIN sys.database_permissions perm
    ON perm.grantee_principal_id = princ.principal_id
WHERE princ.name IN ('User_A', 'User_B', 'User_C', 'User_D', 'User_E')
ORDER BY princ.name;