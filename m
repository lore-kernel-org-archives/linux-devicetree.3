Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894632;
	b=wVGVDKKyagpcAde9d1Hb1I3A7NT1kdwu5ca5uScu1GTsjH+dwFt6tNg41nphsBGM04lq
	 59GP1+saB9sgp2P/YUbS3Pig8asDJomj7WgE2hDMi6Be8uBupsPwLf8tpZTc1jN07DScG
	 EKucS52m5XM5zgCQGiE1t5Mn3ikj5mW0L6O9wnKFcJaD1A1qPuMcHgOiG06yQJhJtB2Ys
	 h/nx8na/a5d0tkpctt0rf4Cr5Nm/8eK475+kXiqE6/3NSJGfOlyn8Nd/n7CesjFNQFU1f
	 ATfC3L5XCmCJuHNHKkV0Cq2udXYSSu7KdxHTHqauPuXYk+0QjOSrH0yC2z4e7IV+PAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
	b=grxhbMQMT8WgatKf2GagpGJf7uKmbLeWutPYhVV/WgvcT5prY6ulSo+IOAzat8c2MyJC
	 Adpyknt/NvVJC1uoqSgJJdQaYClfrT8TX2SE4MXLsJncw7QyR/fhCxoYVV4Trl69hGQD/
	 upZ/FUX+0CmopqF2RGkycviQHiVeEugFEQnD7QrGAxTRc8Vh1Nk3Ay48MLsDOQMVZ3gT1
	 pXUi4iJybruDSrcKjVquCXGHbINP8ERQKErZN3JaVvsxC1V/TX2roYfIOwSbvEeUDX5qh
	 Im+1HoRtR9U5IBMlSxVZaBIYo7DQB06p1KGZIEEJYjyi6LJogm3GjtfodRJL6vuUbCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XnjZNbfy;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D39606A331
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D39606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XnjZNbfy
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-85a5455bd3cso217977a34.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 01:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894630; x=1797499430; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=XnjZNbfyIBaWkcBELla6QWjKsl+KQhnPxR9seP3OUMV34eNHIq8RYrwR3R8joh+MyT
         zcw5Bob3tKAwQtKyD8VcuMm7OeExFRLsHTV9quvn7eOb19S+P8XU8nAZPnNChTH6GAzL
         4qaM6omTuFbANUptqwCde5Tf1Uh59CkT/hQ5SOvuq55LlexxStUE76R5oXa5/PEmw4dZ
         RO4n+MxF3gocnKL/yYOgFLW5gRXYfMR1ovjeKH53tyrq3OtFQVOz389U7D00Q1sMDYvK
         gJoGhzJ1RTPie5cVs0gxf44MMOtMhqj6v8e5u20/unoVG8LoJ+eYRXTpVKPdmPMBjGqb
         Zq6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894630; x=1797499430;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=pg3ue13zK2HQcEb7KwCEclmx0/av4jaLEVVtUdqJdaSqmR5ZFtqw15M9Fw22g8XMGO
         H107E2yQXXQsk4lNBUEPa+UnjPEoVlJAE3SEIJCQjSIKTOhnidLLasFOxJgkqM46BEKl
         hrtcmitXpjbrcpg2D+nXWfqRxRc8fSI4liOELUd+YU2vFNkA4wsfuYIhwUIcYuRegT3K
         CXMFkH7/rRl4Y6RAuspWLKn0S5AnsGOawuxCh9Md1lBxB0nNalhSg9NirLebvIdQGWqV
         7pKO9ipFcz08HX5IBm+r2hVFJWR9OGV/402rtQ8Lp/CO+AlwjM0sBJXEaTmwGZC+hgwV
         xbrg==
X-Forwarded-Encrypted: i=1; AL+hErE2/45yeTG+T6n6jSbhHO9Ggnk1KmKnFQL7S8LnDnV7ry8+gkf1sgUzUlbMrKOmYaK6aK5Va83P0wpt@vger.kernel.org
X-Gm-Message-State: APuU4Z8bMPaphWPWqvJmZImZvnjS6BGLWRjNH3qPSq6NLLY5yULLpuDa
	TZR6VRUJ+qCNKmD1oKdJ1emqUg4kahY5GB97Zn/Utsb4QN+Xp9WPmLZU
X-Gm-Gg: AZFdTZdAYI5YWBjcnGslr0sNcLCQYNNjnfgq+SgS/iiFhViCPXRoUeg1/3kQ/gPlc+E
	vMU/8FNArd4ylYzJ0tZapAnjw5UoAqsgZ+3d67eeoNFZdndkmPVI9aO7xxFakaQlEBMLx4b90OZ
	1nVFRmVd3Bqcya4+hWHNF0ZrZAQO+bJmNF/pf6+vU0wSLaxxLwF08ZuhGYie8SlXkjj57+mHQL/
	mDqy5WBqqRMwgSVSUtWlcAkbERY4wSieUYSZHV+6hMBZCnIYC22g+PZotBJ2TX2IExLEjwJ04lD
	BFVkhymccY/eihjR3cMIE6t+Q+AAuDG65Aho/v7e9V937X2fp+5ICZ8oRYSDs01gPacfqSU8Xib
	OdimIi3vwFKpPt21aEyx+UxO7ow2HDrylYLRkgnd84u/4rnxKmSHpJw7HvUvaWbX7rSqAc08c+B
	upD2AuNYYEH+1bNr6YfvBSVvSmJe6FTHSuOenkSwosR4PgMD6E6S7i7R/6yDBALXuZC+1WHs/gG
	S4Cc/jzLcdfZi0sjGfo12GgI406N2PVMZVpIpjatt3Hs6J8f2V906QkXUHAWGdIHjyZiX9+m9R0
	YW9IxpSSNc7PHEmQnRm4a/LWhAPbx0c/Fn2MnKMAnzuZthR5V6Gh6KYi93HPSXdwCdE1x1OAhSl
	G7EUB+UUB6n3BduvRURJtWXBxL/hY00o6NxJ4ggN56hyqu9NRhhnMOfOPTC/UXAJP+iR/Krf735
	K6VzcIg6kv6s8AVBcudktM7OzGLLW8LGvJe3MGhisAK1r6EMT71hFDVf5bCy6C6c+bc7Rc6MPP+
	7Q=
X-Received: by 2002:a05:6830:905:b0:864:4b5d:8a79 with SMTP id 46e09a7af769-8644b5d90b2mr3047413a34.18.1796894630568;
        Thu, 10 Dec 2026 01:23:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:00 -0700
Subject: [PATCH v11 01/11] serial: 8250_dw: allow port setup to report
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-1-fe3dc3b3570c@gmail.com>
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

