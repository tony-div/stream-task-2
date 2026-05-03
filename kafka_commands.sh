#!/bin/bash

BROKER="localhost:9092"
CONTAINER="kafka"

run_cmd() {
    echo "========================================"
    echo "COMMAND: $@"
    echo "========================================"
    "$@"
    echo ""
}

echo "Running Kafka commands inside Docker container: $CONTAINER"
echo ""

run_cmd docker exec "$CONTAINER" kafka-topics --create --topic order --partitions 6 --replication-factor 1 --bootstrap-server "$BROKER"

run_cmd docker exec "$CONTAINER" kafka-topics --create --topic payment --partitions 2 --replication-factor 1 --bootstrap-server "$BROKER"

run_cmd docker exec "$CONTAINER" kafka-topics --alter --topic payment --partitions 4 --bootstrap-server "$BROKER"

run_cmd docker exec "$CONTAINER" kafka-topics --delete --topic order --bootstrap-server "$BROKER"

run_cmd docker exec "$CONTAINER" kafka-topics --create --topic order --partitions 4 --replication-factor 1 --bootstrap-server "$BROKER"

run_cmd docker exec "$CONTAINER" kafka-topics --describe --bootstrap-server "$BROKER"
