Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686948;
	b=VUA76BfHTNQ7N1mjxtVtxZOyJTRp9WMa3zDYZla9x8ftldqpushV4xT2b5lMIeOrw78s
	 qwhQhM26svKD2Yw0RzxCAt+TXRPLYsXpCTPSS7oG3y/4NfenxByFmtHIz52OEi7nn/QG9
	 Lpnfqpq0A58WGFiCMKquw7FKAIt8BYWEBi9K5m463d6d5bvRYoBH9VCHu5yYuw+Jz1lDg
	 5+X6NcVoinRb6Ghj9pWr7pCr9KjdETaz0piPR5DLBnnLvWcgCOfo3lC1yr3bRmJkJ1w65
	 /8DokzR2VJaIEnCKDzUx8K4oKCi3tz1zaGmNaOTnR6oKXMrkFZ+YV3Le6ZMTmBG8XUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VgkMdRwjfbGZPLPvYLB/UsKeMuQLvhA3mO8pA5hxO+w=;
	b=T5o9j7/iT4EOnYQS2okOpdXrRH8sRoCbNt0nKhsfyoKflgQxoHQYeCRhvQ1YzUfbV/TU
	 yMtqTYPW+elc8acNFx6Vc2UXIl4+AvPIp88awgd0q/Gd30Pk92TgEab83VPIvbDO9S79L
	 At9NPhT9mrDMArAxgN0Egc/OQDxdlCmyEXSPuOpRe4ZIAeJmJXsJbBN5vHt8TYtoH8Y/p
	 AAi8+e4jHCYM/zziJ/3E3tBaKzF9NNoxxx6B9e/cYVGHlkBPuvrSr0cyz4t/PKxkxcDW3
	 BuCVfehhl1/YjCIKFz09A4Ga0i3X1D8bSgRxqNb65jMMoUbBWA/iUxWTV7vDdvzJfeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BKKp/D3Y";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87C8606A690
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 03:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B87C8606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKKp/D3Y
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f242854902so5408328b3a.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 19:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686947; x=1799291747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VgkMdRwjfbGZPLPvYLB/UsKeMuQLvhA3mO8pA5hxO+w=;
        b=BKKp/D3Y9dCDLwtC0A8T3SEvBEQacS504kBTcBh8d/R7qtf1Ky3KT2lIQbktmtyMBa
         1qlHQVCNN2lIQCPTKjmwQSdsK8cZ2p0oP3oHIOff+eXzAQ7VFkJfH1W2as2SXrAQg4Ze
         sHJwfY4qKvJwWUtNe1IoLxtZp5XGYa/XYdp2vwbcdkwY2FAgaPTrL7qjQSJtqGPXpCyN
         XEjJ0Uz7n8yH17Vnp2Pm76j216yibQQy+wLQfuXJCSxA7Agm8r48RZYBgFNdb0H/kQpx
         eOyhC1R7cPSy6ii4qDeZgXUMq0RE2fwjl/qdObQvzye20h/YGpS0wkeqUw7yeuvPOHtB
         2dXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686947; x=1799291747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VgkMdRwjfbGZPLPvYLB/UsKeMuQLvhA3mO8pA5hxO+w=;
        b=AYQl0CvP3PK36Dt2rpWKmPtnrWc+sFNDynIDlCaXLgsyHMaoPsw3+cW8HBkyJlebSg
         nu5joF3aVNctKMDi5kJiDzhp4wexKubBaO32mfJQHEUbx5IPybNIvrnepwttjsf787Tg
         CrDGAE9Hv57e8il7NqYTWocWgdVmRtKflU524dkUXfAISLHq4LnrUfcL1MbiPI1eG4PB
         PeqK/CNjLTHTIHrwE9qTa7fBFaK/05Qz0z4VLuEOClBa14VdJrBpK2stDgTsYPFdU3RR
         zGet+Nnr2bV5aXMsVuwzj9RC1KA2ER7auoAvDQhENy1zmp0OSAfrmuhyO6AZoz9d/dgM
         yLYg==
