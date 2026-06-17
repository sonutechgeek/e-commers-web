@extends('layouts.app')
@section('title', $post->title)

@section('content')
<div class="container">
    <div class="row">
        <div class="col-lg-8">
            {{-- Post Header --}}
            <div class="mb-4">
                <div class="d-flex gap-1 mb-2">
                    @foreach($post->tags as $tag)
                        <a href="{{ route('blog.index', ['tag'=>$tag->slug]) }}" class="badge text-decoration-none" style="background:{{ $tag->color }}">{{ $tag->name }}</a>
                    @endforeach
                </div>
                <h2 class="fw-bold">{{ $post->title }}</h2>
                <div class="d-flex align-items-center gap-3 text-muted mb-3">
                    <span><i class="bi bi-person me-1"></i>{{ $post->user->name }}</span>
                    <span><i class="bi bi-calendar me-1"></i>{{ $post->published_at?->format('d M Y') }}</span>
                    <span><i class="bi bi-clock me-1"></i>{{ $post->reading_time }} min read</span>
                    <span><i class="bi bi-eye me-1"></i>{{ number_format($post->views_count) }}</span>
                </div>
                @if($post->image)
                    <img src="{{ asset('storage/'.$post->image) }}" class="img-fluid rounded mb-3" alt="{{ $post->title }}">
                @endif
            </div>

            {{-- Post Content --}}
            <div class="card mb-4">
                <div class="card-body" style="line-height:1.9">
                    {!! nl2br(e($post->content)) !!}
                </div>
            </div>

            {{-- Comments Section --}}
            <div class="card mb-4">
                <div class="card-header">
                    <h6 class="mb-0"><i class="bi bi-chat-square-text me-2"></i>{{ $post->approvedComments->count() }} Comments</h6>
                </div>
                <div class="card-body">
                    @forelse($post->approvedComments as $comment)
                    <div class="mb-4" id="comment-{{ $comment->id }}">
                        <div class="d-flex gap-3">
                            <div class="rounded-circle bg-secondary text-white d-flex align-items-center justify-content-center flex-shrink-0" style="width:36px;height:36px">
                                {{ strtoupper(substr($comment->user->name, 0, 1)) }}
                            </div>
                            <div class="flex-grow-1">
                                <div class="d-flex justify-content-between">
                                    <strong>{{ $comment->user->name }}</strong>
                                    <small class="text-muted">{{ $comment->created_at->diffForHumans() }}</small>
                                </div>
                                <p class="mb-2">{{ $comment->body }}</p>
                                {{-- Nested replies --}}
                                @foreach($comment->replies as $reply)
                                <div class="d-flex gap-2 ps-4 border-start mt-2">
                                    <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center flex-shrink-0" style="width:28px;height:28px;font-size:.75rem">
                                        {{ strtoupper(substr($reply->user->name, 0, 1)) }}
                                    </div>
                                    <div>
                                        <strong class="small">{{ $reply->user->name }}</strong>
                                        <small class="text-muted ms-2">{{ $reply->created_at->diffForHumans() }}</small>
                                        <p class="mb-0 small">{{ $reply->body }}</p>
                                    </div>
                                </div>
                                @endforeach
                                {{-- Reply link --}}
                                @auth
                                <button class="btn btn-link btn-sm p-0 mt-1 text-muted" data-bs-toggle="collapse" data-bs-target="#reply-{{ $comment->id }}">
                                    <i class="bi bi-reply"></i> Reply
                                </button>
                                <div class="collapse mt-2" id="reply-{{ $comment->id }}">
                                    <form method="POST" action="{{ route('blog.comment', $post) }}">
                                        @csrf
                                        <input type="hidden" name="parent_id" value="{{ $comment->id }}">
                                        <div class="input-group">
                                            <textarea name="body" class="form-control" rows="2" placeholder="Write a reply..." required></textarea>
                                            <button type="submit" class="btn btn-primary">Reply</button>
                                        </div>
                                    </form>
                                </div>
                                @endauth
                            </div>
                        </div>
                    </div>
                    @empty
                    <p class="text-muted">No comments yet. Be the first to comment!</p>
                    @endforelse

                    {{-- Comment Form --}}
                    @auth
                    <hr>
                    <h6>Leave a Comment</h6>
                    <form method="POST" action="{{ route('blog.comment', $post) }}">
                        @csrf
                        <div class="mb-2">
                            <textarea name="body" class="form-control @error('body') is-invalid @enderror" rows="3"
                                      placeholder="Share your thoughts..." required>{{ old('body') }}</textarea>
                            @error('body')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <button type="submit" class="btn btn-primary">Post Comment</button>
                    </form>
                    @else
                    <div class="alert alert-info mt-3">
                        <a href="{{ route('login') }}">Login</a> to leave a comment.
                    </div>
                    @endauth
                </div>
            </div>
        </div>

        {{-- Sidebar --}}
        <div class="col-lg-4">
            <div class="card mb-3">
                <div class="card-body text-center">
                    <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center mx-auto mb-2" style="width:60px;height:60px;font-size:1.5rem">
                        {{ strtoupper(substr($post->user->name, 0, 1)) }}
                    </div>
                    <h6>{{ $post->user->name }}</h6>
                    @if($post->user->profile?->bio)
                    <small class="text-muted">{{ Str::limit($post->user->profile->bio, 100) }}</small>
                    @endif
                </div>
            </div>

            @if($related->count())
            <div class="card">
                <div class="card-header"><h6 class="mb-0">Related Posts</h6></div>
                <div class="list-group list-group-flush">
                    @foreach($related as $r)
                    <a href="{{ route('blog.show', $r) }}" class="list-group-item list-group-item-action">
                        <div class="small fw-semibold">{{ Str::limit($r->title, 50) }}</div>
                        <small class="text-muted">{{ $r->published_at?->diffForHumans() }}</small>
                    </a>
                    @endforeach
                </div>
            </div>
            @endif
        </div>
    </div>
</div>
@endsection
