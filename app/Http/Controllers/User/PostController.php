<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Http\Requests\StorePostRequest;
use App\Models\Comment;
use App\Models\Post;
use App\Models\Tag;
use Illuminate\Http\Request;

class PostController extends Controller
{
    public function index(Request $request)
    {
        $posts = Post::published()
            ->with(['user', 'tags'])
            ->withCount('approvedComments')
            ->when($request->tag, fn($q) => $q->whereHas('tags', fn($tq) => $tq->where('slug', $request->tag)))
            ->when($request->search, fn($q) => $q->where('title', 'like', "%{$request->search}%"))
            ->latest('published_at')
            ->paginate(9)
            ->withQueryString();

        $tags       = Tag::withCount('posts')->orderBy('posts_count', 'desc')->take(20)->get();
        $recentPosts = Post::published()->latest('published_at')->take(5)->get();

        return view('user.blog.index', compact('posts', 'tags', 'recentPosts'));
    }

    public function show(Post $post)
    {
        abort_unless($post->is_published || (auth()->check() && auth()->user()->id === $post->user_id), 404);

        $post->incrementViews();

        // CONCEPT: Nested eager loading for threaded comments
        $post->load([
            'user',
            'tags',
            'approvedComments.user',
            'approvedComments.replies.user',
        ]);

        $related = Post::published()
            ->where('id', '!=', $post->id)
            ->whereHas('tags', fn($q) => $q->whereIn('tags.id', $post->tags->pluck('id')))
            ->take(3)
            ->get();

        return view('user.blog.show', compact('post', 'related'));
    }

    public function storeComment(Request $request, Post $post)
    {
        $request->validate([
            'body'      => 'required|string|min:5|max:2000',
            'parent_id' => 'nullable|exists:comments,id',
        ]);

        Comment::create([
            'post_id'   => $post->id,
            'user_id'   => auth()->id(),
            'parent_id' => $request->parent_id,
            'body'      => $request->body,
        ]);

        return back()->with('success', 'Comment submitted! It will show after approval.');
    }

    public function myPosts(Request $request)
    {
        $posts = auth()->user()
            ->posts()
            ->withCount('allComments')
            ->latest()
            ->paginate(10);

        return view('user.blog.my-posts', compact('posts'));
    }

    public function create()
    {
        $tags = Tag::orderBy('name')->get();
        return view('user.blog.create', compact('tags'));
    }

    public function store(StorePostRequest $request)
    {
        $data = $request->validated();
        if ($request->hasFile('image')) {
            $data['image'] = $request->file('image')->store('posts', 'public');
        }
        $data['user_id'] = auth()->id();
        $post = Post::create($data);
        $post->tags()->sync($request->tags ?? []);
        return redirect()->route('blog.show', $post)->with('success', 'Post created!');
    }

    public function edit(Post $post)
    {
        $this->authorize('update', $post);
        $tags = Tag::orderBy('name')->get();
        $post->load('tags');
        return view('user.blog.edit', compact('post', 'tags'));
    }

    public function update(StorePostRequest $request, Post $post)
    {
        $this->authorize('update', $post);
        $data = $request->validated();
        if ($request->hasFile('image')) {
            $data['image'] = $request->file('image')->store('posts', 'public');
        }
        $post->update($data);
        $post->tags()->sync($request->tags ?? []);
        return redirect()->route('blog.show', $post)->with('success', 'Post updated!');
    }
}
