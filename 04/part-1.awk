function combinations(unique_colors, len){
  for(i = 1; i <= len; i++){
    counters[i] = 1
  }
  n = 0
  for(color in unique_colors){
    unique_list[++n] = color
  }
  done = 0
  i = 1
  while(i <= length(counters)){
    i++
  }
}
{
  delete unique_colors
  split($1, colors, "")
  for(i in colors){
    if(colors[i] != "?"){
      unique_colors[colors[i]] = 1
    }
  }
  min_colors=length(unique_colors)
  print("")
  print
  print("I'm going to need at least", min_colors, "colors")
  if(min_colors == 0){
    print("r; 1")
    count++
    next
  } else if(min_colors == 1){
    for(color in unique_colors){
      print(color,"; 1")
    }
    count++
    next
  }
  delete sequence
  n = 0
  for(i in unique_colors){
    for(j in unique_colors){
      sequence[++n] = i
      sequence[++n] = j
    }
  }
  printf("I'm going to pick from the sequence ")
  for(i in sequence){
    printf(sequence[i])
  }
  print("")
  curr_colors = min_colors
  max_colors = length(sequence) # *** There might be longer necessary sequences.
  solved = 0
  offset = 1
  while(solved == 0 && curr_colors <= max_colors){
    while(solved == 0 && offset < length(sequence) - curr_colors){
      delete input
      n = 0
      for(i = offset; i < offset + curr_colors; i++){
        input[++n] = sequence[i]
        printf(sequence[i])
      }
      print("")
      input_index = 1
      for(i = 1; i <= length(colors); i++){
        if(colors[i] != "?" && colors[i] != input[input_index]){
          print(colors[i], "is not", input[input_index], "at barcode position", i)
          break
        } else {
          input_index++
          if(input_index > length(input)){
            input_index = 1
          }
        }
      }
      if(i == length(colors)){
        solved = 1
        count += length(input)
        for(i in input){
          printf(input[i])
          printf("; %s\n", length(input))
        }
      }
      offset++
    }
    curr_colors++
  }
}
END {
  print("Total count", count)
}
