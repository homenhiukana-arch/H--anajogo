#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
MÉTODO 2: ANÁLISE DE CONFORMIDADE VIA HANDSHAKE COMPLETO (SSL/TLS)
Fins Didáticos - Estudo de Comportamento de Criptografia em Redes
"""

import socket
import ssl
import sys

def analisar_certificado_e_versao(ip, porta):
    print(f"[+] Iniciando Método 2: Handshake Real TLS com {ip}:{porta}")
    
    # 1. Cria o contexto de segurança utilizando os padrões do sistema operacional
    contexto = ssl.create_default_context()
    
    # Como o Zentyal do laboratório usa um certificado autoassinado (gerando aquele aviso no navegador),
    # configuramos o script para aceitar o certificado interno sem travar o teste.
    contexto.check_hostname = False
    contexto.verify_mode = ssl.CERT_NONE

    try:
        # 2. Abre o socket TCP padrão (nível de usuário comum)
        socket_puro = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        socket_puro.settimeout(4.0)
        
        # 3. Envolve o socket comum na camada de criptografia TLS real
        socket_criptografado = contexto.wrap_socket(socket_puro, server_hostname=ip)
        
        print("[*] Enviando Handshake completo padrão de mercado...")
        socket_criptografado.connect((ip, porta))
        
        # Se chegar aqui, o Zentyal aceitou o diálogo perfeitamente
        print("[+] Handshake SSL/TLS estabelecido com sucesso!")
        
        # 4. Extrai os metadados da cifra negociada com o servidor
        versao_negociada = socket_criptografado.version()
        cifra_utilizada = socket_criptografado.cipher()
        
        print("\n[*] --- DADOS EXTRAÍDOS PARA O RELATÓRIO DA AULA ---")
        print(f"    -> Versão do Protocolo Ativa: {versao_negociada}")
        print(f"    -> Cifra de Criptografia em uso: {cifra_utilizada[0]}")
        print(f"    -> Tamanho da Chave: {cifra_utilizada[2]} bits")
        
        socket_criptografado.close()
        
    except socket.timeout:
        print("[-] Conexão rejeitada por Tempo Limite (Timeout).")
    except Exception as e:
        print(f"[-] O servidor recusou a conexão ou ocorreu um erro: {e}")

if __name__ == "__main__":
    analisar_certificado_e_versao("10.10.0.7", 8443)
