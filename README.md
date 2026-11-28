# Lab Activity 1: discussion

I added two optional parameters to `NewsFeedCard`: a `hasImage` flag and an `imageAsset` path. Inside the card's `Column`, the image section is wrapped in `if (hasImage) _PostImage(...)`, so posts without an image don't take up any space. When a post does have an image, `Image.asset` loads it, and an `errorBuilder` falls back to a `Placeholder` if the path is missing or wrong. This makes the same card work for text-only posts, posts with an image, and posts where the image is not ready yet, without duplicating the widget.
