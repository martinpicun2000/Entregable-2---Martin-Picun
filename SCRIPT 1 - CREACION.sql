use ENTREGABLE_MARTIN_PICUN_2;

#VISTAS
#VISTA DE TODOS LOS CLIENTES QUE REALIZARON COMPRAS
CREATE OR REPLACE VIEW VW_COMPRAS_POR_CLIENTES AS
SELECT 
	c.ID_CLIENTE,
	CONCAT(c.NOMBRE, ' ', c.APELLIDO) AS NOMBRE_COMPLETO,
    c.TELEFONO    
FROM cliente c WHERE c.ID_CLIENTE IN (SELECT v.ID_CLIENTE FROM venta v);

#VISTA DE TODOS LOS CLIENTES QUE NO REALIZARON COMPRAS
CREATE OR REPLACE VIEW VW_CLIENTES_SIN_COMPRAS AS
SELECT 
	c.ID_CLIENTE,
	CONCAT(c.NOMBRE, ' ', c.APELLIDO) AS NOMBRE_COMPLETO,
    c.TELEFONO    
FROM cliente c WHERE c.ID_CLIENTE NOT IN (SELECT v.ID_CLIENTE FROM venta v);

CREATE OR REPLACE VIEW VW_PROVEEDORES_COMPRAS AS
SELECT 
	P.ID_PROVEEDOR, P.NOMBRE
FROM PROVEEDOR P INNER JOIN COMPRA C ON P.ID_PROVEEDOR = C.ID_PROVEEDOR
GROUP BY P.ID_PROVEEDOR, P.NOMBRE;


###############################################################################################
###############################################################################################
###############################################################################################
###############################################################################################
###############################################################################################


#FUNCIONES
DELIMITER $$
CREATE FUNCTION FN_PROMEDIO_GASTOS_DE_CLIENTES()
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_promedio DECIMAL(10,2);

    SELECT AVG(MONTO)
    INTO v_promedio
    FROM VENTA;

    RETURN v_promedio;
END$$
DELIMITER ;


#FUNCIONES
DELIMITER $$
CREATE FUNCTION FN_PROMEDIO_GASTOS_POR_CLIENTE(P_ID_CLIENTE INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_promedio DECIMAL(10,2);

    SELECT AVG(MONTO)
    INTO v_promedio
    FROM VENTA
    where ID_CLIENTE=P_ID_CLIENTE;

    RETURN V_PROMEDIO;
END$$
DELIMITER ;


###############################################################################################
###############################################################################################
###############################################################################################
###############################################################################################
###############################################################################################


DELIMITER $$
CREATE PROCEDURE sp_resumen_compra_proveedores (
    IN P_ID_PROVEEDOR INT
)
BEGIN
	select
    C.ID_COMPRA,
    C.ID_PROVEEDOR,
    P.NOMBRE,
    C.ID_PRODUCTO,
    PR.DESC_PRODUCTO    
    from compra c inner join proveedor p on c.id_proveedor=p.id_proveedor
    inner join producto pr on pr.id_producto=c.id_producto
    where c.id_proveedor=P_ID_PROVEEDOR;
		 
END$$ //

DELIMITER ;

DELIMITER $$
CREATE PROCEDURE sp_resumen_compra_clientes (
    IN P_ID_CLIENTE INT
)
BEGIN
	select
    V.ID_VENTA,
    V.ID_CLIENTE,
    CONCAT(CL.NOMBRE, ' ', cl.APELLIDO) AS NOMBRE_COMPLETO,
    V.ID_PRODUCTO,
    PR.DESC_PRODUCTO    
    from VENTA V inner join cliente cl on V.ID_CLIENTE=cl.id_cliente
    inner join producto pr on pr.id_producto=V.id_producto
    where V.ID_CLIENTE=P_ID_CLIENTE;
		 
END$$ //

DELIMITER ;


###############################################################################################
###############################################################################################
###############################################################################################
###############################################################################################
###############################################################################################

