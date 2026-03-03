import jsPDF from "jspdf";
import "jspdf-autotable";

interface PacklistOrder {
  orderNumber: string;
  customerName: string;
  addressStreet: string;
  addressCity: string;
  addressPostal: string;
  addressCountry: string;
  items: { productName: string; unitLabel: string | null; quantity: number; unitPrice: string; lineTotal: string; }[];
  totalAmount: string;
  createdAt: Date;
}

export function generatePacklistPDF(order: PacklistOrder): Buffer {
  const doc = new jsPDF();

  doc.setFontSize(20);
  doc.setFont("helvetica", "bold");
  doc.text("PACKING LIST", 105, 20, { align: "center" });

  doc.setFontSize(10);
  doc.setFont("helvetica", "normal");
  doc.text(`Order: ${order.orderNumber}`, 14, 35);
  doc.text(`Date: ${new Date(order.createdAt).toLocaleDateString("en-US")}`, 14, 42);

  doc.setFontSize(12);
  doc.setFont("helvetica", "bold");
  doc.text("SHIP TO:", 14, 55);
  doc.setFontSize(10);
  doc.setFont("helvetica", "normal");
  doc.text(order.customerName, 14, 62);
  doc.text(order.addressStreet, 14, 68);
  doc.text(`${order.addressPostal} ${order.addressCity}`, 14, 74);
  doc.text(order.addressCountry, 14, 80);

  doc.setLineWidth(0.5);
  doc.line(14, 87, 196, 87);

  const tableData = order.items.map((item) => [
    item.productName + (item.unitLabel ? ` (${item.unitLabel})` : ""),
    item.quantity.toString(),
    `€${item.unitPrice}`,
    `€${item.lineTotal}`,
  ]);

  (doc as any).autoTable({
    startY: 92,
    head: [["Product", "Qty", "Unit Price", "Total"]],
    body: tableData,
    theme: "grid",
    headStyles: { fillColor: [91, 33, 182], textColor: 255 },
    styles: { fontSize: 10 },
    columnStyles: {
      0: { cellWidth: 90 },
      1: { cellWidth: 25, halign: "center" },
      2: { cellWidth: 35, halign: "right" },
      3: { cellWidth: 35, halign: "right" },
    },
  });

  const finalY = (doc as any).lastAutoTable.finalY || 120;

  doc.setFontSize(14);
  doc.setFont("helvetica", "bold");
  doc.text(`TOTAL: €${order.totalAmount}`, 196, finalY + 15, { align: "right" });

  doc.setFontSize(8);
  doc.setFont("helvetica", "italic");
  doc.text("A5kL3PiOs Research Labs - For research use only", 105, 285, { align: "center" });

  return Buffer.from(doc.output("arraybuffer"));
}
