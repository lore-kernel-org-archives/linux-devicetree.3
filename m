Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894635;
	b=x8UznYC0FTnzyJi73Gxq/f5Ge4yy5gxlDsptHBHDhYpDik/OMjBLnJB4WqEOd7gC77I/
	 8dt8E1pejpGzo7OTWUOsBcOGk9X7Uqta6FKxvQoC4nE1yhNNTCTogZfp2sL2/dsI8kHTG
	 iqoeSRFfoopb9IOVsO/RRN072y55Os3+/5MWGZBD83MZhncorpGS+JT43CJga169r8a4x
	 27kmKrmWeFM8Gi0kVqwUGeqkF34drItXn6UQKuz+FMj4NMsj+JEHp0iztmw/Wa4TCo+t0
	 eyEGs4hgpIpCw2nEaGm5NdJ4BuWVQy4Z0K5MXlomtH+feNEvc79AZKaVP2LAyuKL3fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
	b=q/GWjLenApjMTXRtqjMVrgykbpUIQKBxn3O2oDHoP5HZqLdefUQiWE3C2uzWPfikg9FG
	 qcqUbI3+8rjwLmYmRN+nhtITiyT74T9SqwAPUsSqUo27R4C2KRlCwTS6IKXqElvFprvzN
	 1YbfAgthYZpt4k/2E0RN8mGHblaSMCUPN2mq5tT/pkJB43sNFz8Px8FQARcARaJgwnLm7
	 45coLih9DmvWb4M9MCP7pDbHdKCygIBdkrxRyAgvVf9f/xmJtzXRaR5pA5i2eIHoiW1uT
	 NZVBYpiTEPYaWyftBoHWbtDyG8aXIhMLxb20CqV1hhhaAu9US0M5005H/YlBXLtREUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hX2imDYg;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3B6606A686
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F3B6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hX2imDYg
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-862b3a39d0dso1036662a34.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 01:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894634; x=1797499434; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=hX2imDYg5Cl11I8w17Z6xTE0fOTA3D4ETKTA4Pxnn0CNYhmSBsL4bI+Qa1RrNIu42K
         1MfjLg5N7v02eZTgaEbirOxuWsSMeHAIZXkC8WGwIpQWcj7phAV7lJeRYdgXEP/PDd/z
         qaV+KK/6pTtcCyFyVbHp55CGf3r+G2aC3fys6yeePYGE3dO8GgE1FNPlGXU9pfVhsx7g
         qopibqEYfbS+bHqVHwaXUUP47R4uyHVAKq2w6IJU1WKaWZoem8qviy1o5zpwetQjVRGR
         hhKdEM97TgKmFkS9NtLUM/9W3N83WQWwNBfoYS12p8eRPigSPgMnKtn/oUULaGBfd6kW
         XHWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894634; x=1797499434;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=wG5n7zWSnPwcJDn8mGiPIkSAMMMOGhWvYwvaU+K5W9Sj2X0yK0Css8wZ+jsaiua00v
         SwW45tfRHboRqfGyLc45ks9thdSBGFcV3HNcY5hbL/O8Yd5lxbBuzrq+eCw02T/86nOG
         FjewMugcKXeAjiPEADRw8NIB3QyUsxBH35Z/yHk0GttFQWN6fHR9IxN8m/e1DEobX+L0
         w1gXiGXiAHaCp1Abt93WOsTIwh7vIeLco3CibyL6Ma36+itsZZRCKpgqkPrSp3qau+ss
         4r8eF/Ma/jA/Bj9qtYJu8kZajee2o35aUC4SZm49ZppArjkL5sDUVvJQUdqCOWkrB3M5
         yEVw==
X-Forwarded-Encrypted: i=1; AL+hErG/0E5C79LJ5lL2p/k//39h/3jsTbXoRwgAVjSH+XLTl8igO9ink51gK2I56kdhpcqJ8G4PE8VwHLOo@vger.kernel.org
X-Gm-Message-State: APuU4Z/vBtIcp+/He/3C/LmBW6reHvCB6BMWc8wKQqL21QDcsy7E3UNr
	M09oAeBck6xaM3a+KNnPynPYRTwCkDMmK39iAS4F0Ss3/jDlXZON+V6+
X-Gm-Gg: AZFdTZcICoe2BGRIguBAUUHDxpT7PdAnnkGRrwzatGJRDzOmbDojcbbbgVTEbgqNaMY
	UbejvHow5X1h8uC/F/vsmSfGNTo2nLQ7odriEfntR6Xud08D+V9qq6ZFQJ6TzMcnSDgwi3mLe7n
	ffKk6jHjE9UVR5k7maKtlBTpJ8kyOj/0tlmPij4pnGGmO1tOb6yLDkA4ivPdIBRPAXjycAHOISX
	zGSKa3KS3wd0uVTwnH97FW9JSAUDdiRStzXN+6ZXVCi3xQQJIZzRe5NuRDkFKIMgwAf4w9zjT8B
	pEESmkT+l9NIRO9ev4wQda4JGnqPr/Vi+C2g8W7lT7GV/0x2/aGzXW4JdSQG+3jHp5KxfjZEem6
	rIcLuuHBZS2RgmJnxagWh0FUvwiPY52VRUh64rbR7jljwKO/dV33EMDaAtFdrv7m1btJnfK8ICg
	MumqTEOfC0k5rETU0jRQ4fpOJJMqReVikYM1zlUoH4c1Hmy6AWiuEXV/XgxVeFr47IR5Hj/p2J7
	OntduSGJre4235GfKQqiNy0biDGVFEdw4bTZap5q40MUnmnodsoO2xFzTl44k7cRq21G0exYZzK
	ILygx6sgOBaTq37uMiPzARnNEw1JI6gVfrpq055+Tv4PHMcarvflUXdtI4pbVfTdZSlE6jjdl6v
	Tx20ahvXkSnYXWQEZ1u3zPrrw6u8cGwilG3l1TJPocCv5Q7eFdoPZ/aH8omam2w9TDsoZbjjcDi
	dF6MUai/IQ8rUNTNEmxPea/+d60gfCkNRAqdG5SrIjxNJAyaipDX5qzo4fh89PxZYIoUj+A3BZi
	VI=
X-Received: by 2002:a05:6830:6815:b0:864:5046:a40c with SMTP id 46e09a7af769-8645046a4c0mr1336632a34.30.1796894634363;
        Thu, 10 Dec 2026 01:23:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:03 -0700
Subject: [PATCH v11 04/11] serial: 8250: share the RX trigger conversion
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-4-fe3dc3b3570c@gmail.com>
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
 drivers/tty/serial/8250/8250_port.c | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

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
index 31d15e52a7a6..cb882a388e02 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,16 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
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
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3001,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0

