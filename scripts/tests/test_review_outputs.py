"""Compile the public result contracts against the actual semantics modules."""

import re
import subprocess
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
CONTRACTS = ROOT / "tests/semantics/ReviewOutputs.lean"


IMPORT_RE = re.compile(r"^\s*(?:(?:public|private|meta)\s+)?import\s+(CnLaw\.[A-Za-z0-9_.]+)\s*(?:--.*)?$")


def parse_cnlaw_imports(text: str) -> list[str]:
    imports = []
    for line in text.splitlines():
        match = IMPORT_RE.match(line)
        if match:
            imports.append(match.group(1))
    return imports


class ReviewOutputTests(unittest.TestCase):
    def test_import_parser_handles_lean_import_variants(self):
        text = "import CnLaw.A -- trailing comment\n  public import CnLaw.B.C\nprivate import Other.D\n-- import CnLaw.No\n"
        self.assertEqual(parse_cnlaw_imports(text), ["CnLaw.A", "CnLaw.B.C"])

    def test_public_result_contracts(self):
        imports = parse_cnlaw_imports(CONTRACTS.read_text(encoding="utf-8"))
        self.assertTrue(imports)
        subprocess.run(["lake", "build", *imports], cwd=ROOT, check=True)
        subprocess.run(["lake", "env", "lean", str(CONTRACTS)], cwd=ROOT, check=True)
