"""Tests of the configuration read from the environment."""

from app import create_app


def test_version_comes_from_environment(monkeypatch):
    monkeypatch.setenv("APP_VERSION", "1.2.3")
    client = create_app({"TESTING": True}).test_client()
    assert client.get("/health").get_json()["version"] == "1.2.3"
