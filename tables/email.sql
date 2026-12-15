CREATE TABLE [dbo].[Email]
(
	[EmailId]       INT IDENTITY(1,1) NOT NULL,
	[SenderEmail]   NVARCHAR(320)    NOT NULL,
	[RecipientEmail] NVARCHAR(320)   NOT NULL,
	[Subject]       NVARCHAR(998)    NULL,
	[Body]          NVARCHAR(MAX)    NULL,
	[ReceivedAt]    DATETIME2(0)     NOT NULL
		CONSTRAINT [DF_Email_ReceivedAt] DEFAULT (SYSUTCDATETIME()),
	[IsRead]        BIT              NOT NULL
		CONSTRAINT [DF_Email_IsRead] DEFAULT (0),
	CONSTRAINT [PK_Email] PRIMARY KEY CLUSTERED ([EmailId])
);
