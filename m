Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237759;
	b=BfF6zOG19YkxzGnjoaj3yyxK9+g1S+WBGCK+gtcbN2V9Ls8QdnQyg3WgEGiz47CD65Xu
	 izuX2SHNzpPvApEy7Jk5A+XIIUhEtqbMNf/CiqhnbXAOlMDdZLQ/39ZyYSPNBeBwPrN1k
	 dGygg+cGl/d4IvUzy8KXZvYji00Nk2FBuDeAaNxXFcUkmOdAvzWfeiwMEegsWbaTqkiLd
	 r7T0yDeRdMZ234JH8FKY4KMS3wSFJxE44Qb5I8IZc8gbI4/xOHAUCI+AvX1JzndcHbaMX
	 2z0G0ymTNYuJekVwZa4XnVvYQWcwXA//fPzm89MwknZS/6cAFBWYClmtiIFBEcTRyOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UWIrL0xSooO4Jsx9c7+lipnZu4br4cokeu7xeAa6PLw=;
	b=S+pVG2XnVj/EBLV9J9dmpAGHYPuMT9pd8xlj6gA2HpaiGTY2C3AN0khE8VRjCI8jZaf5
	 Q3yb2FixalBhqb0YO07vKE1aYvRW6bXaSKCn9+G8yt6S9s/OSznQeGY22+GpGgeSsD5ha
	 MG3xfMC0zc4S1l8l6WTCqGmglFpzWsfAczKDhBoaSRd8N1YUT4KlwOlRObk5F8D/dhQrd
	 RbU38fyIYq84yW58i4+a6kPq7Zo/ApMp1P2s9dSwfLlNFedP73x0MSyGrWZG9j95bxYRc
	 tvPxdLgG1wvjaTeuTJT8uA99/OeDj4C7VpsME0vQS7v2ayltC4WFSFrbcvYciHSsoGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzhvVZSn;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F043606A688
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F043606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzhvVZSn
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-6e560e00a86so1501428eaf.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237758; x=1797842558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWIrL0xSooO4Jsx9c7+lipnZu4br4cokeu7xeAa6PLw=;
        b=dzhvVZSnGJ/DOge5AJ993rE4NbUZV/EG9LBmSl0qE78nCG1+aQ+Xq206U6D68RTHFW
         n4uEjg0RghO8vvTH/K+OfHMe6yv/WNONl8m4LrbZCfCPmG8V8IWPHphAcRurP+8ysTqg
         Ob8scTCtZDtFj/oRRP1t4Hde9sTYo1efS891yza6vgteMiPXAXGgSHHc+MNuvsr+KLNS
         R8PSAS7k7uliOOuUuglCjDycQDZ6uDCZ2DJnW0rIhZ+jHCGw2tblFVFFzdbSUA1jT2mH
         ckTAgyde1VO1KMvHaaI26w9ju91ZmNROUMH6ChB4tN6dsM+DaAz3G6kuvV2I09FiFqrB
         chHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237758; x=1797842558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWIrL0xSooO4Jsx9c7+lipnZu4br4cokeu7xeAa6PLw=;
        b=bKx4+5H0eDG2L/aPFQMKsQYpKhh0XOjp2RuEkQovI8gUjrWWnFm2w5CY4xsRxIf7X5
         VI8NIthuI3N3SPftdBEyQZ4GCtullqTHPSNa93A3eYlShNTvRKSLVa3/4xoBS7uKHCPW
         Mnr/xXFEDkN5wirNEsijDl5DizfLCAXWpyNbF7HbN+WrfkzHP8ihFLndhwsb47dkcuSB
         2ge0mWCcUe46LUQqDVnl8oeWZ29jRtFIHfv87ZD7bv7/C/6g7ZVYbP0eo55sAsaVwBWC
         h0sO1vEd+5juTmhw3qdMphLvPcVIJHZ/iP701TAOhZqyeCc40iSQ3vGI89mgW7+zdkLM
         EtwA==
X-Forwarded-Encrypted: i=1; AL+hErEncaQQbrDTcsw5TI0ZfPu/+5FmgT+DnTr9MUCuVC2KcjmnAn5keiOIBPi7DdBw898N505AtRCqwI96@vger.kernel.org
X-Gm-Message-State: APuU4Z8hU5WIFGeFkJQOwz2x/AEppvjpoIwbgo85qAB/hAh8zZcmTKdI
	sKPQtiFxF1bYJsOwfKpxX2lsu/OXjPDy8Bv+o9x5dvIjDaMHjRpUeVb1
