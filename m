Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391751;
	b=joa7FfJzEDnwMgSErF68VeRQ1/hzZEEHc+pFO6lcsL/KSX2seim71/SHNZSHthAKZP3D
	 /IJUA+StXsG9Ghk9IWDYmYmRx0aSNQGuuoJFMSdLW5OWtJ/Xa1bzEeBJmfMlqhXInYq/9
	 8GiV425R+rUcSxEDEf/o0+E+cD0M1XoptbDfieEQ8cqWEXULVgFR/k/peJjUvb2kEbeha
	 VdKjlX3sKl8N3+lgIo6fS+l+nJhvsNTGzzvuvcw1pr9r5l2+BqUnyOQbCK3aQp20uMCbD
	 R3tFRoCXXQ95rc+q7iHaUnX74jme4WrVrSZfQzkapYBtQ2Mk/i9h6fc+h6otoNSlEAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oPlHokLv63lwhNMDjZSJyzw9+0NL+WxOThtaKBMKCcM=;
	b=RYMCJooUwjMG2QGm5hyagNLWa808LYEoD6ZLJsgYI9RyWgIOlbVP2T52f2O+M2Rnz4rp
	 Cm7JlOmoYCD8rMO+qQX4EOzhy+Ze98EZzyrx5y7ITd8eIhJ6C9r36oWnMyFyqxqzxMDpF
	 5zqHIF9QmENGzTcNwR1erAxUrQ0JUyJN6WZ7DjT6CYKo2MI6Ah9/9ms0973lUwuZPmL2/
	 mbSCqVbVeOheNwT2T7v3JYpycMNPxqsUDCXTOgkKIqmFdK3adzt3fO6DBNvwAEXot9zkt
	 RfI22UKX4+zS/pid0D1m+qXmSBFvfQNfTIPCsendVxif5GAfulv7+FGHjj2fxBWPJkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYmyGgmE;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5474A606A696
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5474A606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYmyGgmE
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86103aaac12so1149213a34.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391750; x=1797996550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oPlHokLv63lwhNMDjZSJyzw9+0NL+WxOThtaKBMKCcM=;
        b=VYmyGgmEKbcT1oKKu10oJncIk+GLB/sB4sE6HbcLr79+C3K6hOHXHueDsawAJV6ZmS
         pVfDq6QfhFBmbZ4O1YwmHFG9BdEoPTz74zldbtcot+J30x3zOWpnVDvetmmGZhJuuFko
         XvJKN+pDVs7oR2mdp+G5U9ZZ8oMSDE2XOCv2aehELuPDjG+iBJI0qDaCkuMAosGAdHSp
         COobQWGYyjT7SBcLOzLd+gS/Yhua11rsUyoajt99A5iwOdcMmZS2DqzAw7gfRyCNzXhM
         S1r0YSAY7zo4Piso2saHpzbNHCjCvATs5XM130itwwkDFXc+3gg++hPTC86UYgnFY2vn
         DvTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391750; x=1797996550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oPlHokLv63lwhNMDjZSJyzw9+0NL+WxOThtaKBMKCcM=;
        b=rFgDP538Dy8Wi7E2kB5MY8jsRrna57xCLbqSDhz467cPPBGxAy8JuZNo9J9owMMpGg
         lLFcJNIP0Yter0QaTr8JCxQby3ibOo0iER5DGOU9kxkepmBOReHtyVXiFKJLgfmFrKjq
         5m9mtSysIlo9qXCeVp7ixZEss9uNIWr8ek3KtWNtp/Tg0txo3mskKUnLACg7tsdwpnzI
         dcxQnx6q2hBoCmYYtwS7AbJHCCEK2qNlIPzIly36Taxy60oociZ/4JDSE0x1UuvQhpf5
         s5VipT5kh70rMyNx0/85kvUj3CvtEol3PygWamnj3QjhSNRvOxcGX/K4+R44nnbAK1s1
         Rp5w==
X-Forwarded-Encrypted: i=1; AL+hErGqDZ0AvikNw8YRVm9KFisNjKBBLn4ARCOFQLX6BEL+KgGwRSyEnYUVAaYx9uPjbgjgR+nbVUmd5A7V@vger.kernel.org
X-Gm-Message-State: AB4q+uEgKP7CGDVpj8+3rz/jlbdL0LG29YgAoIBl8hYXd9sBdzuU+e22
	zHKy5zSuYjo2nzs96dFRGpqtyExXLRUQAbGso+n1LZ2kTQ3cXEbjeKri
