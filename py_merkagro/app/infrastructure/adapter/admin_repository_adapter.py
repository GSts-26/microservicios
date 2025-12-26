from typing import List, Dict
import requests
from app.domain.repositories.admin_repository import AdminRepository
import os

JAVA_API_URL = os.getenv("JAVA_API_URL", "http://localhost:8080/api/v1")
API_KEY = "eb0f7f517071d71ae4f09b20fdbf66b821c9288831d3eab1ecefd51d58a3d3d4"
class AdminRepositoryAdapter(AdminRepository):
    def __init__(self):
        self.session = requests.Session()
        self.session.headers.update({
            "X-API-KEY": API_KEY,
            "Content-Type": "application/json"
        })

    def take_data(self, endpoint: str, page: int = 0, size: int = 10000):
        url = f"{JAVA_API_URL}/{endpoint}?page={page}&size={size}"
        response = self.session.get(url)

        try:
            response.raise_for_status()
            data = response.json()

            return data.get("content", [])

        except requests.RequestException as e:
            print(f"Error al consultar {url}: {e}")
            return []

    def get_all_users(self) -> List[Dict[str, any]]:
        return self.take_data("users/listar-usuarios")
        
    def get_all_association(self) -> List[Dict[str, any]]:
        return self.take_data("association/listar-asociaciones")
    
    def get_all_registration_request(self) -> List[Dict[str, any]]:
        return self.take_data("association/listar-documentos")