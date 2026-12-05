Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511137;
	b=XrTOg0euVm76CIFVmQLBUOf3YbpU8RvdGeeKhCoz+wTB8pFratcjA/NN+OwtyTTTRFZT
	 TAWY6sTLemwm3g7WBw0RmJADiCJtZv59qIgW6H9p0cjQzMOHpAxJ+1o9kxY+ByiQ9KoUl
	 wRgjhhOoyZYyqxsPiN5k8IjuwZdkxmVwHdAMPW3y9XIHLLb/kjhlXOZ+BRFzg/cG0WhN0
	 +bF/vZD1kMmgUdLARgi2yjD1QzOiLRtOqZlcso66JUoE9/qY7z4oeKwzKVsg4FduPM/Ut
	 0vhurKH6+LBDtTvj1iFEqJvfSl44I+V+5ctauGxa86wg98hKRo0dtONrv7yFYkkeguw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
	b=2tnHaJQkKmMrwTtbd/AysvBaccsrChGlIBDU6LgM8YdFkCEtjIGJqKogs0E6lsQ/+LeJ
	 G3xLpTwieRDN1MILcGFNRdMciXNvtxXmBSlHQnntkQ87/CKPmA80OQpKtdVr+9eZha0KA
	 ZWcIwoJ+DLOGvRBQtHeKpueiWKSVTwlS/qLLXArqXqhz7WyeD5+q8IQ7sbjQ2M8kCWeJM
	 4rFlBqeZtJTvLebtpbeUcSIwaarxEYvms0N+sq1lI77/riquNBwmkorPOfkJvqs23TKHe
	 p82K4L3QoiCSvNLMgnFbkusuLh1XlAZ1x/0J9Vv4bEBbppys+W9vL9maQjqasgCUnYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="KdQ9Rr/z";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA4B606A337
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 22:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA4B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=KdQ9Rr/z
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so15711535e9.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 14:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796511135; x=1797115935; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
        b=KdQ9Rr/zWqYNgwTlYp7mTIKsq5Skn/8gHajlr+2IsER8O96bvECePU64cXKU24E2AF
         YrqrMl50/Dr5ySTivIR9thCx8o5tU+qbtO2q+IQnfbONsW7uh0JJGUDBmHM3VI/U2w5s
         OHbj7CQoKdLZWYnj7Fc2/+jekMnvsChqANSL+PRW6+/O/iEVYOtkSj1sS0V2yVuvNnVR
         Gm2ayY/4+N3c9De9TdupeI69KDWROoirdXjGp3+IZqLhPw/6jXH+z3NI/Gmo6QGfczb8
         iB8ddmLym0FDadwOBAGqYhYyiTPfqVfxUbxZZ3i5NRRLkiqwpKpZr8IqxNW6I+uIqIhT
         Rahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796511135; x=1797115935;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
        b=kPwcjmkuenIC6yPBwnTSZcI6pp97Qs/EC42neqxtQ7LC2S5MA88Wj41d+ym5DtyHCg
         kuAT/H5hFep9mcud3qtCFQCfmR+vlc/z/TvUEay3pL/pyrPxJ7EdGUA0zY0pmVzrNv/c
         N/IF8yAUpNyU+KI1IEugfU4IriWSY8AG3GxFKedWpSHcSg7jsYKI5gUVWSHLPUwjzqzr
         MSN3Qjf+GM7ZNhGExb2X/QLQ0KD79U77KiuTOB0ML0cP1PwQiMY/2l24BIqogA5W6cqX
         P+4j5NuJXBJ/EnR2b3jqq5KeUFvZCxwx4sTod/HKVHZxGHrZbHY+nrqqvHIg+GMfP5GW
         teVQ==
X-Forwarded-Encrypted: i=1; AL+hErHPGUzfCIOhoFCNBEnajr6+2ecgHjnAM8TQG+1G/Me3zo4x3XjbuP9oMWDyAZYImqDOvyxuOMKOC16L@vger.kernel.org
X-Gm-Message-State: APuU4Z/ssI1OoYxSgFdBAH8WDTcuDEj3qyO4hVE5hwL97jG3MtSlMMeb
	7jbe6jB/bcDdEalI4kHSHbINkoq031h9hu7uCD8pHrcfNxHkAFf3k3is2QldWnbL/A==
