<img width="1622" height="1066" alt="image" src="https://github.com/user-attachments/assets/f2a4bdc2-0d58-4440-b931-2d45c21845ad" />


# 🛠️ DB CRM Clientes - DIO

Sistema de **CRM de Clientes** desenvolvido em **PostgreSQL** para controle de:
- Assinaturas
- Envio de mensagens
- Campanhas de marketing
- Histórico de interações
- Segmentação de clientes

---

## 📌 Estrutura do Banco de Dados

<details>
<summary>📂 Tabelas principais</summary>

- **cliente** → Cadastro de clientes (PF/PJ)  
- **fornecedor** → Cadastro de fornecedores  
- **produto** → Produtos vinculados a fornecedores  
- **estoque** → Controle de quantidade de produtos  
- **pedido** → Registro de pedidos realizados  
- **item_pedido** → Itens vinculados a cada pedido  
- **pagamento** → Formas de pagamento dos pedidos  
- **entrega** → Status e rastreio das entregas  
- **assinatura** → Controle de planos de assinatura  
- **mensagem** → Mensagens enviadas aos clientes  
- **campanha** → Campanhas de marketing  
- **historico_interacao** → Registro de interações dos clientes  
- **segmento_cliente** → Segmentação de clientes  
</details>

---

## 🚀 Como executar

```bash
# Criar o banco de dados
CREATE DATABASE crm_clientes;

# Executar os scripts de criação
psql -d crm_clientes -f create.sql

# Executar os scripts de inserção
psql -d crm_clientes -f insert.sql
