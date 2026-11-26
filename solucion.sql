USE employees_db;


-- --------------
-- p_end_contract
-- --------------

DELIMITER //
CREATE OR REPLACE PROCEDURE p_end_contract(
	p_employee_id INT,
	p_end_date DATE
)
BEGIN
	 DECLARE v_current_end_date DATE;
    DECLARE v_boss_id INT;

	IF v_current_end_date IS NOT NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El empleado ya tiene fecha de fin.';
    END IF;
	
	UPDATE employees
   SET end_date = p_end_date
   WHERE employee_id = p_employee_id;
   
   UPDATE employees
   SET boss_id = v_boss_id
   WHERE boss_id = p_employee_id
   AND end_date IS NULL;
   
END //
DELIMITER ;


-- ------------------
-- f_num_subordinates
-- ------------------

DELIMITER //
CREATE OR REPLACE FUNCTION f_num_subordinates(p_employee_id INT) RETURNS INT
BEGIN
	RETURN (
		SELECT COUNT(*)
		FROM employees e
		WHERE e.boss_id = p_employee_id
		AND e.end_date IS NULL
	);
END //
DELIMITER ;


-- ---------------------------
-- p_raise_department_salaries
-- ---------------------------

DELIMITER //
CREATE OR REPLACE PROCEDURE p_raise_department_salaries(
	p_department_id INT,
	p_percentage Double
)








