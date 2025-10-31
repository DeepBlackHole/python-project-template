"""
Tests for the main module.
"""

import pytest
from project_name.main import greet


def test_greet_basic() -> None:
    """Test basic greeting functionality."""
    result = greet("Alice")
    assert result == "Hello, Alice!"


def test_greet_empty_string() -> None:
    """Test greeting with empty string."""
    result = greet("")
    assert result == "Hello, !"


def test_greet_special_characters() -> None:
    """Test greeting with special characters."""
    result = greet("User123!")
    assert result == "Hello, User123!!"


@pytest.mark.parametrize(
    "name,expected",
    [
        ("World", "Hello, World!"),
        ("Python", "Hello, Python!"),
        ("Test", "Hello, Test!"),
    ],
)
def test_greet_parametrized(name: str, expected: str) -> None:
    """Test greeting with multiple inputs using parametrize."""
    assert greet(name) == expected