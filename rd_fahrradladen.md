FAHRRAD
-----------------------------------------
FahrradID (PK)
Name
Verkaufspreis
Kommentar
Lagerbestand

BAUTEIL
-----------------------------------------
BauteilID (PK)
Name
Einkaufspreis
Kommentar
Lagerbestand

FAHRRAD_BAUTEIL
-----------------------------------------
FahrradID (PK, FK → FAHRRAD.FahrradID)
BauteilID (PK, FK → BAUTEIL.BauteilID)
Menge
