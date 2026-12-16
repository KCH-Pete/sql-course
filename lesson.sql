/*
Example lesson stub
*/
DROP TABLE IF EXISTS #Tempdb;

SELECT	*
FROM	PatientStay AS ps;

CREATE TABLE #MyPatientStay (
	[PatientId]		INT				NOT NULL,
	[AdmittedDate]	DATE			NOT NULL,
	[Hospital]		VARCHAR (50)	NOT NULL,
	[Ward]			VARCHAR (50)	NOT NULL,
	[Tariff]		FLOAT			NOT NULL,
	[Ethnicity]		VARCHAR (50)	NULL,
	[DischargeDate]	DATE			NULL
) ON [PRIMARY];



select * from #MyPatientStay;


GO
INSERT	INTO #MyPatientStay (
	PatientId,
	AdmittedDate,
	Hospital,
	Ward,
	Tariff,
	Ethnicity,
	DischargeDate
)
SELECT	PatientId,
		AdmittedDate,
		Hospital,
		Ward,
		Tariff,
		Ethnicity,
		DischargeDate
FROM	PatientStay
WHERE	Hospital = 'Kingston';

SELECT	*
FROM	#MyPatientStay;






