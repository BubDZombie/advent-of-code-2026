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
    print("star1 is " star1)
    split(star1, star1_parts, ",")
    x1 = int(star1_parts[2])
    y1 = int(star1_parts[1])
    for(star2 in stars){
      print("star2 is " star2)
      split(star2, star2_parts, ",")
      x2 = int(star2_parts[2])
      y2 = int(star2_parts[1])
    }
  }
}
