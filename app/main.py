from fastapi import FastAPI
from langchain_community.vectorstores import Chroma
from langchain_community.embeddings import HuggingFaceEmbeddings
from langchain_community.llms import Ollama
from langchain.chains import RetrievalQA

app = FastAPI()

embeddings = HuggingFaceEmbeddings()
vectordb = Chroma(
    collection_name="docs",
    embedding_function=embeddings,
    persist_directory="/data"
)

retriever = vectordb.as_retriever()
llm = Ollama(model="llama3")

qa = RetrievalQA.from_chain_type(
    llm=llm,
    retriever=retriever
)

@app.get("/ask")
def ask(q: str):
    return {"answer": qa.run(q)}

