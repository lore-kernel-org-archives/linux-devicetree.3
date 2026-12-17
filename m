Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471112;
	b=LlXLQkznZ7hwtAhO3EVW9BE186AQYg7fA7OPPzsOjNOHSD0WK9YknnsI5kMqdrDJH0Mm
	 /MaMie9FQzMFQUPA3o+CFkS2V5BDpCJEioHq+PU2qVRnMwxGJZzcni7EwZGpsfNZ3Do67
	 x4VGw9g1GpsSVrFE7tULJcqjl32+ZwPVyjAR98qZ+ZTEyaho+MkdPmnJQnD2EdLB7fXvh
	 TbJnoJ/sQboLb80TgGNF6zdls/G4jHDiXpeF3aRvXztnSIKtzikz8Pz7khDMq6LPkpyqV
	 GP8JAKGvPgXDtkpaZSWZeTHeV6NakoqMshhmvdn8xQw24Bp24jayNc0IVBaHoZx2b5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
	b=prE0IdvWTEGtQX/aHFXro5dQPn5lMNe3dyOl4MmETQwXt06pv6tqF+UcAr592siwm0xm
	 HQp9hGTgN7qM44nsa67+kohPoPIuq0ewJ3lJL+xvVYKNzrlUpKkBzVkwdk4GBy3goT2mT
	 Cn4kZKPcJyX/48AmwqD1gaBA4I8Gu3cGMuXeSiY54imBudRUjQ0f5AXU0h1Y++MQbeTmq
	 sMC8ZbT0z8dnt2BuEby2VdBwFgJM0NK8f9/f8gQea2qMeUnx/rzoz00fULn6ah8e0wofU
	 4yEm+lJV2e0dByFEaV3lbUbHgoh//ZnAquSwp52av1xGzgeiP4se3VcSVkm6MTKF8og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JjZAFm9/";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC33B606A333
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC33B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjZAFm9/
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd84544573so1796905e9.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 17:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471110; x=1798075910; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
        b=JjZAFm9/+VA0qwyHMljomMo8vVAby8A+BRLuRhBlZoRwJiovYuJe9p4gP9kbZVQ3Q1
         lcWG1VjSKd3FeCKUlUgJkKV9Y+IoBwX8+v5teVhmRIV5G4quZhRIKSftP5WMIXZv0HsF
         r5lEzLMkEIpn89jcLhSQoM3WQ0KtqeuHwuLYLctRwRBzEwU5pgDrBHlJWhTFQG6xBPla
         BT8J1/1OTJB0SvJtFPCn+PvHzE+7qmjzP3JDWXY8y7KEo5LGdfMh0ER7r2AE2Jbizq2e
         3qPc3Rthdjt4Yld+dt6Bl82FVZ7zJQDJRMUpml0cnZhYdhPvUSqkjptEw69gAy4Lb1S3
         BTzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471110; x=1798075910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
        b=No6pPSfCqPoxwmiLsEHuqXkNOuVAoX5FSlpv+IaR72AbSkuPzm+g8/monR+MyeTSzS
         zBMzSqYxFess6gNCslg6Ns7QRj/YpDApfpBPvMIayOye21HCsrwcl8QFsxkl3YjWpldK
         O4UcnEsfnRaVsFwKRWEUHKLm/vYnHBuhEwVZSoiMUSPo4OLU2MLVVskazlSMDeNN5SVb
         kLaJvNfsujm1PrF5aI/5CEK8DvMXJ2p/pgN+zl/ujmyVDOEyCz5vTJBNW/xi5+TuBL8m
         xp0NG3aizXdAjRZ5p4d/WVAhK2r/C6lanfaOvZ+JCMdvTNxUp1llqjwa/FDo2oLuTNtN
         hotQ==
X-Forwarded-Encrypted: i=1; AL+hErGZCZG1jLqIe/WUU40lSNeH/jKouIUQODPPf/Dn2Z7/6x2VYefOfTtDycL3gnBWIr8nHt0psnevpBbD@vger.kernel.org
X-Gm-Message-State: AB4q+uFeJYedgXXdL/edmSojz/wzErmi4AX4XrOu1KhpzCZL6+faTVpV
	lkY36jouFvSvp6Wp9QSYvlzFBXSrFvTxho1ic5jmauDSpGrcDvAiuClB
