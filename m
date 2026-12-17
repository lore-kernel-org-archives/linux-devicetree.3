Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533926;
	b=O2CYCfNVTueJPmUbMkYw/+0915vv5Zcq6qRH2BupeRWMEvFrT1slhsllXge4L4Nuqimd
	 H6HLgcUYYrWSvz4TgftpmbOlmU9vWoGJhHLg9Ykuv2QDQTBAVb5Vq4wKEIkaA6tvmIoJ4
	 aiUGNULgOXKAnKE2GkNyxIvj3+BD9VFnqBQlfgDENY9jANlOE6oqpZk9ytOvi/iY25S9o
	 7kaKms0IvgcZvcK6WTkkxdzYZCXyIb1YtLCbw628N8ge80Hb+DYuqX1Zygsx+WdQxUc9K
	 Ry1CIrBDOcaJpnNPsuB/fQMFiT1SHq7HlOxHNFpGpXu1AA8oweaGmuq4Pv6JqrpdnIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pBgiRByqTwpNhrMIlMsvasf6ZzlnJhO5uL8Xb4PQ+/4=;
	b=r9rAsuPbd0XF2LDyz9ZWn28+/f4EIlSjboLZGV4DUVXp+cKtbx3t6nUn3glm7Hi/sdNI
	 koEvBaLjmMpLdrjM7yOeEchwUyyBRZoFqRPF6a3TcZ8mgHp/j1W9H4NlhNfehTz39hB3+
	 ZOoP/4C/CALDAfDO5mxYvjD9SDHqy9Qu14eX1ALEGUc4YTQxwfZLXWmQRr2WDb2vB4l0A
	 xRVpQ2p7mJiqBwV9xEosjy7PVU8c4+bZUDJAOZOBKTUCjAt/RLofiU06iKylR20ewgNSj
	 DA/EM2KauXK+hkUWu6wVcHcpoCWvvg23RrPfHK0XgtJhsAXmeJ2bPJdQsYm50LY9ssw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6JaMqrG;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF05606A6B4
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF05606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6JaMqrG
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86621a2b4b8so370352a34.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533925; x=1798138725; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pBgiRByqTwpNhrMIlMsvasf6ZzlnJhO5uL8Xb4PQ+/4=;
        b=L6JaMqrGxe43z+/U7xY5olMPd9jkWGi4lDMTVGZqvfKjUZiJ7uiXH1LgbEBVJGE3Op
         Dp8BvIy1m63ylSbwg4aklRP0RFSSK5h+F3id8358ZwAEh4I68rAlAtfDxqJrBseziKFa
         mA7Umbcn9nLsona9zn0RFsvyg9VOXVXZzYSLGcp4cXRGNQLj9Jp8NholjyUHUbOjtc+m
         4kUyXkb08xaaVthBZlOczslA+R0vrVE/WzDuqU8VXefwA4mEsr48tOHWgmTrSlKXFQDt
         Zciy4ZjRml73JAkQ77yeWzY6Z/a/Or1SoszBPssJSMNkhomiZiQKo73FeOboJlAGXUGK
         z3sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533925; x=1798138725;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pBgiRByqTwpNhrMIlMsvasf6ZzlnJhO5uL8Xb4PQ+/4=;
        b=O8g/eJHDfVELrCBRx6QkR1OZ3TWLw8dYULXTYR7BHrgjkajXhD5NN3tlCHQWto1NTn
         KGpwRKue1ax2K8WCxhK8rSjN4+HnapKSGEuyUsYtl5bZa6IdzCSo7C5FqT8B5cQg7jmT
         ziSkzGtCvFiNjrgU3b+aVGyqXQ5hWUiQFwVxPnsE2xWKhZXZRP5lz59T4E9CEVRHcsLB
         wDk3LA0Eh9oHiyUF0aTTTNCv4KCVEpOdjexrnXAQ1Jccm3NZvwv7oyYHswPiHPI3ziuu
         RG86QnRNnTB80xmGgomOW+sBZItpS16RGHJS0CAx/AMQ0Jj1DMnufADfMLJKZqgGUNjH
         O2hA==
