<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Resources\PostResource;
use App\Models\Post;
use Illuminate\Http\Request;

class PostController extends Controller
{
    public function index(Request $request)
    {
        $posts = Post::published()
            ->with(['user', 'tags'])
            ->withCount('approvedComments')
            ->latest('published_at')
            ->paginate($request->per_page ?? 10);

        return PostResource::collection($posts);
    }

    public function show(Post $post)
    {
        abort_if(!$post->is_published, 404);
        $post->load(['user', 'tags', 'approvedComments.user']);
        return new PostResource($post);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'title'   => 'required|string|max:255',
            'content' => 'required|string|min:50',
        ]);
        $data['user_id'] = auth()->id();
        $data['status']  = Post::STATUS_DRAFT;
        return new PostResource(Post::create($data));
    }

    public function update(Request $request, Post $post)
    {
        $this->authorize('update', $post);
        $post->update($request->only('title', 'content', 'status'));
        return new PostResource($post);
    }

    public function destroy(Post $post)
    {
        $this->authorize('delete', $post);
        $post->delete();
        return response()->json(['message' => 'Post deleted.']);
    }
}
