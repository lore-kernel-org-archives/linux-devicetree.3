Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237749;
	b=q5aqduY4JcKQtrUQ2jYd1V/+un7BEdxGxm1mmJZXW2c8pbZEQfw9FgBSeQv4Cu/kNLBh
	 VLo6R0w4tAWlWRCv9UwnRQUBZ6H9u2Dl2YU7F6J5E8jJwJG2guAVbaA6SEM2mZRCle1Im
	 34+UzNNtEmhtJ7dTwPuvtDsqaZXPlxmuY2k2mnNSHK6wallDYR52omJEd3i/87T5XIgcw
	 oqyMlVPIoIxzGREYUYmnwkYzqANnYP95mFtdElLte+eIRgEd1IT4u9rpB1RGG6mWVW3tR
	 gIEcjSc3weyTVhsIDX7+QMqyKLP3uWh6UxBEkyeHlZSvPGY3ivY3gL3mUKy3nIfFOdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
	b=yUM3P7h2+grc/IUQJRkh9XJea45U8NqrxII8WXQe63HnpETE8d7uL+XKaLN5bmTjokje
	 JuFNJFs2PqGWnz0UbXsrQ+meGnlxwsY7Hxgr3hnEiEHFWU69Fv/hKVUyyktYGYCTrcYzH
	 M1Pw/p57xpMpToMzx9qkm4Cu34HdOcNTCim8zIp0HgWI8XXkNf/Ib9nsSg5xmOH+eV3jT
	 ZVUW2mCqeXipD87yRC3apFkxnW+oduurkQKj5+1a0OEFL4/p5iZC9xF/Kg5zTBVfefKQ9
	 cNEuJ6BHg9fzaKLhQvo3lC5x7sS3gOYY9NQHsG41fb68H1sRBDz7kzb3WyYb42M9lag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myVetdJu;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8403F606A698
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8403F606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myVetdJu
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4a85c656c58so1566896fac.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237747; x=1797842547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=myVetdJuX3m6tKo79qCTGwjkA7zGyRHau5471Degdg4VKCcb/eVPxGgteGgteiY35H
         ZQS6jNL7nKSzZkpzhNE+t8kGqrKIGJY15w+8cylRqCIH6GaHroxbh8/Gi1rTbgacwOXk
         uHRIKuzHqbJmpA5O45U1q5eNgJFC6LKwUB79GD5Ifv0yXD4WwJzW043LRru6Hr15+9EW
         9QMCvwLRX2TjagP6dJY6l1oRXwDVAhBSsijX0DegZoDKGBWb7AE8IqwkV0bYDqm1IjT6
         1xnWod43m1q8XlZuAcyO2Gn7kt1WHeVwBy2zq2XKjlHtqdqQUAxaPRI12yd7j+G7BnjE
         LuLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237747; x=1797842547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=pbfSMFVRBB91ShvPSi+pr+O+95TqQdrWgImEXvRfiHQ8uCgr18w5gNkByHVlDHMTmb
         M6cS5pvj5Z+lb82y2l7CC/9+DQ1BvbGFbirh9Z0fl3Q6U8La8QyHTOKz+8+1qgGgU503
         ipmue6zvu6Kji7HJUF42ajl13Wy4S1oEzyzeQb7CIXignO1Pw9SsQvbffdM6k7tuzIGh
         UyF9xm1+RjoHbwgUf1IhrPrDkR2LC9ZzfczR6kMGqdYpdyp9W3Y1dtqvBH8bpPlcYQPK
         6cddGtE/LjEyZ8p9XlPLwOkWviC/EenQ6k34JyzvA2/Hd+ksi7A9bx9vtrt5ob4NMY8c
         q1EQ==
X-Forwarded-Encrypted: i=1; AL+hErEP4vDlUFMCRRITE0phI5Monrld/dC6QXUoFBSFwBrWfV46YT+/sR1YxiHHwlVyq/8eJKu/L1llWmJ6@vger.kernel.org
X-Gm-Message-State: APuU4Z+JATpjIdet4vO23DHJs5TesL2+U4K6dxVRDjaa5YUekdP4ftER
	BhcW2b/wYS/GXSPeqxVKb+qcH78vp//5nGbYEIauidQPAXQKD05C9FY6
