Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012849;
	b=jYyVHMUWkTm7MYEPyZJr38NE7e2R8EB08tMsobEYKkg25BEvmrEaEwyn6AT3Hybz7Tlj
	 fEapf39b2DTpJaACyyshwIz62yDXLK60HMRlkAWPw1nTnjoUx3dfVPtYynpfnIMlMVMFw
	 rYXeDwu4LAbLzeDL9eET5Zn0CEN//Lf1tbYleTXVOnE9Hy09iK/PyqwxJFTzbljz1qg03
	 0jImx7bVVyUif2CLsIEQPyPxulM/inrDNQnDCMfCpyGtAvoR9/6NqCfjtoptWmdchgLdc
	 u33i7BWFNZK/zZ7vnZZUUWB4LAO4++rZGdKZORJTuZHr235ZePbyqeLx9eUvJZbBzhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
	b=XDj/5UqrGMCwKIrqPdLw03JM1KgSOdyW2tChqh7eTIDV2TT2xS4vMCJr2iGk2WVuXpLG
	 PzT9dzEswcp2M0ySsuagI1DRAo+C1mekHyv6WfAD+SNwbvoK/F/PSAySAl3SciAt8Oiw6
	 rckqY1sa0QZ1tHCa8RJgMoDX0vp+Mzxd+2q0Djem04KvHLtqgVCZr3dO5SrVhSW/TCEX2
	 sd4Eq1mHkRAI5OvGwxm9d3Jx0iVL33fUvz4k2pv3m4+YUUfZKnj+iaLmPMNLgy2qgS79H
	 5+l5U7kFFcPLW/+6ptL6yZEJPcjF88JHc/DXE84yZrWa31xLBIQD1NTRrIuddLj5MQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daZJDy46;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F7B60A2629
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 18:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F7B60A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daZJDy46
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-862b3a39d0dso685582a34.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012848; x=1797617648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
        b=daZJDy46TxmoBtpkpb432Lwiyc7pVq9qmhMKQkk+FgZGixJEofLPu0vuzZ9wv/u7nW
         L8u3eKRyv6uBg2iqRd5psZxH4HDF7l6bjpaeL1PXL7y8C16bWhvK9kXhmWC30oAauy1u
         Juv42fpJ6wO45K8iv/lv1hyLDC6Zt+jQu9zncwNSVNjVyDJcJc6T2k4KcJld292MiBth
         yRuzMlqcM8yOaanT5XUFfUBy7/tvDF1mUYEfcktHATsQLK3v7Bhz6giHdojmwv24KPhH
         WXgUnmbtOrq906psGEQANUPC9ijqrVzuQ35Kavg5Hre0tMzR8+WQwT4XRocr49rsBLdz
         BsKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012848; x=1797617648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
        b=ivRkXV6ji1wYKC+K2iDauiyE1HsCUs0lMFuiNHVK2dfhxzgyEVmHeebDRd70YHGD4t
         PMt8AmaYUPddPYbyhCWG1R3TjgjfgtfUajMfAXduf2uxKbjzcado3jWbmfujR4FLHeis
         OY08wju8TGoyimcBd9UHUTb0Rd9ze5tqOXtGwS1u3Gi4j7baNns9yKuFBeHXAkvzrHxx
         Lt6yU9tpTbfkjAIKAJh4bQBWxEpnhFwbDGnPEvU1tSRHuPjXkBm9VGstEz6MA5XsisI2
         jufgvMES74jCMGxdSFSPo6XzhTQY5WJFlKpxWbcr2gzDRVs7vsPPdVzlRufumBhMsXqz
         Gw6g==
X-Forwarded-Encrypted: i=1; AL+hErGD41TjCWL1D2jLaXSf/DciSi3eJZnTLg5qXork+piVtxiVGpGveCe2cov/u+NL04bRfuaudeU8dtil@vger.kernel.org
X-Gm-Message-State: APuU4Z/BxE9lbZqbaKph7T29l+i8jUSHBRgc01hPs0lqSCG4uLUfGeJk
	Fg72wX2Xe9snrxbMwBV1C8Ku1ykiCZFseOka750ihFsqpPOorkmF6H/K
