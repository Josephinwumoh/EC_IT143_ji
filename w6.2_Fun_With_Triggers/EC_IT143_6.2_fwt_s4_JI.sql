CREATE TRIGGER dbo.trg_hello_world_last_mod
ON dbo.t_hello_world

AFTER UPDATE

AS

UPDATE dbo.t_hello_world
SET
    last_modified_date = GETDATE()

WHERE my_message IN
(
      SELECT DISTINCT
         my_message
      FROM inserted
);
GO
