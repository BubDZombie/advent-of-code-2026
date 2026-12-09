{
  counts[$1]++
}
END {
  asorti(counts, biguns, "@val_num_desc")
  print(biguns[1] * biguns[2] * biguns[3])
  asorti(counts, littluns, "@val_num_asc")
  print(littluns[1] * littluns[2] * littluns[3])
}