X-Gm-Gg: AZFdTZeGtC5wE4vJ4BhBx1FHZwWTVmCmEX9TA7qOIGCUxE9pgfjXr1Q5kOUfX8lGZSm
	7EQQ80XMQ1OCdRA+SsD1zhlbuQLEbYNqQ0yLB5t7qpahmeg+NPq8MzF3p/HrsVoVIeluMfmBV16
	Qpe3n2ZXA9AnoBUp+X0wV76DPI6+pUYjJZOPSJ6RVoyhd6GTrKIKPUpy//Hcd1h68Gp1dWO0K48
	ghraRE2iKNaNpD6XnkKQe8G90+XNNp3xAhaxoE3RYzp/h0dG0IkznG1LvYb4fhOKtzwPSuKl8YP
	5e3VPYEucPE6hDsoCSf49VZnbVcrH7i+R1PE8uOk+PC+ioBCOko6FCezABIHM8JKk9dpDNCP1Nb
	BZpKvPyEAxbXp8FyXQDV/3jxOQmlZiT2mPYJ9ysFxDExOMjQS89cUZb3DnztEP7XQZL52iUlPAh
	jr2dRmlnwD8TWwNcveA8Kq1gsKZCaHqCkZ2WcZeadMiZYFtdsBZn0xhJaF4e65llyjrInJW5dfI
	0muCw6qL7Jvb4DLtscLFGq6sfeAnkNHos2X+MZoblW3jP6wh8u+zWxDvJwk1o0+RGfWaXASobA2
	+S87RznwOxQfzYqvGvJZTH6s3DWC8gJmEFc4rqBOHKGdc2K4vNBrTzljMNjc3gxmwpMa4Ohgm7k
	qHXiKLqX8OIBNHGeC2q7oiipNdWPUuc+lHqU1dHpT3L+wEzwix3vyoh65qYzEC8379C2zzCwV8S
	Paw+gGkmnCkA4u80lvMp5Z5Rnj2WdGtix6ngeXXii1W5W9NAZs0I/gCnTu2rGjZAGmhtk57rqaW
	MA=
X-Received: by 2002:a05:6830:43a5:b0:864:4a00:97ba with SMTP id 46e09a7af769-8645be1cd94mr3771969a34.2.1797012847698;
        Fri, 11 Dec 2026 10:14:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:59 -0700
Subject: [PATCH v12 08/11] serial: 8250_dw: configure the Allwinner H616
 UART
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-8-baf5da5c300f@gmail.com>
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

H616 has 256-byte transmit and receive FIFOs, but its optional DesignWare
component parameter register reads as zero. Generic 16550 probing leaves
the port using the 16-byte FIFO configuration and its trigger-level table.

Keep PORT_16550A and supply the fixed FIFO depth through platform data.
The 8250 core derives the transmit load from that depth. Use the shared
DesignWare receive-trigger setup to describe the 1, 64, 128 and 254-byte
thresholds, with the normal half-full FCR setting selecting 128 bytes.

Advertise automatic flow control so CRTSCTS enables MCR.AFCE, matching the
DesignWare termios path for hardware CTS handling.

Select this configuration through the platform setup callback. H616
has debug-divisor and RS485 control registers overlapping the optional
DesignWare feature probes. Use the fixed configuration with BUSY-safe
integer divisor programming and software RS485 handling.

Keep the H616 UART in PIO. The generic DMA setup requests bursts of a
quarter of the FIFO, or 64 transfers on H616; its DMA controller supports
bursts of at most 16 transfers.

Keep the UART clock enabled during termios changes with SKIP_SET_RATE.
Its clock is a gate on the shared APB2 source rather than an independent
baud-rate generator.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 8ff10063c7ca..48f783651581 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -63,6 +63,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -657,6 +658,31 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_sunxi_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
+
+	p->type = PORT_16550A;
+	p->flags |= UPF_FIXED_TYPE;
+	p->fifosize = data->pdata->fifo_size;
+
+	up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT | UART_CAP_AFE;
+
+	ret = dw8250_setup_rxtrig(p);
+	if (ret)
+		return ret;
+
+	/* Use software RS485 with the Allwinner register layout */
+	p->rs485_config = serial8250_em485_config;
+	p->rs485_supported = serial8250_em485_supported;
+	up->rs485_start_tx = serial8250_em485_start_tx;
+	up->rs485_stop_tx = serial8250_em485_stop_tx;
+
+	return 0;
+}
+
 static int dw8250_probe(struct platform_device *pdev)
 {
 	struct uart_8250_port uart = {}, *up = &uart;
@@ -882,6 +908,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 	.usr_reg = DW_UART_USR,
 };
 
+static const struct dw8250_platform_data dw8250_h616_data = {
+	.usr_reg = DW_UART_USR,
+	.fifo_size = 256,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -933,6 +966,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

