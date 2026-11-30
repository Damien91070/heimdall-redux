<?php
\Illuminate\Support\Facades\Route::match(['get','post'], '/multiweb/preferences', function (\Illuminate\Http\Request $request) {
    $user = \App\User::currentUser();
    $path = '/config/multiweb-preferences-' . (int)$user->getId() . '.json';
    $lock = fopen($path . '.lock', 'c');
    if (!$lock || !flock($lock, LOCK_EX)) abort(503);
    try {
        $current = is_file($path) ? json_decode(file_get_contents($path), true, 512, JSON_THROW_ON_ERROR) : ['revision'=>0,'state'=>null];
        if ($request->isMethod('get')) return response()->json($current)->header('Cache-Control','no-store');
        if (strlen($request->getContent()) > 5000000) abort(413);
        $data = $request->validate(['revision'=>'required|integer|min:0','state'=>'required|array','state.theme'=>'required|in:classic,frosted,advanced,fluent,aero','state.density'=>'required|in:compact,normal,large','state.profiles'=>'required|array','state.library'=>'present|array']);
        if ($data['revision'] !== $current['revision']) return response()->json($current,409);
        $next = ['revision'=>$current['revision']+1,'state'=>array_intersect_key($data['state'],array_flip(['theme','density','profiles','library']))];
        $tmp = tempnam('/config','mw-');
        if (!$tmp) abort(503);
        try { chmod($tmp,0600); if (file_put_contents($tmp,json_encode($next,JSON_THROW_ON_ERROR))===false || !rename($tmp,$path)) abort(503); } finally { if (is_file($tmp)) unlink($tmp); }
        return response()->json($next)->header('Cache-Control','no-store');
    } finally { flock($lock,LOCK_UN); fclose($lock); }
})->name('multiweb.preferences')->middleware(['allowed','throttle:120,1']);
