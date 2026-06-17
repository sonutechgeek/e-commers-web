<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home</title>

    <style>
        .success{
            background: lightgreen;
            columns: green;
            border: 2px solid red;
        }
    </style>

</head>
<body>
    <x-message-banner msg="this is jsut for dynamic data passing"/>
    @include('common.header')

    <h1>i AM HOME</h1>
    <p>{{rand()}}</p>
    @if($name=='sonu')
    <h1>I am sonu</h1>
    @elseif($name=='sam')
    <h2>This is the sam</h2>
    @else
    <h3>Other user</h3>
    @endif
    @include('common.inner',['page'=>'this is colled rom the home page'])
    <div>
        @for($i=0;$i<10;$i++)
        <h3>{{$i}}</h3>
        @endfor
    </div>

    <div>
        @foreach($users as $user)
        <h3>{{$user}}</h3>
        @endforeach
    </div>
</body>
</html>