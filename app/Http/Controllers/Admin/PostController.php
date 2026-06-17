<?php

namespace App\Http\Controllers\Admin;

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
        $posts = Post::with(['user', 'tags'])
            ->withCount('allComments')
            ->when($request->status, fn($q) => $q->where('status', $request->status))
            ->when($request->search, fn($q) => $q->where('title', 'like', "%{$request->search}%"))
            ->when($request->trashed, fn($q) => $q->onlyTrashed())
            ->latest()
            ->paginate(15)
            ->withQueryString();

        return view('admin.posts.index', compact('posts'));
    }

    public function create()
    {
        $tags = Tag::orderBy('name')->get();
        return view('admin.posts.create', compact('tags'));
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
        return redirect()->route('admin.posts.index')->with('success', 'Post created!');
    }

    public function show(Post $post)
    {
        $post->load(['user', 'tags', 'allComments.user', 'allComments.replies.user']);
        return view('admin.posts.show', compact('post'));
    }

    public function edit(Post $post)
    {
        $tags = Tag::orderBy('name')->get();
        $post->load('tags');
        return view('admin.posts.edit', compact('post', 'tags'));
    }

    public function update(StorePostRequest $request, Post $post)
    {
        $data = $request->validated();
        if ($request->hasFile('image')) {
            $data['image'] = $request->file('image')->store('posts', 'public');
        }
        $post->update($data);
        $post->tags()->sync($request->tags ?? []);
        return redirect()->route('admin.posts.index')->with('success', 'Post updated!');
    }

    public function destroy(Post $post)
    {
        $post->delete();
        return back()->with('success', 'Post moved to trash.');
    }

    public function approveComment(Comment $comment)
    {
        $comment->update(['is_approved' => true]);
        return back()->with('success', 'Comment approved.');
    }

    public function deleteComment(Comment $comment)
    {
        $comment->delete();
        return back()->with('success', 'Comment deleted.');
    }
}
