class ArticleLocal {
  final Source source;
  final String author;
  final String title;
  final String description;
  final String url;
  final String urlToImage;
  final String publishedAt;
  final String content;

  ArticleLocal({
    required this.source,
    required this.author,
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
  });
}

class Source {
  final String id;
  final String name;

  Source({required this.id, required this.name});
}

final List<ArticleLocal> allArticleLocals = [
  ArticleLocal(
    source: Source(id: "fox-news", name: "Fox News"),
    author: "",
    title: "Empty envelopes in your mailbox? Do not scan that code",
    description:
    "Empty envelopes arriving in your mailbox could be tied to brushing scams where sellers fake verified reviews using your address and personal data.",
    url: "https://www.foxnews.com/tech/empty-envelopes-mailbox-scan-code",
    urlToImage:
    "https://static.foxnews.com/foxnews.com/content/uploads/2026/06/mailbox-fraud.jpeg",
    publishedAt: "2026-06-27T18:30:06Z",
    content:
    "A plain white envelope shows up in your mailbox. It is addressed to you. It may even have a tracking number. The sender's name looks unfamiliar, but the delivery seems real. Then you open it. Nothing… [+9666 chars]",
  ),
  ArticleLocal(
    source: Source(id: "apple-news", name: "Apple News"),
    author: "",
    title: "Apple raises prices as AI chip costs surge",
    description:
    "Apple raises prices on select iPads, MacBooks, HomePod speakers and Apple TV devices as AI-driven memory chip costs soar due to data center demand.",
    url: "https://www.foxnews.com/tech/apple-raises-prices-ai-chip-costs-surge",
    urlToImage:
    "https://static.foxnews.com/foxnews.com/content/uploads/2025/06/3-wwdc-2025-apple-announces-ios-26-liquid-glass-design-and-more-but-the-ai-crisis-remains-mac.jpg",
    publishedAt: "2026-06-27T13:55:47Z",
    content:
    "Apple has started charging more for some of its products, and AI is one of the big reasons why. The increases apply to select iPads and MacBooks, along with HomePod speakers and Apple TV devices. App… [+11981 chars]",
  ),
  ArticleLocal(
    source: Source(id: "cnn", name: "CNN News"),
    author: "Connor Markey",
    title:
    "#814 – Money Makes the World Go ‘Round: Box Office Barbies and Oscar Gold",
    description:
    "In today’s episode of The Quiz, we’re testing your movie knowledge on everything from legendary Hollywood dynasties and timeless musical blockbusters to box office record-breakers and historic Academy Award snubs. Can you answer these? Oscar Gold: This iconic…",
    url:
    "https://radio.foxnews.com/2026/06/27/814-money-makes-the-world-go-round-box-office-barbies-and-oscar-gold/",
    urlToImage:
    "https://static-radio.foxnews.com/radio.foxnews.com/content/uploads/2025/03/LOGO_600x450_THE_QUIZ_MOVIE_EDITION.png",
    publishedAt: "2026-06-27T07:00:00Z",
    content:
    "In today’s episode of The Quiz, we’re testing your movie knowledge on everything from legendary Hollywood dynasties and timeless musical blockbusters to box office record-breakers and historic Academ… [+848 chars]",
  ),
  ArticleLocal(
    source: Source(id: "msn-news", name: "MSN News"),
    author: "",
    title:
    "Texas Board of Education approves required reading list with Bible passages for 5 million students",
    description:
    "Texas Board of Education voted 9-5 to approve a required reading list including Bible passages for the state's over 5 million public school students.",
    url:
    "https://www.foxnews.com/us/texas-board-education-approves-required-reading-list-bible-passages-5-million-students",
    urlToImage:
    "https://static.foxnews.com/foxnews.com/content/uploads/2026/05/bible-handout-texas.jpg",
    publishedAt: "2026-06-27T01:36:57Z",
    content:
    "The Republican-controlled Texas State Board of Education approved a required reading list Friday that includes passages from the Bible, marking the latest effort by conservative officials to expand C… [+2530 chars]",
  ),
  ArticleLocal(
    source: Source(id: "op-india", name: "Op India"),
    author: "",
    title:
    "New Mexico AG launches criminal investigation into DEA over allegations agents let fentanyl flood state",
    description:
    "New Mexico Attorney General Raúl Torrez announced a criminal investigation into allegations that the DEA allowed fentanyl pills to reach communities.",
    url: "https://www.foxnews.com/us/new-mexico-dea-fentanyl-investigation",
    urlToImage:
    "https://static.foxnews.com/foxnews.com/content/uploads/2026/06/dea-fentanyl-investigation.jpeg",
    publishedAt: "2026-06-27T04:32:12Z",
    content:
    "New Mexico Attorney General Raúl Torrez on Friday announced a criminal investigation into allegations that the U.S. Drug Enforcement Administration (DEA) knowingly allowed hundreds of thousands of fe… [+3468 chars]",
  ),
  ArticleLocal(
    source: Source(id: "dailymail-news", name: "Daily Mail News"),
    author: "",
    title:
    "Toronto Maple Leafs select Penn State star Gavin McKenna first overall in 2026 NHL Draft",
    description:
    "Justin Bieber made an awkward announcement before the Toronto Maple Leafs selected Penn State star Gavin McKenna first overall in the 2026 NHL Draft.",
    url:
    "https://www.foxnews.com/sports/toronto-maple-leafs-select-penn-state-star-gavin-mckenna-first-overall-2026-nhl-draft",
    urlToImage:
    "https://static.foxnews.com/foxnews.com/content/uploads/2026/06/bettman-mckenna.jpeg",
    publishedAt: "2026-06-27T00:10:28Z",
    content:
    "The 2026 NHL Draft got underway on Friday night at KeyBank Center in Buffalo home of the Buffalo Sabres and while drafts usually provide their share of surprises, the first overall pick was not one.… [+2172 chars]",
  ),
  ArticleLocal(
    source: Source(id: "abc-network", name: "ABC Network News"),
    author: "",
    title:
    "Drag Queen invited to Baltimore Orioles Pride Night takes a shot at the Trump Administration",
    description:
    "The Orioles invited Heidi N Closet from \"RuPaul's Drag Race\" to Pride Night at Camden Yards, where the drag queen criticized Trump administration policies.",
    url:
    "https://www.foxnews.com/outkick-sports/drag-queen-invited-baltimore-orioles-pride-night-takes-shot-trump-administration",
    urlToImage:
    "https://static.foxnews.com/foxnews.com/content/uploads/2026/06/orioles-drag-queen.jpg",
    publishedAt: "2026-06-27T19:57:36Z",
    content:
    "The Orioles, like too many teams in Major League Baseball, go all out for Pride Night.\r\nThey spelled out \"PRIDE\" on the iconic brick wall of Baltimore &amp; Ohio Warehouse at Camden Yards, best known… [+2966 chars]",
  ),
  ArticleLocal(
    source: Source(id: "fox-news", name: "Fox News"),
    author: "",
    title:
    "James Carville says socialist Democrat shouldn't be in the party, calls her views 'a bridge too far'",
    description:
    "James Carville says Democratic socialist Darializa Avila Chevalier is a \"bridge too far\" and argues Democrats should not seat her in their caucus.",
    url:
    "https://www.foxnews.com/media/james-carville-says-socialist-dem-shouldnt-democratic-party-calls-views-bridge-far",
    urlToImage:
    "https://static.foxnews.com/foxnews.com/content/uploads/2026/04/carville-savannah-film-festival-fox-news-001.jpeg",
    publishedAt: "2026-06-27T20:00:29Z",
    content:
    "Veteran Democratic strategist James Carville is sounding the alarm regarding one of New York Citys congressional primary winners, calling her socialist views a \"bridge too far.\" \r\nIn an interview wit… [+3531 chars]",
  ),
  ArticleLocal(
    source: Source(id: "xyz-news", name: "XYZ News"),
    author: "",
    title:
    "Heather Graham sizzles in white bikini during South of France getaway",
    description:
    "\"White Lotus\" star Heather Graham, 56, shares stunning bikini photos from France, which started as a work trip but turned into a vacation with her friends and boyfriend.",
    url:
    "https://www.foxnews.com/entertainment/heather-graham-sizzles-white-bikini-during-south-france-getaway",
    urlToImage:
    "https://static.foxnews.com/foxnews.com/content/uploads/2026/06/heather-graham-black-dress.jpg",
    publishedAt: "2026-06-27T20:25:56Z",
    content:
    "Heather Graham turned her work trip into a bikini-filled vacation.\r\nThe 56-year-old actress took to Instagram to share a series of photos from her recent trip to France with her boyfriend, Michele Ci… [+3102 chars]",
  ),
];
