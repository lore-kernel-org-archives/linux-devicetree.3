Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533922;
	b=QAdZpotZJOxGP6xAWZYXwFgrTHKp/WLTB9FAxpkezkOChMzKCI2aPh1iJ7/T3aWinJ32
	 bPsUo/5gTtsGcJb5en6DPw3tqWYxlvTmZ2SM9CjdWuW5ERloiSDTq909gWzyETXY56/KZ
	 kCVL5ZVegE0S7YmmFvx7T64KQRxdCSdleh7JM21UMqViyhQY2k9FSFBC4q3NWm2C+EpXK
	 VSaI76d3m4atdo/VC6+p61TW1y41wNOXWgiTfIC5WswM/T4Kar8AlCyOdQMEc8lIPGkBA
	 9Si0xGsNqmqGWhh58Wuplo64oxVX0o8Ccpi6W9fMuiGeUTOpFL69Biz3Lw8SFhByYKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9jRB07ojFA+UVoDWxdGJgB0vHQ2aQX9wH1bYT/5UxEo=;
	b=4VqX67+7eLZjzBGiJoZIRD556j0pdZBhvWcs+E9tUsVDbcu7OqrmPy+2GsFrTe2y+JE5
	 t9IyHZst3bnN4+9nKzoi2wAP9iqgBwgLW3mIz++hgY0jUjylqPFHa2EXGWEjlR8A5ISST
	 coR8UtBGV9RulaNuccJQxbrjP7uUpeychvb4+88X0nniD94+uhy46+f8gtJfoKgfV83c4
	 TuO+t5gdH6LOEKnjPAkwn/lVvEyhIvwBTcQd8oRKtJ1GK+7X3TdOjEXD5Mr0p0PLb3H9W
	 kc7OUBJzUL1X3dXarp/DD37VP7u3yhHdu2gehsvvJRlnhopt3cbgamW4qQWGVUX9Ilg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q/dWu7mH";
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBE9606A331
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DBE9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q/dWu7mH
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-720bbdbdbfbso760291eaf.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533921; x=1798138721; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jRB07ojFA+UVoDWxdGJgB0vHQ2aQX9wH1bYT/5UxEo=;
        b=Q/dWu7mHp1asUgVYJ1CjoG1N63qsoiA7aBfs7J3bir4dT0sECA5H7KQV4gey9jWNRb
         cDY8UQ2PU6+rZA6m+An2jgYMnqZIm8rKmgPdwBLELLXfAnmx9BPeZivuBaYd1bcgV8HZ
         tOOy/m3DAtEBgUj5Ety6JQV/quYXG/Ul9WXbK0TOCxnAE5yFKpzVJ8vpYIjg57lCwgZh
         aI+nMsBW659Vvng6zz8GMQ3HC/ahSGKxmqDQ4pUR6YK3HEQYnQbVKp+cSgLlNfx3InoV
         3I8/mg/YZN9ML/kGe8Gol6QL7z3OmzKzXD4HD+UFlV6kcBIV6rF1u/ygqDFE0L9MMF7O
         W40Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533921; x=1798138721;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9jRB07ojFA+UVoDWxdGJgB0vHQ2aQX9wH1bYT/5UxEo=;
        b=kF1FZMuW2H2ttny0qRsohv8MtFnrqR9rgrY1IkD7zIwtKRNDl5Q0DU94NlU781FFTW
         XweLJY5L8kerZNeofHcNreFyUjmVZ+OFGaaN2cwZkj0h7cJzkSRZ44Z2bDMUO2G/kWqU
         sbtC/+EXjOmLamBSsCY2epNJ62ca1dv/CFt9WjoRct5xjebpJPXUKYb6F3YkMggipfIf
         jLK5+/2fNNohjxdkBriPdvS3j/XDReAsC+NWA/VyBQGoJ+COoYeW784ZuIb3jPK4Rz9R
         W8PcuAOvyoTT4gNRMAGdHCqUFpML4lyM8g+meTK93yiAFSqv0cqmtHHOSoZE8/LEyz1u
         LNAA==
