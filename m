Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391755;
	b=HQzABlsCvkb2i1oMWiDWGDeClqBlzC0aumHUssZf7d7kVEYi/D7CyKyuNZ2aEwBAziju
	 N0WzW0D53RznJvPQ+YIDNN1A35uIoe4TEy10IzMi29D9eEY7k9PuWgziC+v9F05d32/df
	 D+GJU85U4ddbTf6lmQ1+Lc7s8flM8MG3EEzcce1zqGT199RixbFrLcZ/8bJu3sI5vR6Mk
	 nnz7dFR2UZ2cD17HxbPRF/lDoA4gyEXgBz3CvjKF25LylC65E+acfSKVECMGIX5nSkanZ
	 3GlX8yjN41dVsWtgML/hs+r2KoJHUFsZnyhAg5JDUNppG3/6ZPgSUJCIZ9H/SrcDSVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ECjmxlE9Ar95gxib0tLXdF8AlHXSCsDT87wB0r09olM=;
	b=QvvCVlYMlRiKJTSWf45DdfZTQq8MK3iQva7nhy7X4flJfkZizyiKSiCtx8l22hIY7cuJ
	 Y9LhO35UjPhEpClIvGbl52yxmdFymA7d3xn88fWLGi+yhM5xe/PuxZALc04zX6Ot7N9TQ
	 DdtHeqrPmgPUaLbgpLKCItjCje/HLLEl4Do3aDsFviBoSdWt3kRXzDC3zYgjAXYG4zP/y
	 Gf+t3zuLtm+HSO7igEZfyodq+WbkiilBQye6XNM5xp9lfCfVMdXV+1gXREf6F7vou91Tv
	 wOvEkw1NG4/4obbj6SW+EcuKnnZAoORdQc+lbZd/6nl1cputfsYVQNEjDB2lmOVgdnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMyjr46W;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA693606A683
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA693606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMyjr46W
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-48e94879f02so569637fac.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391754; x=1797996554; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ECjmxlE9Ar95gxib0tLXdF8AlHXSCsDT87wB0r09olM=;
        b=oMyjr46WG3PIZpK0XJ0CHd4ECOBQ433p22nmZ2gOjvUVGIQM/IvGSb9JSqSgdgtZoE
         L+6bvkI7E+LvUxJ53cBdQUHEUfeUHG9QIvBoXITzgyd9rR6sFbrDx9nThx23oloG4Dw8
         DjLHAF5CnjK+rcBWZRkbS2KHabUlevnXZYP3tzcHCbgaGpWm2vnmd6LGS6Amaw+req6h
         uAf1CfL7nC9yDuirnef/Dw8c5b6Axf4+DUJMo67sTI6kk4jHsKu0CZpAsh2Huw2Stl9i
         ZhCEiAqadeQBFrn1qY9xRAX72mBAXeZ9MwZ94KMy5QFi0Fv6tm8uah/5X4Wj0Auk9BtZ
         6EaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391754; x=1797996554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ECjmxlE9Ar95gxib0tLXdF8AlHXSCsDT87wB0r09olM=;
        b=lXFPT+LxMOsO6GSHx0Gb6oDIjCJ8BlIJTs6UNC25jy/J6hAZ5Hq/ZMO4kPmSQiCk8Z
         lbtVhKJRVMzycVnCi3jAyoXmRZ0coz+k9VMgs9tULU7hSL2Avm4mvJTmNxG2IiEGP5qF
         gP6ZUqz/tTY8uxVhyvlUyKuRhUpP1I9ldPC6Pz/QIVJCrfUjNaIa9euCkwFdBI/SsdoT
         P5U/rpNB1GJBl/0XU7dT8fO9D1rpAvZll8DhAdbbc2rnK5nCkKLQ5hbTdmghKomvi85d
         z3hZtkAEjUv+azAKllyrtgP5TsvRq3iapaayccpS5tz8KAHy3IxRfMhV3bq3P1MtPOfV
         ImHg==
X-Forwarded-Encrypted: i=1; AL+hErEyVh+6+FFoVYxyfuuOLfYcCJGSH3b61s4dvnIyxe97SNa9Rs7WpHnbtTK27Hn9YK3SFtOOq0I/MdIh@vger.kernel.org
X-Gm-Message-State: AB4q+uGeF0Qq7j8X20/ID/sIgPJKWgTDYXBO2/+sRuYusJxzbnzvAKiC
	kJec9KsuyYiBhFu9yKhlQkN+wni6Kkm5Z1UuEzAEIlmfF1BV3Vhhqq/u
X-Gm-Gg: AZFdTZeo3pmEStIR/UtblFhrAC430zZO2EtlI5RHcMzWkqbymGj29hBkzgT0GVxqIld
	NTcalidmkJXXkoGuageMBIsuMdhuDOkBVtv7fpUA9Bz7HG43Tvn/IwEpgcmMizy7v3Og4jWCAiW
	nqR3KIXQuaXzD5NvSGMmO/DBEx5MAuK+s+8/ORCF44cIWPD+oSljpQ7/tSTKNfMKphCJ8uvkr1V
	zu7swBZYa0xLtou0sVN9NuOxr8rowXJEOLJOBmLzw7PhTS59BPZ0sfgUyOBN3W+HDmeTwVLvevG
	KUuDciwRWRKQYnJY3m8Nlx/P9K/8tyRy+pSf2fv2pzI42o4llWGnpaucwFrs23dNvyHS3IZ3vKM
	lFJb32VqzpPGrWYUcQZMMHi1pI0YxRUTtYADs7J3jKWNKYtKIp9SMZ/RgTrkj0m4ksW+p5EafIG
	aRC+v4WAi8AK8mDYNB7JGUPx2zhSgZdTXlLnsOeGpIMjpVLPAKv/XtTXlwwUbtSq/LvcCouydzj
	DpFpUVjuKh4U68wlN8eT2Gs8uHHUtcHeNai+gMDTfQ+TCj/tn06hC4Gdcdr7Pyij13yqqKsaKXx
	vtRqgUJn9oiqKiIh1cZut6fgjdCFayPy7twx4NW0K0cxlJulahIvIuNeiidAYWpDZVs43cWKmNi
	Xm2+w3GCE4t8NfL8qLaT+HsGpuqaf2Na/z30lWttFXN1DqccFxSOsa9ZhEFjaOisht13mLp3yyV
	aQqMIA/3ZPJVbbBJL+KUmM5pDubZBlVbQKEL8iCnYXw4ItlbXqLtyyM9dyfbNoGqZx8dKjKtpnC
	ho=
X-Received: by 2002:a05:6820:4a14:b0:71d:ffa0:b7da with SMTP id 006d021491bc7-71ff1e307f5mr585245eaf.30.1797391753926;
        Tue, 15 Dec 2026 19:29:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:03 -0700
Subject: [PATCH v14 06/13] serial: 8250: share the RX trigger conversion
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-6-5236b215cfdb@gmail.com>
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
index 1da89dece800..a546c2c09807 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -74,6 +74,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 39e86b3d6eb2..9aefdd227251 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,17 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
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
@@ -3002,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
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

