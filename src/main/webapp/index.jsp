
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Connectly | Social Media</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>
:root {
    --primary: #6759e8;
    --dark: #202033;
    --muted: #9292a5;
    --background: #f5f5fa;
    --border: #ededf3;
}

* { box-sizing: border-box; }

body {
    font-family: 'DM Sans', sans-serif;
    background: var(--background);
    color: var(--dark);
}

.navbar {
    background: white;
    border-bottom: 1px solid var(--border);
    position: sticky;
    top: 0;
    z-index: 1000;
    padding: 12px 0;
}

.logo {
    color: var(--primary);
    font-size: 27px;
    font-weight: 800;
    letter-spacing: -1px;
}

.search-box {
    background: #f5f5fa;
    border: 0;
    border-radius: 25px;
    padding: 12px 18px;
    width: 100%;
    outline: none;
}

.nav-icon {
    font-size: 22px;
    color: #77778b;
    cursor: pointer;
    position: relative;
    padding: 8px 12px;
}

.nav-icon:hover { color: var(--primary); }

.profile-pic {
    width: 42px;
    height: 42px;
    border-radius: 50%;
    object-fit: cover;
}

.main-container {
    max-width: 1400px;
    margin: auto;
    padding-top: 25px;
}

.sidebar, .right-sidebar {
    position: sticky;
    top: 95px;
    align-self: flex-start;
}

.side-link {
    display: flex;
    align-items: center;
    gap: 15px;
    padding: 13px 15px;
    border-radius: 12px;
    text-decoration: none;
    color: #656579;
    font-weight: 600;
    margin-bottom: 5px;
}

.side-link i { font-size: 21px; }

.side-link:hover, .side-link.active {
    background: #eceaff;
    color: var(--primary);
}

.card-box {
    background: white;
    border-radius: 16px;
    padding: 18px;
    margin-bottom: 20px;
    border: 1px solid #f0f0f5;
}

.story-list {
    display: flex;
    gap: 15px;
    overflow-x: auto;
    padding-bottom: 5px;
}

.story {
    min-width: 75px;
    text-align: center;
    cursor: pointer;
}

.story-ring {
    width: 68px;
    height: 68px;
    padding: 3px;
    border: 3px solid var(--primary);
    border-radius: 50%;
    margin: auto auto 7px;
}

.story-ring img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    border-radius: 50%;
}

.story small {
    font-size: 11px;
    font-weight: 600;
}

.create-input {
    background: #f6f6fa;
    border: 0;
    border-radius: 25px;
    padding: 13px 18px;
    width: 100%;
    outline: none;
}

.create-action {
    border: 0;
    background: transparent;
    color: #77778b;
    font-weight: 600;
    padding: 8px;
}

.create-action:hover { color: var(--primary); }

.post {
    background: white;
    border-radius: 16px;
    margin-bottom: 20px;
    border: 1px solid #f0f0f5;
    overflow: hidden;
}

.post-header {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 18px;
}

.post-header .profile-pic {
    width: 45px;
    height: 45px;
}

.post-name { font-weight: 800; }

.post-time {
    color: var(--muted);
    font-size: 12px;
}

.post-text {
    padding: 0 18px 15px;
    line-height: 1.7;
}

.post-image {
    width: 100%;
    max-height: 450px;
    object-fit: cover;
}

.post-actions {
    display: flex;
    gap: 25px;
    padding: 15px 18px;
    border-bottom: 1px solid var(--border);
}

.post-action {
    background: none;
    border: 0;
    color: #77778b;
    font-weight: 600;
}

.post-action i {
    font-size: 20px;
    margin-right: 5px;
}

.post-action:hover, .post-action.liked {
    color: #e64d76;
}

.comment-area {
    padding: 15px 18px;
    display: none;
}

.comment {
    background: #f5f5fa;
    padding: 9px 13px;
    border-radius: 12px;
    margin-bottom: 8px;
    font-size: 13px;
}

.comment-form {
    display: flex;
    gap: 8px;
}

.comment-form input {
    border: 0;
    background: #f5f5fa;
    border-radius: 20px;
    padding: 10px 15px;
    flex: 1;
    min-width: 0;
    outline: none;
}

.primary-btn {
    background: var(--primary);
    color: white;
    border: 0;
    border-radius: 25px;
    padding: 10px 19px;
    font-weight: 700;
}

