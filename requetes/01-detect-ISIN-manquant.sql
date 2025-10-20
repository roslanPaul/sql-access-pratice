SELECT 
	identifiant_fonds,
    libelle_fonds,
    code_isin,
    CASE
    	WHEN code_isin IS NULL OR code_isin = '' THEN 'ISIN Manquant' 
         WHEN LENGTH(code_isin) <> 12 THEN 'Longueur Incorrecte ('|| LENGTH(code_isin) ||')'
        WHEN SUBSTR(code_isin, 1, 2) NOT IN ('FR', 'LU', 'IE', 'CH', 'DE', 'ES') THEN 'Code Pays Invalide'
        ELSE 'Autre Erreur'
    END AS Type_Erreur,
    'Critique' AS Severite,
    date_derniere_maj
FROM caceis_ref1_master_data_FR
WHERE code_isin IS NULL
	OR LENGTH(code_isin) <> 12
    OR SUBSTR(code_isin, 1, 2) NOT IN ('FR', 'LU', 'IE', 'CH', 'DE', 'ES')
ORDER BY Type_Erreur, libelle_fonds;
