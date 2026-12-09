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
  for(i in input){
    print(input[i], (current input[i]), distances[current input[i]])
    distance += distances[current input[i]]
    current = input[i]
  }
  print(distance)
}