.primary-btn:hover {
    background: #5142cf;
    color: white;
}

.suggestion {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-bottom: 18px;
}

.suggestion .profile-pic {
    width: 40px;
    height: 40px;
}

.follow-btn {
    border: 0;
    background: #eceaff;
    color: var(--primary);
    border-radius: 20px;
    padding: 7px 12px;
    font-size: 12px;
    font-weight: 800;
    margin-left: auto;
}

.follow-btn.following {
    background: #eeeef3;
    color: #77778b;
}

.trending {
    display: flex;
    justify-content: space-between;
    margin-bottom: 16px;
}

.trending small { color: var(--muted); }

.trending strong {
    display: block;
    margin-top: 3px;
}

.modal-content {
    border: 0;
    border-radius: 18px;
}

.modal-header { border-bottom: 1px solid var(--border); }

#postCaption {
    width: 100%;
    min-height: 120px;
    border: 0;
    resize: vertical;
    outline: none;
    padding: 12px;
}

#imagePreview {
    width: 100%;
    max-height: 250px;
    object-fit: contain;
    display: none;
    border-radius: 10px;
}

footer {
    color: var(--muted);
    font-size: 12px;
    padding: 20px 0;
}

@media(max-width:991px) {
    .right-sidebar { display: none; }
    .sidebar { display: none; }
}

@media(max-width:576px) {
    .main-container { padding: 12px; }
    .card-box { padding: 14px; }
    .post-actions { gap: 14px; }
    .post-action { font-size: 13px; }
    .search-wrap { display: none; }
}
</style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar">
<div class="container-fluid px-lg-4">
    <div class="row align-items-center w-100 g-2">
        <div class="col-6 col-lg-2">
            <a href="#home" class="logo text-decoration-none">Connectly.</a>
        </div>

        <div class="col-lg-5 search-wrap">
            <input type="text" id="searchInput" class="search-box"
                   placeholder="Search people, posts and topics...">
        </div>

        <div class="col-6 col-lg-5 d-flex justify-content-end align-items-center">
            <a href="#home" class="nav-icon"><i class="bi bi-house-door-fill"></i></a>
            <a href="#feed" class="nav-icon"><i class="bi bi-compass"></i></a>
            <a href="#messages" class="nav-icon"><i class="bi bi-chat-dots"></i></a>
            <a href="#notifications" class="nav-icon">
                <i class="bi bi-bell"></i>
            </a>
            <img class="profile-pic ms-2"
                 src="https://i.pravatar.cc/100?img=12" alt="My profile">
        </div>
    </div>
</div>
</nav>

<div class="container-fluid main-container">
<div class="row g-4">

<!-- LEFT SIDEBAR -->
<div class="col-lg-3">
<div class="sidebar">
    <div class="card-box">
        <div class="d-flex align-items-center gap-3 mb-4">
            <img src="https://i.pravatar.cc/100?img=12" class="profile-pic" alt="Profile">
            <div>
                <strong>Alex Morgan</strong>
                <div class="post-time">@alexmorgan</div>
            </div>
        </div>

        <a href="#home" class="side-link active"><i class="bi bi-house-door"></i> Home Feed</a>
        <a href="#feed" class="side-link"><i class="bi bi-compass"></i> Explore</a>
        <a href="#messages" class="side-link"><i class="bi bi-chat-dots"></i> Messages</a>
        <a href="#notifications" class="side-link"><i class="bi bi-bell"></i> Notifications</a>
        <a href="#profile" class="side-link"><i class="bi bi-person"></i> My Profile</a>
        <a href="#settings" class="side-link"><i class="bi bi-gear"></i> Settings</a>
    </div>

    <div class="card-box">
        <h6 class="fw-bold mb-3">Your Communities</h6>
        <a href="#communities" class="side-link"><i class="bi bi-code-slash"></i> Tech Community</a>
        <a href="#communities" class="side-link"><i class="bi bi-camera"></i> Photography</a>
        <a href="#communities" class="side-link"><i class="bi bi-globe"></i> Travel Lovers</a>
        <a href="#communities" class="side-link"><i class="bi bi-controller"></i> Gaming Zone</a>
    </div>
</div>
</div>

<!-- MAIN FEED -->
<div class="col-lg-6" id="feed">