X-Forwarded-Encrypted: i=1; AL+hErH5Bctz+EqY+FBxxiA/37UrrZXsLLlhKQ0UBE6qUZ+1GVddDxO5nE4vQsNmsY5MN40l7mUXkVdUSpo3@vger.kernel.org
X-Gm-Message-State: AB4q+uFxn9SRDNgnHC0mgsWTCPP1waH+n2ItyGcR4E/aRvEH7PcrfeIC
	b1bxf7697q9/cNrPBS4KwUfe1t/oY/n7pDHUuaooQYJ2aZkui2EW4TGW
X-Gm-Gg: AZFdTZfiM/0x+dCqWYADxCBQwtsXOCISRFfSGlY1VraUAoH+a4bpw2JdcjMjzbZT6vl
	fa2eFlrdAToJPJtNyFaleylEh1guFPo7695ok2+8JADyLEFhqTNFbZ7x+8/+iVBMPBisFFcwENJ
	MvBmNVe7HkMcD4ibRntkNDJkvWSeRJH/LjSDVjSC5UOZCuxL/u1tk+JCxImDWu5OYIV3QJoDXgf
	YcwfnO6lzWFV/khr8EAw7Y6EZiR/wOHlGFyfR9uoeJ3W+8WBpKNoDv8I5CUVvpK5bdoAc4c9Pyz
	rz6MoM69F9gM6ZdNheFqlvr1XsijT9rMiMPEidynKaI1ZC42R6uD2eELa2LjAHRHCYHku9I1v/T
	4aV94WTOt8uHZL1qngw/1eVpOzzoi7f6owa6BhlcV+oWdCqxXkvtL9UhMprQKsfYZ56INtBOe8d
	T20cJ5ndZ6+GG2sLrlU06Gz55gCSFW2rXHNXHgQudHml4C2QGg8KjOWFdxmQdW2QSgcCXNZr83I
	PSmbNZCHivyNNh7VLMKrHcdWHPYek32nMF3aBn2SLhPpo7slEs89xplT+PgPy95OWrnKH86COla
	GC17iVXMJwFokJ6U19CGx8+vNWIbtX8q8lcxIh/h0SM/ed6NpqzgUl1+rsbEoMEOWQoK3zASkNw
	TJuetfTY5mh8d1S1hLY1O9dYIcaWpApI0+UcYjXhQdU84Vq699Vwf62BwSbNTz1pCQbNQwEvhMW
	JBKhQGnwOBtNcbq5vqZe1i+i/7ZJ0ozHogzA+htwVwcV+TzGEwFKS5DDFWtuot1/jLmrm6LAd6X
	70=
X-Received: by 2002:a05:6820:1393:b0:729:a3d3:96cf with SMTP id 006d021491bc7-729a3d39dbdmr3418eaf.62.1797533921187;
        Thu, 17 Dec 2026 10:58:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:32 -0700
Subject: [PATCH v15 01/12] serial: 8250_dw: select port setup through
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-1-61903c94db4a@gmail.com>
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
 drivers/tty/serial/8250/8250_dw.c | 46 +++++++++++++++++++++++++++++----------
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index e4c46d976d7c..eba531b84802 100644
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
 
@@ -622,7 +622,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_out = dw8250_serial_outq;
 		p->flags = UPF_SKIP_TEST | UPF_SHARE_IRQ | UPF_FIXED_TYPE;
 		p->type = PORT_OCTEON;
-		data->skip_autocfg = true;
 	}
 #endif
 
@@ -633,7 +632,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->type = PORT_16550A;
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = 32;
-		data->skip_autocfg = true;
 	}
 	if (quirks & DW_UART_QUIRK_SKIP_SET_RATE)
 		p->set_termios = dw8250_do_set_termios;
@@ -666,6 +664,33 @@ static void dw8250_shutdown(struct uart_port *port)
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
@@ -800,21 +825,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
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
@@ -897,6 +917,7 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
@@ -908,6 +929,7 @@ static const struct dw8250_platform_data dw8250_armada_38x_data = {
 static const struct dw8250_platform_data dw8250_mstar_msc313_data = {
 	.usr_reg = MSC313_UART_USR,
 	.quirks = DW_UART_QUIRK_MSTAR_MSC313 | DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_renesas_rzn1_data = {

-- 
2.53.0