X-Gm-Gg: AZFdTZf79jdDuElk/Zq5r/Uq1YCWAf4Br1jxkIvXA8KNUfH2WpUMwq8hT9oamSoSRaI
	s1jQIyEyNqLTrG9zqtdk599fGiiFUYUfuX3pCDpTS2cB/lLS6mQeM5YkeMwxuvnTql4UCvpSQoW
	GrmTPDZAaGOjkRKCBAUmtlvQRY4forbsb5l1wUL8LJPXYALvScJVML6i3o0yPV1Qe9OFLCC/CJn
	/MIp/Z0hO+yVY+qF00v9WC20L+uiMxi7zY/OpP1hrrqmdtuZvziJWkJhG+vQ+I7mbRx9DD3cqgX
	r/OhXoH5o1FK5B663XdJw/YRLov67tFVCQgTHWSZjU2a0nkiLYxM7SQgw02fhPeceJrQ2J4mtXH
	cdMkpD/P7ytBXfz6ra/r0gZYx7CxqG4C+VeHvcYwqd9Hm6nBchULuMTquoHf/6WNqXK3wCstARk
	KHipv96rbGZC/C6qh2rvL90vBDWITGekfskR5wdhvviroYQPtUDKeZXLHyfSfgU7puUbLk9h+Qe
	dwqIqHtEya3Kq+kTLy7J1jpMzr1k5qDZlmLM/2OLjm1YOPcbOzp9pEfIhdNicIdXxWbqm/4KWfM
	hsOk1zG0rDZAO/1d92JZqkIf6CCaQ3rlVA+4oJZzTki+xmK024J2qlhvE0q9Cz0Rw9tfVs2oMWh
	oLHO6czvbnXW1iCB1Jdo0qKIB0QLS9OqiVZrCdB/ZfqNhhBs3GbMQc6z2DB7h7jCS1oybhV2dwC
	Z59j3GX2sP5K244wBzwEb4zp9JJiNu7cV7+6BvpAC2lcUvXDiBnLN5Qt6X1e+zAauSUvW/n5SGT
	Uai
X-Received: by 2002:a05:6820:1341:b0:716:c870:7eeb with SMTP id 006d021491bc7-71c5fcbf44dmr6496073eaf.82.1797237747468;
        Mon, 14 Dec 2026 00:42:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:18 -0700
Subject: [PATCH v13 03/12] serial: 8250_dw: select port setup through
 platform data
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-3-e5ffcdff34d8@gmail.com>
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

Select feature discovery and DMA attachment through a platform-data setup
callback. The generic callback probes the optional registers and attaches
DMA when a FIFO size is available. Integrations with a fixed configuration
can supply their own setup before the port is registered. Allow setup to
return an error so integrations can reject invalid configuration before
registration.

Replace skip_autocfg with the Octeon setup selection. Octeon is a 64-bit
platform and continues to skip optional-register probing while preserving
its existing conditional DMA attachment. Select the DMA setup helper
directly for this integration. Keep generic setup for devices without
matched platform data as well.

Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 44 +++++++++++++++++++++++++++++----------
 1 file changed, 33 insertions(+), 11 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 7d2920106f58..a20adb38e046 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -64,6 +64,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
 	unsigned int quirks;
+	int (*setup)(struct uart_port *p);
 };
 
 struct dw8250_data {
@@ -76,7 +77,6 @@ struct dw8250_data {
 	struct clk		*pclk;
 	struct reset_control	*rst;
 
-	unsigned int		skip_autocfg:1;
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
 
@@ -596,7 +596,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_out = dw8250_serial_outq;
 		p->flags = UPF_SKIP_TEST | UPF_SHARE_IRQ | UPF_FIXED_TYPE;
 		p->type = PORT_OCTEON;
-		data->skip_autocfg = true;
 	}
 #endif
 
@@ -631,6 +630,33 @@ static void dw8250_shutdown(struct uart_port *port)
 	d->no_int_count = 0;
 }
 
+static int dw8250_setup_dma(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+
+	/* DMA setup requires a FIFO */
+	if (!p->fifosize)
+		return 0;
+
+	data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
+	data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
+	up->dma = &data->data.dma;
+
+	return 0;
+}
+
+static int dw8250_setup(struct uart_port *p)
+{
+	int ret;
+
+	ret = dw8250_setup_port(p);
+	if (ret)
+		return ret;
+
+	return dw8250_setup_dma(p);
+}
+
 static int dw8250_probe(struct platform_device *pdev)
 {
 	struct uart_8250_port uart = {}, *up = &uart;
@@ -765,21 +791,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
-		err = dw8250_setup_port(p);
+	if (data->pdata && data->pdata->setup)
+		err = data->pdata->setup(p);
+	else
+		err = dw8250_setup(p);
 	if (err)
 		return err;
 
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
 
-	/* If we have a valid fifosize, try hooking up DMA */
-	if (p->fifosize) {
-		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
-		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
-		up->dma = &data->data.dma;
-	}
-
 	data->data.uport = serial8250_register_8250_port(up);
 	if (IS_ERR(data->data.uport))
 		return PTR_ERR(data->data.uport);
@@ -862,6 +883,7 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0

