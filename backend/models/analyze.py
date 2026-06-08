from pydantic import BaseModel

class AnalyzeResponse(BaseModel):
    rom_size: int
    modified_bytes: int
    modified_regions: int
    sha256_original: str
    sha256_modified: str
    oem_preservation_percent: float
    status: str