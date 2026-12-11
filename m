Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997528;
	b=cS0YIG/3UsRxMT5QJ1z/dGdRtO97jpQGBklOI+EzNBx9FTYrmB7bpdhmh9NtFvHCEPpR
	 7zqgs9oE6W/m5hWacBZg9oL6cyQ7+FvwWGvenatI0CYYTMbx7dR3hGUz1O03ym0A0tAKR
	 LMwLYqsZNC5LoKM/6H2KMXmvod9irpZLIk7acRwk7jVHrDiqTsefuBz44tqhxAsnyBEAv
	 svfVSL+Yzmmx+ufZdwcrYPsIfs3nNiaSA+F2Q4lz284Mm7a8V48SL7A9hm2B+IslTLrya
	 OZWGJX+L2VNaguEU4dq+sSHnlNkoTM6EsTg8bntXE3qgJWDS4RKmRxfs8/oR5pdC+TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wAfhTkJKtKfZKV5P7/YKNwxLOw/dJTSTyj1UnsoIw4o=;
	b=QhQf8wDhAUs/9wAbPVbjxx77nW0UbI5WEP7VIsHRrP8f8E36bxQlJJfwguNZdiHpslo9
	 TqsNBj8KkHYKHEli9Pg4KHqY+M+qDXpw2b0iffoy+wNUIhjivKitlQiAdBeQ6jF1D/3nb
	 wAd1OV8JqxBSLLbFJ/5Db0xWadL1X1oO8cM4W/iv99ZiuxAHLBRfXGz6SULlHgrcr7wMz
	 fSq0ghlNvaHoTrEUkJkBG1zyYfptiFY0Hgi58OI+QIEWw52+xBL49f4272e6wzGVmS72D
	 2wIcr6qZocyeCbYdxBtbKfa9Orn0TRV3HG0yV77AuuyeGgfxzgEA41RHm1h7xM3OzQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zimGLAUt;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE39E606A684
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE39E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zimGLAUt
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc28257948so8587465e9.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997526; x=1797602326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wAfhTkJKtKfZKV5P7/YKNwxLOw/dJTSTyj1UnsoIw4o=;
        b=zimGLAUtpXT8oNHqNRCpszz8zCfR6CEOZUsxG6NnYXM0kqL6M0ZbRadYsb2OlANuZt
         dmzc7WruF+boj9Ix57S75m179EMZv+6R+m5mlP+kFTlx8vwTCdDV8uFKLZb02swLTn4f
         tvfrBRREEZO/N/ibgLdoCnwyFw/igYwIpUR0Hb4Q25owmbsgzWuyymONqZH44hXcCINo
         WBvWObgUtzLg4PatHPAJUE2ynFWSRR/CAfpxHJZes5w0Ry2Mhtgz+Efh8s2oaptv8HfO
         +ZPWQxtGUnx8mM8PpTFy3WuvlkJcIW8ds1PKafdmup6RQCT5U/TdrF5oyHXCr22Sm2WS
         oHuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997526; x=1797602326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wAfhTkJKtKfZKV5P7/YKNwxLOw/dJTSTyj1UnsoIw4o=;
        b=s5pl8KTbb8x0/2AD0C1Jfx5lLYA1rQkF59LYA1aYhTndmyK37kz+z7vBJUaxgTM8PS
         ZsnQGgN4ZAEEaZYi0WpxVaOa7TKUgtPh9EX4oInS2AdgHAjiv2Y1305R7UT6BfTZfKo0
         Jah61XQYdixYACOrSZVxO5jS+/CW8Vf8awR3aLFiLgmTwdoAvvB3OBYe3XbJXW8ASXvJ
         NQZSuTkKkl70r90EB/2OTP0StXyODBHF2sUr4Q7Xnoj60Q3clsz5uIdmtG5nNCxzW/Uc
         +S2t2TU6+ViaF8XmJT3SFhVMJHJSA/MX0wt8NkUx2wl/pwPQ2iZXySt3PGSrVis8byyO
         gQPg==
X-Forwarded-Encrypted: i=1; AL+hErHKsQ/MFFfjo98uXdu+giJAtIsp3yUryECN7q0iIo825wcSIVOwqpas2n5BpQ/XQuCsWagimO4lYiu+@vger.kernel.org
X-Gm-Message-State: APuU4Z9mWfugQPbW5X/s3QreuaGXJrCemH7StYGFR0vmJyURjDfDP5cK
	yzpP1kYv7Q/EM5ZwJcVFStvdekyJwEegS3esP8A9v5TLDSR9vYs8y8VQ
X-Gm-Gg: AZFdTZc/vfaoQFTs7KGFMLgOwtsnzlyz9ShB4BTsEAdxEO+Q6BRY7/+irYTwy1xx8ac
	iqplvYF95sNU4NRUqEgO8LQh6uaG0OtU3HNnudtt+QCpDa97StzpvG3a5F0967rFaT1rle7I/vd
	N/gRdZB9KouY1sf8TI1jtw+Nf5Y+JFUfqEQZELdumaPlgjjXRtxnmgyjXZ4DAnXa3BKPatTFpkt
	0RpXYDU1xYLjj7g6KY7Y2W5qMPBjSMKCU6tbbPoRYy0nACuBFRVjLBEO5zvmFKlSmo7qSGNziKX
	0YAD49FoD9pUguBFi+isHiYsn29T6p1q38jiU50PMpyUtk8uB6yjvjlwU/JTCXZACk6egZeTtOd
	aC4VsRDFKWYcsnJ2t8Nfw6IIzhJSxxeEWaOuKOslzJn5AcfPYDsBG9snQVRymd5mr1z9a9tlvJ6
	Nc/D7Qu1BafL/z4YbJpPWm1BZLtIc6B7HUvrW/P1RyIk54usLiKuINZ4B7Jie1WsM1dWZQG23vp
	X663i2sWofTy0uBD96x3NEoiXYQK1wyu2UmGhqw8UBdyjk5FwBDsJPrxGY6L9GqUE1HRHU/onIu
	2QVF4tB7mYBd5Ou/P5hHMkApH1BK3HfCV30/1AVxY/RfVS9TH64=
X-Received: by 2002:a05:600c:3111:b0:4bc:309d:86a8 with SMTP id 5b1f17b1804b1-4bc309d88b2mr163985e9.9.1796997526070;
        Fri, 11 Dec 2026 05:58:46 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:45 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 3/9] ARM: dts: sigmastar: breadbee: Correct LED names
Date: Fri, 11 Dec 2026 14:58:31 +0100
Message-ID: <20261211135837.1216279-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The dt validation stuff whats the names of the leds to match
a regexp.

Prefix the names with "led-" to make the validation happy.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
index 99f5a5603dc7d..71da10d9228f7 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
@@ -33,11 +33,11 @@ vcc_io: regulator-io {
 
 	leds {
 		compatible = "gpio-leds";
-		red {
+		led-red {
 			gpios = <&gpio MSC313_GPIO_SR_IO16 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "activity";
 		};
-		yellow {
+		led-yellow {
 			gpios = <&gpio MSC313_GPIO_SR_IO17 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "heartbeat";
 		};
-- 
2.53.0

