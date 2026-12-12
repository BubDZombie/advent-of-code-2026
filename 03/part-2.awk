{
  split($1, row, "")
  for(i in row){
    if(row[i] == "#"){
      stars[NR,i] = "#"
      print("Setting stars[" NR "," i "] to #")
    }
  }
}
END{
  for(combined in stars){
    split(combined, separate, SUBSEP)
    x = separate[2]
    y = separate[1]
    print(x, y, stars[y,x])
  }
  for(c1 in stars){
    split(c1, s1, SUBSEP)
    x1 = s1[2]
    y1 = s1[1]
    for(c2 in stars){
      split(c2, s2, SUBSEP)
      x2 = s2[2]
      y2 = s2[1]
      print("Iterator at " x1 "," y1 " " x2 "," y2)
      if(int(x1) < int(x2) && int(y1) <= int(y2)){
        run = int(x2) - int(x1)
        rise = int(y2) - int(y1)
        x3 = int(x2) - rise
        y3 = int(y2) + run
        print("Trying with " x1 "," y1 " " x2 "," y2 ". Rise is " rise ", run is " run ". Next is (" x3 "," y3 ").")
        if(stars[y3,x3] == "#"){
          x4 = int(x3) - run
          y4 = int(y3) - rise
          print("Adding " x3 "," y3 ". Next is (" x4 "," y4 ").")
          if(stars[y4,x4] == "#"){
            print("Finished with " x4 "," y4)
            squares++
          }
        }
      }
    }
  }
  print(squares)
}
