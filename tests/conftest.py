import pytest

from runner import create_database


@pytest.fixture
def db():
    connection = create_database()
    yield connection
    connection.close()
