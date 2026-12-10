BEGIN{
  split("r o y g b v r o y g b v", sample)
  split("r o y g b v", checks)
  for(i=1; i<=6; i++){
    for(k in checks){
      check = checks[k]
      j = i + 1
      while(sample[j] != check){
        j++
      }
      distances[sample[i] check] = j - i
    }
  }
  for(pair in distances){
    print(pair, distances[pair])
  }
}
NR == 1{
  split($1, input, "")
  current = "r"
  distance = 0
  while(length(input) > 0){
    max_d = 0
    max_i = 0
    for(i in input){
      d = distances[current input[i]]
      if(d == 6){
        max_d = d
        max_i = i
        break
      } else if(d > max_d){
        max_d = d
        max_i = i
      }
    }
    distance += max_d
    current = input[max_i]
    printf(current)
    delete input[max_i]
  }
  print("\n" distance)
}
