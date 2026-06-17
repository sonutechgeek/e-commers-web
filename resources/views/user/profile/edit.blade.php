@extends('layouts.app')
@section('title', 'Edit Profile')

@section('content')
<div class="container" style="max-width:700px">
    <h4 class="fw-bold mb-4"><i class="bi bi-person-gear"></i> Edit Profile</h4>

    <form method="POST" action="{{ route('user.profile.update') }}" enctype="multipart/form-data">
        @csrf @method('PUT')
        <div class="card mb-3">
            <div class="card-header"><h6 class="mb-0">Personal Information</h6></div>
            <div class="card-body">
                <div class="text-center mb-3">
                    <img src="{{ $user->avatar_url }}" alt="Avatar" width="80" height="80"
                         class="rounded-circle border" style="object-fit:cover" id="avatarPreview">
                    <div class="mt-2">
                        <input type="file" name="avatar" class="form-control form-control-sm" accept="image/*"
                               onchange="document.getElementById('avatarPreview').src=URL.createObjectURL(this.files[0])">
                        <small class="text-muted">JPG, PNG, WebP · Max 1MB</small>
                    </div>
                </div>
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Full Name</label>
                        <input type="text" name="name" class="form-control @error('name') is-invalid @enderror" value="{{ old('name', $user->name) }}" required>
                        @error('name')<div class="invalid-feedback">{{ $message }}</div>@enderror
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Phone</label>
                        <input type="text" name="phone" class="form-control" value="{{ old('phone', $user->phone) }}">
                    </div>
                    <div class="col-12">
                        <label class="form-label fw-semibold">Email</label>
                        <input type="email" class="form-control" value="{{ $user->email }}" disabled>
                    </div>
                    <div class="col-12">
                        <label class="form-label fw-semibold">Bio</label>
                        <textarea name="bio" class="form-control" rows="3">{{ old('bio', $profile->bio) }}</textarea>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">City</label>
                        <input type="text" name="city" class="form-control" value="{{ old('city', $profile->city) }}">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Country</label>
                        <input type="text" name="country" class="form-control" value="{{ old('country', $profile->country) }}">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Date of Birth</label>
                        <input type="date" name="date_of_birth" class="form-control" value="{{ old('date_of_birth', $profile->date_of_birth?->format('Y-m-d')) }}">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Website</label>
                        <input type="url" name="website" class="form-control" value="{{ old('website', $profile->website) }}">
                    </div>
                </div>
            </div>
        </div>
        <button type="submit" class="btn btn-primary"><i class="bi bi-save me-2"></i>Save Changes</button>
    </form>

    <hr class="my-4">

    {{-- Change Password --}}
    <div class="card">
        <div class="card-header"><h6 class="mb-0"><i class="bi bi-lock me-2"></i>Change Password</h6></div>
        <div class="card-body">
            <form method="POST" action="{{ route('user.profile.password') }}">
                @csrf @method('PUT')
                <div class="row g-3">
                    <div class="col-12">
                        <label class="form-label fw-semibold">Current Password</label>
                        <input type="password" name="current_password" class="form-control @error('current_password') is-invalid @enderror" required>
                        @error('current_password')<div class="invalid-feedback">{{ $message }}</div>@enderror
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">New Password</label>
                        <input type="password" name="password" class="form-control @error('password') is-invalid @enderror" required>
                        @error('password')<div class="invalid-feedback">{{ $message }}</div>@enderror
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Confirm New Password</label>
                        <input type="password" name="password_confirmation" class="form-control" required>
                    </div>
                </div>
                <div class="mt-3">
                    <button type="submit" class="btn btn-warning"><i class="bi bi-lock me-2"></i>Change Password</button>
                </div>
            </form>
        </div>
    </div>
</div>
@endsection
