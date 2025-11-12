--   1-Afficher l’id, first_name, last_name des employés qui n’ont pas d’équipe :
SELECT e.id, e.first_name, e.last_name
FROM employees e
LEFT JOIN teams t ON e.team_id = t.id
WHERE t.id IS NULL;


--   2-Afficher l’id, first_name, last_name des employés qui n’ont jamais pris de congé de leur vie :
SELECT e.id, e.first_name, e.last_name
FROM employees e
LEFT JOIN leaves l ON e.id = l.employee_id
WHERE l.id IS NULL;


--   3-Afficher les congés de tel sorte qu’on voie l’id du congé, le début du congé, la fin du congé, le nom & prénom de l’employé qui prend congé et le nom de son équipe :
SELECT l.id AS leave_id, l.start_date, l.end_date, e.first_name, e.last_name, t.name AS team_name
FROM leaves l
JOIN employees e ON l.employee_id = e.id
LEFT JOIN teams t ON e.team_id = t.id


--   4-Affichez par le nombre d’employés par contract_type, vous devez afficher le type de contrat, et le nombre d’employés associés :
SELECT contract_type,
  COUNT(*) AS employee_count
FROM employees
GROUP BY contract_type
ORDER BY employee_count DESC;


--   5-Afficher le nombre d’employés en congé aujourd'hui. La période de congé s'étend de start_date inclus jusqu’à end_date inclus : 
SELECT COUNT(DISTINCT l.employee_id) AS employees_on_leave_today
FROM leaves l
WHERE l.start_date <= CURRENT_DATE
  AND l.end_date   >= CURRENT_DATE;


--   6-Afficher l’id, le nom, le prénom de tous les employés + le nom de leur équipe qui sont en congé aujourd’hui. Pour rappel, la end_date est incluse dans le congé, l’employé ne revient que le lendemain : 
SELECT DISTINCT e.id, e.first_name, e.last_name, t.name AS team_name
FROM employees e
JOIN leaves l ON e.id = l.employee_id
LEFT JOIN teams t ON e.team_id = t.id
WHERE l.start_date <= CURRENT_DATE
  AND l.end_date   >= CURRENT_DATE
ORDER BY e.last_name, e.first_name;
