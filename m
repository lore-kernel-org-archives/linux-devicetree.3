Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380161;
	b=5OVa5KSgxLjdcPaif/LK+WYnKy+XQezKLbuXDVIJEfljp0zAfzz/+xjkgBQP+cOM5+az
	 zYW1GIlKY3W9nmT5kwSVMyprZuxfnNGtknAepS9jubBML6mu2WhKAT/ZtMeE9GpFKQYzL
	 CMMMd6PezpBiSM4Y9Rka2xucF3LOfnhwiyqLN5qksxdu0SHmKqa5BNlCfxpoy4DlMyygk
	 HFR8oO16PrLc1trj9UPIT8B6AxF1JuLNQiqZDwK4NiymZatnYx2d/+slG147a0lGor66P
	 8DGDq0FvyZhBCoYx9C8UNB5cAF8ha52NvpHHAjZgjh7tkjIkVKrN3MMzgBW39HWPp7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WZIK9zawaVS2o9Z/EC18SJtV+ZsgLSc+Mapqf8sjMkA=;
	b=upIKm65Pqkeso+YjT9uqRSZCmunUM4rxYEXpXcX3sNB8U7W5msqtfNCiRYbpGS5Zq4IV
	 xVpmxEfI3GPbhgsGbJX9A6hqcp1g2JvnxI1+YZlmdhpDvQT9DcW9v8ln8+sylPO15YYLU
	 CN8HIsV4cLi7lCosHPJUVBbj0W/2EVeqex9LBgg+82XX7FIn/vYl+s3ZcPRf8VUJRXmOg
	 ZTpUjP3EX6ituZoMzAZU1oQuYXnAN6qOJGHCGnl7NF0jKY/gCziz1MLd0cFWHssjnXaVo
	 VxIWcKYGLjut2g9JzF0E2IjuZk5c1E4ANdtp17eE3RvoTPRCxb++PivRSxhucLbAz/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5INXJk7;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A657606A68E
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A657606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5INXJk7
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8631e07b756so488644a34.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380160; x=1796984960; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WZIK9zawaVS2o9Z/EC18SJtV+ZsgLSc+Mapqf8sjMkA=;
        b=V5INXJk7kD7+byQ2KsFi+OA9eFS0EUNdw6+JsIs5pFXxSvgl2jZ6DmySluXi7ko6Lx
         i87ji4xuYKSMt9fPlKrWbE7wlMicQMHzga9XQLuTVMHTy3RCAZ30+jQXPWSLNqIMH8Bz
         eDTjmT4AesLkQkVhEI/OOcjrqR3RmLQr9JtfndxPOz+FDbvJ7Q4WXYc9h4F8bHLYlcDI
         tiwpqU57RayQHbv7u8TzT0Pg1t3Ug4qsw9qTHfdNZvx+L5aaQYk+hfGIph+F/HEOrZxL
         m1IN8cnP51+aWBvav4PhqZ+AQaIupSM3/Fx/PcdDLkhVfdC7DYyLF31sgC4DxH9IlpGi
         zc+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380160; x=1796984960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WZIK9zawaVS2o9Z/EC18SJtV+ZsgLSc+Mapqf8sjMkA=;
        b=bt7I6hMnayPLpqbXxVAaf66CAiXNWyOOcE5YBEcOZHn6TmsS8EntsCJLmdJhiOLrq9
         alnMxMHe27u30to273R/kMxMoRIN4rIAAAMVAEHk2VeLQSYR97yFz5qGG95CLF0/9ZXY
         ghFE7TOjGdpJcpEqK2mgB8znvkvsH+eFAMvq8aMaD4au5Y24AsumU7/cNQfasYzlFJ/k
         KL4eIAtHGczvkzz1gn1XZaKaQyMC5/PPyDNLeafi3TiUAYSBwp6qUnf2CdhZyGXgO7sc
         SwGi1bh46e+X7ieYq1gXn/IVeUfQXEsg2OxESa2pM+Pff44RcosCikPZcvbXs65EwsEu
         pmnQ==
X-Forwarded-Encrypted: i=1; AL+hErEM/RXnumsB24OpzssS3CPwjTj+AQjY2EKeTKzXj7jdMFz4SLvEJ14dixDRHw6uXU+HtAFdK4M878eT@vger.kernel.org
X-Gm-Message-State: APuU4Z8xfr9MQZTM62MYESsoFFLCgfzgNVuHSQiAN/d3LUpgWmbDkbmH
	w+ceYo+tA2frFeZh9xgCezHTCijvrxCD6Hvq3+bOP7ntJHm/6p95k+96
X-Gm-Gg: AZFdTZcGzAU2TbKchriIST3sKhiWXudphXYL/g5gMPyYinKYb8F0J2tInmVFpd0BBSe
	k87xyOBB9dl6Dt12inNP8RUdLL197LhYH2iuCLblUDmBO2NxfH2WNDxxj+Ru92GR26MdfIAfjMi
	dKjp/2bRmn4HrzyOwdL/mcwSIYavETXYpIngcK2hUCd/umk7yp1V2r7KRZfTQ5Jo6eNKPfJpNDX
	dTKfr0m561kxoiF9JeDa6heIWmU06R9TNNKElJ301uSWJNd/UKk5uSjzT01KFmB5i0Qsrt0C8rs
	tSvosdgP5VQzLReMU8Na/gEDW3kV1AKg0rkC+2wvyN43hp5nE9o4WDBQUwV4JBHqcgtyHwEvllF
	H+NJJ6pe5FiIfW7e28NzhZDWI8/1w7ZZ4TjlGYHrUJfJ5+OsxNili6a5J1M+JU5D1wtPuNntutm
	imKbm6a7+FtMrnfgccaxa9WdKnpiP7S6wUwAfeTgjWbJia2EHQSmnXRmJuVS4OGAw2qWc8MFBvd
	ztU3yOd/R2oL+a7Kp6CmUrvRYqxdgzJcDMlCFMlyelqrxXJZKdgRcB8WBlTP8PdTtOe9AWelH5w
	qiX8ycAPS6K7/msCTWjl2AYoFbDqU9nAnGmqGI+Y9EytWo9kzRbDegaEBWMVXaQo9sKpBpwtlwn
	Bdtfy00KqvAf6v3Np0oSdNXLLWP3GkGOMq4LVUO2+QcFm+UIj9FA10x11BVc+i9EH0X4zJ7kKXs
	A1tMieOwzb/J/7Z14MEuFRkX4+W8e012Mlnat6X5O9GBc/9NnDcfDXbg==
X-Received: by 2002:a05:6830:91d:b0:862:9ff6:53b6 with SMTP id 46e09a7af769-863f89c973dmr1740624a34.23.1796380160087;
        Fri, 04 Dec 2026 02:29:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:55 -0700
Subject: [PATCH v10 10/11] serial: 8250_dw: discover Allwinner A523 FIFO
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-10-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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
index 7695755666bc..466fafa0bddb 100644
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
 
@@ -913,6 +926,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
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
@@ -965,6 +984,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

