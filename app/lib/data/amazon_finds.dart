class AmazonFind {
  const AmazonFind({
    required this.name,
    required this.description,
    required this.category,
    required this.affiliateUrl,
    this.imageAsset,
    this.imageAsin,
  });

  final String name;
  final String description;
  final String category;
  final String affiliateUrl;
  final String? imageAsset;
  final String? imageAsin;

  String? get imageUrl => imageAsin == null
      ? null
      : 'https://images-na.ssl-images-amazon.com/images/P/$imageAsin.01._AC_SL500_.jpg';
}

const amazonFinds = <AmazonFind>[
  AmazonFind(
    name: 'Double-Layer Swim Cap',
    description: 'A comfortable swim cap designed for double-layer coverage.',
    category: 'Accessories',
    affiliateUrl: 'https://link.amazon/B04KHBgsG',
    imageAsset: 'assets/images/amazon-swim-cap.png',
  ),
  AmazonFind(
    name: 'Holiday Matching Pajamas',
    description: 'A festive matching sleepwear set for the holiday season.',
    category: 'Seasonal',
    affiliateUrl: 'https://link.amazon/B059J3f77',
    imageAsset: 'assets/images/amazon-family-pajamas.png',
  ),
  AmazonFind(
    name: 'Battery-Powered Fairy Lights',
    description: 'A simple way to add a warm glow to a room or display.',
    category: 'Home',
    affiliateUrl: 'https://link.amazon/B05bFf826',
    imageAsset: 'assets/images/amazon-fairy-lights.png',
  ),
  AmazonFind(
    name: 'Soundcore Wireless Headphones',
    description: 'Over-ear listening with adjustable, comfortable fit.',
    category: 'Tech',
    affiliateUrl: 'https://link.amazon/B01cIbAiR',
    imageAsin: 'B0D2XRXNGY',
  ),
  AmazonFind(
    name: 'National Geographic Gross Science Kit',
    description: 'A hands-on science set for curious kids.',
    category: 'Gifts',
    affiliateUrl: 'https://link.amazon/B0ffgDQ1O',
    imageAsin: 'B0GGDHZJM1',
  ),
  AmazonFind(
    name: 'Kincaid Spruce Christmas Tree',
    description: 'An artificial spruce tree for seasonal decorating.',
    category: 'Seasonal',
    affiliateUrl: 'https://link.amazon/B0aC0Chut',
    imageAsin: 'B074D6WKGG',
  ),
  AmazonFind(
    name: 'HERSHEY’S KISSES Holiday Candy',
    description: 'A festive chocolate treat for sharing or gifting.',
    category: 'Gifts',
    affiliateUrl: 'https://link.amazon/B0crKi26H',
    imageAsin: 'B0CYD6GWXG',
  ),
  AmazonFind(
    name: 'Amazon Echo Show 8',
    description: 'A smart display for everyday home routines.',
    category: 'Tech',
    affiliateUrl: 'https://link.amazon/B02iASua7',
    imageAsin: 'B0DC8ZMR1P',
  ),
  AmazonFind(
    name: 'A Curated Amazon Find',
    description: 'See the latest product details and availability on Amazon.',
    category: 'Editor’s pick',
    affiliateUrl: 'https://link.amazon/B09FyWNv0',
    imageAsin: 'B0FD44PTYN',
  ),
  AmazonFind(
    name: 'Glass Terrarium Planter',
    description: 'A tabletop planter for a little indoor greenery.',
    category: 'Home',
    affiliateUrl: 'https://link.amazon/B0ar19khQ',
    imageAsin: 'B07D29P5Z1',
  ),
  AmazonFind(
    name: 'Amazon Haul Finds',
    description: 'Browse this curated Amazon Haul selection.',
    category: 'Deals',
    affiliateUrl: 'https://link.amazon/B0iwSt0ay',
  ),
];
