Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533934;
	b=4SWK6sIXMutDPb8WPXuNgML3H4BZ5inZcmgV93IdKZPAYkvrLGEVVaEhjLD+rI3+gUkn
	 o12A+6g5FGvoA4fkpysVJJpW69i0TWsd5YFdrxcQ/1V5gM3RJKUVHEf1MtmKOhxQqRA4K
	 eTyB5CUectk33AOFQ4LVG2ZSxaqSBLnX9ZFSMn5KQhfQ8frlGn9a0KwssJ4n+KGyNgG5x
	 f1XJW5S5dWvKuWlriwo2nE+neMwY1M8G1iUu8XcqfG2xxqctbVRP5k+eYsD9aPwgBF1AQ
	 C3NXbNNb0hVSleJ//bewgFWw+775Wj2J2faWFwLs62ok9ZzUnpz5f/PME9hXlYjm1YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kGLy5c8DT3F3eVuDTJoF5+B1mvaiHIUeQGCxmlQbLS0=;
	b=iMv5EKm6hpvth2X4gjNYCFWGhGdOho8Ujr/0ARA2oVYiuf/Wa+PsEcdwWgzEExTSYV22
	 C8oMj3PTMsCPlFKWY/6DuUm5xcaPbPPPyGA03y2uGZIKN2stcCrDtLPZJP/6043bMBWu4
	 cH1DaLnwwVJ5Jisbd22d/e09BrzSA09rG27G04vipOB1LULBzCjCGnCXfl13gh01Qy0Lc
	 lUgdFbi5+DLYRnqRgS3wEANgAu0TYP6olS9biB0e6FNb+ukdMbqGQVxAHoYc4zccBTP69
	 kSDRy4BIO+rdPyM3X17/k64w9dzZO4UzNbZdD4TivIPn2t4mGBCEL3XqgGdTOKCB9Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfS90OeU;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456B560A3830
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 456B560A3830
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfS90OeU
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-847ac7ccd85so902832a34.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533933; x=1798138733; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGLy5c8DT3F3eVuDTJoF5+B1mvaiHIUeQGCxmlQbLS0=;
        b=lfS90OeUrIwMqtxN/yUhOvGg6oTeLBRyz19ByME2w2MEWVbkR6SMwRzFV8Kv0we3nI
         DM8GfWcAOb4lQT9knaopIjMlRp7NqtBx6MnQ5sUpKex+sYq/Zip2csgEjw6xKiOO7kq3
         CwW60g7ImvFDXv1HTJ5ng5tUPOunYS6/+Vx1j5DxDsYYaXR2RuAMepVsciZbAOGHabor
         nx/hI1MzinjWd2NhkZMC/4mmPmLJhv+lVu+2CvWiYsM3bMP5c2B3r65iIw38sllDOYUs
         uRMBXYE/0yUfgAiBjtzWd4qj9Bkf5vwwkBil0p89bGvvjW9RypGlC8UZDlAO834cSPIa
         q8Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533933; x=1798138733;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kGLy5c8DT3F3eVuDTJoF5+B1mvaiHIUeQGCxmlQbLS0=;
        b=zxUNVeJqTfnWytHLQlYOU8ECCYeDxMEQ8y3L9k6qqojHLszd3gVB2cic1wqCazaGbH
         KHPOg/+lQTkCWu7z9DpfkCNVLhL5rAB4eY5T5ZYx9eslClXJAajEZwslIFOie+VBA45H
         vs4wpK6Pl0udRJtSxTRWUqs8kciHMJmS87YjZsk5WyuSIfweTfyqMEuTWwHa2Y+sKzHI
         UFzm/dmaXFhzkJgRFw8Rdb6sGXZtXqsYzAy0mORLiJEjd1TL/GCiQ3I04KvaPfdf9KPm
         Q7HQqhuASN5ca/FfCyLhU6GP2jN3y9LNz1kTqI9GyFXKWRnKVHJHQOJmWamTe+tVtl11
         tf1A==
X-Forwarded-Encrypted: i=1; AL+hErE7ApiDsgzW8y/k2Dthfvn9dgbg88ZOywIjATPbFAaATSjvCyBHhhnyzPCLL81egwkuaL4NQiZ46/l3@vger.kernel.org
X-Gm-Message-State: AB4q+uEVtawkmy7ab1E+IhIcP0YQNco3Gszs30PfzHev/R0tejiFj0zr
	8a76KPQ/ZTv9+h3avJRQ/k8J4p79D0rB8UpmTAKI8BseGxGVE9WMtcwM
X-Gm-Gg: AZFdTZexj6lWJAAOo6D70bWMoifpKz/a0GYEk9muBsdwIERQ1vwitHbItlcfWntTyhp
	3Wx2mPZ5rGoQu0g5lts9snYPsGshX4MOILaidZ9xRnN7XP4rIJC6DyWO/oaw4d3LYKs6NkjdNny
	T1A1YPwIDKnyF53+81M8oLCEnofLsyqIje4QTWEy15wkRNkWl1tQ97a/ncXzac1bFP0Pki27eqC
	LXGj3WGEFy2pBrt+SaNWeT65CmMM1x6CtQQQZNoCSOPHpiA49IvfACs0jDr60iutvkdWxBreliO
	RZK3kR1g8nAyOpoMXBflrR59lD+A3Jd7jcQA0klGzJd2VIeZo+/4h5WXxeqrN3xGFQZ5ksxGSWC
	toTGjk338uTbmu8g5xJ9Xja7riIyOB3QNRmQ0J9bgBWoXtBWJD7bwmQeRsTX90k9KaTPxX5NVWC
	TPXGt/TDVKbuiZf12SIaXDVy58m7y4E3M6jEQ1bGNBdAhAQvk36MpvhPyFAA0wUgkWDDNl/lE4z
	lHbxwwXoPMW/AW5uhWVhF3CepTlgEx69pLmQT0TZpZsxsKVExxPxp8iKRExRaZ+2Xipy5iXYTje
	w3l6P7/oRTScS/zZ/pkF2yXH6AoUfHPnVzViwoaMpqLEwVxyDoK1gCWQlUZduR4MPh0k+UzQ0XM
	kdf30G/rqKHOSLobEPDkVJssdTdv9EqIDMnSzkW71IuJWZW/J2zKj6Lf4uhWBFfPkQdV8gN+1Bb
	1lbkeI7hOsEtbyFs4BXSDVVfzTDAS2o8OCaS34ffo/hPUwSM1IIyfOfab+TNBxFge3r9R3I5Oj9
	4SX
X-Received: by 2002:a05:6830:91b:b0:862:e9e6:6297 with SMTP id 46e09a7af769-86630421af4mr2196251a34.18.1797533933256;
        Thu, 17 Dec 2026 10:58:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:43 -0700
Subject: [PATCH v15 12/12] serial: 8250_dw: configure RX trigger thresholds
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-12-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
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
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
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
index ac93e47f152c..0723f224aae6 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -702,6 +702,28 @@ static int dw8250_setup(struct uart_port *p)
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
@@ -982,8 +1004,9 @@ static const struct dw8250_platform_data dw8250_sunxi_fcc_data = {
 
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

