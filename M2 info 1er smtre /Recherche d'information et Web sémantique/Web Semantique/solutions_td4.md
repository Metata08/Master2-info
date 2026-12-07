# Solutions Fiche TD/TP 4 - RDFS

## I. PARTIE TD : Analyse et conception

### Exercice 1 : Identification des concepts

**1. Classes principales et sous-classes**

| Classe | Sous-classes possibles |
| :--- | :--- |
| **Acteur** | ProfessionnelDeSante, AgentDeSanteCommunautaire, AssociationPVVIH |
| **Ressource** | RessourceHumaine, RessourceMaterielle |
| **RessourceMaterielle** | EquipementMedical |
| **EquipementMedical** | Scanner, IRM, Radiographie, Echographie |
| **ServiceDePriseEnCharge** | ServiceType1, ServiceType2, ServiceType3, ServiceType4, ServiceType5, ServiceType6 |
| **StructureDeSante** | Hôpital, CentreDeSanté, PosteDeSanté |
| **Information** | DonneeClinique, Traitement, Medicament, ResultatDeRecherche, Financement, Projet |

**2. Ressources**

*   **Ressources Humaines :** Professionnel de santé, Agent de santé communautaire, Membres de l'association PVVIH.
*   **Ressources Matérielles :** Équipements médicaux (Scanner, IRM, Radiographie, Échographie), Infrastructures de santé.
*   **Ressources Informationnelles :** Données cliniques, Traitements, Médicaments, Résultats de recherche, Projets, Financements.

---

### Exercice 2 : Hiérarchie de classes RDFS

Hiérarchie proposée :

*   **Ressource** (Super-classe)
    *   **RessourceHumaine** `rdfs:subClassOf Ressource`
        *   **Acteur** `rdfs:subClassOf RessourceHumaine`
            *   **ProfessionnelDeSante** `rdfs:subClassOf Acteur`
            *   **AgentDeSanteCommunautaire** `rdfs:subClassOf Acteur`
            *   **AssociationPVVIH** `rdfs:subClassOf Acteur`
    *   **RessourceMaterielle** `rdfs:subClassOf Ressource`
        *   **EquipementMedical** `rdfs:subClassOf RessourceMaterielle`
            *   **Scanner** `rdfs:subClassOf EquipementMedical`
            *   **IRM** `rdfs:subClassOf EquipementMedical`
            *   **Echographie** `rdfs:subClassOf EquipementMedical`
            *   **Radiographie** `rdfs:subClassOf EquipementMedical`
*   **ServiceDePriseEnCharge**
    *   **ServiceType1** `rdfs:subClassOf ServiceDePriseEnCharge`
    *   ...
    *   **ServiceType6** `rdfs:subClassOf ServiceDePriseEnCharge`
*   **StructureDeSante**
    *   **Hôpital** `rdfs:subClassOf StructureDeSante`
    *   **CentreDeSanté** `rdfs:subClassOf StructureDeSante`
    *   **PosteDeSanté** `rdfs:subClassOf StructureDeSante`

---

### Exercice 3 : Définition des propriétés

| Propriété | Domaine (`rdfs:domain`) | Portée (`rdfs:range`) | Description |
| :--- | :--- | :--- | :--- |
| **intervientDans** | `Acteur` | `ServiceDePriseEnCharge` | Un acteur intervient dans un service. |
| **offre** | `StructureDeSante` | `ServiceDePriseEnCharge` | Une structure offre un service. |
| **utilise** | `ServiceDePriseEnCharge` | `EquipementMedical` | Un service utilise un équipement. |
| **estAssocieeA** | `Ressource` | `Projet` | Une ressource est liée à un projet. |
| **produit** | `ServiceDePriseEnCharge` | `DonneeClinique` | Un service génère des données cliniques. |
| **prescrit** | `ProfessionnelDeSante` | `Traitement` | Un médecin prescrit un traitement. |
| **finance** | `Financement` | `Projet` | Un financement soutient un projet. |
| **traite** | `StructureDeSante` | `Patient` (ou implicite) | Une structure prend en charge des patients. |

---

## II. PARTIE TP : Implémentation

*(Voir le fichier `suivi_patient.rdf` pour les exercices 4 et 5)*

---

### Exercice 6 : Validation sémantique

**1. Pourquoi utiliser RDFS plutôt qu’un simple modèle relationnel ?**
RDFS permet de définir explicitement la sémantique des données (signification) à travers des relations hiérarchiques (classes et sous-classes) et des propriétés. Contrairement au modèle relationnel qui est rigide (schéma fixe), RDFS offre :
*   **L'inférence :** Déduire de nouvelles connaissances (ex: si X est un Chirurgien, et Chirurgien est sous-classe de Médecin, alors X est un Médecin).
*   **La flexibilité :** Facilité d'étendre le modèle sans casser l'existant.
*   **L'interopérabilité :** Utilisation d'URI standards pour identifier les concepts de manière unique sur le Web.

**2. En quoi ce vocabulaire facilite-t-il le suivi des patients en zones frontalières ?**
Dans les zones frontalières, les systèmes de santé peuvent être hétérogènes (différents pays, langues, terminologies). Ce vocabulaire RDFS fournit un langage commun et standardisé :
*   Il assure que "Hôpital" ou "Service Type 1" a la même signification pour tous les acteurs.
*   Il permet l'interopérabilité sémantique entre les systèmes d'information de différents pays/régions.
*   Il facilite le partage et l'agrégation de données pour le suivi continu du patient, quel que soit le lieu de prise en charge.
