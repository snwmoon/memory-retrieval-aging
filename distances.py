"""Place-level measures adapted from the project's cluster feature notebook."""

import numpy as np
import pandas as pd
from sklearn.metrics.pairwise import haversine_distances, manhattan_distances


def place_distances(coordinates, ratings):
    """Compare places within one person, keeping the original location index.

    Supply indexed data frames with latitude/longitude in degrees and numerical
    adjective ratings. Missing surveys remain missing for psychological distance.
    """
    if not coordinates.index.is_unique or not ratings.index.is_unique:
        raise ValueError("Expected one row per location.")
    points = coordinates[["lat", "lng"]].to_numpy(dtype=float)
    if len(points) < 2 or not np.isfinite(points).all():
        raise ValueError("At least two complete locations are required.")

    physical = haversine_distances(np.radians(points)) * 6371.0
    result = pd.DataFrame(index=coordinates.index)
    # Self-distances are zero and must not contribute to the denominator.
    result["loc_density_mean"] = physical.sum(axis=1) / (len(points) - 1)
    result["adj_density_CB_mean"] = np.nan
    complete = ratings.reindex(coordinates.index).dropna()
    if len(complete) >= 2:
        psychological = manhattan_distances(complete.to_numpy(dtype=float))
        result.loc[complete.index, "adj_density_CB_mean"] = (
            psychological.sum(axis=1) / (len(complete) - 1)
        )
    return result
