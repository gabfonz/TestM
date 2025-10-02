let
    // Charger le CSV depuis SharePoint via le lien de partage direct
    Source = Csv.Document(
        Web.Contents("https://raw.githubusercontent.com/gabfonz/TestM/refs/heads/main/Retailers.csv"),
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
