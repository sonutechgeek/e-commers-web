@extends('layouts.app')
@section('title', 'Blog')

@section('content')
<div class="container">
    <div class="row g-4">
        <div class="col-lg-8">
            <h4 class="fw-bold mb-3">Latest Posts</h4>
            <div class="row g-3">
                @forelse($posts as $post)
                <div class="col-md-6">
                    <div class="card h-100">
                        @if($post->image)
                        <img src="{{ asset('storage/'.$post->image) }}" class="card-img-top" style="height:180px;object-fit:cover" alt="">
                        @endif
                        <div class="card-body d-flex flex-column">
                            <div class="d-flex gap-1 mb-2 flex-wrap">
                                @foreach($post->tags as $tag)
                                    <a href="{{ route('blog.index', ['tag'=>$tag->slug]) }}" class="badge text-decoration-none" style="background:{{ $tag->color }}">{{ $tag->name }}</a>
                                @endforeach
                            </div>
                            <h6 class="card-title">
                                <a href="{{ route('blog.show', $post) }}" class="text-decoration-none text-dark">{{ $post->title }}</a>
                            </h6>
                            <p class="card-text text-muted small">{{ $post->excerpt }}</p>
                            <div class="mt-auto d-flex justify-content-between align-items-center">
                                <div class="d-flex align-items-center gap-2">
                                    <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center" style="width:28px;height:28px;font-size:.8rem">
                                        {{ strtoupper(substr($post->user->name, 0, 1)) }}
                                    </div>
                                    <small class="text-muted">{{ $post->user->name }}</small>
                                </div>
                                <small class="text-muted">
                                    <i class="bi bi-chat"></i> {{ $post->approved_comments_count }}
                                    · {{ $post->reading_time }} min read
                                </small>
                            </div>
                        </div>
                    </div>
                </div>
                @empty
                <div class="col-12 text-center py-5 text-muted">
                    <i class="bi bi-journal-x fs-1"></i>
                    <p class="mt-2">No posts yet.</p>
                </div>
                @endforelse
            </div>
            <div class="mt-4">{{ $posts->links() }}</div>
        </div>

        <div class="col-lg-4">
            @auth
            <div class="card mb-3 border-primary">
                <div class="card-body text-center">
                    <h6>Want to share your thoughts?</h6>
                    <a href="{{ route('user.posts.create') }}" class="btn btn-primary"><i class="bi bi-pen me-1"></i>Write a Post</a>
                </div>
            </div>
            @endauth

            <div class="card mb-3">
                <div class="card-header"><h6 class="mb-0">Popular Tags</h6></div>
                <div class="card-body">
                    @foreach($tags as $tag)
                        <a href="{{ route('blog.index', ['tag'=>$tag->slug]) }}"
                           class="badge text-decoration-none me-1 mb-1 {{ request('tag') == $tag->slug ? '' : 'opacity-75' }}"
                           style="background:{{ $tag->color }}">
                            {{ $tag->name }} ({{ $tag->posts_count }})
                        </a>
                    @endforeach
                </div>
            </div>

            <div class="card">
                <div class="card-header"><h6 class="mb-0">Recent Posts</h6></div>
                <div class="list-group list-group-flush">
                    @foreach($recentPosts as $recent)
                    <a href="{{ route('blog.show', $recent) }}" class="list-group-item list-group-item-action">
                        <div class="fw-semibold small">{{ Str::limit($recent->title, 50) }}</div>
                        <small class="text-muted">{{ $recent->published_at->diffForHumans() }}</small>
                    </a>
                    @endforeach
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
