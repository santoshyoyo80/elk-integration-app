#!/bin/bash

CONTAINER_NAME="postgresdb"
DB_NAME="employees"
DB_USER="test"

random_date() {
  echo $(date -v-"$((RANDOM % 3650))"d +%Y-%m-%d)
}

for i in $(seq 1 1000); do
  FIRST_NAME="First$i"
  LAST_NAME="Last$i"
  EMAIL="user$i@example.com"
  ADDRESS="Address $i"
  DEPARTMENT="Department$((RANDOM % 10 + 1))"
  POSITION="Position$((RANDOM % 5 + 1))"
  PHONE="123-456-78$((1000 + i))"
  SALARY=$(awk "BEGIN {printf \"%.2f\", 30000 + (RANDOM % 70000)}")
  HIRE_DATE=$(random_date)
  NOTES="Employee number $i"

  docker exec -i "$CONTAINER_NAME" psql -U "$DB_USER" -d "$DB_NAME" -c "
    INSERT INTO public.employees (
      address, department, email, first_name, hire_date,
      last_name, notes, phone_number, position, salary
    ) VALUES (
      '$ADDRESS', '$DEPARTMENT', '$EMAIL', '$FIRST_NAME', '$HIRE_DATE',
      '$LAST_NAME', '$NOTES', '$PHONE', '$POSITION', $SALARY
    );
  "
done