X-Forwarded-Encrypted: i=1; AL+hErE9mfUpugtJA6nRnBerCcwPFcG+ltalYkmp7UiTYjGW3xY9f5PIXHCR+0KP+ztsWnF58HsQx/JtXq3+@vger.kernel.org
X-Gm-Message-State: AB4q+uGLmVNNk6Z/MdpBrgIyTYN70FQOQvuFZzUC8fTKNLm3csJMc25j
	ImkTeupy5pf2WYESzkJVSC3LR8EI/49A1Hzp5fC9b1YSX6ViT05hIyeh
X-Gm-Gg: AZFdTZcflHpuw5cCYvBa80mTNJ4XSt6Cbh5TDWR5igEl/NFKdcZhepxq/brcjB+5c8X
	2zAPf2ax1mkdAZhqW+u7lT380PxDS4+MZokqAWK6LRlRbyfOx/ENtyO9KtLdnEBlA9PIkVjo7VT
	U5qAb3ekba1SLMbG564A9e0B/5AH962yTn8BUC779XjClGXGauoWLOEV28/y2pN1nzXiHrELCx0
	Iv8bq5yBEu+3Fweu8nSO80cpBNUMFAsvb0CXRxvUlUdFb4w1ea5PV/TLJ1wGJTk5VoP9m1CVEAV
	zI3ZqcMj1DDNlfJRQKFXTKSQCrxVDxxbdUhk8gSaDBJmQo12QSc6TZ9GadFgUrobLiQc/Wffk6a
	SkYaem8qgRfbZz47MXQxdTpqt9JtoE3XVhgzHxrog2uEnAGkKmmMiXN5pbFDqCR8vXJlHher7ZD
	1ZK8e4OBJJJU29JkLzxP1EBEvR0tq0+g84KAkeZ5biMjTys0mxtHEeUd/a7Nzd7O0+pNiEw7X1Q
	TId+igXxT+qZzFoSFP13Ymz5O8+JyKB2l6tArl2s+cHMeNgG55uadCaWRSzrAsN6kFNkZFLRGue
	PM84Y9VBHVVGRdOWTqmv7kuGZoqGvXzDLCmPK5sIty8BYAa6K/yPilevFgkLKTrp4AQF5rJV/i7
	JL5K+qto39wwsU95CefMlbICEUd9wSeimy3YuNzYYChttaHhEcS/+r7FfJrWnk771Y8tbaJ5Jbi
	k=
X-Received: by 2002:a05:6a00:4396:b0:8e1:1016:4835 with SMTP id d2e1a72fcca58-8f274d923cdmr22980116b3a.37.1798686947088;
        Wed, 30 Dec 2026 19:15:47 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm25561267b3a.10.2026.12.30.19.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:15:46 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org,
	andreas@kemnade.info,
	khilman@baylibre.com
Cc: aaro.koskinen@iki.fi,
	andy@kernel.org,
	bavishimithil@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dlechner@baylibre.com,
	krzk+dt@kernel.org,
	linux-iio@vger.kernel.org,
	linux-omap@vger.kernel.org,
	nuno.sa@analog.com,
	robh@kernel.org,
	rogerq@kernel.org,
	tony@atomide.com
Subject: [RFC PATCH 3/3] ARM: dts: ti: omap: espresso-common: Use voltage for ALSOUT
Date: Thu, 31 Dec 2026 12:14:56 +0900
Message-ID: <20261231031457.56-4-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231031457.56-1-carsonwhite060@gmail.com>
References: <20261231031457.56-1-carsonwhite060@gmail.com>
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

The GP2AP002 light sensor needs a current reading from the 24 ohm
shunt. The current ADC selector supplies only raw temperature
codes, so the shunt fails channel configuration with -EINVAL.

Select the calibrated voltage view of TWL6032 input 4 instead.
The physical connection and resistor value stay the same.

Fixes: f768d54723d1 ("ARM: dts: ti: omap: espresso-common: Add common device tree for Samsung Galaxy Tab 2 series")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
 arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi b/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi
index 07c76a80c..d39cde85c 100644
--- a/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi
+++ b/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi
@@ -205,7 +205,7 @@
 
 	gp2a_shunt: current-sense-shunt {
 		compatible = "current-sense-shunt";
-		io-channels = <&gpadc 4>;
+		io-channels = <&gpadc 15>;
 		shunt-resistor-micro-ohms = <24000000>; /* 24 ohms */
 		#io-channel-cells = <0>;
 	};
