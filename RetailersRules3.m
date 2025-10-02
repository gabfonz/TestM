let
    // Charger le CSV depuis SharePoint via le lien de partage direct
    Source = Csv.Document(
        Web.Contents("https://centralesupelec-my.sharepoint.com/:x:/r/personal/gabriel_fonseca_student-cs_fr/Documents/Retailers.csv?d=wd5c05578b15c454fa6084f0502a492ee&csf=1&web=1&e=AIOxf9"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.None]
    ),

    // Promouvoir la première ligne en en-têtes
    PromoteHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),

    // Ajouter la colonne PaymentDateCheck : 1 si l'année = 2022, 0 sinon
    AddCheck = Table.AddColumn(
        PromoteHeaders,
        "PaymentDateCheck",
        each if Date.Year([Payment Date]) = 2022 then 1 else 0
    )
in
    AddCheck