<!-- STORIES -->
<div class="card-box">
    <div class="d-flex justify-content-between mb-3">
        <h6 class="fw-bold">Stories</h6>
        <small class="text-primary">See all</small>
    </div>

    <div class="story-list">
        <div class="story" onclick="alert('Create your own story!')">
            <div class="story-ring" style="border:3px dashed #aaa">
                <div class="w-100 h-100 rounded-circle d-flex align-items-center justify-content-center">
                    <i class="bi bi-plus-lg fs-3"></i>
                </div>
            </div>
            <small>Your Story</small>
        </div>

        <div class="story">
            <div class="story-ring"><img src="https://i.pravatar.cc/100?img=47" alt=""></div>
            <small>Sarah</small>
        </div>
        <div class="story">
            <div class="story-ring"><img src="https://i.pravatar.cc/100?img=11" alt=""></div>
            <small>Michael</small>
        </div>
        <div class="story">
            <div class="story-ring"><img src="https://i.pravatar.cc/100?img=44" alt=""></div>
            <small>Jessica</small>
        </div>
        <div class="story">
            <div class="story-ring"><img src="https://i.pravatar.cc/100?img=68" alt=""></div>
            <small>David</small>
        </div>
        <div class="story">
            <div class="story-ring"><img src="https://i.pravatar.cc/100?img=32" alt=""></div>
            <small>Olivia</small>
        </div>
    </div>
</div>

<!-- CREATE POST -->
<div class="card-box">
    <div class="d-flex align-items-center gap-3">
        <img src="https://i.pravatar.cc/100?img=12" class="profile-pic" alt="My profile">
        <input type="text" id="quickPost" class="create-input"
               placeholder="What's on your mind, Alex?"
               onclick="openPostModal()">
    </div>

    <hr>
    <div class="d-flex justify-content-around flex-wrap">
        <button class="create-action" onclick="openPostModal()">
            <i class="bi bi-image text-success"></i> Photo
        </button>
        <button class="create-action" onclick="openPostModal()">
            <i class="bi bi-camera-video text-danger"></i> Video
        </button>
        <button class="create-action" onclick="openPostModal()">
            <i class="bi bi-emoji-smile text-warning"></i> Feeling
        </button>
    </div>
</div>

