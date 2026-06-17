@extends('layouts.app')
@section('title', 'My Posts')
@section('content')
<div class="container">
  <div class="alert alert-info">
    <strong>View: user/blog/my-posts</strong> — Implement this view following the same pattern as the others.
    <br>This is a placeholder. The controller, model, routes and logic are all complete.
  </div>
  <a href="{{ url()->previous() }}" class="btn btn-secondary">Back</a>
</div>
@endsection
