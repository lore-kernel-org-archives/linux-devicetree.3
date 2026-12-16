Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391753;
	b=a1W+fCz6fkdYERHhG5tlNVA+35f1QHw3dF93TEbjzlIUpXQIG0yX/cReE1sex0mc2QQ6
	 bI+467G4lKTekgfmU7f0KLgr6T14KbOTV8SUu0Fr8iMerVMXmGqSYHSo4s88CG7qYFLN1
	 Xwl6nX/S8Cx10mioVmMihQY4CaMwQgFWcTEwR5sP3hhZIo1MsFRMsCcimD14OVAgHFkIk
	 KWCjYryOq8tFEX+KvVMXqD/xvgSPqz6LbJfcpkwv22qpmh98fYFc2W+yntxm198Lg4b0a
	 DLSHsebD5C1khMEZ8dguZ5KRNv8MlQ+wNDV7PzLJ4gemLkxykK/GA+ODh19PQ7SzTjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3WpaVeqh7lAhV1oZS1dJ5BnRfOC6ZYfMVXBIOfuC6mM=;
	b=uua0KmPo5KLxeSn9I517JXFISyVlmDzgtaDq+fVYaCwyQYFwx0BdYiAXYZz6GWDmcvOe
	 JMUpfWfA/fndNqFborNc8pSZ/j2fSwW/wDm6WU0vDMBpgx7lTgndG7mq/CxP1lhh7H/O9
	 T/NJ1n8mOgKckLIwbyCumPMF2VQMOzck9w9Qus8HszvnLgaaL2/YWn90GCVI88j2KMhr+
	 2ZowaL7o/9yIJp4A3LqwTx+/Cu5Fg2GvPpuGTYnVRJqg1Ef3dneLK/VGdlk7wrbnUBCkg
	 W8kD9NS0Wq0v4UYtdj/LYVfWjC7Ti2S0nDItDT07uq7oCbaoCVSQJm16ejnw1Jy0Syw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rs348Dct;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E29606A69E
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E29606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rs348Dct
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-864b9111becso857189a34.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391751; x=1797996551; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3WpaVeqh7lAhV1oZS1dJ5BnRfOC6ZYfMVXBIOfuC6mM=;
        b=rs348DctS5o4dIVkVoO6o0Ns/nn9hg1Z1muWM2D340ojH/l25J3YPs+iPtYJaC4bnr
         w1qPXt4JB9RwZDmmpwACodixO0AcoWGnW/yQXfQqOdJIlkkV45AqmvKVfLWr3b+UPeGr
         v/1Pl1vQeV49S9THyGv9IUtN0OuaGZAYv4AlDpJLXCu0aod796qQfm61fr0N3dAHewXT
         6PSJi7nR/zlG3AJQCp1SXjERIeFOok5TUfddjDUm9W2yL1gJdMLCUvznxMVXLHo0c5RO
         9FIQLpJVt7r2fXsK2Ui6S+IrTXbMSAAyTEaxnARw4sNivN8ZkFlS4o7ObElqs+tM7XiM
         VK6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391751; x=1797996551;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WpaVeqh7lAhV1oZS1dJ5BnRfOC6ZYfMVXBIOfuC6mM=;
        b=hpuAdlY6F35cAW5EKudGL4WfnWOyY8np4aw8kp7BFZWUSNod2XJXfAfbopLzXFntL6
         DVl0WyEhYhwE5bssXb9ElpkA5EaB2JdXKGIz+3RA/jeslWK50A6zTo0D+XP/T+CgzFNx
         loojNNW3v3yBg+ZLV2N5Psm2mW5f2Toi5Gi3KB/fl4+//RJqAPWaplPKBKahPydZsTli
         E2rsLMWY41pWlGtzeJAydmeIPw0Z9Sqf4PDOKwUlEcRL0IX5lptZs0oHY0RVsuU3X4tm
         BCUqysn5kwR/rMSlmHitsLUEh2m4PJL4DnwEoJQlxTAyIfQMqomJIH3svoCDLGEIqqTd
         m/kA==
X-Forwarded-Encrypted: i=1; AL+hErGiwjQchs6AU2hct/Lid6XNEpV1G9R4oZqcvnu/ixtZeHDtUWJLRKwAH7f8powMcNeeyDnQCOpOLfs5@vger.kernel.org
X-Gm-Message-State: AB4q+uHJPbwKMM+eFNEzxdr95viNC728e7VNud85nahXqr+JXgDZOMs3
	fSoDZ9K5JUiTVr1rCcLsUCCjvL/A5BR69Op1nSEraylglc1w2lOH/zlx
