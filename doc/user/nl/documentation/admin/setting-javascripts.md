---
title: JavaScripts om Foodsoft-pagina's aan te passen
description: ''
---

Onder *Instellingen > Layout > Voettekst* kun je een JavaScript invoeren. Dit script wordt op iedere pagina uitgevoerd en kan de pagina dan aanpassen.

## Voorbeelden
Hier zijn een paar voorbeelden:
- Een QR-code en de naam van de rekeninghouder van de bankrekening van de foodcoop tonen in de betalingsreferentie-calculator
- Bestelweergave: langere notities bij artikelen in een regel eronder tonen
- De factuurbalans tonen
- Onbetaalde facturen: het vinkje voor het betalen van facturen van € 0 deactiveren
- Link om de ophaaldag van gesloten bestellingen te bewerken

```javascript
<script> 
const href = window.location.href;

// Een weergegeven bedrag zoals "€ 1 257,87" omzetten in een getal
function parseAmount(text) {
  const match = text.trim().match(/(-?)\D{0,5}?(\d[\d\s.]*,\d+)/);
  return match ? parseFloat(match[1] + match[2].replace(/[\s.]/g, "").replace(",", ".")) : NaN;
}

// Een QR-code tonen in de betalingsreferentie-calculator
(function () {
    if (!href.includes("reference_calculator")) {
        return;
    }

    const BANK_NAME = "Foodcoop Voorbeeld";

    function addBankName() {
        document.querySelectorAll("p").forEach(p => {
            const amountEl = p.querySelector("b.amount");
            const referenceEl = p.querySelector("b.reference");

            if (!amountEl || !referenceEl) {
                return;
            }

            let ibanEl = referenceEl.nextElementSibling;

            while (ibanEl && ibanEl.tagName !== "B") {
                ibanEl = ibanEl.nextElementSibling;
            }

            if (!ibanEl) {
                return;
            }

            // Niet twee keer toevoegen
            if (p.querySelector("span.epc-recipient")) {
                return;
            }

            const recipient = document.createElement("span");
            recipient.className = "epc-recipient";
            recipient.innerHTML =
                "op naam van <b>" + BANK_NAME + "</b><br><br>";

            ibanEl.insertAdjacentElement("afterend", recipient);
        });
    }

    function updateQrLinks() {
        document.querySelectorAll("p").forEach(p => {
            const amountEl = p.querySelector("b.amount");
            const referenceEl = p.querySelector("b.reference");

            if (!amountEl || !referenceEl) {
                return;
            }

            // Het volgende <b>-element met het IBAN zoeken
            let ibanEl = referenceEl.nextElementSibling;

            while (ibanEl && ibanEl.tagName !== "B") {
                ibanEl = ibanEl.nextElementSibling;
            }

            if (!ibanEl) {
                return;
            }

            const amount = amountEl.textContent.trim();
            const reference = referenceEl.textContent.trim();
            const iban = ibanEl.textContent.replace(/\s+/g, "");

            if (!amount || !reference || !iban) {
                return;
            }

            const qrUrl =
                "https://epc-qr.eu/?" +
                "bname=" + encodeURIComponent(BANK_NAME) +
                "&euro=" + encodeURIComponent(amount) +
                "&iban=" + encodeURIComponent(iban) +
                "&info=" + encodeURIComponent(reference);

            // Link naar de QR-code toevoegen/bijwerken
            let link = p.querySelector("a.epc-qr-link");

            if (!link) {
                link = document.createElement("a");
                link.className = "epc-qr-link";
                link.target = "_blank";
                link.textContent = "QR-code om met je bankapp te scannen";
                // link.style.marginLeft = "1em";

                p.appendChild(document.createTextNode(" "));
                p.appendChild(link);
            }

            link.href = qrUrl;

            // Afbeelding van de QR-code toevoegen/bijwerken
            let img = p.querySelector("img.epc-qr-image");

            if (!img) {
                img = document.createElement("img");
                img.className = "epc-qr-image";
                img.alt = "QR-code";
                img.style.display = "block";
                img.style.marginTop = "1em";
                img.style.width = "318px";
                img.style.height = "318px";

                p.appendChild(img);
            }

            img.src = qrUrl;
        });
    }

    // Voor het eerst maken
    addBankName();
    updateQrLinks();

    // Reageren als Foodsoft de voorbeeldwaarden wijzigt
    const observer = new MutationObserver(() => {
        updateQrLinks();
    });

    document.querySelectorAll("p").forEach(p => {
        observer.observe(p, {
            childList: true,
            characterData: true,
            subtree: true
        });
    });
})();




// Bestelweergave: langere notities bij artikelen in een regel eronder tonen
const max_note_characters = 20; // tot dit aantal tekens de notitie achter de naam zetten
if(href.includes("group_orders") && href.includes("?order_id=")) {
  document.querySelectorAll("tr.order-article").forEach(tr => {
    const name = tr.querySelector("td.name");
    let note = tr.querySelector("div.pull-left .text-wrap").innerHTML.split(":").slice(1).join(":").trim();
    if(note) {
        if(note.length > max_note_characters) {
            const noteRow = document.createElement('tr');
            noteRow.innerHTML = `<td colspan='12' style='background-color: white; border-top: none; padding-top: 0px; padding-left: 1.5rem;'>
                <p style='opacity: 0.75; margin: 0px; font-size: 90%; font-style: italic;'>${note}</p>
                </td>`;
            tr.insertAdjacentElement("afterend", noteRow);
        } else {
            name.innerHTML += " <small>(<i>" + note + "</i>)</small>";
        }
    }
  });
}




// De factuurbalans tonen
if(href.includes("finance/invoices/") && 
    document.querySelector("h1").innerHTML.includes("Factuur")) {
  let invoice_corrected = 0.0;
  let members = 0.0;
  let total = null;
  document.querySelectorAll("dt").forEach(dt => {
    const dd = dt.nextElementSibling;
    // console.log(dt.innerHTML + " " + dd.innerHTML);
    if(dt.innerHTML.includes("Bedrag gecorrigeerd voor statiegeld:")) {
        invoice_corrected = parseAmount(dd.textContent);
    }
    if(dt.innerHTML.includes("Totaal:")) {
        total = dd;
        members = parseAmount(total.textContent);
    }
  });
  if(invoice_corrected != 0 && total) {
    const balance = members - invoice_corrected;
    const color = balance >= 0 ? "green" : "red";
    // console.log(invoice_corrected + " " + members + " "+ balance);
      
    const balanceEldt = document.createElement('dt'); 
    balanceEldt.innerHTML = "Foodcoop " + (balance >= 0 ? "overschot" : "tekort") + ":";
    const balanceEldd = document.createElement('dd');
    balanceEldd.innerHTML = "<span style='color:" + color + "'>" + (balance > 0 ? "+" : balance < 0 ? "-" : "") + "€ " + Math.abs(balance).toFixed(2).replace(".", ",") + "</span>";
     
    total.insertAdjacentElement("afterend", balanceEldt);
    total.nextElementSibling.insertAdjacentElement("afterend", balanceEldd);
  }
}



// Onbetaalde facturen: het vinkje bij facturen van 0 euro deactiveren
if(href.includes("finance/invoices/unpaid")) {
  document.querySelectorAll('input[name="invoices[]"]').forEach(checkbox => {
    const invoice_id = checkbox.value;
    const priceText = checkbox.nextElementSibling   // de <a>
      ?.nextSibling                                // de tekst na <a>
      ?.textContent.trim(); 
    const price = parseAmount(priceText);
    if(price == 0) {
      checkbox.disabled = true;
      //checkbox.hidden = true;     
    }
    console.log("invoice " + invoice_id + " " + price);
  });
}


// Link om de ophaaldag van gesloten bestellingen te bewerken
if(href.includes("/orders/") || href.includes("file:///")) {
    let p = document.querySelector("div.well").querySelector("p");
    if(p) {
        let p_html = p.innerHTML;
        // console.log(p);
        if(p_html.includes("kan opgehaald worden op")) {
            p.innerHTML += " (<a href='" + href + "/edit'>Ophaaldatum wijzigen</a>)";
        } else {
            p.innerHTML += " <a href='" + href + "/edit'>Ophaaldatum toevoegen</a>";
        }
    }
}


</script>

```

> De scripts zijn getest met Foodsoft 5. Je eigen scripts en CSS uit Foodsoft 4 werken misschien niet meer, omdat de opbouw van de pagina's veranderd is.
{.is-info}

> Sommige scripts werken alleen als Foodsoft op Nederlands ingesteld is. Indien nodig kun je ze makkelijk aan andere talen aanpassen.
{.is-warning}