X-Gm-Gg: AZFdTZeALIPiKKETa4VR8qSe4uLvvukREOkxJkeVwwsGYVqPMrTv1gSNvzm2/UbHli6
	obyp31kxXLY7TnCh6mbQsFRAvcTpu2ZZEM+hxvrrxaxTuzio7NIQX1JtQu1qRraZPw/TQUya5oY
	ShwGAldh7quMuT7O6K1rRAh6AASCz3+zFoicCT5YtTDi1vb2rPuu0LMcb0OvudlmGxzQI8mn8Jm
	QAZkQcN/xSlchbiqzk9MM12g0RF6WbseOAwX5SIbWR4AyvxWJu65oZAFHk9dm4C/O0hhObCMIJj
	/LgC2uW0sl6CpahxiAveSWEGn8zXC57jk332NL+MXyuZLFlUeWOECSDPxQRIKar49gV/GKWuMnd
	2XJIVpdGYgdictuGRQYRorwb+dDHjMxtyqCuNE8AkY7xGvy/mc2r+LCTHJ9x7t+RKWE0CsiSUsF
	IJ12+xXWE39zCV7uqcgApsC0E3nMCY14gI/DmBE/oIUOE+Swv7pCNkQayfXuQ6Dm69dA9Vu1xJ6
	HUkYPOnBSdaAW4psBmNnOlRKGt2R/IafpQQcELaEwuV5cK2P4WK3d957HkzX4B5leCMaKz+4nRU
	V1Sgud+wOPALilgwcyN8SuMf4bV7aY89/QQHj6lsQ6qMl5vQ6ji8nLgE/5WkTu9tHjBoKrZ3
X-Received: by 2002:a05:600c:8b42:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bbeb8acb65mr118782685e9.16.1796511135300;
        Sat, 05 Dec 2026 14:52:15 -0800 (PST)
Received: from [127.0.0.2] (5073F89B.static.ziggozakelijk.nl. [80.115.248.155])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm163082845e9.2.2026.12.05.14.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:52:14 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Sat, 05 Dec 2026 23:51:39 +0100
Subject: [PATCH net-next 2/5] reset: simple: add HPE GXP support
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
Message-Id: <20261205-umac-v1-2-0796aa6e51c7@9elements.com>
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
In-Reply-To: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1698;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=z+ipZzwI9Nb+alHlXPhhVdFpEyagvOXgw2vRpkMTCaA=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrFJWXVLNY8W9cTm4GHob/zqTv5efmKFlTAGF9U
 eXNfkyiwwKJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxSVlwAKCRBimpLMgN6T
 y5CUD/9exWPCWdtIea0CxLjgKG4nmFNxGeV1+DkPkiFMiTP8dGPrOyMhSUUiO7AM65aIUtulPz8
 I07VqpkcEBAeSCz43yziHezj47zI5JVfgPMqi6619OiBHKoXjZcG8VSgzWHjKD6CR8MI5MnsI5R
 BCi1tD2UxoEIiiJIb9Q2XcBmlEIyPYn3gqUjWLfKiJvacb+33xdrZEqnMRW/OedlWAD+c4xwXHI
 VZBa0mR1UFG3CZTsy9kbS5Z+clIw61063GEvK08NzDSZe/wtCRXsedg50MVoboUtNNPuvFD+PYY
 yrFVVZgI1/slNE5JERLz22KPu/6i7fYJT1qSnTLiUVRzYs4HEqkd8A9ZmvuvdvCtEhe+a7l4ecM
 0a8XQJu5cImBgQcU1x4HzZ9sYcgCZFG48xV92umAHwKBSckK8HSubY1wgqa/yC15diVT86YNa/y
 gBOtBK/L+/jXPD/Z0quTNMVc7ORJiu0cUeScAeAsSr9H89o8kMztAHJotqcAtMMHqSafnxF8hg/
 ekk4XFv/Ds5vtP14Fmulg0xAWgegOZRYVwlMrLyoKaauOIlmGl4pnQxNcinKWhNhXN2REeC3soi
 SshCw+QB+v39Nou2hT7iKf2O1HjdacF94Bcuzl/thBjC+4Kgf4pl+gvR/tOg6oqjeFt6xw0HDZh
 sCWxq3lcMQ5HXaQ==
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

