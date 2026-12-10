Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942259;
	b=bmZ7lHpRoyaKSja77FkmFvCwmldLan68FhtUZD0F8Refk/KWno+1I0QDpmr9YZBX/TJG
	 RYWR0/oMVGvNc2t11LY55Qnc4ON6lS3K+3VUoPXd4Ae+3hANDFscOO2hL9h9BVYJyKdnt
	 1x40s9+8IKOTlWiD0aivxbJeAeKR4EXqOoTiycXl/08El6oBnOTuiBJXXoD/s6GPEcaze
	 spcBKwnt8sXV0/P5FhKwxlR1t30ROnrIsouuUA3qJWvEOUz1r9kC8fPRZ1fL1xeyenLJe
	 Nj5E4SqwfT/1TJgpKU8WTeQZJmVtEoCiMe09B2U/yiVr1WVMCDv5wUA1RDjpAJ9Q7EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
	b=X0cux3boOQ3fc1vjIkZjRaNMyBS42QDoe6LCAkGpvfpZlFW+hktaMCQUgfJc1F751HUn
	 g+V4Zx3yj/zoS8lhZyqDtUmq4cEROf8JL08u4LcjlKfSAIVFoKx9okh92pU3Eu3OcmGg+
	 0WOhus9e1J1FD2qw1RPeho6OTRpzLvbnSuSkpH7QFv0kra64nwrXPvCIq5FofEZGF1dLp
	 ZXYSZCgp6S/zRJBUE9fs6Y1ZYKe0zxaFTvUikeGEooSWI2uFLQoLs/rexDwDlzkmcT4oG
	 KGAw2x19jpVuJ6r4rStCJlWKSvVzMm4vOQONS968wqDHBDEyMEjmTR9jjB0BT67pXtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=KSGpx194;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78628606A682
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 22:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78628606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=KSGpx194
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so144630f8f.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796942258; x=1797547058; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
        b=KSGpx194VaXIPgU/WQS5JMgSe5RJRtS0TnmYcasQXO3xZb2Z4vNNCYtUK3lCrnzkTn
         j6gp+oNpPNlDnWOi63CS/c3fuvq1F/vHgBp5FOY/WbVQVjLyRuaCvoHtmOjjpvmIkF63
         maG8PfjoPUzgYcuuYsekbm8qjNk02xaJL3PQmA2kfmI3GFTJ2PnflI1HZ2HhgjsCLiP0
         U7cM43/NFSQCR00ZUB0af57z47F3/7mydti2z+MGdXmkPlgiyeDpOJu0BFUQBLKjgHOU
         F2/Pn9/vU4S6FrsnOXwDdMIC5JIbkr5g+SkbMb7HobFZQjCl7qUSwYBf/jWpHyHu9Qk+
         vgCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942258; x=1797547058;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
        b=ZO2cFIOb3Qtv5E5ZSR1FdakueGj7FHfh63qEyOIYT/hRHoknI7ABXwYK406hs8275C
         7GGuy+Ys4kCWKbh9JXF6CuG86ieHvfoTwjT9YeZx+4SG0m/JxQkORT7Jn8cHerrGZA2t
         vV5v/ilqYEVLr7My4BRgy2aZDsJJDwoC/P4jBN4fnmO/rW47wUP8nc/VGg4Y9VeuzlAw
         hY/TWIzwwlLfIwyv+2G5WAtzSu0uRNGu6TIk9qYSNia9ckyM5Hz823ooUkLOIEDwkjXB
         34BEkeYlj/UgbO1Sdoog5Yp/Q8B2NgRVuUWEKFIzX4Ix3GKl4vMnkVQ8Joea0rf0dCZ/
         AGhA==
X-Forwarded-Encrypted: i=1; AL+hErHP4QRrDYWmL1Ei6L3HXggkPupKrhmI8qWbv4FJ1MFOUCPgZ0Z/6FOGvzc6fIcy0a7E6Zl/64fpA8yy@vger.kernel.org
X-Gm-Message-State: AB4q+uEO2+X7NebhfoGNAxc39EcBH1+/yP0uhigWnCbgCjT39EwEzF5S
	inuAfK1+kiJh1nx1v59k3taP8TUT66ZN3LR7As6lnDwMio3ozrUna1dmo0hg8FhWWw==
