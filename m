Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811510;
	b=JWe820zr++vUkgqbwfH7PeZApyzb7XzN6RvG4SCFLbXg1eohTgcom7u722B3t1f1e2aH
	 0+148yk77FMIWVqBebkoo5sbcZ8PrPRPxji7KiZIQ6QTUHNNP2aEpHtvETp16i79i4g49
	 4VzGgE4br4Tj6IDMvzUQiMg0j7RSsXEd3UvzvrIeh9HKQjjok4Kr22XxuRZ4czMvaOIlR
	 jdu/V26LP+7E97N/oW9aKglcREQ0cBJpHJJMDyxWc6qmBb+JrP6MyadHW2fvyKgQnVk6d
	 ppL/av5WUKlpHcMiVXoRZLwWJMdgUMoUDD6Av2QqQTrqtpxEQ0pHgaGwX/1Z+R/zp+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Yfe4/ZTxL2wrF1BUHpSfdjJX+UwnDIlR1d4sl70qpo=;
	b=n0Ra3HL/QzVow6/aZWLgxpMKBqQDBbZiDyMd9Djwa52r+LNYe/v6cxBw1/Nf7Z9RLSbJ
	 C23WWpmMfGGQRtmKA+JMfGh85CSADNPnncpPX62dTrdxtlI/lPpEFSHCX7rWQWVxDe/Np
	 /dfvuj4590H9Mo7apHYYzcUVHY1RB1xMp3hz2mkLesfJWWJ4kW9t6pXN3Msf4j5wtoFSZ
	 5ZV0UJRFwrfrY36f7bWkhJ8rTbtQ5mKp2dKBv2ZSiNLBGd5uQxQLs2r0ulxaYA98w32ds
	 Pg9jGQnzofDBFhmMsnxcpQVHvjgoO1lkvR5VRz/ASMxXLFKTDBPom9y+I4Llk60LWgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+L+qC1f;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0C2606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0C2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+L+qC1f
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso8212945e9.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797811508; x=1798416308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Yfe4/ZTxL2wrF1BUHpSfdjJX+UwnDIlR1d4sl70qpo=;
        b=t+L+qC1f86dMQWBpmjMPXPxzGQtyYmOmslDQcEjtJ7+hz68TIBTI0PbDgtO4uxYhnO
         761wY3OuZUoemm1/lXRY5NTrLiF02sCQ7lUuezdoboFvmrI/7enzyOi+FzcqpRvpZL33
         SSZRgZRSZjQrFDefQWtrxXibhsGP8N5HifCoh5vG4i3jc3AzR3ztTdjwz/uX+3x5dAWN
         2UQjcWf2Pco0k6+qAXLtDNzdpM0kLvMG0L8hxEqyaSxlN7C/WBqDRXY+OT1vSPxs9XSD
         IY+3cMjQ5g48pxZsnHZItnMBv27cn+218OITHxOzWUa5ebuNh3kteb2lNmLrcaxcswie
         qYiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811508; x=1798416308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Yfe4/ZTxL2wrF1BUHpSfdjJX+UwnDIlR1d4sl70qpo=;
        b=XjFCUNw3dqIUpr1QCU9jj6Zg8xE8go+eLM4OQIotWxylJgJ2+tO8+hJNWKlSMejFsu
         P8Se8iMQT2dmRZQZxR7A7eIXgaFFC4M0shMMZ1L3bQbJdO4k9dNuZpQf1zZKolon1nqM
         W9naS7uIx6i0J/rc/u4/uuLS4M5eKhRsBtOxrKCbn4YVY7ES0YrP7JWeo/84WMwyerdo
         2EKebpbWYjYQ4W/TL5yhNFkjOV3J/CYEwd4ar6Y23NKSvhvOmE64dOKO4xPzdoFRX4Pj
         f4CDYqCLDT9xTMG/4K2SWOxFmVzHSx2HvqusbciyDgIKZD3u+veUxw1REV3mfHG7lSxD
         MpuQ==
