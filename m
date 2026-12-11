Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012845;
	b=fnvRKB/MSahl8LVA1JjFA1/LKp1YfwTEui7rdjxR/Yzevtg84u2nOzEheC27ZXxj0Y08
	 wSK6roLk7WoHrvyYVi+eALz/TEDUAFZC+T8xZ6dmiRnPmuScdIgMmDstb//2bSTMPjd3I
	 INucppoE2U9bBdz2RCKAEqEaLAwdNXPDNyu6XsX68paQz3CYt5B08ZwQqoWZm0aox+m/a
	 dYhJa/qRvpVWR16YjtS24WSyQ9jT/3ZuShaO+YBOK1lUWyUCv4MueSYkEdRhzWOQBTDzo
	 8OMWD5ClKCMAzD2sB4uPC+3QrMtj0zcPK5bfZYYcPyVoLo/1IHJCgGfiGE6DgLVqoLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
	b=xxd7o1fmrvC4DHuBTe1qUCbn7U/PR+HCbvRloaLfZ7/+4dHVg8UR2xe57puxy5DZ/tP4
	 fP0QvMOiEgB4jbLsDfeld1vjdAiBR3nk1gYhd9M0wjRrndda+0ICS9fR+YD0neEbCI8xd
	 Zah5NLdmT64ZytrY5gtQnBffB4WsLKU7aics8+FL9kKw4yPWVXQf9K1nDJqhB8nDl4sCt
	 7FTW4VQ8mpJCOmvmHFgaj0Ds7gBNiodTQKXFCdHQnz2fHuBFdIuXnGTVOL1tnEoCSEMtJ
	 bXLPFouHFRxF4tDEi8NCATHzYYwUORkXeTRD0KBxeyryk6qbapcFw05tBWtcpzt07kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYBRE+CP;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21147606A68B
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 18:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21147606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYBRE+CP
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-862b98b2e47so628142a34.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012844; x=1797617644; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=uYBRE+CP7YWZ29J54Bwv4vvr202G32zq7ktSTm4wJKxek5kkIrf14D4kWTzcGBm+ME
         +zJ3qp/MIayUZOd+jvVg/O5IY+YYpWZo5lQTKD4rWfoWwc4jQmPsAStD6GGdqFGzxaNc
         2GTicmlpxt5R32RyWju51nzcaq9/vUoyTyJmUTMQdaFpuW7zWPt7XNHfElP1769AjmET
         l2siyCfwlIuGnouAbH4+OccqzC53JmYKTLMt/zwrRwzfBSnZV5vOpiI6nCtx9WNgj12f
         FQYbTeI9jyzKQeqdyZAV4NYEKvaH/FP5gLOpuRxeA04mL7pXujg5/lZpgfIxX4OBZSqP
         VCQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012844; x=1797617644;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=QKJ/Y8/vtNQgkPpnYDz128MARpySySQE9kWWT8heBg8C25PAO9VbBcMKjGCKXvzWO3
         cxmYG2T2BHylj5/d8f+tp1thqW5oVVj8N1dnQmkxgEYcYrylXbLh6R4ywRl5Q+b41ZnU
         q8HBJhgFtCOqeQ36oT2JOeillSZl+FYAxdDBnkGBl64GGQz34nzutJh1BmjR7MohXi9y
         vCVP8FyegsTsWFcUU1q2luQaEREJh16xVi67tx/JIryrSb5eFliQTooQEStxYjTKlKqT
         /Q3BA0pFFmxjWZDEg0BbNSs6dx8pxALhuuAr6OgKjcbvD5x/G/rWsS5+duEm5clPEWy8
         eNpw==
X-Forwarded-Encrypted: i=1; AL+hErGm0sPYYAvXbJinqrlwLWtKVRpjVWi5MT4AM0Zu6yy/PoF228VsyNBD9MAJ7CFbGSIhK07oOhEzTkBC@vger.kernel.org
X-Gm-Message-State: APuU4Z8Tue8Z4Xw75GrUAwhVQ20Ve+8lIVNyr40dNwbJA6wbaCcSLdq2
	NtTHVKlV/W2ilW5Q6aEVF1SyTqQXj0BEK/dBIO3kPidNDbmS71afCtR7
X-Gm-Gg: AZFdTZenTeR0e1mM7CGhx0OsJvv1nMoJtAhtjZypBTOSiRR/p20sq5gFKR5zAsXmyCN
	8VSr2rW7dMk5B/CA0rE2nv2e+0IHtidlGp1olw2clSEyBobo3FqdmIMM86UEKv7kgn3b6SsF2nw
	K4KFye4Ckt0ayqlN3BGO+cXNoDUqvGO8HdXX30cQumH8Ei7LLWOPFZAfQ48ccMnVVHS5TU/1h2V
	6UWOM6prkhBtbVwUQUTiMnhrIT+SFHjTxJ6h8amZ18mVAJuF0yACLkcWKDQYMlGe3MLBL9BAh2W
	xkbAkEj1sIcg8ZmfMVw03vFLhrFxDAvjGu57lKM0pl8GSx+OnSFz50j734965D3Y9ZmCq1H+RHb
	DgQcpQJaQEpzMkthDHk7E17dSTj86+e6hPQHMfnQ0PFUQnRoXZsEcEoUDk6pkcY0ZI276GKWe2I
	T1X4KahcC2nOrvyW6lfob4+frRS2y88KyD57rDM0TufuqrpOYEzk0GT8jR1QRHhN58ECQupDtnw
	rrnxzSgMnxFEKI++6VtudcB5SvaIk8LWTo+XrnfUxd2OQBHH8TR46w6+RRP45TiieYXcWpuaIev
	LUTJRs1WKQOu2JRM3JqBks9ykTOXX9K7TY1Sq3V7JnsgtIUEABEIsyl3Ti7tdPKPseB+C6tMitw
	yzn6hMaf1vGX2sJwVoo63GK4wCRG9Es7FMtPQy/TIJc+gnj04KAWUGfqu3mXcN0Mo46awh6BBma
	pmNPwMoOPXr7Iy9vpLqSl0f9Qr8AN8+EfDEmG5oYkXWdyN9s5MGPWeFgQau4KmsYWz1qAGbmnSu
	y0=
X-Received: by 2002:a05:6830:4421:b0:862:bb95:4137 with SMTP id 46e09a7af769-8645bfb3c20mr3682669a34.12.1797012843720;
        Fri, 11 Dec 2026 10:14:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:55 -0700
Subject: [PATCH v12 04/11] serial: 8250: share the RX trigger conversion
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-4-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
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

