# Peru Hidden Craft Heritage Registry

On-chain registry of real, lesser-known regional crafts and artisanal traditions from Peru.

This contract focuses on crafts that are culturally significant but not mainstream or globally commercialized, such as:

- Andean textile techniques  
- Regional ceramics  
- Engraved gourds  
- Silver filigree  
- Community-based ceremonial crafts  

Each entry is tied to a specific Peruvian region and town, emphasizing cultural context rather than generic handicrafts.

---

## Why a country-specific contract?

Peru has a deeply regionalized artisanal identity.  
Many of its most meaningful crafts are:

- Known primarily by local communities  
- Linked to specific Andean or Amazonian traditions  
- Important for cultural memory, symbolism, and identity  

A global “craft registry” would dilute this context.  
This registry is explicitly designed for Peru’s artisanal heritage.

---

## Contract

Deployed on Base:  
`0xebbaf56cad4e0ee626b765ce1727496ffe926861`  
🔗 https://basescan.org/address/0xebbaf56cad4e0ee626b765ce1727496ffe926861#code

---

## Data model

Each recorded craft includes:

- `region` – e.g., Cusco, Ayacucho, Puno  
- `town` – specific locality where the craft originates  
- `craftName` – name of the craft or technique  
- `material` – primary material used  
- `culturalNote` – brief factual context  
- `whyItMatters` – explanation of cultural significance  
- `likes` / `dislikes` – community voting on relevance and usefulness  

---

## Example entries (conceptual)

These are examples of the kind of crafts this registry is meant to capture:

- A traditional weaving technique preserved by Quechua communities  
- A regional ceramic style tied to pre-Columbian cultures  
- A ceremonial craft used in local festivities  
- A carving or engraving method passed down through generations  

Frontends and communities are responsible for ensuring that entries are real and culturally meaningful.

---

## Contract interface

Main functions:

solidity
recordCraft(
  string region,
  string town,
  string craftName,
  string material,
  string culturalNote,
  string whyItMatters
);

voteCraft(uint256 id, bool like);

totalCrafts();

---

Conclusion
This contract provides a country-specific, culturally grounded registry for Peru.
It is not a generic craft list, but a curated log of artisanal traditions that matter to the cultural memory and identity of the nation, with community voting to highlight what truly deserves to be remembered.
