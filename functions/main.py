import firebase_functions as functions
import firebase_admin
from firebase_admin import firestore

firebase_admin.initialize_app()

@functions.https.on_call()
def analyze_account_status(req: functions.https.CallableRequest) -> dict:
    """Analisa o status da conta baseado em métricas."""
    data = req.data
    followers = data.get('followers', 0)
    engagement = data.get('engagement', 0)  # Porcentagem
    posts_count = data.get('posts_count', 0)

    if followers < 100:
        status = 'nova'
    elif followers > 10000 and engagement < 5:
        status = 'flopada'
    else:
        status = 'antiga'

    return {'status': status}

@functions.https.on_call()
def cross_styles(req: functions.https.CallableRequest) -> dict:
    """Cruzamento de estilos."""
    data = req.data
    personal_style = data.get('personal_style', '')
    current_trend = data.get('current_trend', '')

    # Simples matching
    suggestions = {
        'gótico': {'dance_pop': 'Vídeos sombrios com música pop energética'},
        'minimalista': {'memes': 'Posts limpos com humor sutil'}
    }

    suggestion = suggestions.get(personal_style, {}).get(current_trend, 'Combinação neutra')
    return {'suggestion': suggestion}

@functions.https.on_call()
def calculate_peak_time(req: functions.https.CallableRequest) -> dict:
    """Calcula horário de pico baseado em volume."""
    # Simulação: em produção, usar APIs reais
    peak_hours = [18, 20, 22]  # Horários de pico simulados
    return {'peak_hours': peak_hours}

# Para Freemium: Verificar se é pro
@functions.https.on_call()
def check_pro_features(req: functions.https.CallableRequest) -> dict:
    uid = req.auth.uid
    db = firestore.client()
    user_doc = db.collection('users').document(uid).get()
    is_pro = user_doc.to_dict().get('is_pro', False)
    return {'is_pro': is_pro}