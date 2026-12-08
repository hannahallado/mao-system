
(function () {
  let pdfFontsPromise;
  const reportsScriptUrl = document.currentScript?.src;

  function loadPdfFonts() {
    const toBase64 = async (url) => {
      const response = await fetch(url, { credentials: "same-origin" });
      if (!response.ok) throw new Error("Font request failed with HTTP " + response.status);

      const bytes = new Uint8Array(await response.arrayBuffer());
      let binary = "";
      for (let offset = 0; offset < bytes.length; offset += 0x8000) {
        binary += String.fromCharCode(...bytes.subarray(offset, offset + 0x8000));
      }
      return btoa(binary);
    };

    if (!pdfFontsPromise) {
      if (!reportsScriptUrl) throw new Error("Could not locate the Reports script URL.");
      const fontUrl = (file) => new URL("../fonts/" + file, reportsScriptUrl).href;
      pdfFontsPromise = Promise.all([
        toBase64(fontUrl("SourceSans3-Regular.ttf")),
        toBase64(fontUrl("SourceSans3-Bold.ttf")),
      ]).catch((error) => {
        pdfFontsPromise = null;
        throw error;
      });
    }
    return pdfFontsPromise;
  }

  document.addEventListener("click", async (e) => {
    const btn = e.target.closest("[data-report-action]");
    if (!btn) return;

    if (btn.dataset.reportAction === "pdf" || btn.dataset.reportAction === "print") {
      const shouldPrint = btn.dataset.reportAction === "print";
      const table = document.getElementById("reportTable");
      const report = document.querySelector(".report-doc");
      if (!report) {
        alert("The report could not be found. Reload the page and try again.");
        return;
      }

      const JsPDF = window.jspdf?.jsPDF;
      if (!JsPDF) {
        alert("The PDF library could not be loaded. Check the internet connection, then try again.");
        return;
      }

      const pdf = new JsPDF({ orientation: "landscape", unit: "mm", format: "a4" });
      if (typeof pdf.autoTable !== "function") {
        alert("The PDF table library could not be loaded. Check the internet connection, then try again.");
        return;
      }

      let regularFont;
      let boldFont;
      try {
        [regularFont, boldFont] = await loadPdfFonts();
      } catch (error) {
        console.error("Could not load the embedded PDF fonts.", error);
        alert("The PDF fonts could not be loaded. Reload the page and try again.");
        return;
      }
      pdf.addFileToVFS("SourceSans3-Regular.ttf", regularFont);
      pdf.addFileToVFS("SourceSans3-Bold.ttf", boldFont);
      pdf.addFont("SourceSans3-Regular.ttf", "SourceSans3", "normal");
      pdf.addFont("SourceSans3-Bold.ttf", "SourceSans3", "bold");

      const pageWidth = pdf.internal.pageSize.getWidth();
      const pageHeight = pdf.internal.pageSize.getHeight();
      const margin = 8;
      const office = report.querySelector(".report-doc-office")?.textContent.trim() || "Municipal Agriculture Office";
      const place = report.querySelector(".report-doc-place")?.textContent.trim() || "";
      const title = report.querySelector(".report-doc-title")?.textContent.trim() || document.title;
      const metadata = [...report.querySelectorAll(".report-doc-meta > div")].map((row) =>
        row.querySelector("dt").textContent.trim() + ": " + row.querySelector("dd").textContent.trim(),
      );
      const metadataLines = metadata.flatMap((line) => pdf.splitTextToSize(line, pageWidth - margin * 2));
      const signers = [...report.querySelectorAll(".report-doc-sign > div")].map((block) => ({
        label: block.querySelector(".report-sign-label")?.textContent.trim() || "",
        name: block.querySelector(".report-sign-line")?.textContent.trim() || "",
        title: block.querySelector(".report-sign-title")?.textContent.trim() || "",
      }));
      const metadataY = 24;
      const tableStart = metadataY + metadataLines.length * 3.5 + 3;
      const timestamp = new Intl.DateTimeFormat("en-US", {
        month: "numeric",
        day: "numeric",
        year: "numeric",
        hour: "numeric",
        minute: "2-digit",
      }).format(new Date());
      const head = table ? [[...table.querySelectorAll("thead tr:last-child th")].map((cell) => cell.textContent.trim())] : [];
      const body = table ? [...table.querySelectorAll("tbody tr")]
        .filter((row) => row.style.display !== "none" && !row.classList.contains("report-search-empty"))
        .map((row) => [...row.cells].map((cell) => cell.textContent.trim())) : [];
      const foot = table ? [...table.querySelectorAll("tfoot tr")].map((row) =>
        [...row.cells].map((cell) => cell.textContent.trim()),
      ) : [];

      const drawPageHeader = () => {
        pdf.setFont("SourceSans3", "bold");
        pdf.setFontSize(9);
        pdf.text(office, pageWidth / 2, 8, { align: "center" });
        pdf.setFont("SourceSans3", "normal");
        pdf.setFontSize(8);
        if (place) pdf.text(place, pageWidth / 2, 13, { align: "center" });
        pdf.setFont("SourceSans3", "bold");
        pdf.text(title, pageWidth / 2, 19, { align: "center" });
        pdf.setFont("SourceSans3", "normal");
        metadataLines.forEach((line, index) => pdf.text(line, margin, metadataY + index * 3.5));
        pdf.setFontSize(7);
        pdf.text(`Generated ${timestamp}`, margin, pageHeight - 5);
        pdf.text(`Page ${pdf.internal.getNumberOfPages()}`, pageWidth - margin, pageHeight - 5, { align: "right" });
      };

      if (table) {
        pdf.autoTable({
          head,
          body,
          foot,
          startY: tableStart,
          margin: { top: tableStart, right: margin, bottom: 12, left: margin },
          styles: { font: "SourceSans3", fontSize: 7, cellPadding: 1.5, overflow: "linebreak", valign: "middle" },
          headStyles: { fillColor: [30, 92, 69], textColor: 255 },
          footStyles: { fillColor: [238, 242, 239], textColor: 0, fontStyle: "bold" },
          horizontalPageBreak: true,
          horizontalPageBreakRepeat: 0,
          didDrawPage: drawPageHeader,
        });
      } else {
        drawPageHeader();
        pdf.text("No records match the selected filters.", margin, tableStart + 5);
      }

      if (signers.length) {
        const signatureHeight = 30;
        let signatureTop = (table ? pdf.lastAutoTable.finalY : tableStart + 5) + 8;
        if (signatureTop + signatureHeight > pageHeight - 12) {
          pdf.addPage();
          drawPageHeader();
          signatureTop = tableStart + 5;
        }

        const signatureLineWidth = Math.min(65, pageWidth - margin * 2);
        signers.forEach((signer, index) => {
          const x = signers.length > 1 && index === 1
            ? pageWidth - margin - signatureLineWidth
            : margin + index * (signatureLineWidth + 14);
          const center = x + signatureLineWidth / 2;
          const nameLines = pdf.splitTextToSize(signer.name, signatureLineWidth - 4);
          const titleLines = signer.title ? pdf.splitTextToSize(signer.title, signatureLineWidth - 4) : [];
          const nameY = signatureTop + 16;
          const lineY = nameY + nameLines.length * 3;

          pdf.setFont("SourceSans3", "normal");
          pdf.setFontSize(7);
          pdf.text(signer.label, x, signatureTop);
          pdf.setFont("SourceSans3", "bold");
          pdf.text(nameLines, center, nameY, { align: "center" });
          pdf.setLineWidth(0.2);
          pdf.line(x, lineY, x + signatureLineWidth, lineY);
          if (titleLines.length) {
            pdf.setFont("SourceSans3", "normal");
            pdf.text(titleLines, center, lineY + 4, { align: "center" });
          }
        });
      }

      if (shouldPrint) {
        const pdfUrl = URL.createObjectURL(pdf.output("blob"));
        const frame = document.createElement("iframe");
        frame.title = "Report PDF print preview";
        frame.setAttribute("aria-hidden", "true");
        Object.assign(frame.style, {
          position: "fixed",
          left: "-10000px",
          top: "0",
          width: "100vw",
          height: "100vh",
          border: "0",
        });

        let cleanupTimer;
        const cleanup = () => {
          window.clearTimeout(cleanupTimer);
          URL.revokeObjectURL(pdfUrl);
          frame.remove();
        };
        frame.addEventListener("load", () => {
          const printWindow = frame.contentWindow;
          if (!printWindow) {
            cleanup();
            alert("Could not open the generated PDF for printing. Use Download PDF instead.");
            return;
          }
          printWindow.addEventListener("afterprint", cleanup, { once: true });
          try {
            printWindow.focus();
            printWindow.print();
            cleanupTimer = window.setTimeout(cleanup, 60000);
          } catch (error) {
            cleanup();
            console.error("Could not print the generated report PDF.", error);
            alert("Could not open the print dialog. Use Download PDF and print that file instead.");
          }
        }, { once: true });
        frame.src = pdfUrl;
        document.body.append(frame);
      } else {
        pdf.save((btn.dataset.filename || "report") + ".pdf");
      }
      return;
    }

    if (btn.dataset.reportAction === "excel") {
      const table = document.getElementById("reportTable");
      if (!table) {
        alert("There are no records to export. Change the filters and generate the report again.");
        return;
      }
      if (!window.XLSX) {
        alert("The Excel library could not be loaded. Check the internet connection, then try again.");
        return;
      }
      const doc = document.querySelector(".report-doc");
      const head = [
        [doc.querySelector(".report-doc-office")?.textContent.trim() || ""],
        [doc.querySelector(".report-doc-place")?.textContent.trim() || ""],
        [doc.querySelector(".report-doc-title")?.textContent.trim() || ""],
      ];
      doc.querySelectorAll(".report-doc-meta > div").forEach((row) => {
        head.push([row.querySelector("dt").textContent.trim() + ": " + row.querySelector("dd").textContent.trim()]);
      });
      head.push([]);

      const ws = XLSX.utils.aoa_to_sheet(head);
      const rows = [...table.querySelectorAll("tr")].map((tr) =>
        [...tr.children].map((cell) => {
          if (cell.dataset.v !== undefined) return Number(cell.dataset.v);
          const text = cell.textContent.trim();
          return text === "—" ? "" : text;
        }),
      );
      XLSX.utils.sheet_add_aoa(ws, rows, { origin: -1 });
      ws["!cols"] = rows[0].map((_, i) => ({
        wch: Math.min(40, Math.max(8, ...rows.map((r) => String(r[i] ?? "").length + 2))),
      }));

      const wb = XLSX.utils.book_new();
      XLSX.utils.book_append_sheet(wb, ws, (btn.dataset.sheet || "Report").replace(/[\\/?*[\]:]/g, " "));
      XLSX.writeFile(wb, (btn.dataset.filename || "report") + ".xlsx");
    }
  });
})();
