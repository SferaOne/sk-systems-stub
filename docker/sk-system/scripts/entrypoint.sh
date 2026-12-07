#!/bin/bash
set -e

cd /app/
exec java -jar ./customer-profile-service/app.jar & PID_A=$!
exec java -jar ./inshurance-object-service/app.jar & PID_B=$!
exec java -jar ./policy-draft-service/app.jar & PID_C=$!
exec java -jar ./policy-projector-service/app.jar & PID_D=$!
exec java -jar ./policy-writer-service/app.jar & PID_E=$!
exec java -jar ./print-docx-service/app.jar & PID_F=$!
exec java -jar ./print-xlsx-service/app.jar & PID_G=$!
exec java -jar ./file-storage/app.jar & PID_K=$!

exec java -jar ./payment-gateway/app.jar & PID_L=$!
exec java -jar ./payment-intake/app.jar & PID_M=$!
exec java -jar ./refund-stub/app.jar & PID_N=$!
exec java -jar ./settlement-obligations/app.jar & PID_O=$!

#exec ./go-docx-converter/app & PID_P=$!


trap 'kill -TERM $PID_A $PID_B $PID_C $PID_D $PID_E $PID_F $PID_G $PID_K 2>/dev/null' SIGTERM SIGINT

wait -n $PID_A $PID_B $PID_C $PID_D $PID_E $PID_F $PID_G $PID_K $PID_L $PID_M $PID_N $PID_O
EXIT_CODE=$?

# Если один сервис умер — останавливаем остальные.
kill -TERM $PID_A $PID_B $PID_C $PID_D $PID_E $PID_F $PID_G $PID_K $PID_L $PID_M $PID_N $PID_O 2>/dev/null || true
wait || true

exit $EXIT_CODE