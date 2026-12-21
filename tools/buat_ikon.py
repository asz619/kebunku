"""Membuat ikon KebunKu: assets/ikon.png (1024), assets/ikon_depan.png (adaptive foreground),
web/play/ikon-512.png (Play Store), dan web/play/feature-1024x500.png.

Jalankan: python tools/buat_ikon.py
"""
import os
from PIL import Image, ImageDraw, ImageFilter, ImageFont

AKAR = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
S = 4
W = 1024 * S


def P(*pts):
    return [(x * S, y * S) for x, y in pts]


def E(cx, cy, rx, ry):
    return [(cx - rx) * S, (cy - ry) * S, (cx + rx) * S, (cy + ry) * S]


def daun(im, cx, cy, panjang, lebar, sudut, warna, urat):
    """Daun berbentuk elips runcing, diputar [sudut] derajat dengan pangkal di (cx, cy)."""
    L = Image.new('RGBA', (W, W), (0, 0, 0, 0))
    d = ImageDraw.Draw(L)
    # daun digambar mendatar ke kanan dari pusat kanvas, lalu diputar
    x0, y0 = 512, 512
    pts = []
    import math
    n = 60
    for i in range(n + 1):
        t = i / n
        x = x0 + panjang * t
        y = y0 - lebar * math.sin(math.pi * t) ** 0.9
        pts.append((x, y))
    for i in range(n, -1, -1):
        t = i / n
        x = x0 + panjang * t
        y = y0 + lebar * math.sin(math.pi * t) ** 0.9
        pts.append((x, y))
    d.polygon(P(*pts), fill=warna)
    d.line(P((x0 + 6, y0), (x0 + panjang * 0.86, y0)), fill=urat, width=7 * S)
    L = L.rotate(sudut, center=(512 * S, 512 * S), resample=Image.BICUBIC)
    im.alpha_composite(L, ((cx - 512) * S, (cy - 512) * S))


def depan():
    im = Image.new('RGBA', (W, W), (0, 0, 0, 0))
    # bayangan lembut
    sh = Image.new('RGBA', (W, W), (0, 0, 0, 0))
    ds = ImageDraw.Draw(sh)
    ds.polygon(P((352, 560), (672, 560), (636, 800), (388, 800)), fill=(0, 0, 0, 70))
    sh = sh.filter(ImageFilter.GaussianBlur(16 * S))
    sh = sh.transform(sh.size, Image.AFFINE, (1, 0, 0, 0, 1, -12 * S))
    im.alpha_composite(sh)
    d = ImageDraw.Draw(im)
    # batang
    d.line(P((512, 600), (512, 430)), fill='#2E7D32', width=22 * S)
    # daun kiri dan kanan
    daun(im, 506, 470, 190, 62, 145, '#43A047', '#2E7D32')
    daun(im, 518, 420, 210, 70, 30, '#66BB6A', '#388E3C')
    d = ImageDraw.Draw(im)
    # pot
    d.polygon(P((360, 590), (664, 590), (628, 800), (396, 800)), fill='#D9773A')
    d.polygon(P((360, 590), (664, 590), (656, 640), (368, 640)), fill='#C0602A')
    d.rounded_rectangle([336 * S, 548 * S, 688 * S, 612 * S], radius=18 * S, fill='#E8894B')
    # tanah
    d.ellipse(E(512, 560, 150, 16), fill='#5D4037')
    # kilau pot
    kilau = Image.new('RGBA', (W, W), (0, 0, 0, 0))
    ImageDraw.Draw(kilau).polygon(P((400, 652), (420, 652), (436, 776), (418, 776)), fill=(255, 255, 255, 70))
    im.alpha_composite(kilau)
    return im


def latar():
    im = Image.new('RGBA', (W, W))
    d = ImageDraw.Draw(im)
    a, b = (232, 245, 233), (200, 230, 201)
    for y in range(W):
        t = y / W
        d.line([(0, y), (W, y)], fill=tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(3)) + (255,))
    # matahari kecil
    d.ellipse(E(760, 250, 70, 70), fill=(255, 213, 79, 255))
    return im


def utama():
    os.makedirs(os.path.join(AKAR, 'assets'), exist_ok=True)
    os.makedirs(os.path.join(AKAR, 'web', 'play'), exist_ok=True)
    fg = depan()
    # Foreground adaptive: isi dikecilkan agar aman di zona tengah 66%.
    adaptif = Image.new('RGBA', (W, W), (0, 0, 0, 0))
    isi = fg.crop(fg.getbbox())
    skala = W * 0.58 / max(isi.size)
    isi = isi.resize((int(isi.width * skala), int(isi.height * skala)), Image.LANCZOS)
    adaptif.alpha_composite(isi, ((W - isi.width) // 2, (W - isi.height) // 2))
    adaptif.resize((1024, 1024), Image.LANCZOS).save(os.path.join(AKAR, 'assets', 'ikon_depan.png'))

    # Ikon biasa (persegi membulat).
    bg = latar()
    bg.alpha_composite(fg)
    masker = Image.new('L', (W, W), 0)
    ImageDraw.Draw(masker).rounded_rectangle([0, 0, W, W], radius=220 * S, fill=255)
    penuh = Image.new('RGBA', (W, W), (0, 0, 0, 0))
    penuh.paste(bg, (0, 0), masker)
    penuh.resize((1024, 1024), Image.LANCZOS).save(os.path.join(AKAR, 'assets', 'ikon.png'))

    # Ikon Play Store 512x512: tanpa transparansi, tanpa sudut membulat (Play yang membulatkan).
    bg.convert('RGB').resize((512, 512), Image.LANCZOS).save(os.path.join(AKAR, 'web', 'play', 'ikon-512.png'))

    feature(fg)
    print('Ikon dan feature graphic dibuat.')


def feature(fg):
    F = 'C:/Windows/Fonts/'

    def font(n, s):
        try:
            return ImageFont.truetype(F + n, s * 2)
        except OSError:
            return ImageFont.load_default()

    Wf, Hf = 1024 * 2, 500 * 2
    im = Image.new('RGBA', (Wf, Hf))
    d = ImageDraw.Draw(im)
    a, b = (46, 125, 50), (27, 94, 32)
    for x in range(Wf):
        t = x / Wf
        d.line([(x, 0), (x, Hf)], fill=tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(3)) + (255,))
    d.ellipse([1100, 760, 2600, 1500], fill=(76, 175, 80, 255))
    d.ellipse([900, 820, 2300, 1600], fill=(67, 160, 71, 255))
    d.ellipse([1800, 90, 1940, 230], fill=(255, 213, 79, 255))
    g = fg.resize((1120, 1120), Image.LANCZOS)
    im.alpha_composite(g, (1060, -90))
    d = ImageDraw.Draw(im)
    x = 112
    d.text((x, 170), 'KebunKu', font=font('segoeuib.ttf', 76), fill='white')
    d.text((x, 370), 'Panduan bertani di rumah', font=font('segoeui.ttf', 32), fill=(232, 245, 233))
    d.text((x, 450), 'untuk pemula', font=font('segoeui.ttf', 32), fill=(232, 245, 233))
    d.text((x, 600), 'Benih · Media · Pupuk · Hama · Panen', font=font('segoeui.ttf', 24), fill=(200, 230, 201))
    im.convert('RGB').resize((1024, 500), Image.LANCZOS).save(os.path.join(AKAR, 'web', 'play', 'feature-1024x500.png'))


if __name__ == '__main__':
    utama()
