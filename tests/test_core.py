"""Tests for the openclaw.core module."""

from openclaw.core import __doc__ as core_doc


def test_core_module_importable():
    assert core_doc is not None