X-Gm-Gg: AZFdTZdblroW7iDhRoWztF1NRCh2Y0IceUBPea9AMb46gZ8XDPQpymyrsG37lwWVKJ2
	UbRLmBekpmuwVx2o5t8EE4wPPpIn0QNiOg+9FBbDe7D672EOaYsLWldK46lt0Kd5UosHCinBo51
	fg7V1KeqnsmR2U1UorhrIBvfVCPV0+QeuyjBvOYF4w59aS/az5czMpu7FpIzi7XjiJcr52NxzEz
	xrcpUKHGGUVmm4eCtvx3sBdZS84xqb9l5qKBjmrGKgeKg7YasW1sPmdALQRLNcWFmYhkLO2B/vQ
	yEbV2gSKUR44LwfdKV6hZsqGQFwrXh17UNP5mXJx6FMEmGzO0o9GT/mVDZf+GLAVL5ue3Fwpbif
	NXEsqM6K8gyNsu6lfPZFiyN7yl3xSPYc+VST6xu6Hj6CH4b+BrnBZajxFFTZIRgCoI/mhD6Gh3x
	xIov52Bxm3l0RyKj8eigLoU2lhQvcg4C1/OTJ1MZmPpGE71Q4KI3DOt7KqBEqX26q792iUkFugQ
	3NbYqO4eNLhnPugT0R7+i9gLCmB+2J1auIk36F3dlshFzKtlg+tR79HHbpyPh/CB9f6WXNjZypS
	M3B9xmVr6Tdw5dabu2y1i7HWKuEwX/j6CJQa0rE=
X-Received: by 2002:a05:6000:4412:b0:4aa:5396:a7bc with SMTP id ffacd0b85a97d-4e33db0e440mr702392f8f.40.1796942257885;
        Thu, 10 Dec 2026 14:37:37 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm1178027f8f.33.2026.12.10.14.37.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:37:37 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 10 Dec 2026 23:36:18 +0100
Subject: [PATCH net-next v2 2/5] reset: simple: add HPE GXP support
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
Message-Id: <20261210-umac-v2-2-a046cb62323c@9elements.com>
References: <20261210-umac-v2-0-a046cb62323c@9elements.com>
In-Reply-To: <20261210-umac-v2-0-a046cb62323c@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1698;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=z+ipZzwI9Nb+alHlXPhhVdFpEyagvOXgw2vRpkMTCaA=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrGymlXsH9UNvzr9Wt5qDdgMLTuMo1sgC7F4lFU
 9Tbb7DoePSJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxsppQAKCRBimpLMgN6T
 y4z1D/4qzvL+nZhG4CbhG4Hrnb2mSIQky1qogwscjbxsycpS+Bo3+irqPM+FNE4JoA/Y8RNuB5h
 5AnFzfXEFCbqFqZG85ErMk1SF0DVMeQhXL21EgFUoNFmBwnz9m3GbmJxpZXW5duXc4GqatJkHqc
 2YHmCI57DRCMMaHipn9yR4w4EdZwAGXj6ReT78ZR0WEypH15QcZqgAWwdwoV3vwkuFwstFV0vGB
 NwFU5i+RPJ3ettbjV3QBbPza6La7P8Dg1uoinUWe9Ge44DnkNaDOazObz/1gTbYpU2stAeLdy5p
 KW08TE8B24Grri+HeFujh++9yreyJU1IeDr0J5gMhoYNG5QVE/0NFtmoJPwr6F/4VH+a9Duk6cX
 zB/shHRm6PYJ2JhQDPlyexRA/BJq9zTHHlCh5y4a8R8gN/VayZj4oLPmkBYnw9vLtkNEJD7p7ag
 7H4CSIbpeyQMegcTGp33CZc+vh+xhtE5cY1yBoCXrthljT0vOAXuocGU5b/4pLn66dl4eY7sBUP
 rljXbQHIqT0baCwOmFkNBi07TBy/xQqoKU6N2dkNBMKj9cDwSrzbXWdDdlN2BygiQSFCSeCtuW9
 gNWRw4fvC/cj02PWrALolNkwtPZ0XO1C6BwMb1lc6Tbap3apoprXq9c7NBaWvnxX72qZBKpvxDA
 /Eg8D3zVJjUAJTA==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Reuse reset-simple driver for the HPE GXP reset controller.
It is used on the GXP SoCs for the UMAC controller resetting.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 drivers/reset/Kconfig        | 3 ++-
 drivers/reset/reset-simple.c | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index eda9c698a95f..fb20f52451fe 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -297,7 +297,7 @@ config RESET_SCMI
 
 config RESET_SIMPLE
 	bool "Simple Reset Controller Driver" if COMPILE_TEST || EXPERT
-	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
+	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_HPE_GXP || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
 	depends on HAS_IOMEM
 	help
 	  This enables a simple reset controller driver for reset lines that
@@ -313,6 +313,7 @@ config RESET_SIMPLE
 	   - Allwinner SoCs
 	   - SiFive FU740 SoCs
 	   - Sophgo SoCs
+	   - HPE GXP SoCs
 
 config RESET_SKY1
 	bool "Cix Sky1 reset controller"
diff --git a/drivers/reset/reset-simple.c b/drivers/reset/reset-simple.c
index 85e3ac55cccf..d1d4c471b181 100644
--- a/drivers/reset/reset-simple.c
+++ b/drivers/reset/reset-simple.c
@@ -155,6 +155,7 @@ static const struct of_device_id reset_simple_dt_ids[] = {
 		.data = &reset_simple_active_low },
 	{ .compatible = "sophgo,sg2042-reset",
 		.data = &reset_simple_active_low },
+	{ .compatible = "hpe,gxp-reset" },
 	{ /* sentinel */ },
 };
 

-- 
2.56.0

