CREATE DATABASE SBX_GOTA
GO
USE [SBX_GOTA]
GO
/****** Object:  Table [dbo].[tbl_abonos]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[tbl_abonos](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Id_plan_pagos] [int] NULL,
	[ValorAbono] [money] NULL,
	[Nota] [varchar](100) NULL,
	[FechaRegistro] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[tbl_cliente]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[tbl_cliente](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[TipoIdentificacion] [varchar](20) NULL,
	[NumeroIdentificacion] [varchar](20) NULL,
	[Nombres] [varchar](100) NULL,
	[Apellidos] [varchar](100) NULL,
	[Celular] [varchar](100) NULL,
	[Direccion] [varchar](200) NULL,
	[FechaRegistro] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[tbl_colaborador]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[tbl_colaborador](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[TipoIdentificacion] [varchar](20) NULL,
	[NumeroIdentificacion] [varchar](20) NULL,
	[Nombres] [varchar](100) NULL,
	[Apellidos] [varchar](100) NULL,
	[Celular] [varchar](100) NULL,
	[Direccion] [varchar](200) NULL,
	[FechaRegistro] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[tbl_contacto]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[tbl_contacto](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[TipoIdentificacion] [varchar](20) NULL,
	[NumeroIdentificacion] [varchar](20) NULL,
	[Nombres] [varchar](100) NULL,
	[Apellidos] [varchar](100) NULL,
	[Celular] [varchar](100) NULL,
	[Direccion] [varchar](200) NULL,
	[Id_cliente] [int] NULL,
	[FechaRegistro] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[tbl_cuenta_cobro]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[tbl_cuenta_cobro](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Id_cliente] [int] NULL,
	[MontoPrestamo] [money] NULL,
	[ValorInteres] [money] NULL,
	[PorcentajeInteres] [float] NULL,
	[NumeroCuotas] [int] NULL,
	[ModoPago] [varchar](30) NULL,
	[DiaPago] [varchar](50) NULL,
	[DiasFechaPago] [varchar](50) NULL,
	[FechaPrimerPago] [date] NULL,
	[Estado] [varchar](20) NULL,
	[Nota] [varchar](100) NULL,
	[FechaRegistros] [datetime] NULL,
	[Mora] [money] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[tbl_pago_colaborador]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[tbl_pago_colaborador](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Id_colaborador] [int] NULL,
	[ValorPago] [money] NULL,
	[Nota] [varchar](100) NULL,
	[FechaRegistro] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[tbl_pago_mora]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[tbl_pago_mora](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Id_cuenta_cobro] [int] NULL,
	[ValorPago] [money] NULL,
	[Nota] [varchar](100) NULL,
	[FechaRegistro] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[tbl_parametro]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[tbl_parametro](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Nombre] [varchar](30) NULL,
	[Valor] [varchar](max) NULL,
	[Descripcion] [varchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[tbl_plan_pagos]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[tbl_plan_pagos](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Id_cuentaCobro] [int] NULL,
	[NumeroCuota] [int] NULL,
	[VlrCuota] [money] NULL,
	[FechaCuota] [datetime] NULL,
	[Estado] [varchar](30) NULL,
	[FechaRegistro] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[tbl_rol]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[tbl_rol](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Nombre] [varchar](30) NULL,
	[Descripcion] [varchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[tbl_usuario]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[tbl_usuario](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Usuario] [varchar](100) NULL,
	[contraseña] [varchar](max) NULL,
	[IdRol] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
ALTER TABLE [dbo].[tbl_abonos]  WITH CHECK ADD FOREIGN KEY([Id_plan_pagos])
REFERENCES [dbo].[tbl_plan_pagos] ([Id])
GO
ALTER TABLE [dbo].[tbl_contacto]  WITH CHECK ADD FOREIGN KEY([Id_cliente])
REFERENCES [dbo].[tbl_cliente] ([Id])
GO
ALTER TABLE [dbo].[tbl_cuenta_cobro]  WITH CHECK ADD FOREIGN KEY([Id_cliente])
REFERENCES [dbo].[tbl_cliente] ([Id])
GO
ALTER TABLE [dbo].[tbl_pago_colaborador]  WITH CHECK ADD FOREIGN KEY([Id_colaborador])
REFERENCES [dbo].[tbl_colaborador] ([Id])
GO
ALTER TABLE [dbo].[tbl_pago_mora]  WITH CHECK ADD FOREIGN KEY([Id_cuenta_cobro])
REFERENCES [dbo].[tbl_cuenta_cobro] ([Id])
GO
ALTER TABLE [dbo].[tbl_plan_pagos]  WITH CHECK ADD FOREIGN KEY([Id_cuentaCobro])
REFERENCES [dbo].[tbl_cuenta_cobro] ([Id])
GO
ALTER TABLE [dbo].[tbl_usuario]  WITH CHECK ADD FOREIGN KEY([IdRol])
REFERENCES [dbo].[tbl_rol] ([Id])
GO
/****** Object:  StoredProcedure [dbo].[sp_consultar_Abonos]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROC [dbo].[sp_consultar_Abonos]
	@v_buscar VARCHAR(300)
AS
DECLARE 
	@v_variable AS INT
	SET @v_variable = (SELECT ISNUMERIC(@v_buscar))
	IF(@v_variable = 1)
	BEGIN
		BEGIN
			SELECT ta.Id IdAbono,REPLACE(FORMAT(ta.ValorAbono, '#,##0'), ',', '.') ValorAbono,pp.NumeroCuota,ta.FechaRegistro,pp.Id_cuentaCobro,pp.Id IdPago, tc.NumeroIdentificacion, tc.Nombres, tc.Apellidos,
			ta.Nota,pp.Id Id_plan_pagos 
			FROM tbl_abonos ta 
			INNER JOIN tbl_plan_pagos pp ON ta.Id_plan_pagos = pp.Id
			INNER JOIN tbl_cuenta_cobro cc ON cc.Id = pp.Id_cuentaCobro
			INNER JOIN tbl_cliente tc ON tc.Id = cc.Id_cliente
			WHERE pp.Id_cuentaCobro = CONVERT(numeric,@v_buscar)	 
			ORDER BY ta.Id desc
		END
	END
	ELSE
	BEGIN
	SELECT ta.Id IdAbono,REPLACE(FORMAT(ta.ValorAbono, '#,##0'), ',', '.') ValorAbono,pp.NumeroCuota,ta.FechaRegistro,pp.Id_cuentaCobro,pp.Id IdPago, tc.NumeroIdentificacion, tc.Nombres, tc.Apellidos,
			ta.Nota,pp.Id Id_plan_pagos 
			FROM tbl_abonos ta 
			INNER JOIN tbl_plan_pagos pp ON ta.Id_plan_pagos = pp.Id
			INNER JOIN tbl_cuenta_cobro cc ON cc.Id = pp.Id_cuentaCobro
			INNER JOIN tbl_cliente tc ON tc.Id = cc.Id_cliente
			WHERE (tc.NumeroIdentificacion LIKE @v_buscar+'%' OR tc.Nombres +' '+ tc.Apellidos LIKE @v_buscar+'%') 
			ORDER BY ta.Id desc
	END

GO
/****** Object:  StoredProcedure [dbo].[sp_consultar_cliente]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROC [dbo].[sp_consultar_cliente]
	@v_buscar VARCHAR(300)
AS
BEGIN
	SELECT *
	FROM tbl_cliente c 
	WHERE (NumeroIdentificacion LIKE @v_buscar+'%' OR c.Nombres LIKE @v_buscar+'%' OR c.Apellidos LIKE @v_buscar+'%')		
END

GO
/****** Object:  StoredProcedure [dbo].[sp_consultar_colaboradores]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROC [dbo].[sp_consultar_colaboradores]
	@v_buscar VARCHAR(300)
AS
BEGIN
	SELECT *
	FROM tbl_colaborador c 
	WHERE (NumeroIdentificacion LIKE @v_buscar+'%' OR c.Nombres LIKE @v_buscar+'%' OR c.Apellidos LIKE @v_buscar+'%')		
END

GO
/****** Object:  StoredProcedure [dbo].[sp_consultar_cuenta_cobro]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROC [dbo].[sp_consultar_cuenta_cobro]
	@v_buscar VARCHAR(300)
AS
BEGIN
	SELECT c.Id IdCuentaCobro, cl.NumeroIdentificacion, cl.Nombres +' ' + cl.Apellidos Cliente, REPLACE(FORMAT(c.MontoPrestamo, '#,##0'), ',', '.') MontoPrestamo, 
	REPLACE(FORMAT(c.ValorInteres, '#,##0'), ',', '.') ValorInteres,c.PorcentajeInteres, c.NumeroCuotas,c.ModoPago, c.DiaPago,c.DiasFechaPago,c.Nota, c.Id_cliente,
	c.FechaPrimerPago, c.FechaRegistros
	FROM tbl_cuenta_cobro c 
	INNER JOIN tbl_cliente cl on c.Id_cliente = cl.Id
	WHERE (cl.NumeroIdentificacion LIKE @v_buscar+'%' OR cl.Nombres +' '+ cl.Apellidos LIKE @v_buscar+'%')
	order by c.Id desc;			
END
GO
/****** Object:  StoredProcedure [dbo].[sp_consultar_cuenta_cobro_exacto]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROC [dbo].[sp_consultar_cuenta_cobro_exacto]
	@v_buscar int
AS
BEGIN
	SELECT c.Id IdCuentaCobro, cl.NumeroIdentificacion, cl.Nombres +' ' + cl.Apellidos Cliente,REPLACE(FORMAT(c.MontoPrestamo, '#,##0'), ',', '.') MontoPrestamo, 
	REPLACE(FORMAT(c.ValorInteres, '#,##0'), ',', '.') ValorInteres,c.PorcentajeInteres, c.NumeroCuotas,c.ModoPago, c.DiaPago,c.DiasFechaPago,c.Nota, c.Id_cliente,
	c.FechaPrimerPago, isnull(c.Mora,0) Mora, c.FechaRegistros
	FROM tbl_cuenta_cobro c 
	INNER JOIN tbl_cliente cl on c.Id_cliente = cl.Id
	WHERE c.Id = @v_buscar		
END
GO
/****** Object:  StoredProcedure [dbo].[sp_consultar_pago_colaborador]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROC [dbo].[sp_consultar_pago_colaborador]
AS
BEGIN
	SELECT Id, Id_colaborador, REPLACE(FORMAT(ValorPago, '#,##0'), ',', '.') ValorPago, Nota, FechaRegistro
	FROM tbl_pago_colaborador c 
	order by Id desc	
END

GO
/****** Object:  StoredProcedure [dbo].[sp_consultar_pagos_pendientes]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROC [dbo].[sp_consultar_pagos_pendientes]
	@v_buscar VARCHAR(300),
	@FechaIni AS DATE,
	@FechaFin AS DATE
AS
BEGIN
	select c.NumeroIdentificacion,c.Nombres + ' '+ c.Apellidos Cliente,c.Celular,cc.id IdCuentaCobro, pp.NumeroCuota,REPLACE(FORMAT(pp.VlrCuota, '#,##0'), ',', '.') VlrCuota,pp.FechaCuota,pp.Estado,cc.FechaRegistros 
	from tbl_plan_pagos pp
	inner join tbl_cuenta_cobro cc on cc.Id = pp.Id_cuentaCobro
	inner join tbl_cliente c on c.Id = cc.Id_cliente
	where pp.Estado != 'Pago' and
	(NumeroIdentificacion LIKE @v_buscar+'%' OR c.Nombres + ' ' + c.Apellidos LIKE @v_buscar+'%') and
	CONVERT(date,pp.FechaCuota) between @FechaIni and @FechaFin
	order by FechaCuota asc;	
END
GO
/****** Object:  StoredProcedure [dbo].[sp_consultar_pagos_pendientes_2]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROC [dbo].[sp_consultar_pagos_pendientes_2]
	@v_buscar VARCHAR(300),
	@FechaIni AS DATE,
	@FechaFin AS DATE,
	@estado VARCHAR(300)
	AS
BEGIN
select cc.ModoPago,cc.DiaPago,cc.DiasFechaPago,c.id IdCliente,c.Nombres + ' ' + c.Apellidos Cliente, pp.NumeroCuota, 
REPLACE(FORMAT(pp.VlrCuota, '#,##0'), ',', '.') VlrCuota, 
CAST(pp.FechaCuota as date) FechaCuota, pp.Estado,
CASE WHEN DATEDIFF(day,CAST(pp.FechaCuota as datetime),CAST(GETDATE() as datetime)) < 0 THEN 0 ELSE DATEDIFF(day,CAST(pp.FechaCuota as datetime),CAST(GETDATE() as datetime)) END AS DiasMora,
pp.Id idPlanPagos, pp.Id_cuentaCobro,c.NumeroIdentificacion, cc.FechaRegistros,
isnull(cc.mora,0) - Isnull((select ValorPago from tbl_pago_mora where Id_cuenta_cobro = pp.Id_cuentaCobro),0) mora
from tbl_plan_pagos pp
inner join tbl_cuenta_cobro cc on cc.Id = pp.Id_cuentaCobro
inner join tbl_cliente c on c.Id = cc.Id_cliente
where pp.Estado LIKE @estado+'%' and (c.Nombres + ' ' + c.Apellidos LIKE @v_buscar+'%' or c.NumeroIdentificacion LIKE @v_buscar+'%') 
and CONVERT(date,pp.FechaCuota) BETWEEN @FechaIni and @FechaFin
order by pp.Id_cuentaCobro, pp.NumeroCuota
END
GO
/****** Object:  StoredProcedure [dbo].[sp_consultar_pagos_pendientes_3]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROC [dbo].[sp_consultar_pagos_pendientes_3]
	@v_buscar VARCHAR(300),
	@estado VARCHAR(300)
	AS
BEGIN
select cc.ModoPago,cc.DiaPago,cc.DiasFechaPago,c.id IdCliente,c.Nombres + ' ' + c.Apellidos Cliente, pp.NumeroCuota, 
REPLACE(FORMAT(pp.VlrCuota, '#,##0'), ',', '.') VlrCuota, 
CAST(pp.FechaCuota as date) FechaCuota, pp.Estado,
CASE WHEN DATEDIFF(day,CAST(pp.FechaCuota as datetime),CAST(GETDATE() as datetime)) < 0 THEN 0 ELSE DATEDIFF(day,CAST(pp.FechaCuota as datetime),CAST(GETDATE() as datetime)) END AS DiasMora,
pp.Id idPlanPagos, pp.Id_cuentaCobro,c.NumeroIdentificacion,cc.FechaRegistros,
isnull(cc.mora,0) - Isnull((select ValorPago from tbl_pago_mora where Id_cuenta_cobro = pp.Id_cuentaCobro),0) mora
from tbl_plan_pagos pp
inner join tbl_cuenta_cobro cc on cc.Id = pp.Id_cuentaCobro
inner join tbl_cliente c on c.Id = cc.Id_cliente
where pp.Estado LIKE @estado+'%' and (c.Nombres + ' ' + c.Apellidos LIKE @v_buscar+'%' or c.NumeroIdentificacion LIKE @v_buscar+'%') 
order by pp.Id_cuentaCobro, pp.NumeroCuota
END
GO
/****** Object:  StoredProcedure [dbo].[sp_consultar_parametros]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROC [dbo].[sp_consultar_parametros]
AS
BEGIN
	SELECT *
	FROM tbl_parametro
	order by Id asc	
END

GO
/****** Object:  StoredProcedure [dbo].[sp_consultar_pendientes_a_excel]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROC [dbo].[sp_consultar_pendientes_a_excel]
	@v_buscar int
	AS
BEGIN
select c.Nombres + ' ' + c.Apellidos Cliente,c.Celular,c.Direccion,pp.NumeroCuota,
pp.VlrCuota, 
CAST(pp.FechaCuota as date) FechaCuota, 
CASE WHEN DATEDIFF(day,CAST(pp.FechaCuota as datetime),CAST(GETDATE() as datetime)) < 0 THEN 0 ELSE DATEDIFF(day,CAST(pp.FechaCuota as datetime),CAST(GETDATE() as datetime)) END AS DiasMora,
cc.FechaRegistros
from tbl_plan_pagos pp
inner join tbl_cuenta_cobro cc on cc.Id = pp.Id_cuentaCobro
inner join tbl_cliente c on c.Id = cc.Id_cliente
where pp.Id = @v_buscar
order by pp.Id_cuentaCobro, pp.NumeroCuota
end
GO
/****** Object:  StoredProcedure [dbo].[sp_consultar_plan_pagos]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROC [dbo].[sp_consultar_plan_pagos]
	@v_buscar int
AS
BEGIN
	SELECT pp.id,pp.Id_cuentaCobro,pp.NumeroCuota,REPLACE(FORMAT(pp.VlrCuota, '#,##0'), ',', '.') VlrCuota,pp.FechaCuota,pp.Estado,
	REPLACE(FORMAT(isnull((select SUM(ta.ValorAbono) ValorAbono from tbl_abonos ta where Id_plan_pagos = pp.Id),0), '#,##0'), ',', '.') ValorAbono,
	REPLACE(FORMAT(isnull(pp.VlrCuota - ((select isnull(SUM(ta.ValorAbono),0) ValorAbono from tbl_abonos ta where Id_plan_pagos = pp.Id)),0), '#,##0'), ',', '.') Saldo,
	(select ModoPago from tbl_cuenta_cobro where id = @v_buscar) ModoPago
	--,pp.FechaRegistro
	FROM tbl_plan_pagos pp 
	WHERE Id_cuentaCobro =@v_buscar
END

GO
/****** Object:  StoredProcedure [dbo].[sp_consultar_resultados]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROC [dbo].[sp_consultar_resultados]
	@v_buscar VARCHAR(300)
AS
BEGIN
	select
	cc.id IdCuentaCobro,
	c.NumeroIdentificacion,
	c.Nombres + ' ' + c.Apellidos Cliente, 
	REPLACE(FORMAT(cc.MontoPrestamo, '#,##0'), ',', '.') MontoPrestamo,
	REPLACE(FORMAT((select sum(tcc.MontoPrestamo) from tbl_cuenta_cobro tcc ), '#,##0'), ',', '.') MontoPrestamoReal,
	REPLACE(FORMAT(cc.ValorInteres, '#,##0'), ',', '.') ValorInteres,
	REPLACE(FORMAT((select sum(tcc2.ValorInteres) from tbl_cuenta_cobro tcc2 ), '#,##0'), ',', '.') ValorInteresesReal,
	pp.NumeroCuota,
	REPLACE(FORMAT(pp.VlrCuota, '#,##0'), ',', '.') VlrCuota,
	REPLACE(FORMAT(ab.ValorAbono, '#,##0'), ',', '.') ValorAbono,
	REPLACE(FORMAT(ab.ValorAbono - (ab.ValorAbono * (cc.ValorInteres/cc.NumeroCuotas) / pp.VlrCuota), '#,##0'), ',', '.') ValorRecuperado,
	REPLACE(FORMAT((ab.ValorAbono * (cc.ValorInteres/cc.NumeroCuotas) / pp.VlrCuota), '#,##0'), ',', '.') Ganancia,
	REPLACE(FORMAT((ab.ValorAbono * (cc.ValorInteres/cc.NumeroCuotas) / pp.VlrCuota)/ 2, '#,##0'), ',', '.') GananciaXPersona,
	REPLACE(FORMAT((Select sum(SaldoT) Saldo from (
		SELECT 
			isnull(pp.VlrCuota - ((select isnull(SUM(ta.ValorAbono),0) ValorAbono from tbl_abonos ta where Id_plan_pagos = pp.Id)),0)  SaldoT
		FROM tbl_plan_pagos pp 
	)t), '#,##0'), ',', '.') Saldo,
	REPLACE(FORMAT(pp.VlrCuota - ab.ValorAbono, '#,##0'), ',', '.') saldo
	from tbl_abonos ab
	inner join tbl_plan_pagos pp on pp.Id = ab.Id_plan_pagos
	inner join tbl_cuenta_cobro cc on cc.Id = pp.Id_cuentaCobro
	inner join tbl_cliente c on c.Id = cc.Id_cliente
	WHERE 
	(c.NumeroIdentificacion LIKE @v_buscar+'%' OR c.Nombres +' '+ c.Apellidos LIKE @v_buscar+'%')	 
	order by cc.id
END

GO
/****** Object:  StoredProcedure [dbo].[sp_consultar_resultados2]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROC [dbo].[sp_consultar_resultados2]
	@v_buscar VARCHAR(300)
AS
BEGIN
	select cc.Id,pp.NumeroCuota, (c.Nombres + ' ' + c.Apellidos) Cliente,
	pp.VlrCuota, isnull(ab.ValorAbono,0) ValorAbono,(pp.VlrCuota - isnull(ab.ValorAbono,0)) Saldo,
	REPLACE(FORMAT(isnull(ab.ValorAbono - (ab.ValorAbono * (cc.ValorInteres/cc.NumeroCuotas) / ((cc.MontoPrestamo+cc.ValorInteres)/cc.NumeroCuotas)),0), '#,##0'), ',', '.') ValorRecuperado,
	REPLACE(FORMAT(isnull((ab.ValorAbono * (cc.ValorInteres/cc.NumeroCuotas) /((cc.MontoPrestamo+cc.ValorInteres)/cc.NumeroCuotas)),0), '#,##0'), ',', '.') Ganancia,
	REPLACE(FORMAT(isnull((ab.ValorAbono * (cc.ValorInteres/cc.NumeroCuotas) / ((cc.MontoPrestamo+cc.ValorInteres)/cc.NumeroCuotas))/ 2,0), '#,##0'), ',', '.') GananciaXPersona,
	REPLACE(FORMAT(isnull(cc.MontoPrestamo,0), '#,##0'), ',', '.') MontoPrestamo,REPLACE(FORMAT(isnull(cc.ValorInteres,0), '#,##0'), ',', '.') ValorInteres,
	cc.NumeroCuotas
	from tbl_cuenta_cobro cc
	inner join tbl_plan_pagos pp on cc.Id = pp.Id_cuentaCobro
	inner join tbl_cliente c on c.Id = cc.Id_cliente
	left join tbl_abonos ab on ab.Id_plan_pagos = pp.Id
	where (c.Nombres + ' ' + c.Apellidos) like @v_buscar+'%'
	order by Id desc
END
GO
/****** Object:  StoredProcedure [dbo].[sp_verificar_login]    Script Date: 18/10/2025 22:34:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE  [dbo].[sp_verificar_login]
	@Usuarios VARCHAR(50),
	@Contrasenas VARCHAR(50)
	AS
BEGIN
	DECLARE
	@PassEncritado VARCHAR(300),
	@PassDecifrado VARCHAR(300)

	SET @PassEncritado = (SELECT contraseña FROM tbl_usuario WHERE Usuario = @Usuarios)
	SET	@PassDecifrado = DECRYPTBYPASSPHRASE('password', @PassEncritado)
	IF(@PassDecifrado = @Contrasenas)
	SELECT Id,Usuario FROM tbl_usuario WHERE Usuario = @Usuarios
	ELSE
	SELECT Id,Usuario FROM tbl_usuario WHERE Id = 0
END
GO
CREATE PROC [dbo].[sp_consultar_cuenta_cobro_x_estado]
	@v_buscar VARCHAR(300),
	@v_estado VARCHAR(20)
AS
BEGIN
	SELECT DISTINCT
	A.Id_cuentaCobro,
	A.Estado,
	B.Id_cliente, 
	C.NumeroIdentificacion, 
	C.Nombres + ' ' + C.Apellidos Cliente,
	REPLACE(FORMAT(B.MontoPrestamo, '#,##0'), ',', '.') MontoPrestamo,
	REPLACE(FORMAT(B.ValorInteres, '#,##0'), ',', '.') ValorInteres,
	B.PorcentajeInteres,
	B.ModoPago,
	B.DiaPago,
	B.DiasFechaPago
	FROM tbl_plan_pagos A
	INNER JOIN tbl_cuenta_cobro B ON B.Id = A.Id_cuentaCobro
	INNER JOIN tbl_cliente C ON C.Id = B.Id_cliente
	WHERE (C.NumeroIdentificacion LIKE @v_buscar+'%' OR C.Nombres +' '+ C.Apellidos LIKE @v_buscar+'%')
	AND A.Estado LIKE @v_estado+'%'
	ORDER BY A.Id_cuentaCobro ASC;		
END
GO
INSERT INTO tbl_rol (Nombre, Descripcion)
VALUES('Administrador','Control Total')
GO
INSERT INTO tbl_usuario (Usuario, contraseña, IdRol)
VALUES('Admin',ENCRYPTBYPASSPHRASE('password','admin'),1)
GO
INSERT INTO tbl_parametro (Nombre, Valor, Descripcion)	
VALUES ('RutaBackup','C:\Program Files\Microsoft SQL Server\MSSQL12.MSSQLSERVER\MSSQL\Backup','ruta en donde se guardara la copia de seguridad')
GO
INSERT INTO tbl_parametro (Nombre, Valor, Descripcion)	
VALUES ('RutaDestino','C:\Users\Darwin\Dropbox\sbx_gota','ruta en donde se guardara la copia de seguridad')

