void main(){
  var A = {1, 2, 3, 4, 5};
  var B = {4, 5, 6, 7, 8};

  A.addAll(B);

  for(var i in A) {
    print(i);
  }
}
