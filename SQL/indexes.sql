CREATE INDEX idx_reservas_periodo
ON reservas(data_checkin, data_checkout);

CREATE INDEX idx_pagamentos_data
ON pagamentos(data_pagamento);

CREATE INDEX idx_hospedagem_servico
ON hospedagem_servicos(id_servico);