<!-- POSTS -->
<div id="posts">

    <article class="post">
        <div class="post-header">
            <img src="https://i.pravatar.cc/100?img=47" class="profile-pic" alt="Sarah">
            <div>
                <div class="post-name">Sarah Johnson <i class="bi bi-patch-check-fill text-primary"></i></div>
                <div class="post-time">25 minutes ago · <i class="bi bi-globe"></i></div>
            </div>
            <button class="btn ms-auto text-secondary"><i class="bi bi-three-dots"></i></button>
        </div>

        <div class="post-text">
            Just discovered this beautiful place! Sometimes all you need is
            a little adventure and a fresh perspective. 🌿
            <br><span class="text-primary">#Travel #Adventure #Life</span>
        </div>

        <img src="https://images.unsplash.com/photo-1470770841072-f978cf4d019e?auto=format&fit=crop&w=1200&q=85"
             class="post-image" alt="Beautiful mountain lake">

        <div class="px-3 py-2 d-flex justify-content-between small text-muted">
            <span><i class="bi bi-heart-fill text-danger"></i> <span class="like-count">128</span> likes</span>
            <span class="comment-count">24 comments</span>
        </div>

        <div class="post-actions">
            <button class="post-action like-button" onclick="likePost(this)">
                <i class="bi bi-heart"></i> Like
            </button>
            <button class="post-action" onclick="toggleComments(this)">
                <i class="bi bi-chat"></i> Comment
            </button>
            <button class="post-action" onclick="sharePost()">
                <i class="bi bi-share"></i> Share
            </button>
        </div>

        <div class="comment-area">
            <div class="comments-list">
                <div class="comment"><strong>Michael:</strong> This looks amazing!</div>
                <div class="comment"><strong>Jessica:</strong> Adding this to my travel list.</div>
            </div>
            <form class="comment-form" onsubmit="addComment(event,this)">
                <input type="text" placeholder="Write a comment..." required>
                <button class="primary-btn">Send</button>
            </form>
        </div>
    </article>

    <article class="post">
        <div class="post-header">
            <img src="https://i.pravatar.cc/100?img=11" class="profile-pic" alt="Michael">
            <div>
                <div class="post-name">Michael Brown</div>
                <div class="post-time">1 hour ago · <i class="bi bi-globe"></i></div>
            </div>
            <button class="btn ms-auto text-secondary"><i class="bi bi-three-dots"></i></button>
        </div>

        <div class="post-text">
            Building something great takes consistency, patience and the
            willingness to keep learning. Keep pushing! 💻
            <br><span class="text-primary">#Technology #Developer #Motivation</span>
        </div>

        <img src="https://images.unsplash.com/photo-1498050108023-c5249f4df085?auto=format&fit=crop&w=1200&q=85"
             class="post-image" alt="Developer working on laptop">

        <div class="px-3 py-2 d-flex justify-content-between small text-muted">
            <span><i class="bi bi-heart-fill text-danger"></i> <span class="like-count">86</span> likes</span>
            <span class="comment-count">12 comments</span>
        </div>

        <div class="post-actions">
            <button class="post-action like-button" onclick="likePost(this)">
                <i class="bi bi-heart"></i> Like
            </button>
            <button class="post-action" onclick="toggleComments(this)">
                <i class="bi bi-chat"></i> Comment
            </button>
            <button class="post-action" onclick="sharePost()">
                <i class="bi bi-share"></i> Share
            </button>
        </div>

        <div class="comment-area">
            <div class="comments-list"></div>
            <form class="comment-form" onsubmit="addComment(event,this)">
                <input type="text" placeholder="Write a comment..." required>
                <button class="primary-btn">Send</button>
            </form>
        </div>
    </article>

    <article class="post">
        <div class="post-header">
            <img src="https://i.pravatar.cc/100?img=44" class="profile-pic" alt="Jessica">
            <div>
                <div class="post-name">Jessica Williams</div>
                <div class="post-time">3 hours ago · <i class="bi bi-globe"></i></div>
            </div>
            <button class="btn ms-auto text-secondary"><i class="bi bi-three-dots"></i></button>
        </div>

        <div class="post-text">
            Good food, good friends and beautiful memories. That's what life
            is all about! ❤️
            <br><span class="text-primary">#Food #Friends #GoodTimes</span>
        </div>

        <img src="https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=1200&q=85"
             class="post-image" alt="Restaurant dining">

        <div class="px-3 py-2 d-flex justify-content-between small text-muted">
            <span><i class="bi bi-heart-fill text-danger"></i> <span class="like-count">204</span> likes</span>
            <span class="comment-count">36 comments</span>
        </div>

        <div class="post-actions">
            <button class="post-action like-button" onclick="likePost(this)">
                <i class="bi bi-heart"></i> Like
            </button>
            <button class="post-action" onclick="toggleComments(this)">
                <i class="bi bi-chat"></i> Comment
            </button>
            <button class="post-action" onclick="sharePost()">
                <i class="bi bi-share"></i> Share
            </button>
        </div>

        <div class="comment-area">
            <div class="comments-list"></div>
            <form class="comment-form" onsubmit="addComment(event,this)">
                <input type="text" placeholder="Write a comment..." required>
                <button class="primary-btn">Send</button>
            </form>
        </div>
    </article>

</div>
</div>

