Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391751;
	b=I1Jvgk+5IxwNTHZMuPPtazpLrhjmPb0LUJkNnDip6PSY71LNgm+wI+EvoJMEixNzBJy/
	 Rvj514UDKYNKab+U08WiC/U8BtpkPWigrt1cyjlMhcqQ5r0CRMZITk7Pnfx107hUfFh7y
	 DRi/TPKq8PjWTBJlIuxwZeZZZcGP+h3Ptq8rIsHZ5t1RVdlgbii0s5nAaajRx0AUaXbwP
	 3ObVbcMfFXRAldYFA73IbCsHdxz899x5vM9XgrnjaQjh6w+dCoY1r8NiNRBIgVYujilnb
	 g3qEpmPldaecBEg4Q9C1rrzdjjdv1yW7Cz/UR8U1/XY0JzYaawaVK+LZ877Vb1GKLHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=YDpc5ddaZBq7hvUSPQynKoWN7xvPaM4UqFEnOjGoyXs=;
	b=qquczxlwWBeLfBe3v/lQHBBHpiiYYUx6yveNGCCWSHTR4pJ99X9fmTTyxEDBsdRYfAFZ
	 3ZPB8DlJhejzPX8AiT2nviyR30ww4kuprODHTPgdz7maSx8fZMFKtkigc4fMSoU4Yu13i
	 Ru0HrdNUtg4QTtHuHnkxYAlBE6h7uUQmObeqekmqAs0JD8FYDS3kTeeBMckGXswHNOieT
	 /k5HDO5vOOTCNbLpiPKK5J28aMfoB+k4jJs0lNZWVlWMfs2FcDLiWOgIa/57LBTJtarrm
	 t072gz4FU5zk11EqH3V8q5OWc0qeXugqMj6tnlQWgrfeXbiIlfdcWuTPjMO5Lq3ZCUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rrvn32EH;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D9D606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D9D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rrvn32EH
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8661bde0190so185323a34.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391749; x=1797996549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YDpc5ddaZBq7hvUSPQynKoWN7xvPaM4UqFEnOjGoyXs=;
        b=Rrvn32EHYDzxTTY6GfZcGy4HHoEERAd0EN0Yu4qTlRpQEvgX6zoKdtCBPOiaXMa3uR
         m6YnmMPEOLpZeFx7Y2R8A4U+je8UxMBgafEYyqIW1InLBFu5ZVdr3Tv+wt2xbH9ETeNI
         bt5YSbC5w8YJcUszaC1/panZWIDSFuwUzrJHbbPlPE9z+VDDbBEPQ9HzkHgQ9W/gX7zF
         ku5qV16Yq5M+bxuPLpuUPXYobT+oqBUIWWxIKwCxNnmZ5CoAw8sOHwHS3PehQRYD7xid
         YMI8We9rXS1ovib45pUhAx2fGPmIWtGJfO5aRjNkCtJtZlZ7ADIFg1N7Hgzb+hmjgkR7
         yrMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391749; x=1797996549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YDpc5ddaZBq7hvUSPQynKoWN7xvPaM4UqFEnOjGoyXs=;
        b=OmevboNyC5Lke/GpkuEzQAzSGbdRXgDw0gYaIp4Zi6wCiqWfAnkb/hyYHb2Z5eZGH5
         vHwZMTrVsWcPGCtU+Jji0DvaT/MtW57u2hjgMtj3PryhRd5cRNKbXQDT9gaxZZzjLyfL
         3H3sSds8lqvvLJOL1FZa3OmLRblpabXA5jtNyOogCvsCXnKiowe6ly1lRbXCXzzcRgNH
         ILfHMRYRMNAFAqSNUEvVnHD1RuOt2tDRNLGSyiKSHuIO/vZZEG+JbSh+/N5eoECs25qd
         B8FHa5Pul7C9ji294qvzTuu87U3S0tfhAEVREsgFY0e8tCKntqx53rt1jYFybg0w19N7
         N/Tg==
