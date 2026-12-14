Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237760;
	b=HPwCZ5BWtFgN0cLYk+XlyYirfpN/Nv6Dj4U7nztAsvsVl/gK2O55QitELy5/yMmjVNXO
	 FODPfGrmU64Ti9NLaltlUBtnsl/UN43Ml4DLFnG72AFDx/aIUGODg3bkj2n+xgGNzZurS
	 QUfESyFWp0MjJMaitVk6yViJ0X3bgHRbGRdMORGuNEdE06fvFYQq96CjR1w9jVf8KIjM9
	 ISzXGFQKk0FzWYvVoUdp5uyU00kVpfUErkOCDUS9wVNbQ1gvqGTn3c/mato/HaAUUOrd+
	 pmNhxp0KPImb4JoPkt6Evy8YIg/pLRuZivR5GVtOILUzaBRb50X+L0phhcSeJk2vkQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yxai/9fe/MqKas366O2X7q13J+ej6sl5CPG1CLyv7wE=;
	b=33LAIBrS9qYLp7f7Fs7KDjeWdwUdwDGruzEkopSZTqNfudgy4CqFm3UL61M45JrAx//A
	 dGoHbzPfLtWe4Nrhj1ezsGUZ/JLrGqtOG2LvbgC0v1W0H1u9OYEVtuUSN57Xz7s+CUj2Q
	 6oU241bUB7vWuz6PcLrzBpom8qs1kyxhA5TuOgJlkFKY4WVMYQ7X1l3yGgTryRGBoMn4e
	 5NiA4RxdOrJV5kyuJ62N5i4A7L5M19XuiHUaIik5dn6FoWMypoxs+FugE2JcN8f+0yEMF
	 rL92I2X4b2+wMoIOhJQSudKdcBR2GRxgIqat4ccz7KvfUnIJfg++BCi4xDl2tTMly9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+V6Uma7;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755ED606A68C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 755ED606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+V6Uma7
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71b45386310so1720851eaf.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237759; x=1797842559; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yxai/9fe/MqKas366O2X7q13J+ej6sl5CPG1CLyv7wE=;
        b=Y+V6Uma7yFrq5mwaEqm1rIdJwOvb6QMJRxrBFLib//IIh8P9XP/PWyBqZcQ0eMasrE
         XTQ6NRIlzTt0FjPNGBWTci0YVYy9JphRmo1nyLUxqLOA/EufS8RhZaLBSsXOdKWmBFJw
         NwXPmTSNSecfwDFu7AGGnUIRPOz+YubJNsHJrDiIbw2rKvpX5upFwwRAVU+6/gBEvrA8
         8MFe7cxeqaP1miNQKVvTLdj2YkJtaL63Pn1cXuZA43/XUKZsCRYKG8HNJVZeG1nBqQcu
         Q3N+4sWsY8bXozgaSle6npGmaAuLfUpx11cYlqoI8TEI5aSn9nEfRjDDGeIy1ll4olhX
         gbNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237759; x=1797842559;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yxai/9fe/MqKas366O2X7q13J+ej6sl5CPG1CLyv7wE=;
        b=iQPA5wVe+uSaJKFBOEs2TROLhfCDAeezQlFrJ3o9iLuMMfUCjXIVij1Kqgz4onR9ez
         dFdM6N2x9kI4LKezRmqVNVcsbXogZWyfwXhNWYjuA8iVPkuWgsKzFBtwnhFPlQCAHpnl
         wMnNkOOgcAPQRbCrQ0p8IV4EaJUqaDKtGegeId3mL2AlNT2VqvNevlltotcDt2uJAEUb
         K8+6S5ARClz8yeUSXNC1yoviiSI9VbW0xBpJs7qQJZJ9nZpQEYnrTOm3nquZGdRuL9Tk
         0hTGKxYaY/9ZngojY4Q/ROii38xxCpTooX3Q/De1UMzcu6t9wqHXaGUyfN0tODlQ8AfM
         4IyQ==
