#!/usr/bin/env bash
# =====================================================================================
# CAMPAGNA DI BENCHMARK CON CUTOFF 0.4
# =====================================================================================
#
# Identica alla campagna principale (run_campaign.sh): stessi 5 casi (opt, detP, detF,
# stoP, stoF), stesse istanze, 10 ripetizioni, k1 = k2 = 0.2, temperatura 0.5, stessi
# limiti di tempo. Cambia solo la frazione di archi tenuti: cutoff = 0.4.
#
# I risultati vanno in una cartella separata:
#     risultati_cutoff_0.4/benchmark/result_it.csv
#     risultati_cutoff_0.4/benchmark/result_intl.csv
#     risultati_cutoff_0.4/benchmark/campaign.log
#
# Va lanciato dalla ROOT del progetto. Uso:
#   ./run_campaign_cutoff_0.4.sh FILE_SEED [CARTELLA_ISTANZE]
#
# Si avvia in background come run_campaign.sh. Non parte se un'altra campagna
# (di qualsiasi cutoff) e' gia' in esecuzione.
# =====================================================================================

if [ -z "${BASH_VERSION:-}" ]; then
    exec bash "$0" "$@"
fi

export CAMPAIGN_CUTOFF="0.4"
export CAMPAIGN_WORKDIR="${CAMPAIGN_WORKDIR:-risultati_cutoff_0.4}"

exec bash "$(dirname "$0")/run_campaign.sh" "$@"
