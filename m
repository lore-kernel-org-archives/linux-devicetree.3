Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380149;
	b=lM9Rm7zIf9gWPsmbowtMEQnR9EDqtPzxSL755/8DO72Sgf8UaSXn8BawevgWDLf92FeN
	 DbIoQPmz2434YGA5Bpxjo5oLFO4ceTq+0sKycpmIcPndtHwAXg5QFuo/tFrxg07nVik/N
	 jv8yMj/GpFIZXsg5VTb8g4KZNGBNrP3u/lcsL+9uVbOG9i6Bu7+yADrmJOijK/T0QJBT5
	 f0su522MTDR8Vhec/BF3SQH2FUJ2uQb1zOXFjrcZn/hk39eP3SGIwhkdu5Zb8RqvPy04K
	 oz9d86SGMP6hyGLDbxotf1DPcgLmCfp10/6WxgwHf5i+UJYtkqyG5fp/bSHNh8ic29w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
	b=4dJXFL+11LJrwFA1EGss+Qr65lmPLoab9ExIdWofG1kmc8fy/oCbrUiWzN6t1bwnykxN
	 wHSqkxJncfNGdx2pDE9SiczzCp9CDbgcdALg4utLGyutS+NmCK2oRcCZeWwSBAwCa61mx
	 dqaXMIebLnxIIgpIy+PmFUi4iy6rDshr718xarpjm35N1+cazmXDsyYVi6/tNPybGxP22
	 jj5IAEt3on6AogGsCAb8Dn+CcRSev7RN1GQ8nVYttJJT2g4PSIxNTelNE4uDRRiCeWRoM
	 TNmEpt+kKg+6SwFBqzuN9KELVe+NBUuDhh7XCm9s1ICluYdNnaiGNzWxfLyQIGL4GSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgK7DFGt;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36652606A681
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36652606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgK7DFGt
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8631e07b756so488578a34.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380148; x=1796984948; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=DgK7DFGtWctHN0WIehBszVQRHIXOAD4I1ra+VcHDHMj68SzbcMa8wAtID97cADcdO6
         QknxZeWtfizO52tCveX44ycvoT0vaTNHva0nL+Ehg0pDDuLJ4t9F70Z57yRpzoSAOgZS
         KTIO3C7KwcHGY27NWh/d0R1Nqo4miGiRxRHdbxAgxKwiwUCS5kHBQcbPC0GnjjEYRoJE
         yDdle0MAsUeDHy5hlDacg50wshl95yH7p7YRg7XztcyXrpKjkTgBdOZyGtz2f517/dds
         9LgMWAdECoVU4j11U890Z4XmLGS1HNpZ7QiD4Tn4DMbdMxMXblr0ghM4wbRNreEAiFgy
         WTmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380148; x=1796984948;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=hROSvrZgrPV6+oVnZ6EvqXF1dUKY1yF2euInGjCy5WOjktk74ysvc9AFPC4c1zyHrX
         2pv+SXxPMKjOlq5k3n6Hs5aChX8Hwb+vokYdEeW8nDQEg+NhD++U1sOHosbyuzcXl8yp
         vdFU3f6xbZcZcOSsVPzo5oylS0SbNG5Ji635V4R1Vk+fK6uAf9UUqYO7HD3BI92ks0Au
         Rltv0kXOjgI1wb0biPMAGW5VAHoC+3Ui2VZJTZlmP5/V0gW2vJaRMJyB3ujyNBChwhp6
         VRKhg4ZTnDa77wxouQUFtwkEGMQiaPesmfUNpgUZbCY9A1HLsH4o3V7WWb5Hues3+1GN
         F+oQ==
X-Forwarded-Encrypted: i=1; AL+hErF8ya00SWNwy6Z1I9nMoG4hmksZWYbh42bRWkweG/y0USZZSEjbeD2s+rDKBvJk8ogyRJ45uGSZKGV/@vger.kernel.org
X-Gm-Message-State: APuU4Z+F0o2HC9u8OpqG6O9EI8zLpUbWj2wD+GjMbtj5aMJac5sywCs2
	AgzcDdYrfLCHtKWuX+AScWUX7fsZrUFj+R06KVdbUGpS0nc2zAica+NO
X-Gm-Gg: AZFdTZc7acwozyltCruZyAsUfXUUc6BdqP+qswAfC1YpQgViE2fyt8DCIGTMlqbAm8c
	pN7Qn6g/V188vLuw5uSzhm82yqUB35YNSckwh+pFo+lzr/S8awaQeFeHEt1pPc/s/7xE4bkphZB
	xnAaLSBvQ5xfctcjO9J5VR6BmOsTCr1/Ep4ICo5thSWZ0y65Zv8tC3xG8ElcjDRXU0taMeITxN0
	z/Sv2HIdlZXtSrTPLFzGdAmUX5JgARfeupWQW6PVqBlYU3RcB3QxfxYKND1r5Rm6faLyhggQcL4
	OP7jOwg1ICsNBM3pR6G3syWHOGnP9D2cZG7nWKs34HIU+QirI9JGZxUTMmGdqNdrVet38GFkiLs
	UePSKy2lg5fusW9t7xCUmld8EyFojvKbU9E1P/ReuVghF/wxlUsw46Jbk481/OCpqpFJ4is7LsY
	QUY1SyCWUVZCD61tkVZRHvsdNQbZcZUndIn/GWMTd3wzI+4hWObTfY4RNzg2Qhwcr94kj7fRCMe
	CWOS1wSDRLpM2SMQlZoyKQvNd/x/ymXyPhTlEwEyz1c6hG8Im79ISMKRVzMyrX7/jWuCbZtaxOG
	nWcW5mjI/YZEttP8KTu6ySyNZYns/MTYOGOtmKYiogXkPL/zxIRp2j5OAFG3iiGHCgWGuUQxWhW
	08IbUokFdSbUGjAyFEDyEbWehnbcoFWlI3XIFsuOuCZxfyRbtYUb5CnoHy/hinl+Qn7do9rAeh/
	h93bCPguou82jceBszTM1vM+HlzHKWg97dcCDV8dLMmcP0EboxtXRhaw==
X-Received: by 2002:a05:6820:a65d:20b0:71b:187f:1d05 with SMTP id 006d021491bc7-71bf2092728mr816118eaf.68.1796380148193;
        Fri, 04 Dec 2026 02:29:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:47 -0700
Subject: [PATCH v10 02/11] serial: 8250_dw: select port setup through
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-2-1a9fb4f79635@gmail.com>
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

