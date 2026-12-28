"""Common bounds for the two live lists on the community site."""

PAGE_SIZE = 12


def page_window(total: int, requested: str) -> tuple[int, int, int]:
    """Return the current page, page count and zero-based offset after a refresh."""
    try:
        page = int(requested)
    except ValueError:
        page = 1
    pages = max(1, (total + PAGE_SIZE - 1) // PAGE_SIZE)
    page = min(max(1, page), pages)
    return page, pages, (page - 1) * PAGE_SIZE
