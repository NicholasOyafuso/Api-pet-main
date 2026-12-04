
from fastapi import FastAPI, HTTPException, Path
from database import executar_sql

app = FastAPI(
    title="API de Pets e Tutores",
    version="1.0.0"
)



@app.get("/tutores")
def listar_tutores():

    sql = "SELECT * FROM tutores"

    return executar_sql(sql)



@app.get("/pets")
def listar_pets():

    sql = "SELECT * FROM pets"

    return executar_sql(sql)



@app.get("/tutores/{tutor_id}")
def consultar_tutor(tutor_id: int = Path(gt=0)):

    sql = "SELECT * FROM tutores WHERE id = %s"

    tutor = executar_sql(sql, (tutor_id,))

    if not tutor:
        raise HTTPException(
            status_code=404,
            detail="Tutor não encontrado"
        )

    return tutor[0]



@app.get("/pets/{pet_id}")
def consultar_pet(pet_id: int = Path(gt=0)):

    sql = "SELECT * FROM pets WHERE id = %s"

    pet = executar_sql(sql, (pet_id,))

    if not pet:
        raise HTTPException(
            status_code=404,
            detail="Pet não encontrado"
        )

    return pet[0]



@app.delete("/pets/{pet_id}")
def excluir_pet(pet_id: int = Path(gt=0)):

    sql = "SELECT id FROM pets WHERE id = %s"

    pet = executar_sql(sql, (pet_id,))

    if not pet:
        raise HTTPException(
            status_code=404,
            detail="Pet não encontrado"
        )

    sql = "DELETE FROM pets WHERE id = %s"

    executar_sql(sql, (pet_id,))

    return {
        "mensagem": "Pet excluído com sucesso!"
    }



@app.delete("/tutores/{tutor_id}")
def excluir_tutor(tutor_id: int = Path(gt=0)):

    sql = "SELECT id FROM tutores WHERE id = %s"

    tutor = executar_sql(sql, (tutor_id,))

    if not tutor:
        raise HTTPException(
            status_code=404,
            detail="Tutor não encontrado"
        )

    sql = "DELETE FROM tutores WHERE id = %s"

    executar_sql(sql, (tutor_id,))

    return {
        "mensagem": "Tutor excluído com sucesso!"
    }
