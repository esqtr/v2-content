#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Basit Flask Web Uygulaması Örneği
Windows Server'da çalıştırmak için örnek
"""

from flask import Flask, render_template_string
import os
from datetime import datetime

app = Flask(__name__)

# Ana sayfa
@app.route('/')
def home():
    template = '''
    <!DOCTYPE html>
    <html>
    <head>
        <title>Python Web App - Windows Server</title>
        <meta charset="UTF-8">
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .container { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            h1 { color: #333; }
            .info { background: #e7f3ff; padding: 15px; border-radius: 5px; margin: 20px 0; }
        </style>
    </head>
    <body>
        <div class="container">
            <h1>🐍 Python Uygulaması Windows Server'da Çalışıyor!</h1>
            <div class="info">
                <p><strong>Sunucu Zamanı:</strong> {{ current_time }}</p>
                <p><strong>Python Sürümü:</strong> {{ python_version }}</p>
                <p><strong>İşletim Sistemi:</strong> {{ os_info }}</p>
            </div>
            <p>Bu uygulama başarıyla Windows Server'da çalışmaktadır.</p>
            <p><a href="/api/status">API Status Kontrolü</a></p>
        </div>
    </body>
    </html>
    '''
    
    import sys
    import platform
    
    return render_template_string(template, 
                                current_time=datetime.now().strftime("%Y-%m-%d %H:%M:%S"),
                                python_version=sys.version,
                                os_info=platform.platform())

# API endpoint
@app.route('/api/status')
def api_status():
    return {
        "status": "success",
        "message": "Python uygulaması Windows Server'da çalışıyor",
        "timestamp": datetime.now().isoformat(),
        "server_info": {
            "python_version": os.sys.version,
            "platform": os.name
        }
    }

if __name__ == '__main__':
    # Geliştirme ortamı için
    print("🚀 Python Web Uygulaması başlatılıyor...")
    print("📍 Tarayıcınızda http://localhost:5000 adresini açın")
    
    # Production için debug=False yapın
    app.run(
        host='0.0.0.0',  # Tüm IP'lerden erişim için
        port=5000,       # Port numarası
        debug=True       # Production'da False yapın
    )