X-Gm-Gg: AZFdTZfdrDTVaLS1VlPZiLl4S+lMG0Zyd+oYUIJIYxET1MQjTrlGreUno49QfPz+G/D
	vs2FLSVchUcFP5vzScew6aTvcziR8z1ytcH6KtNinlMXkaSjS+4a/mxG0BZFpacnvVdGnv9SWJo
	xf8dee8ARl8XjuTLwwBZ0rou5G/DiDtNlk85Ebw7Y6LYltLYItHC1Hl979wTQZ/2DqttLDE8Ls0
	HKCyx9Msk6t37/VMJQEUpSwsfWqeH1Xw4+ggET1InxM34U3dYZ9Dc9RoDg+00eyNHlnurcJeAPj
	mV4Gmok1Wwf15MHJqrt+1W4lHhn2k7bCg12WybBy1RmObe0keUJ7U/YdSOcxp/MWv5xKIqKR7cH
	FwZvQG1D/YiQixkycCFfNRscvR1VRfdybei5T/BdCbFYb+lm+AL224k1I3JO5AdcASyvdgR+RH3
	eDugHASqneoMFX7JmOciO00/0vl6xzd0rFohSkV5z7wUq61d4jWjMk+anKOOepK+oPwL4EaXndK
	309GSrsBAZE6u4s0+ayFrrQzfB4N//AIA6QvzwGlhtf/Q6ET0pCnBqMA2J+YbEQ7Hp0Fu/ZI4Lu
	sW6JI1jqIrGJASAOxpaue47YFPuXJ5cXM0ZmjX4O602GLj4W9Y7jOnINA8t0dPDkV1RO7XdD104
	KNql3n0doiXCzirybCF8M/zSY4EbFUFUfWXdkVezOfmMPWC1OP2f7KLyIUI4dq44G0LsD70g=
X-Received: by 2002:a05:600c:8b58:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bd9e0faa82mr4888875e9.35.1797471109965;
        Wed, 16 Dec 2026 17:31:49 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm142621685e9.9.2026.12.16.17.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:31:49 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
Date: Thu, 17 Dec 2026 02:30:32 +0100
Subject: [PATCH v4 1/2] dt-bindings: phy: samsung,usb3-drd-phy: Add
 Exynos7885 support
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
Message-Id: <20261217-linux-phy-next-7885_usb_phy-v4-1-ffd69bd78024@gmail.com>
References: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
In-Reply-To: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Virag <virag.david003@gmail.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

Document Exynos7885 compatible.
Exynos7885 USB PHY has two clocks (ref and phy) like Exynos850, which
are already described in bindings.

Signed-off-by: David Virag <virag.david003@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
---
Changes in v2:
 - Add Reviewed-by: tag

Changes in v3:
 - None

Changes in v4:
 - None
---
 Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml b/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
index a9af03066d8d..b258c6597700 100644
--- a/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
@@ -33,6 +33,7 @@ properties:
       - samsung,exynos5515-usbdrd-phy
       - samsung,exynos7-usbdrd-phy
       - samsung,exynos7870-usbdrd-phy
+      - samsung,exynos7885-usbdrd-phy
       - samsung,exynos850-usbdrd-phy
       - samsung,exynos990-usbdrd-phy
       - samsung,exynosautov920-usb31drd-combo-ssphy
@@ -236,6 +237,7 @@ allOf:
               - samsung,exynos5420-usbdrd-phy
               - samsung,exynos5515-usbdrd-phy
               - samsung,exynos7870-usbdrd-phy
+              - samsung,exynos7885-usbdrd-phy
               - samsung,exynos850-usbdrd-phy
               - samsung,exynos990-usbdrd-phy
               - samsung,exynosautov920-usb31drd-combo-ssphy

-- 
2.56.1

