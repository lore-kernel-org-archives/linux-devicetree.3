Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012842;
	b=IZlh3jwgTko0DE2mVn8VIKu7ZfiK3xnMQm3HnJrMMNkTJiw3OTfR3ALHlernOTnEgvR9
	 4TqajnHN+SfXnP7aaMWUh981/LfuFj/93kjC1EJ/h0Hw2J0Tqk+FwGVHmbV+hGKLgC0n0
	 rhqEGlfn7oocSXNROBZJObZa3DjpKREoyWK9m3thRKHoKAsT/cei74Vu3yS5Nzhw2wkaK
	 6yi/wcrqRxfL6s/8mPhjaCRBXrDYgz/SGeQ+bftppSrvCNMNuhbv0ZCNrGQA8+cCWNumx
	 LUlIKGeGQpgsTwsDwIOflnKK5dEM7fWB7dm1wnPbXjexyfqZfpXXvHOP1jgdHnBU7cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
	b=hMIQl/8U+8oMwu/+PAnMhro68GjpJvw5PjT7pD/Z60ysMv3HXcJ6+emRshFQbpljD2R9
	 EmODnnrdcFVB5Z5OM/Pv77hWTiMR6KDiUAHOFNdOtIXbhObZF7+hwkIr1XklJ72xqjhvf
	 RoeYH8NS3RvLCyPxEMVllVDFmzIpukGCjS3hqFZ567HMD0U6zl2+Gj6duf5CuyaHZjeJ9
	 kjaBPoOI5BsO1q/+OcoeALbX9vFj6FCUblXfbK0qE0//ED8S8xOwJch0Q23MBCtvQBWbt
	 9gIxiQY+6sjG8XdcNLQ3nzk1YuFIFCldDXgFzKhGNOzeEhEDIuiCstJQE2YY88Tkaxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcVN+5+z;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F30606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 18:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcVN+5+z
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8633b750a19so713270a34.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012841; x=1797617641; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=pcVN+5+zC5OwD05X6IuclzJ+CN+34Yaq/TtxELa37ptKNz+vH+ltYYu811C8FOPVsv
         CwaEHIyI6YWkDeRxquCh3O4TZ/juVnvbxa1wG5CFnrT94gYHGkmwzm1BNeHuXSk9Yei1
         6wbL+n2V17p7gGk5qfhlqCsxIXX26xz2rRC0/yhOFPXEp+uH66b/YW4+VJL0omMbbQ9M
         eb3xAr+2c6mKDyTe9wYqfc7JOXn9evB2lYe+XYn+iExDTn3Pk6mXDuZLaIgC4xGvR5PP
         b/SOJDk9qXCqqh8TFMWW2F1E7bMCQkEHuHkIUMKWXUpmYotwnHFc4vADK0n4VcK6iquh
         4b+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012841; x=1797617641;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=ziHhqpyWj9UHZupw95TVyXq+6Hv5veUzsLoLQxcwPgCoEsfgHbh5SabZCTyLE8IRCn
         /uwAt1NH557y8kAZKZApO1+iJvZRstZNFil5fdSRz1ZeY3UZ2IbGpx+IZMvc+HAjF0vZ
         aEOgLxhGBxDJ4gMHQRyRlpLGSMopnAq5cVx3lr6K6wX0PXT6znufbBp+KzFpOrfSO7Mc
         zxqCemi7DP5on/L8qjdyQRJEcaw5YneDfyJtsJXushLgTWaNMeXnW7SLoNC0/+DHxr2N
         CpL9zepH/GF+6GiDIMOv0L1aWKWo0wioar5UAqj9MzkRPn1SYH/Frlj+85N0ajz7Wv+i
         IqJQ==
X-Forwarded-Encrypted: i=1; AL+hErGDFBtjXBtaZYzm2xl3Ps6JTpSJEgBk6ldCjQAkaT9J6GfTf1aVW8Bq6fbx3K45otLtF9MKN6+l09fl@vger.kernel.org
X-Gm-Message-State: APuU4Z/TTXrWdPMj+lIwYv7H5eikQcrZN+yYb1/X+3J5FOZIjwpjdkdE
	K72qkDhYQJViUYn3coyr7TNjLcBLZPk7Idgnll3ho7qzXF+AJyC0h0yJ
