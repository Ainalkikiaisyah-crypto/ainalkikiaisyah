function doPost(e) {
  // Mendapatkan sheet aktif di spreadsheet
  const sheet = SpreadsheetApp.getActiveSpreadsheet().getActiveSheet();

  // Ambil data dari form
  const nama = e.parameter.namaLengkap;
  const email = e.parameter.email;
  const telepon = e.parameter.nomorTelepon;
  const alamat = e.parameter.alamat;

  // Tambahkan data ke baris baru
  sheet.appendRow([
    new Date(),  // Timestamp
    nama,
    email,
    telepon,
    alamat
  ]);

  // Response sukses
  return ContentService
    .createTextOutput("Sukses")
    .setMimeType(ContentService.MimeType.TEXT);
}