X-Forwarded-Encrypted: i=1; AL+hErEetYd6hHK05OsuLBFCqNr5BYi9WOTd5Q+iz/bceqanNdN9D3DfE9SWE5/VyNky7SuEN0c2b6MoB7I7@vger.kernel.org
X-Gm-Message-State: APuU4Z8MDTcJeX2xOVzw1XYBnLhvdpIV8MyPhZqELBJGrJk5GV0WBHVm
	0woRgIl7z4L1Ko7Yi0C7MFyK2fRB+zNVu3k7etpvgeArlvqhru42N5eR
X-Gm-Gg: AZFdTZfhMmss2gRWTyglIafnCpvKDkVmzMSn8YfyObFJD5PGk9DNuYAJqoDd+Or6mpK
	pQ8zjZ1pQRH7NtUbepyTPPTcwUJNpSIWjfjBEqr2jsk5mHmRui8cKKQ9AreEA5u6Q37XbeWfIST
	Jasp+8usc8R4eGS4j3kd+uClQaZ1gmh+x5OLPvVPKGHKTPRThnOWWeN3ecvdADJF0jTSyT07q0P
	tZ7ss+2yDjJKZFFBwMarA11FbtPnhHdfFsT2ghBVX49lCQuy0X5j0zbuj+B4SpFzBnJePf0aeoQ
	LhkTgx1/5DokvTBYes3EZmO978BIZbkBF1KRSE47AQvrVCJgSZp3opxcFV2JkbreraMtXYVqRyM
	jARH0jLE61jNUzviaBDMarpKmNvA/RwkvVOQZRk6f5bA6QF7wGf+aNeOC9uTUo827Sc59VxaIQT
	svQceLlWKfpv+NETg/sLt1KPQ7EuUdQnlHWCbzBPR9DcQnsjnNtY/Ys5mv+wOkXQkWghC3W9Eq7
	hx5yTFCauWeySHivoQ1K3A34wgx9lP90iRKG9nWgXqWYLGHCpJPoxUiOxiV5NNRUdT02QBc2cBX
	HLUaprSAzbP2o08m0vvdkto9p3p3fop5gd/jQrtO8p9t6b4IzNad1h8NFPjVTWSh1hRNDefxYXs
	XiknNSA3xXBXll9x77S8W2/isnA/hUZ4NsmA9izr+r+bStx7LudN1YBerf3wtEraNqB0WXROU1l
	14FU0bHSa0qQdwpbv9TixKX250tgJk5JH13ehLsBmqvwlMESN/Ho4A6ikZ8tupO5+zX83PF57NU
	pme
X-Received: by 2002:a05:6820:290f:b0:71b:8238:4e19 with SMTP id 006d021491bc7-71c621f19fdmr5813679eaf.5.1797237759580;
        Mon, 14 Dec 2026 00:42:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:27 -0700
Subject: [PATCH v13 12/12] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-12-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Firmware can supply a depth for which a trigger would be zero or too
large for the table. Keep accepting such ports as before and skip the
optional trigger controls rather than failing UART registration.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 4cbcb58cda43..88812607ce0d 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -668,6 +668,28 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_octeon_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	int ret;
+
+	/* Preserve DMA selection before supplying the fixed FIFO depth */
+	ret = dw8250_setup_dma(p);
+	if (ret)
+		return ret;
+
+	p->fifosize = p->fifosize ?: data->pdata->fifo_size;
+
+	/* Keep the port usable even if its firmware depth precludes rx_trig_bytes. */
+	ret = dw8250_setup_rxtrig(p);
+	if (ret == -EINVAL) {
+		dev_warn(p->dev, "Skipping RX triggers for FIFO size %u\n", p->fifosize);
+		return 0;
+	}
+
+	return ret;
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -948,8 +970,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
+	.fifo_size = 64,
 	.quirks = DW_UART_QUIRK_OCTEON,
-	.setup = dw8250_setup_dma,
+	.setup = dw8250_octeon_setup,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0

