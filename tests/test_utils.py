"""Tests for the openclaw.utils module."""

from openclaw.utils import __doc__ as utils_doc


def test_utils_module_importable():
    assert utils_doc is not None