<!-- RIGHT SIDEBAR -->
<div class="col-lg-3">
<div class="right-sidebar">

    <div class="card-box" id="notifications">
        <h6 class="fw-bold mb-3">Notifications <span class="badge bg-danger">3</span></h6>
        <div class="d-flex gap-2 mb-3">
            <i class="bi bi-heart-fill text-danger"></i>
            <small><strong>Sarah</strong> liked your recent post.</small>
        </div>
        <div class="d-flex gap-2 mb-3">
            <i class="bi bi-person-plus-fill text-primary"></i>
            <small><strong>David</strong> started following you.</small>
        </div>
        <div class="d-flex gap-2">
            <i class="bi bi-chat-fill text-success"></i>
            <small><strong>Olivia</strong> commented on your photo.</small>
        </div>
    </div>

    <div class="card-box">
        <div class="d-flex justify-content-between mb-3">
            <h6 class="fw-bold">People You May Know</h6>
            <small class="text-primary">See all</small>
        </div>

        <div class="suggestion">
            <img src="https://i.pravatar.cc/100?img=68" class="profile-pic" alt="">
            <div>
                <strong class="small">David Wilson</strong>
                <div class="post-time">12 mutual friends</div>
            </div>
            <button class="follow-btn" onclick="toggleFollow(this)">Follow</button>
        </div>

        <div class="suggestion">
            <img src="https://i.pravatar.cc/100?img=32" class="profile-pic" alt="">
            <div>
                <strong class="small">Olivia Smith</strong>
                <div class="post-time">8 mutual friends</div>
            </div>
            <button class="follow-btn" onclick="toggleFollow(this)">Follow</button>
        </div>

        <div class="suggestion">
            <img src="https://i.pravatar.cc/100?img=25" class="profile-pic" alt="">
            <div>
                <strong class="small">Daniel James</strong>
                <div class="post-time">5 mutual friends</div>
            </div>
            <button class="follow-btn" onclick="toggleFollow(this)">Follow</button>
        </div>

        <div class="suggestion">
            <img src="https://i.pravatar.cc/100?img=49" class="profile-pic" alt="">
            <div>
                <strong class="small">Emily Rose</strong>
                <div class="post-time">3 mutual friends</div>
            </div>
            <button class="follow-btn" onclick="toggleFollow(this)">Follow</button>
        </div>
    </div>

    <div class="card-box">
        <h6 class="fw-bold mb-3">Trending Topics</h6>
        <div class="trending">
            <div><small>Technology · Trending</small><strong>#ArtificialIntelligence</strong><small>12.4K posts</small></div>
            <i class="bi bi-three-dots"></i>
        </div>
        <div class="trending">
            <div><small>Community · Trending</small><strong>#GoodVibes</strong><small>8.2K posts</small></div>
            <i class="bi bi-three-dots"></i>
        </div>
        <div class="trending">
            <div><small>Travel · Popular</small><strong>#ExploreTheWorld</strong><small>5.7K posts</small></div>
            <i class="bi bi-three-dots"></i>
        </div>
        <div class="trending">
            <div><small>Business · Popular</small><strong>#Entrepreneurship</strong><small>3.1K posts</small></div>
            <i class="bi bi-three-dots"></i>
        </div>
    </div>

</div>
</div>

</div>

<footer class="text-center">
    About · Privacy · Terms · Help · © 2026 Connectly
</footer>
</div>

<!-- CREATE POST MODAL -->
<div class="modal fade" id="createPostModal" tabindex="-1">
<div class="modal-dialog modal-dialog-centered">
<div class="modal-content">
    <div class="modal-header">
        <h5 class="fw-bold modal-title">Create a Post</h5>
        <button class="btn-close" data-bs-dismiss="modal"></button>
    </div>

    <div class="modal-body">
        <div class="d-flex align-items-center gap-3 mb-3">
            <img src="https://i.pravatar.cc/100?img=12" class="profile-pic" alt="">
            <div><strong>Alex Morgan</strong><div class="post-time">Public post</div></div>
        </div>

        <textarea id="postCaption" placeholder="What's on your mind?"></textarea>

        <label class="btn btn-light w-100 mt-3">
            <i class="bi bi-image text-success"></i> Choose a photo
            <input type="file" id="postImage" accept="image/*" hidden>
        </label>

        <img id="imagePreview" class="mt-3" alt="Selected image preview">
    </div>

    <div class="modal-footer">
        <button class="primary-btn w-100" onclick="publishPost()">Publish Post</button>
    </div>
</div>
</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
const modal = new bootstrap.Modal(document.getElementById('createPostModal'));
let selectedImage = '';

function openPostModal() {
    modal.show();
}

document.getElementById('postImage').addEventListener('change', function() {
    const file = this.files[0];

    if (!file) return;

    if (!file.type.startsWith('image/')) {
        alert('Please select an image file.');
        return;
    }

    if (file.size > 3 * 1024 * 1024) {
        alert('Please choose an image smaller than 3 MB.');
        this.value = '';
        return;
    }

    const reader = new FileReader();

    reader.onload = function(event) {
        selectedImage = event.target.result;
        const preview = document.getElementById('imagePreview');
        preview.src = selectedImage;
        preview.style.display = 'block';
    };

    reader.readAsDataURL(file);
});

