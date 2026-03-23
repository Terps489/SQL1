DROP TRIGGER IF EXISTS trg_person_insert_audit ON person;
DROP TRIGGER IF EXISTS trg_person_update_audit ON person;
DROP TRIGGER IF EXISTS trg_person_delete_audit ON person;

DROP FUNCTION IF EXISTS fnc_trg_person_insert_audit;
DROP FUNCTION IF EXISTS fnc_trg_person_update_audit;
DROP FUNCTION IF EXISTS fnc_trg_person_delete_audit;

DELETE FROM person_audit *;

CREATE OR REPLACE FUNCTION fnc_trg_person_audit()
    RETURNS TRIGGER
    LANGUAGE PLPGSQL
    AS
    $$
    BEGIN
    IF (TG_OP = 'INSERT') THEN

        INSERT INTO person_audit(created, type_event, row_id, name, age, gender, address) VALUES
        (NOW(), 'I', NEW.id, NEW.name, NEW.age, NEW.gender, NEW.address);

        RETURN NEW;
    ELSIF (TG_OP = 'UPDATE') THEN

        IF (NEW.id <> OLD.id) 
        OR (NEW.name <> OLD.name)
        OR (NEW.age <> OLD.age)
        OR (NEW.gender <> OLD.gender)
        OR (NEW.address <> OLD.address) THEN
        INSERT INTO person_audit(created, type_event, row_id, name, age, gender, address) VALUES
        (NOW(), 'U', OLD.id, OLD.name, OLD.age, OLD.gender, OLD.address);
        END IF;

        RETURN NEW;
    ELSE 

        INSERT INTO person_audit(created, type_event, row_id, name, age, gender, address) VALUES
        (NOW(), 'D', OLD.id, OLD.name, OLD.age, OLD.gender, OLD.address);

        RETURN OLD;
    END IF;
    RETURN NULL;
    END;
    $$;

CREATE TRIGGER trg_person_audit
    BEFORE INSERT OR UPDATE OR DELETE ON person
    FOR EACH ROW
    EXECUTE FUNCTION fnc_trg_person_audit();

INSERT INTO person(id, name, age, gender, address)  VALUES (10,'Damir', 22, 'male', 'Irkutsk');
UPDATE person SET name = 'Bulat' WHERE id = 10;
UPDATE person SET name = 'Damir' WHERE id = 10;
DELETE FROM person WHERE id = 10;

SELECT * FROM person_audit;

SELECT trigger_name, event_manipulation, event_object_table, action_statement 
FROM information_schema.triggers 
WHERE trigger_name LIKE '%person_audit%';