{
  split($1, row, "")
  for(i in row){
    for(j in row){
      if(row[i] == "#" && row[j] == "#" && int(i) < int(j)){
        pair = i "," j
        pairs[NR][pair] = 1
        side = j - i
        if(NR >= side && pairs[NR-side][pair] == 1){
          #print("There's a square between rows " (NR-side) " and " NR "; columns " pair)
          squares++
        }
      }
    }
  }
}
END{
  print(squares)
}
