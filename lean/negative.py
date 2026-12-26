"""After a measured build, make sure the kernel rejects three damaged checks.

The fixtures live only in a temporary subdirectory of build/. The supplied
certificates and every module of the actual proof stay unchanged.
"""
from pathlib import Path
import os
import subprocess
import sys
from tempfile import TemporaryDirectory

os.chdir(Path(__file__).resolve().parent)
out = Path(os.environ.get("OUT", "build"))


def expect_failure(name, text):
    with TemporaryDirectory(dir="build", prefix="Probe") as d:
        module = Path(d) / name
        module.with_suffix(".lean").write_text(text)
        (out / d).mkdir(parents=True, exist_ok=True)
        run = subprocess.run([sys.executable, "measure.py", str(module)],
                             text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        if run.returncode == 0 or "tactic 'decide' proved that the proposition" not in run.stdout \
                or "is false" not in run.stdout:
            raise SystemExit(run.stdout)
        print(name, "rejected by kernel reduction")


for tab, limit, period in [("two", 16, 4), ("many", 8, 5)]:
    # At (EE) the sole route 200300 becomes 200200.
    expect_failure("Duplicate" + tab.title(), f"""import {tab.title()}
open Gray
def damaged : Table := fun k =>
  if k == tag 3 (.fork 0 .stop (some .stop)) then
    [(0,1,[[([false],0,0),([false],0,0)]])]
  else {tab} k

example : passes damaged {limit} true (actual {period} 1 false 2) = true := by decide +kernel
""")

# Testing the second C residue without a sign guard makes -1 a hit.
# The free B state has that loss on the all-ones path even after three steps.
text = Path("Tree.lean").read_text()
text = text[text.index("def mark"):text.index("def actual")]
text = text.replace("def mark", "def badMark").replace("(mark ", "(badMark ")
text = text.replace("tree ", "badTree ")
text = text.replace("!zero && pulse L (u-(L-1))", "!zero && (u == 0 || pulse L (u-(L-1)))")
expect_failure("NegativeClock", "import Two\nnamespace Gray\n" + text + """
example : (List.range 12).all (fun r =>
    passes two 16 true (badTree 4 6 r false (r+1) 0)) = true := by decide +kernel
end Gray
""")
