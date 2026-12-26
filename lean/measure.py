"""Optional per-module build measurements (Linux or macOS)."""
from pathlib import Path
import resource
import subprocess
import sys
import time

Path("build").mkdir(exist_ok=True)
start = time.monotonic()
result = subprocess.run(["sh", "one.sh", *sys.argv[1:]])
usage = resource.getrusage(resource.RUSAGE_CHILDREN)
rss = usage.ru_maxrss * (1 if sys.platform == "darwin" else 1024)
print("measured", *sys.argv[1:], "%.2fs wall, %.2fs CPU, %.1f MB RSS" %
      (time.monotonic() - start, usage.ru_utime + usage.ru_stime, rss / 1e6))
sys.exit(result.returncode)
