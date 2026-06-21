# Canva image media IDs extracted from the portfolio page data
# Format: Canva media ID -> local filename, organized by section

# Create images directory if it doesn't exist
New-Item -ItemType Directory -Force -Path "d:\anshuman-videoediting-portfolio\images" | Out-Null

# Canva CDN URL pattern for media
$baseUrl = "https://media-public.canva.com/media"

# ============================================
# PAGE 3 (Recent Works) - Short-form Sports content
# ============================================

# Short-form content images (linked to Instagram posts/reels)
$shortFormImages = @{
    # Instagram post DYkfIYBPqPK - sports short-form
    "MAHLCD050vc" = "sf-sports-1.jpg"
    # Instagram reel DV_QFeHCA2m - sports short-form
    "MAHFnuuhrqg" = "sf-sports-2.jpg"
    # Instagram reel DWbdXZgDzPQ - sports short-form
    "MAHFnjcWl2w" = "sf-sports-3.jpg"
    # Instagram post DYfO4QEvk4T - sports short-form
    "MAHLCBT3OSY" = "sf-sports-4.jpg"
    # Instagram post DYsOXS1PYKi - sports short-form
    "MAHLCPaDnJo" = "sf-sports-5.jpg"
    # Instagram post DWq_5GEE5-c - sports short-form
    "MAHLCAwlAdo" = "sf-sports-6.jpg"
}

# ============================================
# Long-form thumbnails (YouTube)
# ============================================
$longFormImages = @{
    # YouTube KDWmsioOhoM thumbnail (already have as yt-KDWmsioOhoM.jpg)
    "MAGq3h_tvYk" = "yt-KDWmsioOhoM-canva.jpg"
    # YouTube _ILM_g_SbRI thumbnail
    "MAG7F5hkP_0" = "yt-_ILM_g_SbRI-canva.jpg"
    # YouTube I8qqpswpZh4 thumbnail
    "MAHFn04TYS0" = "yt-I8qqpswpZh4-canva.jpg"
    # Long-form thumbnail design 1
    "MAHFn7LP1QE" = "lf-thumb-1.jpg"
    # Long-form thumbnail design 2
    "MAHFn20YCmM" = "lf-thumb-2.jpg"
    # Long-form thumbnail design 3
    "MAHFn1YUZu8" = "lf-thumb-3.jpg"
    # Long-form thumbnail design 4
    "MAHFn9kuSCw" = "lf-thumb-4.jpg"
}

# ============================================
# Instagram Post Designs
# ============================================
$igPostImages = @{
    # IG post design 1
    "MAHFn-w2xhw" = "ig-post-1.jpg"
    # IG post design 2
    "MAHFn3tGlQY" = "ig-post-2.jpg"
    # IG post design 3
    "MAHFn8RMr5E" = "ig-post-3.jpg"
    # IG post design 4
    "MAHFn7oL1S4" = "ig-post-4.jpg"
    # IG post design 5
    "MAHFn4UivjA" = "ig-post-5.jpg"
    # IG post design 6
    "MAHFn5YeGJ8" = "ig-post-6.jpg"
    # IG post design 7
    "MAHFn0Xicr8" = "ig-post-7.jpg"
    # IG post design 8
    "MAHFn3c_qG0" = "ig-post-8.jpg"
}

# ============================================
# Page 2 - Tool logos and hero image
# ============================================
$otherImages = @{
    # Hero/profile image
    "MAGq4Ffde5o" = "hero-profile.jpg"
    # Photo on page 2 (editing philosophy section)
    "MAFAXIssJxA" = "philosophy-bg.jpg"
    # Tool logo 1 (Premiere Pro?)
    "MAHFn9OpQ5w" = "tool-1.jpg"
    # Tool logo 2
    "MAHFn-bXKoY" = "tool-2.jpg"
    # Tool logo 3
    "MAHFnzBWD54" = "tool-3.jpg"
    # Tool logo 4
    "MAHLCZ02h7g" = "tool-4.jpg"
    # Gazingmindset IG logo
    "MAHFn_YxPEg" = "gazingmindset-logo.jpg"
}

# Combine all
$allImages = @{}
$shortFormImages.GetEnumerator() | ForEach-Object { $allImages[$_.Key] = $_.Value }
$longFormImages.GetEnumerator() | ForEach-Object { $allImages[$_.Key] = $_.Value }
$igPostImages.GetEnumerator() | ForEach-Object { $allImages[$_.Key] = $_.Value }
$otherImages.GetEnumerator() | ForEach-Object { $allImages[$_.Key] = $_.Value }

# Try different Canva CDN URL patterns
$urlPatterns = @(
    "https://media-public.canva.com/{0}/1/thumbnail_large.jpg",
    "https://media-public.canva.com/{0}/1/thumbnail_large-1.jpg",
    "https://media-public.canva.com/media/{0}/1/thumbnail_large.jpg"
)

Write-Host "Attempting to download $($allImages.Count) images from Canva CDN..."
Write-Host ""

foreach ($entry in $allImages.GetEnumerator()) {
    $mediaId = $entry.Key
    $fileName = $entry.Value
    $outPath = "d:\anshuman-videoediting-portfolio\images\$fileName"
    
    $downloaded = $false
    foreach ($pattern in $urlPatterns) {
        $url = $pattern -f $mediaId
        try {
            Write-Host "Trying: $url"
            Invoke-WebRequest -Uri $url -OutFile $outPath -TimeoutSec 10 -ErrorAction Stop
            Write-Host "  -> SUCCESS: $fileName" -ForegroundColor Green
            $downloaded = $true
            break
        } catch {
            Write-Host "  -> Failed with this pattern" -ForegroundColor Yellow
        }
    }
    
    if (-not $downloaded) {
        Write-Host "  -> FAILED ALL PATTERNS for $mediaId ($fileName)" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Download complete!"
