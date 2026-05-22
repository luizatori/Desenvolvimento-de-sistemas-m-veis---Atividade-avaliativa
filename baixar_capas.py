import os
import requests

livros = {
    "malleus_maleficarum": "Malleus Maleficarum",
    "ars_notoria": "Ars Notoria",
    "compendio_alquimia": "Nicolas Flamel Alchemia",
    "livro_jurado_honorio": "The Sworn Book of Honorius",
    "picatrix": "Picatrix",
    "pseudomonarchia_daemonum": "Pseudomonarchia Daemonum",
    "grimorio_turiel": "The Secret Grimoire of Turiel",
    "tratado_pedra_filosofal": "Albertus Magnus",
    "liber_ignium": "Liber Ignium",
    "de_nigromancia": "De Nigromancia Roger Bacon",
    "flos_duellatorum": "Flos Duellatorum",
    "de_re_militari": "De Re Militari Vegetius",
    "livro_espada_longa": "Sigmund Ringeck Longsword",
    "tratado_combate_armaduras": "Hans Talhoffer",
    "codex_wallerstein": "Codex Wallerstein",
    "manuscrito_i33": "Royal Armouries Ms I.33",
    "ars_dimicatoria": "Ars Dimicatoria",
    "arte_guerra_cavalo": "Duarte I Portugal",
    "manual_arqueiro_elite": "Medieval Longbow",
    "estrategias_cerco_catapultas": "Medieval Siege Engines",
    "le_morte_darthur": "Le Morte d'Arthur",
    "divina_comedia": "The Divine Comedy Dante",
    "beowulf": "Beowulf",
    "cantar_de_roldao": "The Song of Roland",
    "parsifal_santo_graal": "Parzival Wolfram",
    "lancelot_cavaleiro_carreta": "Lancelot Chretien de Troyes",
    "livro_ordem_cavalaria": "Ramon Llull",
    "tristao_e_isolda": "Tristan and Iseult",
    "orlando_furioso": "Orlando Furioso",
    "cancao_dos_nibelungos": "Nibelungenlied",
    "historia_regum_britanniae": "Historia Regum Britanniae",
    "edda_em_prosa": "Prose Edda",
    "edda_em_verso": "Poetic Edda",
    "saga_ragnar_lodbrok": "Ragnar Lodbrok",
    "cronicas_froissart": "Froissart Chronicles",
    "sociedade_do_anel": "The Fellowship of the Ring",
    "as_duas_torres": "The Two Towers",
    "o_retorno_do_rei": "The Return of the King",
    "o_silmarillion": "The Silmarillion",
    "o_hobbit": "The Hobbit",
    "guerra_dos_tronos": "A Game of Thrones",
    "furia_dos_reis": "A Clash of Kings",
    "tormenta_de_espadas": "A Storm of Swords",
    "o_nome_do_vento": "The Name of the Wind",
    "o_temor_do_sabio": "The Wise Man's Fear"
}

destino = "assets/capas"
os.makedirs(destino, exist_ok=True)

print("⚔️ Iniciando coleta de capas reais na Open Library...")

for arquivo, termo in livros.items():
    print(f"Buscando: {termo}...")
    url_busca = f"https://openlibrary.org/search.json?title={requests.utils.quote(termo)}"
    try:
        response = requests.get(url_busca).json()
        if response.get('docs') and 'cover_i' in response['docs'][0]:
            cover_id = response['docs'][0]['cover_i']
            url_imagem = f"https://covers.openlibrary.org/b/id/{cover_id}-L.jpg"
            img_data = requests.get(url_imagem).content
            
            caminho_final = os.path.join(destino, f"{arquivo}.jpg")
            with open(caminho_final, 'wb') as handler:
                handler.write(img_data)
            print(f" Salvo: {arquivo}.jpg")
        else:
            url_fallback = "https://images.unsplash.com/photo-1544947950-fa07a98d237f?q=80&w=600&auto=format&fit=crop"
            img_data = requests.get(url_fallback).content
            with open(os.path.join(destino, f"{arquivo}.jpg"), 'wb') as handler:
                handler.write(img_data)
            print(f" Capa específica não encontrada. Aplicado fallback real para {arquivo}.jpg")
    except Exception as e:
        print(f" Erro ao baixar {termo}: {e}")

print(" Pasta 'assets/capas/' populada com sucesso!")