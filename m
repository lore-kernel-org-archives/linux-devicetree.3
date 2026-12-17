Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533925;
	b=SXVDJazTOlNTw/3P1VoRq2wwogdQ5L1IzF8vgR4P6h9a3rlYXIm/n8RX/U65FBoLnZrC
	 nFeJrYFXb9tp19ZoMwYPqfk4h4xnF+ye6s+dzXLLXj++faRsSl9VSx9qkDxy/3T4wQHIc
	 uE4IseswpyraD/blPbdDrbskgI53rauyiIiICVkiCv8Ucjmn+WvhGkv3d5NMWL4rQL4kM
	 scOsnDuZCHoFBn7lChk2TKqlLKPQJB4nrhURLzQ53uDsWinXYJLjfXNM2TXtMBYvVF1rd
	 6TJ+hTdMb54XFuLn5FxmgTpndpz0Qep5YnQoGFy/HLqT1ZT8phpJQvXopXNDu6jDZBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=i6K3aSxkXy7SgKGN+2lKz5LJgHKmIrqHicw3Nm4krWo=;
	b=afFiX/OtbP8rCdhvryZZ6tvs3/9O3YX4SDXAzcH0F4K4fvZktXB+8cWljyLxpB7GNmMM
	 7LNXCS+uimAhgv6cmQrZS+tVt7mqW+eR2IvWL7v7NwlTMecyPZK04kLrlBF07SWnZmeTV
	 Zq635bqsMPznOQIXW++unDdLqeGh9LPq7bQctqy5YeinmiSzeKyFzyUjjLkUvqROYJLBJ
	 oumN30TrfqqoXxuGF7OsQhPOZhr8qCsFeEW0yBidG9oeFuca9EHDwK6Js7lRDWvf6R737
	 A6siqhVVb5PfOvK1nOjw4E31VPuy3y+JrIcsZ1+7jAeH6shT5W94JHa7y5oZ3zyhMlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWaJSKBe;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC47606A6A1
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC47606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWaJSKBe
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86621a2b50bso661633a34.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533923; x=1798138723; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i6K3aSxkXy7SgKGN+2lKz5LJgHKmIrqHicw3Nm4krWo=;
        b=PWaJSKBeTXmo0lQLXdNVaQoSDsXRXRmd+6Dhc4TuEMGX3aOo0CGtWjT7rMxMHjt0im
         +e4FbeCG0UCbqouAhXilPmMLwLR3v9X/nwG/ETndtcrS297WKRfDkxmx1+b9WnyGTVOl
         SMgUHKkLtXwvfEBDs/iN9qEhlViZNxAnekudWc8T9sDTqLXXD6Pc72ITQrdgdGEeU5EJ
         NcEPTJjvdG0JoAtDd0qK9902yR9X1k93WHX0Rjd/MS/YwCtXuBBFi3ehQrB7x4XfbVMr
         aufh5IGyp56Hx4vdomrQ7/igjfUFaynZ6nQTBLfYSlqLf3uIkpK8kWU2zUY0OY6CEiGl
         L4Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533923; x=1798138723;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i6K3aSxkXy7SgKGN+2lKz5LJgHKmIrqHicw3Nm4krWo=;
        b=y58x6dZCz7LGL63FkGif0omZTDfFDtpt/DvW0VQejufuaQZ+4qTT2bStLAmD2LrgXH
         4Mebn6OC4ygb7ORG5wSlyGe9zvMYYKA82BobG0jWiRNtfbUF0pTnKMks4zZmRYmrK9uZ
         f41N9rno5rZHN3aVWrVlokCu/H4eNlAZ+vK9cH/2+7KTGrINUtfnqJwXAQa66KYrdNIU
         xl0o22qq8O0jcs6peZnS9eXR+NHBmzp7Gmn5qMuahpA2RwvfeLD1U+Q8p+tBJrBbZHiz
         1UACEQwe2TbpwMXkev4TgyuUMLCbb0d40SSRNw1UB+GgqkaG+pNn+jKAHeQ/g6oOhOei
         s/Pw==
