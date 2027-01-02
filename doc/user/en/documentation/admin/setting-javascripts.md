---
title: JavaScripts for adapting Foodsoft pages
description: ''
---

Under *Configuration > Layout > Page footer*, you can enter a JavaScript. This script is run on every page and can then adapt the page.

## Examples
Here are some examples:
- Display a QR code and the recipient name of the foodcoop's bank account in the payment reference calculator
- Order view: display longer notes on articles in a row below
- Show the invoice balance
- Unpaid invoices: deactivate the checkbox for paying invoices of €0
- Link for editing the pickup date of closed orders

```javascript
<script> 
const href = window.location.href;

// Convert a displayed amount such as "€1,257.87" to a number
function parseAmount(text) {
  const match = text.trim().match(/(-?)\D{0,5}?([\d,]+\.\d+)/);
  return match ? parseFloat(match[1] + match[2].replace(/,/g, "")) : NaN;
}

// Display a QR code in the payment reference calculator
(function () {
    if (!href.includes("reference_calculator")) {
        return;
    }

    const BANK_NAME = "Foodcoop Example";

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

            // Avoid adding it twice
            if (p.querySelector("span.epc-recipient")) {
                return;
            }

            const recipient = document.createElement("span");
            recipient.className = "epc-recipient";
            recipient.innerHTML =
                "with the recipient name <b>" + BANK_NAME + "</b><br><br>";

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

            // Find the following <b> element containing the IBAN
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

            // Add/update QR code link
            let link = p.querySelector("a.epc-qr-link");

            if (!link) {
                link = document.createElement("a");
                link.className = "epc-qr-link";
                link.target = "_blank";
                link.textContent = "QR code to scan with your online banking app";
                // link.style.marginLeft = "1em";

                p.appendChild(document.createTextNode(" "));
                p.appendChild(link);
            }

            link.href = qrUrl;

            // Add/update QR image
            let img = p.querySelector("img.epc-qr-image");

            if (!img) {
                img = document.createElement("img");
                img.className = "epc-qr-image";
                img.alt = "QR code";
                img.style.display = "block";
                img.style.marginTop = "1em";
                img.style.width = "318px";
                img.style.height = "318px";

                p.appendChild(img);
            }

            img.src = qrUrl;
        });
    }

    // Initial creation
    addBankName();
    updateQrLinks();

    // Observe Foodsoft changing the preview values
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




// Order view: display longer notes on articles in a row below
const max_note_characters = 20; // up to this number of characters, append the note to the name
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




// Show the invoice balance
if(href.includes("finance/invoices/") && 
    document.querySelector("h1").innerHTML.includes("Invoice")) {
  let invoice_corrected = 0.0;
  let members = 0.0;
  let total = null;
  document.querySelectorAll("dt").forEach(dt => {
    const dd = dt.nextElementSibling;
    // console.log(dt.innerHTML + " " + dd.innerHTML);
    if(dt.innerHTML.includes("Amount adjusted for deposit:")) {
        invoice_corrected = parseAmount(dd.textContent);
    }
    if(dt.innerHTML.includes("Total sum:")) {
        total = dd;
        members = parseAmount(total.textContent);
    }
  });
  if(invoice_corrected != 0 && total) {
    const balance = members - invoice_corrected;
    const color = balance >= 0 ? "green" : "red";
    // console.log(invoice_corrected + " " + members + " "+ balance);
      
    const balanceEldt = document.createElement('dt'); 
    balanceEldt.innerHTML = "Foodcoop " + (balance >= 0 ? "surplus" : "loss") + ":";
    const balanceEldd = document.createElement('dd');
    balanceEldd.innerHTML = "<span style='color:" + color + "'>" + (balance > 0 ? "+" : balance < 0 ? "-" : "") + "€" + Math.abs(balance).toFixed(2) + "</span>";
     
    total.insertAdjacentElement("afterend", balanceEldt);
    total.nextElementSibling.insertAdjacentElement("afterend", balanceEldd);
  }
}



// unpaid invoices: hide pay checkbox for invoices with 0 price
if(href.includes("finance/invoices/unpaid")) {
  document.querySelectorAll('input[name="invoices[]"]').forEach(checkbox => {
    const invoice_id = checkbox.value;
    const priceText = checkbox.nextElementSibling   // the <a>
      ?.nextSibling                                // the text node after <a>
      ?.textContent.trim(); 
    const price = parseAmount(priceText);
    if(price == 0) {
      checkbox.disabled = true;
      //checkbox.hidden = true;     
    }
    console.log("invoice " + invoice_id + " " + price);
  });
}


// Link for editing the pickup date of closed orders
if(href.includes("/orders/") || href.includes("file:///")) {
    let p = document.querySelector("div.well").querySelector("p");
    if(p) {
        let p_html = p.innerHTML;
        // console.log(p);
        if(p_html.includes("can be picked up on")) {
            p.innerHTML += " (<a href='" + href + "/edit'>Change pickup date</a>)";
        } else {
            p.innerHTML += " <a href='" + href + "/edit'>Add pickup date</a>";
        }
    }
}


</script>

```

> The scripts have been tested with Foodsoft 5. Your own scripts and CSS from Foodsoft 4 may no longer work, because the structure of the pages has changed.
{.is-info}

> Some of the scripts only work if Foodsoft is set to English. It should be easy to adapt them to other languages if necessary.
{.is-warning}
