//This function draw randomline between provinces

void randomConnect(float[] cx, float[] cy) {
  int n = cx.length;
  int[] order = new int[n];

  // Fill order with 0..n-1
  for (int i = 0; i < n; i++) {
    order[i] = i;
  }

  // Shuffle the order
  for (int i = n - 1; i > 0; i--) {
    int j = int(random(i + 1));
    int temp = order[i];
    order[i] = order[j];
    order[j] = temp;
  }

  // Draw the line following the shuffled order
  stroke(240,5,18);
  noFill();
  for (int i = 0; i < n; i++) {
    int idx = order[i];
    line(cx[idx], cy[idx], cx[i], cy[i]);
  }
}
