from langchain_community.vectorstores import Chroma
from langchain_community.embeddings import HuggingFaceEmbeddings
from langchain.schema import Document

docs = [
    Document(page_content="Kubernetes is a container orchestration system."),
    Document(page_content="Terraform is infrastructure as code tool."),
    Document(page_content="RAG improves LLM accuracy using external knowledge.")
]

embeddings = HuggingFaceEmbeddings()
db = Chroma(
    collection_name="docs",
    embedding_function=embeddings,
    persist_directory="/data"
)

db.add_documents(docs)
db.persist()
print("Documents ingested successfully")