X-Gm-Gg: AZFdTZfOHBwVrwdkkT4sJUd/elZaZYVhF4zVDZQUlChC2rDTbelBJSlA0O4zIF1Ni/8
	D8LoUurmvO1c1Rd6bdKw4VlkV8Je1qoEBpFBR2FFHPqAhSwfs5zPk32d90CdhIQk66MLk4GIUa9
	h0fBX/MmJEyoX+5x5cYh0nUZVcwgqR17TsylVbukLZaINSjVlhYzbr7S9tTXC7wWRpaVbTXH7K9
	GxwM8cCiOjOm5gJSsxTGeixZ6dCrhzexVgBxwJC5e90SjrkPcjB1b1siIhpqpIajuh7xTFRJhVH
	5dPp39vWVvIM+ymWZE0ZiHIqA4ekFhbfUiLLYJ+HWBqHcS+y+vGsEYtmmzMvO8LDcDBIqdpcvTV
	7aID12ePUGxkb1aTh3FPKokYLc2yFhlN166Rw2U0LnRl/LAH2966nd1eWEk4kNyJdQHbQnXsOR5
	vSOKx08x02jtoyfs/Oy3sX4dHNcgTb5ZCKj8t5SEXrCDDLsrCVGOmvpiwpcFMUeWsWeQmQzI5CP
	Bq+9XDeWC5+sQvZhetFC9tHeOk/yVG/T37EhYcLp6Es0mENAJofX6AqjiBiZF7dcJp87crQRovI
	Oa7stRho0xYTxcl84wMWCKgINMQCQtR82Q0d5/oNRB4vjFJh8K6zVlPBEO4AewDGRH83Of4MspF
	kLEeN+Pi+XSlZL//RUdCEvwG6Izr9TUAKXRKwg7hA+UeNyuJrrK9P8TWrKJEx1DM44pMGZmZ/mx
	O5XCZe0fI705XI0/XT5AE4lWD+CvdZfU8l7eghMvyuLz0Oc//gfzUVNF4dd7uRBB4v5ZGTw+ra0
	kUY
X-Received: by 2002:a05:6820:1521:b0:71b:187f:21c3 with SMTP id 006d021491bc7-71c5fbc93dfmr5803648eaf.42.1797237758200;
        Mon, 14 Dec 2026 00:42:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:26 -0700
Subject: [PATCH v13 11/12] serial: 8250_dw: discover Allwinner A523 FIFO
 depths through FCC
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-11-e5ffcdff34d8@gmail.com>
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

The A523 UART integration, also used by A527 and T527, has 64-byte FIFOs
on UART0 and 128-byte FIFOs on UART1 through UART7. Each controller reports
its TX/RX FIFO depth in bits 31:8 of the FIFO Clock Control register at
offset 0xf0. The field holds a byte count, not a logarithmic encoding.

Read this field in the sunxi setup callback when platform data does not
provide a fixed FIFO size. A fixed size takes precedence, so H616 retains
its 256-byte configuration without accessing FCC. The probe has already
enabled the clocks and deasserted reset before invoking the callback.
Leave the FIFO clock-control bits untouched.

Use the shared DesignWare trigger setup to validate the depth and build
the FIFO-relative threshold table. Invalid depths fail probe before
registration instead of producing zero or truncated thresholds. As on
H616, limit PIO transmit batches to 16 bytes when BUSY handling requires
draining TX with interrupts disabled.

Select this setup for the A523 compatible. Like H616, this integration
has Allwinner-specific debug-divisor and RS485 registers overlapping the
generic DesignWare feature probes. Use the common sunxi PIO setup,
BUSY-safe integer divisor programming and software RS485 handling. Keep
the APB clock gate enabled during termios updates with SKIP_SET_RATE.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 43d056349528..4cbcb58cda43 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -45,6 +45,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Quirks */
 #define DW_UART_QUIRK_OCTEON		BIT(0)
 #define DW_UART_QUIRK_ARMADA_38X	BIT(1)
@@ -64,6 +68,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -671,7 +676,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
 	p->type = PORT_16550A;
 	p->flags |= UPF_FIXED_TYPE;
-	p->fifosize = data->pdata->fifo_size;
+
+	/* Apply given FIFO size or try to autodetect it */
+	if (data->pdata->fifo_size) {
+		p->fifosize = data->pdata->fifo_size;
+	} else {
+		u32 fcc = dw8250_readl_ext(p, SUNXI_UART_FCC);
+
+		p->fifosize = FIELD_GET(SUNXI_UART_FCC_FIFO_DEPTH, fcc);
+	}
 
 	up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT | UART_CAP_AFE;
 
@@ -927,6 +940,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
 	.setup = dw8250_sunxi_setup,
 };
 
+static const struct dw8250_platform_data dw8250_a523_data = {
+	.usr_reg = DW_UART_USR,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -979,6 +998,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