X-Gm-Gg: AZFdTZfNxgK4akXpqAASKxEBEap8O+O5H9izg/jvscwHqZqBbMc+bYBzqo0vh5jBta6
	QbHC5Yk5d4ikC1k4o1uLyeXfrgw+h6HO08LPjAZ+wh7Twi+zJkNFiB66Y08I5JzFOypO7XP+1Qs
	JGgN8hkYNH6GZ16bZpaOEgvETqTYTjBVGmRVLmv0WtskMs40wsK6fexyL/XQBvuRNVe9a+miKlF
	e462Bp/+j+njYI7kobg9rAfGZd7jUICkeoA28hfUhcmvwxKGfXR4PXBMy2vyemfcoIjzraMKatf
	cOttwFRnu1KruMVZlxNTIjttUo1WZBZKyX5DwAEwf5GgmpMY4t5efjGcM8+Da/JXcxyUSYzTDlR
	DGvi1XE1B67rP2VmPLJ9d3Lod8HP/O38tyVWAbw0BjA39g6fyscEYccMFGn2wJEK3/wLyf8nIzq
	aUWqvhm9UH/5XS7Z7TTQU7wdYBlb6CT7FN8WDdhGPYl318TUPXQNg4zmaKLwUJ9KWiVqScs+zEU
	itSPriJjglf9FG83WkxRAPMnFzupWaGDohEN8dczx3QuztJSRTBH4TZN6OxssoDQ+SZaF6EjtU6
	PE6bMNK2Bi/Lc5J5oqMLmOx3LxPyzuirDY5VnysFvZRx7Od4VShD9y1wHmQsZTm3YyLNBJ6GFkc
	m3QWO9XXMNwJyTjjAbbr/EgZupkgvfJTP6Y/adUhPO/9n+uQqqNQXRITJM3CxP0fAYyPT0I0tq/
	mE1skAF/XAQWfi00lmpv+9gZju7Fm+dutj77Un7pWTLatHFsqaJo/1EugsIkaOkHVrUweekPJUO
	xAd9rQYB0kI04ITy5RDr3fq
X-Received: by 2002:a4a:d0a7:0:b0:713:d536:1d33 with SMTP id 006d021491bc7-7200147ea7dmr403519eaf.46.1797391750291;
        Tue, 15 Dec 2026 19:29:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:00 -0700
Subject: [PATCH v14 03/13] serial: 8250_dw: allow port setup to report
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-3-5236b215cfdb@gmail.com>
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
index 5414ba6ecb36..06cb9dec0db6 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -834,7 +834,9 @@ static int dw8250_probe(struct platform_device *pdev)
 	dw8250_setup_dma_filter(p, data);
 
 	if (!data->skip_autocfg)
-		dw8250_setup_port(p);
+		err = dw8250_setup_port(p);
+	if (err)
+		return err;
 
 	/* Use the platform BUSY handling even when dwlib detected DLF. */
 	p->set_divisor = dw8250_set_divisor;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 0a2bc8a3c91f..31d0c58e1d80 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -220,7 +220,7 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
-void dw8250_setup_port(struct uart_port *p)
+int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
@@ -262,7 +262,7 @@ void dw8250_setup_port(struct uart_port *p)
 		dev_dbg(p->dev, "CPR is not available, using 0x%08x instead\n", reg);
 	}
 	if (!reg)
-		return;
+		return 0;
 
 	/* Select the type based on FIFO */
 	if (reg & DW_UART_CPR_FIFO_MODE) {
@@ -282,5 +282,7 @@ void dw8250_setup_port(struct uart_port *p)
 		pd->srbr = DW_UART_SRBR_0;
 	else
 		pd->srbr = UART_RX;
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(dw8250_setup_port);
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index ec3043cad899..7a823362e884 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -99,7 +99,7 @@ struct dw8250_port_data {
 
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
-void dw8250_setup_port(struct uart_port *p);
+int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)
 {
diff --git a/drivers/tty/serial/8250/8250_lpss.c b/drivers/tty/serial/8250/8250_lpss.c
index ef390fca1ef6..b1edba4a5731 100644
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

