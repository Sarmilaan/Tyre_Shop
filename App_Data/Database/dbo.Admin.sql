CREATE TABLE [dbo].[Admin] (
    [name]  VARCHAR (50) NOT NULL,
    [pass]  INT          NOT NULL,
    [email] VARCHAR(50) NOT NULL DEFAULT sarmilaanaidu@gmail.com, 
    PRIMARY KEY CLUSTERED ([name] ASC)
);

