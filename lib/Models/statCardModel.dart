enum Category{
  seller,
  qualifying,
  closing,
  influence,
  objectionHandling
}

class StatCardModel{
  final String catName;
  final int catScore;
  final int catPercentile;
//things like feedback and percentages may have to 

  StatCardModel(this.catName, this.catScore, this.catPercentile);
}