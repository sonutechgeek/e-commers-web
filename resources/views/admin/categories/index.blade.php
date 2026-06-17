@extends('layouts.admin')
@section('title', 'Index')
@section('content')
<div class="container">
  <div class="alert alert-info">
    <strong>View: admin/categories/index</strong> — Implement this view following the same pattern as the others.
    <br>This is a placeholder. The controller, model, routes and logic are all complete.
  </div>
  <a href="{{ url()->previous() }}" class="btn btn-secondary">Back</a>
</div>
@endsection
