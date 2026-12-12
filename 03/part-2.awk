{
  split($1, row, "")
  for(i in row){
    if(row[i] == "#"){
      key = NR "," i
      stars[key] = "#"
      print("Setting stars[" key "] to #")
    }
  }
}
END{
  for(star1 in stars){
    split(star1, star1_parts, ",")
    x1 = int(star1_parts[2])
    y1 = int(star1_parts[1])
    for(star2 in stars){
      split(star2, star2_parts, ",")
      x2 = int(star2_parts[2])
      y2 = int(star2_parts[1])
      if((x1 < x2) && (y1 <= y2)){
        run = x2 - x1
        rise = y2 - y1
        x3 = x2 - rise
        y3 = y2 + run
        if((y3 "," x3) in stars){
          x4 = x3 - run
          y4 = y3 - rise
          if((y4 "," x4) in stars){
            printf("Found a square at %s,%s %s,%s %s,%s %s,%s\n",
              x1, y1, x2, y2, x3, y3, x4, y4)
            squares++
          }
        }
      }
    }
  }
  print(squares)
}
