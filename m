Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894644;
	b=a3WgNYI3B+ut8QvlZY/W8IG1KqNgvMGcWCpTdkJJuoXjMA1HDmSNrAz1mxC6R5MO1pNV
	 gTOCfI1XYgh6uQSixrRrFYxkANLZCsxXP/JtTkZlKgy/4w2i2IxxoRDnRopd2YQ9MTK26
	 4kErLtyCn3hN/V3IiYl9XuCMjJKvfT9PPZMunFI+6D9WtEEfJ4e1PfCJM0/n1rvsFbghR
	 vgDWedIvrjMUSIa6vIp7pTv9V78yRYOBeVEu3oVxWnVEnxqCEpklqXqyPVL7lrJII3Khy
	 Yz4H2e6M2vTk7YqsJh9iuT844FfOTS9JsBkahp0Ql4mecrSxkKHcVr14AfLAHOpTlYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
	b=Q28A9SgwsgQSRMgjgNudEC1oAGe/sOJRCg0b06RU92hl1hmyDKoWaY3RYg7Ed9XYRZH3
	 vV4XKoDJvH0ll/okwTgYSGw1HPHiNnm3ta3vFzMMZAnT9inE9iEdrb2LcdR2mbFViFV2u
	 OokYLa3IX1jABSfVg0xFc5onGTm35i5XS/Bw4zLWP/r1cqtW1g7aU3jugRXA2Bxsk8uUf
	 z1OvewGQH8hpg17n6l2sX8rJlkP44WJC/fwqiHP09P/mnLtI+Llm9DadSl9ecUYhTsNwc
	 s8qFpLK2VOVeBGqIF3W7nG9MuJ1GYKTPGiZaTpCK8M7FGlLm1HleN0SsQSima9TsTxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfsUOeUX;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7B1606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfsUOeUX
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-864496f9cffso445316a34.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 01:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894643; x=1797499443; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=DfsUOeUXpuGQ07BSTexQ1QNXQZkSfAHL4CuUwktTw5il3528F/HZFvXt22LFpKoEGm
         JG2yrJ4k5QspDZ2mUl5tXnMt6GTCvRAFfXcb/o+inqTLR8q+6Jz2d7luuNneXV8EJBFN
         0dIGqJ/aPmkMyJUqPKJP45+ZgCZ9+iuHRN8uHPNphMm7td3kbY3pYlxxTTXx3himlCN9
         eP3TlwOuUD3WvYK5f3IGmgUXMDYbLUyggGU6or1KqOooSW/eANL4H0RfQ/m7MtHy0Ak7
         45R6BHt/rf2EhS2v5E82YNlUA1zHas9O46iPHZI+k1I0gsTYJokIDA7rivJR7MBGw4jp
         wZ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894643; x=1797499443;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=YwT7zXIH8UCXQvwd++HS6cU/zQz54EGczG6Tykr4ukaF+f1MqXqft1uVbs+4fJohHU
         xwknsobMk3ybe779o4jzOnLLyj3zW5FIfIkC5C421rNtUDalP9qGZKUNW7OoX8CY0v+1
         BUXuVH61Qo8lKW0/JRyMSAj6eChVVN8FaneVvIj0XL87OmaZidQj+UoKUHOleWpeF2Kt
         Te5q/H/lIg8iA9fw0GHT2Y2uVcdr8U2UiNwSlRYuQ847Qz5IwLWqn05IUmw0ZCwMAGVx
         1UjJNqOZX8xqJMn+W1mw0NAPoDTuQ5B3kv9dXqhud/hd+Ogsz573VkuJnxZY3ug8g376
         x+Ag==
X-Forwarded-Encrypted: i=1; AL+hErEFWLwZ1AsIJS3U7CLTFzpOkiv47UdOd69mudnzXsofYKpllpEfm940Iy87zyOY8laeoaeCN/MluePk@vger.kernel.org
X-Gm-Message-State: APuU4Z8+N+b7NkKoXr+ISsOuu8swIi9p7nFkZ/+vCDnq+d8fcrT4MZEv
	oUc+pzcRshmdk9NMkP+GMfokw9g+7vfZW1/WBhUSxpVdaVJkH64pAK1w
X-Gm-Gg: AZFdTZdm9oU40wtwP/VWE4/McKciIOOA9cYPFzeiI/tS5LTrBNkJrcB4Zz4xS3CqEii
	yEEo2ovZgYFc25lIq6mdRt68NTi4CLgVjC5wz9zLfCnVQ4VSMmhTOgfsaLQdprwzgeA7F/WRb2h
	1UtMTGfd4MkUS+jjxpCGrweAkLMw4paekmguRvgWK93eNBcoSqcLS8n7TeT5jXVwyANyknj+oR4
	G637X8LDEBfr7ZSR2Ak+dWRixbeM4xc39nSMkTDkyWNHOoqYW4iup9MsU34zVGPhKO7+obozqaH
	2QdrBo5q4CVz8hQqYiW0twGF1WzyxlTVsr91p4TCaTodV3EsBi5ELIKgBwfgFUGHeURzlFI8ISv
	B32MIeo31oB5PSTs0tIq/2LJiFPKaBXoFi6gLTilUB+aWCsG7gdmq5IzmzQ/6FOHB/Ae91LGpXw
	lS9pSuroSwzaoh++jX4cRiBrGJ5sygUPeVE41wsYaUCVWSyVW0RKYY2r4tr8X0VJqU0fLHGu1do
	3iL9paC0umXrlBlYNSOHPrqUcWHnBbDjogSZ/tfMBFkqyf30AJJYO3iuKGpRw2N29sil0IOlAOS
	MjgX95fHcfQ4VkAECorNtXki5+HCKwEjlUDrtRhbbMKOG/HBNUtBBY2ds8z2gXzJFFCIy2T3JNY
	xSczMQ5/Fpvq0EaXF9tqPgr19AdJVWCgxbGOUUBze7KHYY5/n/LIQp3BYxiVQhXDdzgdX+1XmEx
	k84khLYXOheFkw6lXN63MVeR22iolfOalbElkFc1b9AHkzRjmQYqQQ5W0z/PV6oHJ9e5lRksjqU
	Ek=
X-Received: by 2002:a05:6830:6410:b0:864:4fd3:9cc4 with SMTP id 46e09a7af769-8644fd39f75mr880729a34.24.1796894642882;
        Thu, 10 Dec 2026 01:24:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:09 -0700
Subject: [PATCH v11 10/11] serial: 8250_dw: discover Allwinner A523 FIFO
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-10-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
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
registration instead of producing zero or truncated thresholds. The 8250
core derives the transmit load from the discovered depth.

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
index 48f783651581..cbaf712afab8 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -44,6 +44,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Quirks */
 #define DW_UART_QUIRK_OCTEON		BIT(0)
 #define DW_UART_QUIRK_ARMADA_38X	BIT(1)
@@ -63,6 +67,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -666,7 +671,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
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
 
@@ -915,6 +928,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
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
@@ -967,6 +986,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

