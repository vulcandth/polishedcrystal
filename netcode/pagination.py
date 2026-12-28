"""Page bounds for the community site and the cartridge."""

PAGE_SIZE = 12


def page_window(total: int, requested: str | int, size: int = PAGE_SIZE) -> tuple[int, int, int]:
    """Return the current page, page count and zero-based offset after a refresh."""
    try:
        page = int(requested)
    except ValueError:
        page = 1
    pages = max(1, (total + size - 1) // size)
    page = min(max(1, page), pages)
    return page, pages, (page - 1) * size
