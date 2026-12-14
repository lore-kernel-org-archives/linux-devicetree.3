Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237757;
	b=uf3htf1HfG+WejtTk9QgsNX0D6I0iEH6o17TEQNh9u0x8Ev1Qt/WXx59rF7EV1NuZB3F
	 2Qsnn35x+uWHptMfnw0B2HxIewr6ohEbFrc4XzJeBzrBpdZoPrY74dhxm6UYGivQ5LH9Y
	 nLrivWpThGX7A4/9bgdZZui/d3yHv/eZIGynuaTnJj+VTc3iXrDklz1/qroGKU5gjogPe
	 04F08gGS8dPdUFCBWgvnxDT2ywCEbonF8f8TuYMi2LOmXXdhgH0QLdD5K0W16w+H3OGmh
	 27GIUtFqMTRvqLaqBrJlej9T3U0mnUIIwc9Pu5ns3Wrzb92wOOScZm9olWon+OtS2sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=iFeoUad31QS5HbBiepBKow0dk+HHmZUPXFIixV2ovrM=;
	b=e8FZvWKzWqbrBRGP2vYoE8jarb9ouR2usJampdHuO7XiQdQQ0E8SqpajuXgYaAO734X4
	 gZpjkbhl/a6KfIbsRCtkXGC2G5kEpFwnxTptAzwmVUwS20Jh21HSAcewRtNi7Abm/gusL
	 VRvKl3qS5WVdnwHUKl+voTZc7waXOPMN7+1IArLRHvs8hTgz53hS9b/bcvCk7xtoctOlR
	 5YdoCPEeS9lgFh1P2OAkJcqv5V+n4DV6ledrDUva+sYttSo8vuPWr7WUEgQnr6JuJdLcA
	 s5m9ALAmHnMJYdvlRNUk3Nd+QpllVn/vT9vEsliojIRimXTcmYrNAaxpMHI2Y5/+NbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXQithiZ;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D79860A2617
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D79860A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXQithiZ
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4bd734cf350so1605384fac.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237755; x=1797842555; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFeoUad31QS5HbBiepBKow0dk+HHmZUPXFIixV2ovrM=;
        b=lXQithiZHaDWpDQAcOQLu7CsxBEGG4aobQ2DcOtqyN1U9ztyXkflDp7taemRX5YuBn
         uwV/TfqJ9pnRN1/wnK9Qun0nJwNgEliecq0pXdSCgRAW9DtOTTefZeFyWWlZqeg851yY
         2W9zK+KrIDitTz8e2Z/yESZibzPXMRgG4M4CCbAuU71g+1mX/eM5lc9hB5fA1ezxAshy
         P8bh7t5jdDDEbNg2omUh95tXN5+GDgM+K0IqlHl3OXoQ5OtMbbS/Zmn6TH9CA1A5Lvvk
         lrvn0hZ13Rqc+e9ICj1zXrdtGyljytayYz6+HDE2IyAcHKeBzA+YAOFKnGkDQ3y6GjOi
         QxVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237755; x=1797842555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFeoUad31QS5HbBiepBKow0dk+HHmZUPXFIixV2ovrM=;
        b=BYvH026X6j1POYXOUnI7TonqsXKiht8wb8Ix1lRLWwfo409aSakqGIwgjKgqNeiMBO
         Mb0OTyOoGyLJNdqillg7JhavHpT1DTgvGA2wg64dsR4U4cDL/R+5eSzEK0EB0tUGMApB
         2sRuMnra2dLCeIN3n6ebWFx97iTF93SvU2NR/QaWO26+Gw8W0rbFE2NlDmYOe9/9j1fE
         VbF36y13ed2mzciTJrHYwbsFG/EPJyHtRAcujqLcCKmfldYSSW7iGCWvzimPW6pgsUFN
         IWe8/TMXrKmV6GT0mdQIbwpd3nsWMOezB4WMLOtAimDfs1in9jDhFRlV7hEdmangEmIe
         ee5g==
X-Forwarded-Encrypted: i=1; AL+hErG59N12DoWuEHTNqybhwYL3FQ0Wtg5BUGEivS9MCl1fox9ViZh/Nt8G8pfDi1ik0qqzS5uSrqkwGB8a@vger.kernel.org
X-Gm-Message-State: APuU4Z+cU/mM9dPU4hKSuE6kWzpM6+ke39uAJ1Kf3Pdm3GzvHSY8oX9f
	GVek/YPK8YD5ubuPegVoo7/s4ItkcM0OvPjfqt8kxrnMk2hMIvazPtcd
