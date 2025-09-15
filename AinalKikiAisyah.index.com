function doPost(e) {
  var sheet = SpreadsheetApp.getActiveSpreadsheet().getActiveSheet();
  
  // Tangkap data dari form
  var nama = e.parameter.namaLengkap;
  var email = e.parameter.email;
  var telepon = e.parameter.nomorTelepon;
  var alamat = e.parameter.alamat;

  // Simpan data ke sheet
  sheet.appendRow([new Date(), nama, email, telepon, alamat]);

  // Respon sukses
  return ContentService.createTextOutput("Sukses").setMimeType(ContentService.MimeType.TEXT);
}
