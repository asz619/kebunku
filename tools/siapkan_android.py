"""Dijalankan di GitHub Actions setelah `flutter create`.

Mengatur applicationId, nama aplikasi, dan tanda tangan rilis (key.properties)
pada android/app/build.gradle.kts yang dibuat Flutter.
"""
import pathlib
import re
import sys

APP_ID = "id.kebunku.app"
NAMA = "KebunKu"

gradle = pathlib.Path("android/app/build.gradle.kts")
if not gradle.exists():
    sys.exit("android/app/build.gradle.kts tidak ditemukan (template Flutter berubah?)")
s = gradle.read_text()

s = re.sub(r'applicationId\s*=\s*"[^"]*"', f'applicationId = "{APP_ID}"', s, count=1)

s = (
    "import java.io.FileInputStream\nimport java.util.Properties\n\n"
    + s.replace(
        "android {",
        'val kunciProps = Properties()\n'
        'val kunciFile = rootProject.file("key.properties")\n'
        "if (kunciFile.exists()) kunciProps.load(FileInputStream(kunciFile))\n\n"
        "android {",
        1,
    )
)

signing = '''    signingConfigs {
        create("release") {
            if (kunciFile.exists()) {
                keyAlias = kunciProps["keyAlias"] as String
                keyPassword = kunciProps["keyPassword"] as String
                storeFile = file(kunciProps["storeFile"] as String)
                storePassword = kunciProps["storePassword"] as String
            }
        }
    }

    buildTypes {'''
if "    buildTypes {" not in s:
    sys.exit("blok buildTypes tidak ditemukan")
s = s.replace("    buildTypes {", signing, 1)

lama = 'signingConfig = signingConfigs.getByName("debug")'
if lama not in s:
    sys.exit("baris signingConfig debug tidak ditemukan")
s = s.replace(
    lama,
    'signingConfig = if (kunciFile.exists()) signingConfigs.getByName("release") '
    'else signingConfigs.getByName("debug")',
    1,
)
gradle.write_text(s)

manifest = pathlib.Path("android/app/src/main/AndroidManifest.xml")
m = manifest.read_text()
m = re.sub(r'android:label="[^"]*"', f'android:label="{NAMA}"', m, count=1)
# KebunKu bekerja tanpa internet, jadi izin INTERNET sengaja tidak ditambahkan.
manifest.write_text(m)

import os

# ---------- android/build.gradle.kts (root) ----------
# Plugin lama (mis. file_picker 8) masih compileSdk 34, padahal dependensinya
# (flutter_plugin_android_lifecycle) mewajibkan >= 36. Paksa semua plugin ke 36.
# Blok harus di awal file: afterEvaluate didaftarkan sebelum evaluationDependsOn(":app").
_rp = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "android", "build.gradle.kts")
with open(_rp, encoding="utf-8") as _f:
    _r = _f.read()
# Lint rilis (lintVital) crash di dalam plugin: tidak perlu untuk build.
_r = """subprojects {
    tasks.matching { it.name.startsWith("lintVital") }.configureEach { enabled = false }
    afterEvaluate {
        if (name != "app") {
            extensions.findByName("android")?.withGroovyBuilder { "setCompileSdk"(36) }
        }
    }
}

""" + _r
with open(_rp, "w", encoding="utf-8") as _f:
    _f.write(_r)

print(s)