function publishPost() {
    const caption = document.getElementById('postCaption').value.trim();

    if (!caption && !selectedImage) {
        alert('Please write something or select a photo.');
        return;
    }

    const post = document.createElement('article');
    post.className = 'post';

    const header = document.createElement('div');
    header.className = 'post-header';
    header.innerHTML = `
        <img src="https://i.pravatar.cc/100?img=12" class="profile-pic" alt="">
        <div><div class="post-name">Alex Morgan</div><div class="post-time">Just now · Public</div></div>
    `;

    post.appendChild(header);

    if (caption) {
        const text = document.createElement('div');
        text.className = 'post-text';
        text.textContent = caption;
        post.appendChild(text);
    }

    if (selectedImage) {
        const image = document.createElement('img');
        image.src = selectedImage;
        image.className = 'post-image';
        image.alt = 'New post image';
        post.appendChild(image);
    }

    const stats = document.createElement('div');
    stats.className = 'px-3 py-2 d-flex justify-content-between small text-muted';
    stats.innerHTML = `
        <span><i class="bi bi-heart-fill text-danger"></i> <span class="like-count">0</span> likes</span>
        <span class="comment-count">0 comments</span>
    `;
    post.appendChild(stats);

    const actions = document.createElement('div');
    actions.className = 'post-actions';
    actions.innerHTML = `
        <button class="post-action like-button" onclick="likePost(this)">
            <i class="bi bi-heart"></i> Like
        </button>
        <button class="post-action" onclick="toggleComments(this)">
            <i class="bi bi-chat"></i> Comment
        </button>
        <button class="post-action" onclick="sharePost()">
            <i class="bi bi-share"></i> Share
        </button>
    `;
    post.appendChild(actions);

    const commentArea = document.createElement('div');
    commentArea.className = 'comment-area';
    commentArea.innerHTML = `
        <div class="comments-list"></div>
        <form class="comment-form" onsubmit="addComment(event,this)">
            <input type="text" placeholder="Write a comment..." required>
            <button class="primary-btn">Send</button>
        </form>
    `;
    post.appendChild(commentArea);

    document.getElementById('posts').prepend(post);

    document.getElementById('postCaption').value = '';
    document.getElementById('postImage').value = '';
    document.getElementById('imagePreview').style.display = 'none';
    selectedImage = '';

    modal.hide();
    window.scrollTo({top: 0, behavior: 'smooth'});
}

function likePost(button) {
    const post = button.closest('.post');
    const count = post.querySelector('.like-count');
    let likes = parseInt(count.textContent, 10);

    if (button.classList.contains('liked')) {
        button.classList.remove('liked');
        button.innerHTML = '<i class="bi bi-heart"></i> Like';
        count.textContent = likes - 1;
    } else {
        button.classList.add('liked');
        button.innerHTML = '<i class="bi bi-heart-fill"></i> Liked';
        count.textContent = likes + 1;
    }
}

function toggleComments(button) {
    const area = button.closest('.post').querySelector('.comment-area');
    area.style.display = area.style.display === 'block' ? 'none' : 'block';
}

function addComment(event, form) {
    event.preventDefault();

    const input = form.querySelector('input');
    const value = input.value.trim();

    if (!value) return;

    const comment = document.createElement('div');
    comment.className = 'comment';

    const author = document.createElement('strong');
    author.textContent = 'Alex Morgan: ';

    comment.appendChild(author);
    comment.appendChild(document.createTextNode(value));

    const list = form.parentElement.querySelector('.comments-list');
    list.appendChild(comment);

    const post = form.closest('.post');
    const count = post.querySelector('.comment-count');
    count.textContent = (parseInt(count.textContent, 10) + 1) + ' comments';

    input.value = '';
}

function sharePost() {
    if (navigator.clipboard) {
        navigator.clipboard.writeText(window.location.href)
            .then(() => alert('Page link copied!'))
            .catch(() => alert('Unable to copy the link.'));
    } else {
        alert('Share this page using your browser address bar.');
    }
}

function toggleFollow(button) {
    if (button.classList.contains('following')) {
        button.classList.remove('following');
        button.textContent = 'Follow';
    } else {
        button.classList.add('following');
        button.textContent = 'Following';
    }
}

// Search through visible posts
document.getElementById('searchInput').addEventListener('input', function() {
    const query = this.value.toLowerCase().trim();

    document.querySelectorAll('#posts .post').forEach(post => {
        post.style.display = post.textContent.toLowerCase().includes(query) ? '' : 'none';
    });
});
</script>

</body>
</html>