X-Gm-Gg: AZFdTZdikJyMUMnMysoZMsEOlARlPQWegc2HujnF+FghaYuuJzB6eJkn6QX2SzyljpU
	nA4xUGgjbxFKeP3vDYTuZyBYZHyC8yHNLVsqTGZqgHLdH7Voc83k494DPCZSYvpyP2srhYW7xJZ
	KhLWjiwpmhzCSyMHHberQp4JSCTQRxrXuGc5/Qijgo7aQ3HI8FRJzKiLFZeC8bBJuacjCrFA+iB
	x8TfLXdyLHL8B6gmloU9dXwGbHb45c5CX3fLlKW/lASBqyjvdPBB49Qiao3rbJCkJQ2dpfuhCG4
	xMm1Euiu12qTvtSEG2mrrav72UEVSv+74+kn5ORKf0O1qDMwk2fPi2AXVcROxNq1fjfGzp2aqME
	adzBigzox6tgJ0j+u/sIZ0mW2oMBtVGGyej7FEFv+s7HRc/hQmWrfEdyzn0Zmeyze7sXG26Enu+
	mwRSPEg30M6WT1dUkF07Vb+y2qFdxmrLm6cyHvf2SKj4oFPsBVzYIH+9stTieR2igGAND040Rtx
	wPWFvBDmlaTpMfwi7VPDXNTRobakl6RKnKUrzpCe8ARY5D/Z+Q1qZWd4fzCipx9mklY/djnm4mn
	oZpPjuCzITJ+rWLzj4u8WFFi+MxbtJrvr/Qv+aXk5Sunlq+ffL7qqRERB3espNw12il1Piey75D
	BYtUsucc18RDnDVtCaKf+t+VfikjHTzOpKJkeSdcIp+tRjgUtAqbtjXGKRNi7HzMWbLGhFSQaTu
	1C97ROqtlShDFLMUIBlC8gb2U0VmDn2stdmFj3GayAYnF+9GEfN1+p4Qyyfu70b0ccrDPnVy6nS
	PUR
X-Received: by 2002:a4a:d1cf:0:b0:71c:6017:a019 with SMTP id 006d021491bc7-71c6017a0cbmr4892539eaf.82.1797237755286;
        Mon, 14 Dec 2026 00:42:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:24 -0700
Subject: [PATCH v13 09/12] serial: 8250_dw: configure the Allwinner H616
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-9-e5ffcdff34d8@gmail.com>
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

H616 has 256-byte transmit and receive FIFOs, but its optional DesignWare
component parameter register reads as zero. Generic 16550 probing leaves
the port using the 16-byte FIFO configuration and its trigger-level table.

Keep PORT_16550A and supply the fixed FIFO depth through platform data.
Use the shared DesignWare receive-trigger setup to describe the 1, 64,
128 and 254-byte thresholds, with the normal half-full FCR setting
selecting 128 bytes.

An immediate termios change can drain TX with interrupts disabled before
clearing the FIFOs to deassert BUSY. A full 256-byte batch takes about
267 ms at 9600 baud with 8N1 framing. Keep the 16550A's 16-byte TX load
when BUSY handling is needed and size the PIO wait for one batch. DMA
can fill the whole FIFO, so retain the full-depth wait for DMA ports.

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
 drivers/tty/serial/8250/8250_dw.c | 48 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 47 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 8ff10063c7ca..43d056349528 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -18,6 +18,7 @@
 #include <linux/err.h>
 #include <linux/io.h>
 #include <linux/lockdep.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -63,6 +64,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -133,6 +135,7 @@ static int dw8250_idle_enter(struct uart_port *p)
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	unsigned int usr_reg = d->pdata ? d->pdata->usr_reg : DW_UART_USR;
 	struct uart_8250_port *up = up_to_u8250p(p);
+	unsigned int tx_count = p->fifosize;
 	int retries;
 	u32 lsr;
 
@@ -150,6 +153,9 @@ static int dw8250_idle_enter(struct uart_port *p)
 		serial8250_rx_dma_flush(up);
 		if (serial8250_tx_dma_running(up))
 			serial8250_tx_dma_pause(up);
+	} else if (up->tx_loadsz) {
+		/* PIO refills an empty FIFO with at most one TX batch. */
+		tx_count = up->tx_loadsz;
 	}
 
 	/*
@@ -158,7 +164,7 @@ static int dw8250_idle_enter(struct uart_port *p)
 	 *
 	 * FIXME: frame_time delay is too long with very low baudrates.
 	 */
-	serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
+	serial8250_fifo_wait_for_lsr_thre(up, NULL, tx_count);
 	ndelay(p->frame_time);
 
 	serial_port_out(p, UART_MCR, up->mcr | UART_MCR_LOOP);
@@ -657,6 +663,38 @@ static int dw8250_setup(struct uart_port *p)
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
+		return dev_err_probe(p->dev, ret, "invalid FIFO size %u\n", p->fifosize);
+
+	/*
+	 * dw8250_idle_enter() drains TX with interrupts disabled. Keep the
+	 * 16550A batch size on ports that need the BUSY workaround.
+	 */
+	if (!data->uart_16550_compatible)
+		up->tx_loadsz = min(p->fifosize, 16U);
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
@@ -882,6 +920,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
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
@@ -933,6 +978,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