X-Gm-Gg: AZFdTZfjU5Nd/Q/um2h1KAfDo+FQPw49JDVdj55pryFHPq+17pmlH7404qTxrACcpr2
	az1eH5vr0eO5CavCcqZaii5IHZrHG5O3Gd51YCn9YxSZT/hDtUw2IlvWWw3zUmIp9hjCFbDye1k
	ezeWXLjjsBipw5iytMl2qmQSh+H63PfwDRx/LoBBJF8vyQiJlkNWpa7e8OsExyNcjs3K7ojJJa1
	1pkRDrMU/WMx/XecYz4LiiUR/tjZbbGbeBGwn4toeVEA2qjbkIZYVfnLQD/l9bYEAB0ZuLQRplx
	fa+8lUG1iWwzMCupcgF7/Gr6sp2WC404kjRH/75toh+4IS+IbnKbA3gnAaAUMPpDFBCJfGORKkk
	nUTbgguPMs+briPZfnGpOszptxU5LmItZ068wKdoFFLPooxupaFiSzOdjEVXv4Gvc8ny27xBny1
	oOA+Z4L9hhAz9Y7QHRjSi0SKUcdp16beROmCG3pifUahuFck208t47GegFSTrfLkW1ql0RiJLMF
	x8DRQDm0/a7rMpq7TJUkEe7tj+UqfStop9KVqN4Fe00ysGcgniS7TBy4dec+ntg/gRD6ivoc/x0
	gZMLbAlO3E+YcXljBc2iUXpsOPcL4uEq8olE3Pxh6aHJbYmbdAiPcxYieSdI9UK5LgWBLAwRjsj
	nGg6bZWjbrs7l0RVUmf898aBtGyOew2YXGl/QVaFEsheBLLV/S6aFH/YI018CMQ3wpSUPfTJkBc
	vUDfsxQwwHGekImsHvtdlO8nJWOra39VgYms9Un0mGhTsV6LJSd9t6FQqblOPwAyw14AZXc9P+Q
	3M+
X-Received: by 2002:a05:6830:3496:b0:863:161f:266b with SMTP id 46e09a7af769-866196a3a47mr1698409a34.6.1797391751501;
        Tue, 15 Dec 2026 19:29:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:01 -0700
Subject: [PATCH v14 04/13] serial: 8250_dw: select port setup through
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-4-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Select feature discovery and DMA attachment through a platform-data setup
callback. The generic callback probes the optional registers and attaches
DMA when a FIFO size is available. Integrations with a fixed configuration
can supply their own setup before the port is registered. Allow setup to
return an error so integrations can reject invalid configuration before
registration.

Select the DMA setup helper directly for Octeon and MStar MSC313.
Both skip optional-register probing and attach DMA only when a FIFO
size is available. Keep generic setup for devices without matched
platform data.

Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 48 ++++++++++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 13 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 06cb9dec0db6..581643698c89 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -71,6 +71,7 @@ struct dw8250_platform_data {
 	u8 ier_mask;
 	u32 cpr_value;
 	unsigned int quirks;
+	int (*setup)(struct uart_port *p);
 };
 
 struct dw8250_data {
@@ -83,7 +84,6 @@ struct dw8250_data {
 	struct clk		*pclk;
 	struct reset_control	*rst;
 
-	unsigned int		skip_autocfg:1;
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
 
@@ -655,7 +655,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_out = dw8250_serial_outq;
 		p->flags = UPF_SKIP_TEST | UPF_SHARE_IRQ | UPF_FIXED_TYPE;
 		p->type = PORT_OCTEON;
-		data->skip_autocfg = true;
 	}
 #endif
 
@@ -666,7 +665,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->type = PORT_16550A;
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = 32;
-		data->skip_autocfg = true;
 	}
 	if (quirks & DW_UART_QUIRK_SKIP_SET_RATE)
 		p->set_termios = dw8250_do_set_termios;
@@ -699,6 +697,34 @@ static void dw8250_shutdown(struct uart_port *port)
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
+	data->data.dma.pause_for_dlab = true;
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
@@ -833,22 +859,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
-		err = dw8250_setup_port(p);
+	if (data->pdata && data->pdata->setup)
+		err = data->pdata->setup(p);
+	else
+		err = dw8250_setup(p);
 	if (err)
 		return err;
 
 	/* Use the platform BUSY handling even when dwlib detected DLF. */
 	p->set_divisor = dw8250_set_divisor;
 
-	/* If we have a valid fifosize, try hooking up DMA */
-	if (p->fifosize) {
-		data->data.dma.pause_for_dlab = true;
-		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
-		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
-		up->dma = &data->data.dma;
-	}
-
 	data->data.uport = serial8250_register_8250_port(up);
 	if (IS_ERR(data->data.uport))
 		return PTR_ERR(data->data.uport);
@@ -931,6 +951,7 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
@@ -942,6 +963,7 @@ static const struct dw8250_platform_data dw8250_armada_38x_data = {
 static const struct dw8250_platform_data dw8250_mstar_msc313_data = {
 	.usr_reg = MSC313_UART_USR,
 	.quirks = DW_UART_QUIRK_MSTAR_MSC313 | DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_renesas_rzn1_data = {

-- 
2.53.0

