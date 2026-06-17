<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class PostResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id'           => $this->id,
            'title'        => $this->title,
            'slug'         => $this->slug,
            'excerpt'      => $this->excerpt,
            'content'      => $this->when($request->routeIs('api.posts.show'), $this->content),
            'status'       => $this->status,
            'image_url'    => $this->image_url,
            'reading_time' => $this->reading_time,
            'views_count'  => $this->views_count,
            'published_at' => $this->published_at?->toIso8601String(),
            'author'       => $this->whenLoaded('user', fn() => [
                'id'   => $this->user->id,
                'name' => $this->user->name,
            ]),
            'tags'            => $this->whenLoaded('tags', fn() => $this->tags->pluck('name')),
            'comments_count'  => $this->when(isset($this->approved_comments_count), $this->approved_comments_count),
            'created_at'      => $this->created_at->toIso8601String(),
        ];
    }
}
