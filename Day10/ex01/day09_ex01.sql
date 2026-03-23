CREATE OR REPLACE FUNCTION fnc_trg_person_update_audit()
    RETURNS TRIGGER
    LANGUAGE PLPGSQL
    AS
    $$
    BEGIN
        IF (NEW.id <> OLD.id) 
        OR (NEW.name <> OLD.name)
        OR (NEW.age <> OLD.age)
        OR (NEW.gender <> OLD.gender)
        OR (NEW.address <> OLD.address) THEN
        INSERT INTO person_audit(created, type_event, row_id, name, age, gender, address) VALUES
        (NOW(), 'U', OLD.id, OLD.name, OLD.age, OLD.gender, OLD.address);
        END IF;

        RETURN NEW;
    END;
    $$;

CREATE TRIGGER trg_person_update_audit
    BEFORE UPDATE ON person 
    FOR EACH ROW
    EXECUTE PROCEDURE fnc_trg_person_update_audit();

UPDATE person SET name = 'Bulat' WHERE id = 10;
UPDATE person SET name = 'Damir' WHERE id = 10;

SELECT * FROM person_audit;