Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533933;
	b=LB1OAI37tApqYaZrUpJIUPrzRKvdMYklVu2RFMy2h2r6fHeGavSqgwR4RwNS5owp0Rst
	 GrfCgIa8HBoBtO/ZXMpugB9a2XmO+cyciD44xnP2B5y67TW1LJj7bZ5OccvWr1WnckGZl
	 KmsyhmLZdYQz8mQzuTjKpQLyHLOB+ex/T9cZsiI4of8oZxyrRgDZviq4JitJ24tQHjdmZ
	 06BcryYE8c1Co02siakeLGg0f+3qdAM57+J1rg+1R4VEryR7g4CKoWnQ8r9MdWRkefHgF
	 HShQjnNjTJS2za0MzExQ4jvG0ygHYtkcd9HXIeoK06hvXyxnAf7TpCrjRcczdPDDp2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rGu4JiOljJs1MVT33Ah9c4HUTE9aTAMPQlhJhUUS+1k=;
	b=KqxEf8oGGpjv5tiMFQkdfQ4KTRnePETje+DTA5Wj9KnNGKfsKmIuh99FEzN7BNpAXqV+
	 7Ylx2BoA/w8PgmPlNH9BnGS0cttDy6nHQj95XbeEfCHnAA57/TwvhiBqhjubOlIToi/ZI
	 odaRWlHeOJNG3nS4HGq7JArcquT0LVWQmOEEMrb8G6HXF66Wb5hM8tsFaPQjw+88H0MJz
	 xJZ8ZaPd7XH3ZvOmv23oKLkSGKVPN3jghoWq4A3fhqbD8RyXLP9Zpl2wHAsXxIMxxqZ4f
	 TbhYlmK9cgPS+KiCPo/oRGpX9nKYm+8Dpjea+pUpqtLU4+5lNeJr8Rt5a+GvroP43Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZJrPh/nu";
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A72606A6A0
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A72606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJrPh/nu
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-721abbc688fso438766eaf.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533932; x=1798138732; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGu4JiOljJs1MVT33Ah9c4HUTE9aTAMPQlhJhUUS+1k=;
        b=ZJrPh/nuM1XTVIuBSqNhiQo43LDoDGXXOG+4wXE0uBwHDggkkNluObdcRE+zs6FMjP
         x2N+HxlZ0Qdpz1d9aYsRaAbuUh894FapHwMVlPlAjxCZaZZzAHAT71s7FIfpmVUAeuCs
         AlGTwW8gz4w2iuXpgHMUK1Sfoevcj0SWHKZ/+tZTzlX3G44mjfgFhSfa1E5hGd88up09
         ocqm1tmm+GE2ZWEg4qYIBvABxOaWk2whAHabddcdLOM5PxZ7EhpYVe/hnik0QHhNnv6V
         6VofM2m4jR6D2Liw7o98dhd7ha5AL5/e6HUwKBvtQ2lOZgKc/VhOL4lqpdmRWM4xIzCu
         6zFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533932; x=1798138732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGu4JiOljJs1MVT33Ah9c4HUTE9aTAMPQlhJhUUS+1k=;
        b=pyn/elP+1ceSZ5rDgpHm8ytFwCB9f3dQ4ehv/Qxfp1CWMN6cv3G3iA8VvC9fwxmWIN
         cNTluBARJ7xv4fmq6QoFEpqTW7frc0NDNiC2RycuHz/MQLGtZymNt91GJsJavaKe1A8z
         rRxsEP9oHZucMokMQMVWpoIYD952yDZgHGQLyr61j1Uknjc1QeVUYVi4aN0GedKyrGOS
         pDWa1IlgPwRT4YgpEAoXZWBH3KJyTlMjgrNmnK99gh5OGHXcobstBLUCuwl5axl2/uV6
         KA8JHRkFlp3C9rPSIqPFRt4flbouMPn+P3aMydAxlTSvJSlelLXmcpV0/todG4oTMRJ0
         lLTQ==