X-Forwarded-Encrypted: i=1; AL+hErF4ZFjL8C0yWKhd45rnKSz28/6SpYme6znQleEP3i5JU3GbeSyeQ0bkF7tmaYdwkRKEvRmJcMWFWrGM@vger.kernel.org
X-Gm-Message-State: AB4q+uFzDYXiZR6eNnMVkHg4RZ3uW9vcEFOobFoTBGwYV3nXjTIw+mwM
	Rf+kV8iX6NDXxLqWl1FLP+XdXimwUCcvAGlDIZea8CGxHuVwVuFShjPP
X-Gm-Gg: AZFdTZers1Uae753WPDPCZWgcmaergFnvTySfzSazdBMJq5KtV9uMCtT7Et87ie2Y1R
	s8WEekplfPts2GqrLvvAK9RPfEtsH4hyLbMy9k313iR3jqisaDkxh0LTcQKi7cbfj2o/CtrlFKv
	lcK7RGpMkRUmucegrhReDU300IYupwp/Qt9jBqzlNKkow3i/0e6C4F0wdKAq3q48eszKp+Cc+m7
	fpQoCV467GZLk68enx4DotoCbqc/pCYpa9Rcs7uMx9ZCvZ8xF6+J+D8CuOIOTKrHqPgjNeYDwby
	pswrqYrsn0MPzIBiq6FkH7peuQqBPSg19c3+t2a9t9MGG28oQ/HdtVNaijR7dwJqt6TMTztD+bK
	KlJDJpZ5N1mgKfP/qL5XMtLGkxPnCYCLAhrM1pZRNHHM3pHrS3E/NwFD8DpddwqbkLt+fxJC1Xr
	c/J8skMVu485c/Zu0b9NgPp2aP6izjhdgHRZbHciFAyz3v8to3riz1/2IcZdtkS27eFWp6+TD//
	GJG2FR0QMkb3XvzVuu7YXcHNQV6HPbyI/VR5dLFS4nRT2953G98CmCANnExUTdRsL1p2C5n/qFA
	O9eVLyxLtlLHzT6DTSqdG08aNRstca98ZwYdMSgC5gaHQVbZzTCQg62v6KtXgVIQcfjv0x0Lf7O
	RyS4K94aPsQaXOxFsONq7wFI4K1lOjTDmOKk831Yed8Rm8CcwXTby5BcH4Z3v4CVeK6mPKOBYKO
	Ez2u5v7UqZIvuoLFnJffny1L/NbWpXbvz3+JJOTmfXryupBMxo/CnwyqyPZv7CRK49XHpv1XA5E
	Ug=
X-Received: by 2002:a05:6830:4408:b0:866:14ff:2603 with SMTP id 46e09a7af769-866304b6025mr2420982a34.22.1797533923629;
        Thu, 17 Dec 2026 10:58:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:34 -0700
Subject: [PATCH v15 03/12] serial: 8250: share the RX trigger conversion
 helper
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-3-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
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
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Drivers can supply receive-trigger thresholds through the RX trigger
callbacks without adding a legacy port type to uart_config[]. Extract the
threshold search into serial8250_bytes_to_fcr() so those drivers can use
the same conversion as the generic 8250 implementation.

Keep the implementation in 8250_port.c and share it within 8250_base.
Include the unsupported-table check and preserve the existing nearest-lower
selection and highest-encoding fallback.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_port.c | 15 ++++++++++-----
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 1f4f66321d41..c3fef712d42a 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -73,6 +73,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 92710e1ae7b2..791100b3001c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3000,17 +3000,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes)
 {
-	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
 
-	if (!conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
+	if (!rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (!conf_type->rxtrig_bytes[i] ||
-		    bytes < conf_type->rxtrig_bytes[i])
+		if (!rxtrig_bytes[i] || bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3018,6 +3016,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_serial8250_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0