X-Forwarded-Encrypted: i=1; AL+hErFTX+G4CvoS3HG0aRpjWW5BthtkulPFkf+pzOMHwnEU2uHpy/IbUfOwwSxU4xKOvylk4EJNEavlV/oe@vger.kernel.org
X-Gm-Message-State: AB4q+uE4RK2faa67JoflrFjxlczrErcvmFrBccyifnoPvcOEnz1TB8BD
	z7eYgDqSjJ7xed44ADoSRMIUQQixmAgpiJXObj0N3T8fhJhhrzLzWAji
X-Gm-Gg: AZFdTZcAw2FNMMdmRPeTZYpqze3uH38OSpvFH143WDaMYsiyOIOzUp7PRCWVFCCvoco
	p4hAFPs5gFz/PPCU0pWYjNHkhHRQowGDGbFsJf/ZHl9iONkyQn+b4O4asBca79AoywwWodPY1xo
	eCXhVP8OaqEFdVAMQ85hNesV8LLSxl2pCGhR968nVLDJn6eumXnAK3+qtvNc7XXUdWJX0RTUHXs
	ymKjck7HO1gZaYUbQzHIDuMKXrJDJmjkYW1uyP8IxE64habterDSDoShvphZ1JP9hUn/H8fdwFJ
	5WMsU6Fg5GXZK1Zug+e8zJJCZkE/Mjj7zkZtAn4orDT0Lxv4jc3ak80UcvJU0RMF1okf6/6TQHc
	Zs1vohmV6AM4lB0hJy2oXE9DwffDv/hQLDKFOCHb1spK96VTZmvBWsEi8pqG9G7sl97IGLrnBT2
	4xUHbDKcgSGuC5Oov3kAiFoJT6jTSInUC9PzAKj8I1FAYt9knzeeDWYUxuvTvaN4MrQSxeJ+rdW
	5WJq++qbr7MfK4U1GcjqEOyutSyuk8XNu0vZqCImDK9jRGwgoUakZ2muGWfSWEzbnm8Oi7/oZET
	7g19TTa8oKNgjcdqRWsPlCPXJ99U7+IOCe4uuXa4ISTGC2gUG/ZBPfEfJCqQeXfY0GNnWXD+BLw
	4KjKVnVipT9PG8TVufzgrj7EHTTcD3ZgK/dlzBBi/gC99Js13Try6bw+uOn9sz8osxYEeKnU5BP
	yxhHH8cHB3zK72ZJgxPO4TQ257cnvMwX0olAUMLROqZBgzsjO6N1bgb0gfofe/3EPTqSvtlSk53
	SY=
X-Received: by 2002:a05:6830:640d:b0:824:e29:e00e with SMTP id 46e09a7af769-8661cc8ee3fmr651927a34.20.1797391749234;
        Tue, 15 Dec 2026 19:29:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:28:59 -0700
Subject: [PATCH v14 02/13] serial: 8250_mxpcie: bound the RX trigger by the
 hardware FIFO size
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-2-5236b215cfdb@gmail.com>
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

If TIOCSSERIAL raises the configured FIFO size above 128 bytes, a
write to rx_trig_bytes can select a threshold the MUEx50 receive FIFO
can never reach.

The driver checks only port->fifosize, which uart_set_info() can replace
with the user-supplied xmit_fifo_size. Check the physical FIFO depth as
well as the configured size before writing RTL or updating the cached
trigger.

Fixes: 4412f9d0df9d ("serial: 8250_mxpcie: implement rx_trig_bytes callbacks via MUEx50 RTL")
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_mxpcie.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 0a3fb63991c1..3be75d2da1e0 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -48,6 +48,7 @@
 /* UART */
 #define MOXA_PUART_BASE_BAUD		921600
 #define MOXA_PUART_OFFSET		0x200
+#define MOXA_PUART_FIFO_SIZE		128
 #define MOXA_PUART_TX_TRIG_DEFAULT	0
 #define MOXA_PUART_RX_TRIG_DEFAULT	96
 #define MOXA_PUART_RX_FLOW_LOW_DEFAULT	16
@@ -261,7 +262,7 @@ static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
-	if (bytes > port->fifosize)
+	if (bytes > MOXA_PUART_FIFO_SIZE || bytes > port->fifosize)
 		return -EINVAL;
 
 	serial_port_out(port, MOXA_PUART_RTL, bytes);

-- 
2.53.0