X-Forwarded-Encrypted: i=1; AL+hErGF7f4noUX/Fb9dZmH4fhWZeBiO12sFQVu/q6xbHiuOps88xgyZ7LG7UwBPU7bgYd2NyGa0Lr5g8xjA@vger.kernel.org
X-Gm-Message-State: AB4q+uGYmwaBpfc4Z2WeBEUZVECeY3k+VpO3uFrC1j2lM4YurekRM85H
	n5g5tPv6vVKZae/igo+5OOLB73IvBaLN7lID7I/uD6oKS7T+XfUcEsMQ
X-Gm-Gg: AZFdTZfYAIi/xpEafN81u0kF1nnEW8fZQvQ9lS0sQ5VpF7/rFkyP6qYtzNdXglT2HJ6
	kvw+YP+xkc0kkDk7IWRDNBCMR8hr7S7TgyCAGZc2UWiC1bFJhAnkt5xjDJwxOmuwS8K/wkfgf+H
	eqsHQRI1Tub1YNT7rb9TG9rVQ0xTHZcOXwKB3BciIMfL7wq0xN1ge8OyWH3zfjGV2JiPQqfslCp
	pnF0XZNF6jWCFWaF12Dje4yuDLY4O5OjNakm+DqMezMw/0UeS/Lt4fnB9IY/AELrqWyMO0eSQLe
	E2Id9wt6VxrZJ3L8wZlIAQ7qESkDJdGdHQuEiDVSKE8Uc/Gr800H6hervJV6LOLy7QND9YiWGLJ
	G2JwalNGWOZW2zRRM1SGwIYxisJ5iJox16aHhUGpHucJllvRebrr3DweFQvT+j7kSbDByHcTdzr
	nH5qVTaU3R8c4x4n608/nBlfQevD2lbL1RzRulPVk3BhmfvenB00HI4ILuMjpYt6JzTi8BaH/lN
	K2qMMriwGcxHwSljtTDr/7Ll0Smkmwysiu5esxXYLVKhtKI1Vdq8Q+BTZ+oS3ObDUZAFgsXYKOi
	N5TeU2Znu3NUF0nzZm5rzbNQ/+hVykR3iotZnZ0SnlkVCetdi4ZuTcTf3M6hbYM3nQZpgPXr4Xx
	rHRcPfn0p9pLxyiBC0Gau/1i9+s1fji1vzaj5bxUcJXcHE/vfHcgEY0v++FhvKVAbYvhRxuRcRn
	PegSBZGSPaQSRgntT1W40WfU2vYl44ULTecB4FUsbQMMZFS9x3G+p9JjlySN5avtc8yXujnjynz
	Za+euOW/E55zRZY2nQQ2vVe
X-Received: by 2002:a05:6830:44a6:b0:865:c53f:2d1e with SMTP id 46e09a7af769-866304ab077mr2150345a34.26.1797533924667;
        Thu, 17 Dec 2026 10:58:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:35 -0700
Subject: [PATCH v15 04/12] serial: 8250: expose RX trigger controls for
 custom callbacks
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-4-61903c94db4a@gmail.com>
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

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Only select the group after identifying the port. The serial core can
still register a tty for an unknown port after the driver releases its
resources. Clear the group when reusing a slot or restoring an ISA port
so a skipped or failed probe cannot inherit the previous port's group.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 2 ++
 drivers/tty/serial/8250/8250_port.c | 6 ++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 2b221cfed8e0..f2a400e9ede3 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -835,6 +835,7 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->port.set_divisor = up->port.set_divisor;
 	uart->port.get_rxtrig = up->port.get_rxtrig;
 	uart->port.set_rxtrig = up->port.set_rxtrig;
+	uart->port.attr_group = NULL;
 	if (up->port.startup)
 		uart->port.startup = up->port.startup;
 	if (up->port.shutdown)
@@ -961,6 +962,7 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 	/* The fallback port must use the generic RX trigger handlers. */
 	uart->port.get_rxtrig = NULL;
 	uart->port.set_rxtrig = NULL;
+	uart->port.attr_group = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 791100b3001c..5647ea54d585 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3120,7 +3120,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 
@@ -3152,8 +3153,9 @@ static void serial8250_config_port(struct uart_port *port, int flags)
 
 	if (port->type == PORT_UNKNOWN)
 		serial8250_release_std_resource(up);
+	else
+		register_dev_spec_attr_grp(up);
 
-	register_dev_spec_attr_grp(up);
 	up->fcr = uart_config[up->port.type].fcr;
 }
 

-- 
2.53.0