X-Forwarded-Encrypted: i=1; AL+hErFwgVbs+r8TdWkZwawL2NEbnEU2aqoRkBV5Sd8Mo+fC7gZwWM8Nt0Kz84gDdezkDpL6JlIXRbgS2aOq@vger.kernel.org
X-Gm-Message-State: AB4q+uHbDykDRI5gabzGSeaeGleoCflmKijydTfNzM/JKWSx9gi1PHWJ
	w7UCtKgwJofmBzolcuatWHNJv+cocbikDMzHfYu+lSj0LRpcgYNRRTU3
X-Gm-Gg: AZFdTZe8t1gp8YGdiUbJs8Pstu0IobCbI3JfeacVMk20h45IVa8qV67Jima/ZT9FIZc
	YuVEQI2uETuir42bFaYBG/mX10IqKWOEKaSlVSbRtLw12e7DHqg/RtjsNW0qgeN+Jy/a3wZ1Hq+
	eJ+gMphGtwJocynG3RsNXvcihTILfBFaXPyyw7/upZz8g4UBeMdf0zzTZPULFO1RtVGGN0rleNP
	OZ7tpgIbe2o6s0S9JF1Ca6OC4eqMvpjk9RaE/+C6fVn0Ze5Hkju2ID9JLwDwwa4ZX4bAnLiE+aN
	cwCGqmg56/HTucpndD85tKN2J+3Slpd68PNkYzbAPOZxMdx3bOnT1FpFkYi87hEMKHLJh0JYnjS
	LRBr8va4FTkVxmcOJlY00a3gUFLdS+CgnQAqqlK2uKPuUtEwXQn5nbNkTGPhqzq/gLThnlLpi+y
	xu6hTwNUvz9uzbKGlBvkEgvftbdJ42DCdSW/d0baT8m4OrtbfMXbPZLGS3ShumP3WqBhvztaj3u
	Y85czngJ0HkVVefB2KTeoi3ICaHIHiSAJzXNcM/72YWuRm4+wQRdadeedLASM/Lebg82aQkV+RY
	EXLgSYwyJeD6G/9Y6djFLKp0PXqb/iXJVOi4F4ezlsvcT5exeWvqod0gtYG8umR/tObr1Kun62m
	5/IODP2BKiLW/YaUsb4i7Q5xrILs5g34ZlRcbfW41eVLDFFkdJ6ne9EqjlZYPp1AbOlGcAVs/FG
	xg3Mkm69+CKtR3hcwLXprmQdLQsmtmZ/0YeRYdvbrOxcpgFjrsGg9UJjL55tO/jFb+ajtbmK1r9
	6c=
X-Received: by 2002:a05:6820:604:b0:71b:845a:3383 with SMTP id 006d021491bc7-725da69cf2amr2013220eaf.52.1797533932199;
        Thu, 17 Dec 2026 10:58:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:42 -0700
Subject: [PATCH v15 11/12] serial: 8250_dw: configure the Allwinner D1
 UARTs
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-11-61903c94db4a@gmail.com>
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

The DesignWare component parameter register does not report the FIFO
depth on D1. Generic 16550A probing leaves all six ports configured
for 16-byte FIFOs.

Use the same sunxi match data as A523 to read the depth from the
FIFO Clock Control register of each UART. Angelo Compagnucci confirmed
on T113-S3 that UART0 reports 64 bytes and UART1 through UART5 report
256 bytes. The corresponding receive thresholds are 1, 16, 32 and 62
bytes on UART0 and 1, 64, 128 and 254 bytes on the other ports.

The generic DesignWare RS485 probe writes to offset 0xb4, which is
the debug divisor latch high register on D1. Use the sunxi PIO setup
with BUSY-safe integer divisor programming and software RS485 handling.

Keep the UART clock gate enabled during termios changes with SKIP_SET_RATE.
The per-port gates share the APB1 source, so baud changes use the UART
divisor.

Suggested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index b29a78fe7cc3..ac93e47f152c 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -1044,6 +1044,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_sunxi_fcc_data },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_sunxi_fcc_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },

-- 
2.53.0

