# TP-29: Mise en place RabbitMQ via Docker

## Objectif
Mettre en place RabbitMQ via Docker (image management), puis manipuler l’interface web pour créer un exchange, une queue, effectuer un binding, publier un message et lire les messages depuis la queue.

## Prérequis
1. Docker installé.
2. Accès à Internet.
3. Navigateur web.

## Étape 1 — Identifier la bonne image Docker
- Image: `rabbitmq:3.12.9-management`

## Étape 2 — Télécharger l’image
```bash
docker pull rabbitmq:3.12.9-management
```

## Étape 3 — Lancer le conteneur
```bash
docker run -d --hostname rabbit --name rabbit-server -p 15672:15672 -p 5672:5672 rabbitmq:3.12.9-management
```
- Port 15672: Interface web.
- Port 5672: Broker AMQP.

## Étape 4 — Vérifier que le conteneur tourne
- Vérifier dans Docker Desktop que `rabbit-server` est "Running".

## Étape 5 — Accéder à l’interface web
- URL: [http://localhost:15672](http://localhost:15672)
- User: `guest`
- Pass: `guest`

## Étape 6 — Overview
- Observer les connexions et l'état du nœud.

## Étape 7 — Créer un Exchange : 2iteExchange
- Onglet: **Exchanges** -> **Add a new exchange**
- Name: `2iteExchange`
- Type: `direct`
- Durability: `Durable`
- Action: **Add exchange**

## Étape 8 — Inspecter l'exchange
- Cliquer sur `2iteExchange` dans la liste.

## Étape 9 — Créer une Queue : 2iteQueue
- Onglet: **Queues** -> **Add a new queue**
- Type: `Classic`
- Name: `2iteQueue`
- Durability: `Durable`
- Action: **Add queue**

## Étape 10 — Binding (Lier Exchange -> Queue)
1. Aller dans **Exchanges** -> `2iteExchange`.
2. Section **Bindings**.
3. **To queue**: `2iteQueue`.
4. **Routing key**: Laisser vide (ou définir une clé).
5. Action: **Bind**.

## Étape 11 — Publier un message
1. Dans l'Exchange `2iteExchange`.
2. Section **Publish message**.
3. **Routing key**: Identique à celle du binding (vide si vide).
4. **Payload**: "Hi I'm Oussama from RabbitMQ WebUI".
5. Action: **Publish message**.

## Étape 12 — Vérifier la réception
- Aller dans **Queues** -> `2iteQueue`.
- Vérifier **Ready** > 0.

## Étape 13 — Lire le message
1. Dans la Queue `2iteQueue`, section **Get messages**.
2. **Ack Mode**: `Nack message requeue true` (pour ne pas supprimer le message immédiatement).
3. Action: **Get Message(s)**.
4. Vérifier le payload.
