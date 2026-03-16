class Story {
  final String name;
  final String dp;
  final String caption;

  Story({
    required this.name,
    required this.dp,
    required this.caption,
  });
}

List<Story> story = [
  Story(
    name: "Your Story",
    dp: "https://randomuser.me/api/portraits/men/1.jpg",
    caption: "",
  ),
  Story(
    name: "Rahul",
    dp: "https://randomuser.me/api/portraits/men/2.jpg",
    caption: "Amazing waterfall!",
  ),
  Story(
    name: "Anita",
    dp: "https://randomuser.me/api/portraits/women/3.jpg",
    caption: "Beautiful nature",
  ),
  Story(
    name: "Rohit",
    dp: "https://randomuser.me/api/portraits/men/4.jpg",
    caption: "Travel vibes",
  ),
  Story(
    name: "Neha",
    dp: "https://randomuser.me/api/portraits/women/5.jpg",
    caption: "Weekend mood",
  ),
];

/// Posts with multiple images
List<List<String>> posts = [
  [
    "https://images.unsplash.com/photo-1501785888041-af3ef285b470",
    "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee",
    "https://images.unsplash.com/photo-1492724441997-5dc865305da7",
  ],
  [
    "https://images.unsplash.com/photo-1519681393784-d120267933ba",
    "https://images.unsplash.com/photo-1500534314209-a25ddb2bd429",
  ],
  [
    "https://images.unsplash.com/photo-1469474968028-56623f02e42e",
    "https://images.unsplash.com/photo-1500534623283-312aade485b7",
  ],
];