X-Gm-Gg: AZFdTZcc7frYLUAOJb/XmuuZZQ55d6+TvFYVSzljYnpi4OAmwmhSCOv+etVRWFEByf6
	BgwWkZNxnB2f8aneUKSdzSOO4TAXozexkSWcAolmhGLHobUPL85JKAfhfdiky9uR5bXr652Dgrj
	qfuFJtdb76/MDyEJwY+4Z2MJlNWGHyxSPu8OwGYyjCRbpCcWvwExcMv/JmsQKP/5AOXmQ80C9jC
	jmFLdfjuuLbFcFPeUV1dPl01zW/1jmy0JpsWZ+wYGJABE6W+5CMER0bKjS/afIjRIdfqktqA9SJ
	yk8KR/Xy0NHvC1JMdGrpG+xu9lw/sTttvfwA0qZy0WUZa94ZrXZ+A+81uVNEr42EthXbgr4SSKs
	CX5Xk+OAUNDMURnn/M/aeo5yu1WKsvp9jdM164JasOWgsaE5TAUWbBnCPa783A1tMALReePFQA/
	s/XCG1HYmlO8x/LAmYZi9p8sF+4kMfmdYSlVUNMQYmNE9OlMm4A3EET9gQV+gQV3pKpS7aLwAVY
	3sonexmT4SOBqEquVTWh5MLVFNxwJWfZJs3ncLkZp+vJlN+Vkix6umj00oDXeUAfTyTrWM2Gt+W
	41nwOBCSh7tkpa7jvpCUrTXkglZ5tNr82F8wOsHmz6hiKwDthsZ6i655FI/ehRtsV/XiPLdJLCV
	y4wsTGzED8obADGoF8SxKaaXxkEsKAPGbMdosGLwvYqhZ0z/XUHdtxsaeVcohjSuggWplxv9ZWv
	FwRkIPpvltxdavyVEPVGR+tI132VvC3XDnnn6Ksq+rEuD9FWsfucyUU4WiEGeEldL5nFaxTpJX8
	J0=
X-Received: by 2002:a05:6830:2e01:b0:862:c4ae:7ff8 with SMTP id 46e09a7af769-8645bf214b1mr3538228a34.7.1797012840746;
        Fri, 11 Dec 2026 10:14:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.13.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:52 -0700
Subject: [PATCH v12 01/11] serial: 8250_dw: allow port setup to report
 errors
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-1-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Return a status from dw8250_setup_port() and propagate failures through
the DW and LPSS probe paths before registering the UART. Use the existing
LPSS cleanup path to release board resources and IRQ vectors on failure.

Keep the current setup behavior by returning zero on both successful
paths. This separates error propagation from the configuration validation
that will use it.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 4 +++-
 drivers/tty/serial/8250/8250_dwlib.c | 6 ++++--
 drivers/tty/serial/8250/8250_dwlib.h | 2 +-
 drivers/tty/serial/8250/8250_lpss.c  | 4 +++-
 4 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index e9bb1df45e33..7d2920106f58 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -766,7 +766,9 @@ static int dw8250_probe(struct platform_device *pdev)
 	dw8250_setup_dma_filter(p, data);
 
 	if (!data->skip_autocfg)
-		dw8250_setup_port(p);
+		err = dw8250_setup_port(p);
+	if (err)
+		return err;
 
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 91b3607b64e6..4a06dec6e263 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -208,7 +208,7 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
-void dw8250_setup_port(struct uart_port *p)
+int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
@@ -250,7 +250,7 @@ void dw8250_setup_port(struct uart_port *p)
 		dev_dbg(p->dev, "CPR is not available, using 0x%08x instead\n", reg);
 	}
 	if (!reg)
-		return;
+		return 0;
 
 	/* Select the type based on FIFO */
 	if (reg & DW_UART_CPR_FIFO_MODE) {
@@ -270,5 +270,7 @@ void dw8250_setup_port(struct uart_port *p)
 		pd->srbr = DW_UART_SRBR_0;
 	else
 		pd->srbr = UART_RX;
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(dw8250_setup_port);
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 7191cabfb086..4d32651956ab 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -100,7 +100,7 @@ struct dw8250_port_data {
 unsigned int dw8250_get_divisor_dlf(struct uart_port *p, unsigned int baud, unsigned int *frac);
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
-void dw8250_setup_port(struct uart_port *p);
+int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)
 {
diff --git a/drivers/tty/serial/8250/8250_lpss.c b/drivers/tty/serial/8250/8250_lpss.c
index fc9ac24340e6..db8b685b77db 100644
--- a/drivers/tty/serial/8250/8250_lpss.c
+++ b/drivers/tty/serial/8250/8250_lpss.c
@@ -353,7 +353,9 @@ static int lpss8250_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (ret)
 		return ret;
 
-	dw8250_setup_port(&uart.port);
+	ret = dw8250_setup_port(&uart.port);
+	if (ret)
+		goto err_exit;
 
 	ret = lpss8250_dma_setup(lpss, &uart);
 	if (ret)

-- 
2.53.0

