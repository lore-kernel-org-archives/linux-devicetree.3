Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391749;
	b=IPQYFwbAJif4Hqg9Cw0d88I7oGCDwUZsmaNQvCkROhn+US3o6MmbAsT73a7GG/Vru9AQ
	 lWZalAAPJALZ4j03LP/l4p/kis9kYDMv8pkIwoZMI3K6+oEOiomG5WzOA033hSKCgps9Y
	 eHlXvJ50aAY5dLqAhIDXDKgsyA3tr3SAzKa3OmEMV0P9QrRsJs9qQL9NaltapL7lMyM/m
	 3mqpQBLoOV7zyIbaDCb4pO6tuRLOefmb/mc3Spmj+g/g9eiRbD9/rh1X8RQXo80GLf9m7
	 jqGGlGiAM/ztsJlzgpau8sZb1+SFT3118cMR5szPFIzP870/BaRnmnHKnYas4lbB5AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
	b=39FxAee4mKrgk8jJ4ki4TRJxufIQ0enRCFriwCUmHTDLl/Mj00g9Oj7hdufT874xFsz4
	 YZL5vH2y5HN/H7rtjJ4KNt/+upCRmhAfGc9F35oTI+T2FSeLsR3xGMcR4Ro4tiSDiRfQf
	 /0yO6Q5IOIV9sIaeGIDt3CTeQkAe1VOjig6nbkO84tj1bA1dMlaV8ib4n2w3hhmy7luIP
	 1Y5hDcs0ki92PEq8xG2VWvWpMsWHAKO3IintRZt2qj4BmtaQh8U2DqnF6CMcvQ1/SzT2D
	 qmEsJp5sn4a+Qkszn0a9u5lBDtqH7eVwkvqZ4m9TLxuDnMmkE3/5PKxLzJon6i9Z1wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edLVVV4D;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41252606A331
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41252606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edLVVV4D
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-864b9327831so836078a34.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391748; x=1797996548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=edLVVV4DSw/uiqBsT/iQhzuOewNUmgwh3tvqAY7CwxNIkbYhgAAG3kvukeTVgyp6SA
         AHGVX+gh1jTbs7VfKnFcdZUv9kqP4wXHT8EMIOUTabgPIwPpGMrJP6fEZhsOnPW+p1lR
         RN3c0uPUmEwY1EVvauY3WbaxPeIz3sDL8vDNxDPWsyY1yTEDZnmbbF8fkGYpBUt/s0q5
         hlwm84Bvgf2QZitYpOWJxlVfvAqNLm5+Ls8WtQ08MAhnHKIEAoPuVhY9laOY16X2c9pW
         2sTqzFJWHWNKMvynA0K0wS1cXw0z8VPoamIc/qfPztjbj8JEj7YwXlAJwINTJhwuUxZ4
         TNUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391748; x=1797996548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=grmi/hRG8m/SEbiReCbwaJuhBEI30jCbTjhH084cMpPxJzekypL6wkVczWOhVxSr76
         nRZm6ZIql95PKDP2IfOizhZjkN6otVxlQIwNh9vD9pUeKA36r1bfPFuzRBbWotstlZ2f
         4DF4rh0cwGNFvIAQGtdfjZRScx/B2Mes1LKDZ9r5iRbTihq1FEZj6MrGFcth7UCjw7EO
         Hb1yHgIHzwj8uCxrBUmKBJbrGIbqThDrfCqWINBX6LQCSXyjooYlgo3uuzyxjc7q2voi
         HpwR4CLiC9mImsq1Rv5N9x9xp9jjTEHKRZ8PIhBgPhDyTQ78JYQyiBTxRJkqQVTBUpSD
         EhGg==
X-Forwarded-Encrypted: i=1; AL+hErFycgGhqJ5ebsbmc6D7OD60jDqtiuTdk+XquTCoMsfEqXWd+iJBE3LoIYPgVJlfkDiVKgu9AYpXyfr2@vger.kernel.org
X-Gm-Message-State: AB4q+uGi0t9x446jdO/lIqNeSZNiP546BfnUxoKFBwAzBg2CiWBUA/Lm
	hZhCtDvJnpy52TC2ywb6eVlX7U8DLAeBtS4rau5qdUI9eSaECZV2z/h6
X-Gm-Gg: AZFdTZf9c9odkfTbTDjSML8v0A7OoV6ygsElg83o6YFkwdt06tABmjDC2m4WudslEEa
	hsJpTEntMfEwuYGaxdYlr7CJgD4BoeQr3XXvM7RXdToE0D4pp7vRRepB9CmxR7NOf93LcxD5PWg
	Qp6QxZnI06HlAcYB90wmljQ1RyfTBIC+vhN2TPy3+lffgS336aBehfH4WwALCKZ1ui4rlz56xIv
	0BvfCRpVMeD5nW53+Sdl5o47hVLXFv/I57q1p5plzSFlzGit/HOZbocoRDxvSFnenAM69lvE4Mi
	lK4Q+whCSl4TQIKQTcVdHHIcT34HArO/fB+J1xYNoXabGznRhG7H5rjd2hm+svvE+4sAYJstzvl
	wc2rLgevIlJJ5yRzIjoiRPg6rXr+iNnuEECGzasj+ya0eebmnvFnyIp3rOpAT04P67Evz13aOgx
	K45Qg1nmK+igmoI75rtrrQh+35mk3TOW7NBLtiv/0IE4/bgr4Sz1EGBCphKok6DzDdin4F2UAZe
	qaYvYgm3akRxhGnL1ww7wOChwDTKO7w/TQ/j99ObfQR7FmtowPcSwsLrMtQ1DG9XzfqFbYykbWo
	o4pZasPcci8DhtISDlh3Xi/iMTC3k7KAdILhUE49sXCJP2UzP8FVD3hj+fdwEvE7cQ6wJz3l1vt
	Pg7snEpIy0JSS1mv02ZAzepGQkxOViE/KpH9FzeqGDMiMj+RW6rEVg3r4WI4EZq+chUnHG3nP1Z
	97FzDMQbG417gtOiDseeJ8TWLobp1p/SLbGQpu/f1E0s6aO/GXN9S/cGcsld8XS/OF6cghrFb54
	MM=
X-Received: by 2002:a05:6830:2b0a:b0:862:b4c2:d179 with SMTP id 46e09a7af769-8661ccd8387mr752184a34.30.1797391747975;
        Tue, 15 Dec 2026 19:29:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:28:58 -0700
Subject: [PATCH v14 01/13] serial: 8250: stop at the first unused RX
 trigger entry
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-1-5236b215cfdb@gmail.com>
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

Writing 4 or more to rx_trig_bytes on an Airoha AN7581 HSUART
succeeds, but reading the value back returns -EOPNOTSUPP.

The HSUART table defines only the 1-byte and 4-byte thresholds. The
search skips over the two trailing zero entries and falls back to
UART_FCR_R_TRIG_11. The getter rejects this encoding because its
table entry is zero.

Stop the search at the first zero entry so requests for 4 bytes or
more select UART_FCR_R_TRIG_01, the 4-byte trigger.

Fixes: 92a8133c44de ("serial: 8250: Add Airoha SoC UART and HSUART support")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..0d7ffdedf339 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2993,7 +2993,8 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (!conf_type->rxtrig_bytes[i] ||
+		    bytes < conf_type->rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}

-- 
2.53.0

