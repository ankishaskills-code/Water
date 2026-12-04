"""Generates HydraTrack branding PNGs (app icon, adaptive foreground, splash,
Android notification icon) with Pillow. Re-run after design changes, then:
  dart run flutter_launcher_icons && dart run flutter_native_splash:create
"""
import math
import pathlib
from PIL import Image, ImageDraw, ImageFilter

ROOT = pathlib.Path(__file__).resolve().parent.parent
OUT = ROOT / "assets" / "branding"
OUT.mkdir(parents=True, exist_ok=True)

WATER = (30, 136, 229)
SKY = (100, 181, 246)
DEEP = (13, 71, 161)
WHITE = (255, 255, 255)
S = 1024  # master size; drawn at 4x then downsampled for smooth edges
K = 4


def drop_polygon(cx, cy, r, steps=400):
    """Teardrop: circle bottom with a pointed top."""
    pts = []
    tip = cy - r * 1.75
    for i in range(steps + 1):
        t = math.pi * (i / steps)            # 0..pi  (right side, going down)
        a = -math.pi / 2 + t * 2 - math.pi / 2
        # parametric drop: x = r*sin(a), y blends from tip to circle
        ang = math.pi * 2 * i / steps
        x = math.sin(ang)
        y = -math.cos(ang)
        # pull the top of the circle into a point
        if y < 0:
            pull = (-y) ** 1.6
            x *= (1 - pull * 0.92)
            y = y * (1 + 0.75 * pull)
        pts.append((cx + x * r, cy + y * r))
    return pts


def draw_mark(size, bg=None, ring=True, drop_color=WHITE, scale=1.0):
    big = size * K
    img = Image.new("RGBA", (big, big), (0, 0, 0, 0) if bg is None else bg + (255,))
    d = ImageDraw.Draw(img)
    cx, cy = big / 2, big / 2 + big * 0.06 * scale
    r = big * 0.22 * scale
    if ring:
        rr = big * 0.40 * scale
        w = int(big * 0.045 * scale)
        box = [big / 2 - rr, big / 2 - rr, big / 2 + rr, big / 2 + rr]
        d.arc(box, 0, 360, fill=(255, 255, 255, 70), width=w)
        d.arc(box, -90, 200, fill=drop_color + (255,), width=w)
    d.polygon(drop_polygon(cx, cy, r), fill=drop_color + (255,))
    # highlight
    hl = Image.new("RGBA", img.size, (0, 0, 0, 0))
    hd = ImageDraw.Draw(hl)
    hx, hy = cx - r * 0.38, cy + r * 0.05
    hd.ellipse([hx - r * 0.13, hy - r * 0.30, hx + r * 0.13, hy + r * 0.30],
               fill=SKY + (200,) if drop_color == WHITE else WHITE + (160,))
    img = Image.alpha_composite(img, hl.filter(ImageFilter.GaussianBlur(K * 2)))
    return img.resize((size, size), Image.LANCZOS)


def gradient_bg(size):
    img = Image.new("RGB", (size, size))
    px = img.load()
    for y in range(size):
        for x in range(size):
            t = (x + y) / (2 * size)
            px[x, y] = tuple(int(DEEP[i] * t + WATER[i] * (1 - t) * 1.0) for i in range(3))
    return img


def rounded(img, radius):
    mask = Image.new("L", img.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, *img.size], radius, fill=255)
    out = img.convert("RGBA")
    out.putalpha(mask)
    return out


def main():
    bg = gradient_bg(S).convert("RGBA")
    icon = Image.alpha_composite(bg, draw_mark(S))
    icon.convert("RGB").save(OUT / "app_icon.png")              # full-bleed (iOS)
    rounded(icon, 220).save(OUT / "app_icon_rounded.png")       # store/marketing
    # Adaptive icon foreground: mark inside the 66% safe zone.
    draw_mark(S, scale=0.66).save(OUT / "icon_foreground.png")
    # Splash: white mark on transparent (background colour set in pubspec).
    draw_mark(768, ring=True, scale=0.9).save(OUT / "splash_logo.png")
    # Android notification small icon: white silhouette on transparent.
    res = ROOT / "android" / "app" / "src" / "main" / "res"
    for folder, px in {"drawable-mdpi": 24, "drawable-hdpi": 36,
                       "drawable-xhdpi": 48, "drawable-xxhdpi": 72,
                       "drawable-xxxhdpi": 96}.items():
        (res / folder).mkdir(parents=True, exist_ok=True)
        draw_mark(px, ring=False, scale=1.6).save(res / folder / "ic_stat_drop.png")
    print("branding written to", OUT)


if __name__ == "__main__":
    main()
