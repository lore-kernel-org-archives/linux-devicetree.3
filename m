Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391762;
	b=nJ/XImsnPtHJ6vwStvI2w4xpp0c8csu7swM8cfmz9K3e6tb/XOAcVbHR9fhiiy/0+4F1
	 kipChZuRLAa1osLrOLKcGS0StTN8UYm6RGEuffhV8TaNDZoycV9PKHcqG895nauRjlktw
	 TUtvSKfWdEJU0DNGC8aREvMmEOcvfrDXYSykX2QBdkEHETDyjbpRukItKx37QIZvDbMCL
	 UGaKZsBKng9cE/oAhy8UWyKFSCG077KY9VCnGtQj7iXC5+1vue83X0j6p+axrJ9sItgGP
	 7V3iYDohPT1B9ld8LO9XhXdM9dtnA0ySGhG6CaI7Rcher/KJhGrT9Y9J9/MvUM5hLlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kLmD1K3+SoE2hKu7T+wUNqNAteHlGqTd7eNQZLX22b8=;
	b=4ggsBw1HAO6OnIu3iLT3kA60JQj8IoEZmMIjAf1MwtIxtlHwwe8c2+RPrXXDsNg9Gsl/
	 krHadfGqKZKNv9QVoa/+6Tb/7NDgdQ3BUGfvM4VOvtyLJKl1qYTJIkz5i0EZG/RlYPqr8
	 /M/J4x7biPQ1taHH6gIIehExcMDKB05lDNA/uOoUr5ArS4YdkvyyjOHekQeH15ag7V3gv
	 ZQ1/uKF3YAuDjYtq0Aa4r1eR5dFsHJT888qobv9H2SIJc6XmGiYUw1kol8JVBwZqf4rsF
	 3tZMPfgFf3Ny6EYPrd6MRM5jdozCMZokxAZaHxwYk5w1o4NKuqZrNW2g1FB1dJ/g5RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQf0n9Ml;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDE360A262B
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEDE360A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQf0n9Ml
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8643e92736eso946494a34.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391761; x=1797996561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLmD1K3+SoE2hKu7T+wUNqNAteHlGqTd7eNQZLX22b8=;
        b=XQf0n9MlXSd8OvN0xM4YOzeoGVCYSYYEUIFT/BxSYeQQhnWIaCMvYe/ZaM6WhoG+dw
         L5PVwh+IS3ajcrRhqfKIVl6kmhNuui8b6hux7rRxtHbtpGvqxFSBiA+bsbGwmH9kwmKn
         cftJ9DygaRI2VYWoNc14aWXTt6TY+utrMSH8fqtjZiZlrMwOPGLSv+f1qem96QuM1/KV
         QNtYO8S5r89Jt/0nTh0ZBvxuKhOH48n6R5jRBSslFBQ6keOJy9MVqxFpAfQ+WQnwqv4z
         9o3rBai+mW6GSuqh5s3T1B8gSXdV5j7KSt2w3dtbsqmlZrp18m3b+9SLuwKL0nfa1Usu
         bq8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391761; x=1797996561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLmD1K3+SoE2hKu7T+wUNqNAteHlGqTd7eNQZLX22b8=;
        b=wwWofegqK+CUwhxaJWe6mzHMl3PN67LcRXshMSOATMkrelPB64MIxAJnt8QufjDLcM
         TasqMsGoUnu5WFIoHSVd7ZWTs0+1PPc//e1nR6j03vjjQ9BDkGIfjKcyMV0kL9M8GsFF
         A35YPzZ9AytH+CpzS4SeNkPgS9XdwvjXVsd513UNxhvvNUr8jM4nuM4ngvAANfJgJWEN
         9XkG5NPLMVK0Wn+j9vG6VvKIs1QmOggFJTTCCq3x/R1JoEiK1pnYFjpIt2p9K0soBsfR
         kgQz1lhfma02hS7mQEg0Pt8pkHnyvgzyNiRSb8ibr4RxGpJulHIRWZitH9g7yIrvfY5j
         gmcw==
X-Forwarded-Encrypted: i=1; AL+hErHWKsbcFXCVND9kjPSSLBErC+WcnF9/KrQOTuHEBs8B3bBm8bEF32GEnukLQu4Uk3Mw6AmMheA53HlG@vger.kernel.org
X-Gm-Message-State: AB4q+uFSGoDE+7ojRYB2xyU2uHFDKBqrmtgcGRpI3YX5d6BawVsKU+aj
	yriqJQ8g+RjIUuwlPuCz/1qBW89mPAKPdzpqm3p2biV4rfnF7qQYoi3j
X-Gm-Gg: AZFdTZcmRVoeMP/rLxTAiguvzjtqTHzgxEzY7Ww3jPNSIn/gdLm0gnaBs2kG8fqDSCH
	w72kc1kGQQfQzF/664k9JzpM0TLAvZRduVVr8nOnx6ZbL/l0TXXlgYcGdFpIgrn8hafCyifZfGG
	4FVYi9muHXrv9Wgyts/e/BvLkbVqe4r4kUuqMsrc+MLi/7CDCNI8lFgh+X6ikJvvnDlr3D2Y5ce
	ntmP/SFZOtN49LRkuO8cZr/AegTTjWspgX53x1qghBUhWxCof58YrbBzVerrNw2g32DFwczLdMj
	PXfHmYGlGaLgSYTjpa9mTRIFj+jCFKF487CuatRNnMrpYHmf/uuqXF+E5BD8oR2VY4+3tMBvvMD
	atIUk9Kosr+sHf0GTmiTSvj6oxeJJCDExnaeLRv7/01woltm3cO52FnZzapolYSyb8urSvpwLWd
	NWhmKS5hOXeIduvn9CrlmiC1hfLX0jgHnbD9+VwdYxMbUsnWrJgyffxJTRxQFfAfsazOiKHsCRI
	uzrQLQskXkSuYhDt0ctMn7z0R7raZXDQ+6SVyeZopvAmzuOxKtdarVLhn0j1hxDPlRmw5blEEuR
	3idl8OrwqiIkG6DGt8Hy4WHtjQctOSsT+FQB1Jjrxnj++J9QXESL//7Ko9rddJdbeBlTP7PeXyF
	/DCEYjIFB4DGrWOA744uqPapKbUSBLS+9noN112O3+wYCHxeXTriqvzsswV0dI4w8G6N1gUeCzG
	vJxioPU5mX3ZMFHaNh8jOViq6o3uxJvFEX1LPvL6sFqLXj7+QvN2HbUTowBvRppQadGfVHcheGe
	/7eO2DJBwzJkzDHkWBAGNL0
X-Received: by 2002:a05:6830:2709:b0:85c:4897:f2ff with SMTP id 46e09a7af769-866197140famr1560381a34.25.1797391760868;
        Tue, 15 Dec 2026 19:29:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:09 -0700
Subject: [PATCH v14 12/13] serial: 8250_dw: discover Allwinner A523 FIFO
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-12-5236b215cfdb@gmail.com>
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
index b5474bcc07de..4937b87683cd 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -47,6 +47,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Ambarella IER: receive timeout interrupt enable */
 #define AMBARELLA_UART_IER_ETOI		BIT(5)
 
@@ -71,6 +75,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u8 ier_mask;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -740,7 +745,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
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
 
@@ -996,6 +1009,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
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
@@ -1061,6 +1080,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0

