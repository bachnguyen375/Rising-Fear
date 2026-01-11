float[][] getData(String link){
  Table table = loadTable(link, "header");
  
  int[] picks = {0, 10, 18, 23, 47, 60, 70, 76, 87, 98, 105, 117, 123, 131, 139};
  float[] arrLocation = new float[picks.length];
  float[] arrWaterSpread = new float[picks.length];

  for (int i = 0; i < picks.length; i++) {
    TableRow row = table.getRow(picks[i]);
    String raw = row.getString("Total area in analysis extent");
    raw = raw.replace(",","");
    arrLocation[i] = float(raw);
    
    String raw2 = row.getString("Flood water extent [13 Sep. 2024] (km2)");
    arrWaterSpread[i] = float(raw2);
    //print(arrWaterSpread[i]);
  }
  return new float[][] {arrLocation, arrWaterSpread};
}
