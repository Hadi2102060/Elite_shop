String demoImageUrl(String key, {int width = 800, int height = 600}) {
  final seed = Uri.encodeComponent(key);
  return 'https://hadi.olivosoft.com/images/product_7.jpg?seed=$seed&width=$width&height=$height';
}