X-Forwarded-Encrypted: i=1; AL+hErEsE8wN4UORdkV/W3w3OoScxQmmX4zGWO+sYnYl8buXWuKJVmNn92fhAyEfdbLLzk2g3JrQ2CE8cAvS@vger.kernel.org
X-Gm-Message-State: AB4q+uHMNj+OP9gJFJDzqXY6DHjXDR/njX0TL1TJAiEuKdQrgSzlMf1U
	cDo3y/Iko6FDVF+wV6y5+e8bZPJ8o8ySFn2HIxIIiP+BvHKo4IutLbK2
X-Gm-Gg: AZFdTZd3JIyrRodhhvwRgB8ymd32OvQrQeaiQo/PEBDJGTH1FhUK5W81oDsWL6HuD4x
	OY1xGq04WSSuptRk18ZGXHx81fnJBaEt2lXGH5HYzI0QAts/kbHV6iLB5IVY4Tdh+MPNoZSn2WQ
	VYZrflYNgik1kjZa/nPNslDPaOnU1hSSl5ZMpJA326iUeWk6fy6GpfPHi2u9rszecGBOZvL4Y83
	i4RRAjgp0gWg/auTlUIZTBs69G665dF6w2Qab7utdwjlOFvUgIazoPwQY6pdoJHYi5aBBGW6jil
	l5gLMPCpXX6shFzawZ/x6Uo9HjkGEHDgFQTcR3vXO6rw40xm9bwr4CVXSVwSqBg1OudtnAdUMTz
	+heXu7NWmJzZhSo0f8E+ynkc8KcURrj19inel5BttEZ3tvvoIeIUAx+UFi+RbLAYeWX67GXov1h
	xQbhAqKdi1nGbpGbYIQMZsIVimq18Th1ug0jPpu/NEYtcrPXCq9JqzJzi/6zTka9VnFkDwtiknr
	zYHMt+4Ig4muwIQS+JYWKJkhJxLIO7pM396C4MCF7vXN76zvGwbx7DwwlrlGb+bpcIM8bTun2J1
	KnyDeAec6oXX0aovGPyiMXFxQ/1bC8Hr+T2e9ACV7cfrkSzmsL1u8CU4Ce4sfuyxMKKP2i2q9vB
	4AffnK+M+8w==
X-Received: by 2002:a05:600c:6308:b0:4bd:b775:74e8 with SMTP id 5b1f17b1804b1-4bdb7757795mr62181695e9.12.1797811508425;
        Sun, 20 Dec 2026 16:05:08 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm144368825e9.0.2026.12.20.16.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:05:08 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] rtc: rs5c372: use the client name in the probe message
Date: Mon, 21 Dec 2026 02:04:58 +0200
Message-ID: <20261221000500.765193-3-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221000500.765193-1-michail.tatas@gmail.com>
References: <20261221000500.765193-1-michail.tatas@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Instead of adding a case to the chip type switch for every new chip,
print client->name in the probe message, since it already holds the
chip name.

Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
 drivers/rtc/rtc-rs5c372.c | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/drivers/rtc/rtc-rs5c372.c b/drivers/rtc/rtc-rs5c372.c
index a4bd042908b8..f1416e9f5862 100644
--- a/drivers/rtc/rtc-rs5c372.c
+++ b/drivers/rtc/rtc-rs5c372.c
@@ -908,19 +908,8 @@ static int rs5c372_probe(struct i2c_client *client)
 		goto exit;
 	}
 
-	dev_info(&client->dev, "%s found, %s\n",
-			({ char *s; switch (rs5c372->type) {
-			case rtc_r2025sd:	s = "r2025sd"; break;
-			case rtc_r2221tl:	s = "r2221tl"; break;
-			case rtc_r2223x:	s = "r2223x"; break;
-			case rtc_rs5c372a:	s = "rs5c372a"; break;
-			case rtc_rs5c372b:	s = "rs5c372b"; break;
-			case rtc_rv5c386:	s = "rv5c386"; break;
-			case rtc_rv5c387a:	s = "rv5c387a"; break;
-			default:		s = "chip"; break;
-			}; s;}),
-			rs5c372->time24 ? "24hr" : "am/pm"
-			);
+	dev_info(&client->dev, "%s found, %s\n", client->name,
+		 rs5c372->time24 ? "24hr" : "am/pm");
 
 	if (rs5c372->type == rtc_r2223x) {
 		bool eco = device_property_read_bool(&client->dev,
-- 
2.43.0

