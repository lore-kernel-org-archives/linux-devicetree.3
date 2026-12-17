Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466374;
	b=f904nKyOakYuLBDYOdZ3AWqBBnB0MALs1C7mZ/5yBxrpp1SkEFHxNVzBZqfCu/ADlLd2
	 Hvyefjakp6FcRigInBBojdvFMD0fmFdTjdUj9bWEjvIlIZrFgMha0YnLZw0Sqlr0/87W+
	 D4RHnRcqAKTLeKQBaKbiQng2FBwQcrSy7c14EchF1UKMk7C+RyN4lUnsddCfNFyF5Ih4+
	 z9QKyunzD49e6vVx10PJSpVbXgjG1sZXdzhTQl/zK/Mx/n3l2gESsNVw9bDOF/bb8PHgS
	 TFkvr3WTHwYHq0Na3oAgARsY69AYFfMI8bVRX0llAVn92KKWLu6lrMtHFBef0uW2TjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i2ddw6P7ajS+0dyaQ5UXLQiImkBMuneqAAP9L2AUbvg=;
	b=BdqBeg32Ss3Fo0vfXtMjt9+kgUYJKSy1tpMXUT91WjUZL76vsJ3rAA5nIk0MatOH7py7
	 tJNSnzJnTB5xxGLTkbhy3hryfoW0hg12BToUbFWpwsXy8BHrttNuEr//A9r74C9m7g3tu
	 30+I8yVqdPCKKda1P4ZXwx0C8kM0Iu4xjiNd6MKBk+7NVBZU1UCL/ZrrC5fS4MoTneFbI
	 Pm2nBz0rJtx2ECf2kITFtsWysaQ8X88o82Y6esF3QT9Fzt82kgb66hoLl/MdJPXaB2NRq
	 QYEdYEDE8ZfrcC4gk/5MfY2ls1GUQ4l6PS8AHwDZ3C9s5nDwDIKEAIvCHaS4/Joo8vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=HXnDGzGb;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF28A606A334
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF28A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=HXnDGzGb
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-50bbcd8b12fso122848fac.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797466373; x=1798071173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i2ddw6P7ajS+0dyaQ5UXLQiImkBMuneqAAP9L2AUbvg=;
        b=HXnDGzGbHhOefe1HYccC3udq/qI8DrTLrOjzuJWyxOVuLqpTzrI9kY7cc1w0NZt+qJ
         Cu+UkLT7C2xniqsaYhEH0R4e+IHZkJzRVsGK1fB+2V2Gj7afrNzF5+gWJUyUqfTadhoj
         sM9nkFuwRkSjgKZCNujeNRmE2WxekHw9E5HsKEeZDFluMJSwo1BgP/D+vmR1bcl2z/zl
         Ed2vnE5zTWQy4SXFo7pfy02zXlmFtlpwoQAoThngRr/D+82wB/eC+QuuW7Hnfj1z5jgq
         YiqdV/vHT9gLd0PnGsGoDyG6HG+LjmoVFQmnI2iZOc3bNnEkHB8DjfaPKXSuEnIKeMG7
         jtGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466373; x=1798071173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i2ddw6P7ajS+0dyaQ5UXLQiImkBMuneqAAP9L2AUbvg=;
        b=rBS7DXnAYb0YBsdvAlzkkUy1wPiv8Q96aABxr3bHEJ77vR8yXvhA6N2F/A2v7IibxW
         khc/Ze/gdp3NQC56qmn52X2zuu/OrjHEVGnHtedTLC0fCXyXdcllCdg7yg4vBStf+M+a
         1MyPsUasKnMAgYkDe+S/ovFQzdsaT9DjrtTCluFFqYW/kjg1FhsIH1RbUZQHVNHJy0Hz
         B1MfEA31c14QTYX2OSr+zYMaiMyxwIuBEXledf2dNFMYQqpnbzuhYfY+tMOyeXA6Wcil
         yLFqmfpv0hxYJT8j3kGtF9xU/dGth0ZdsbKtYS/aF8tuxitr3Hg3I7SO5CGOoiAaAOW9
         WUsQ==
X-Forwarded-Encrypted: i=1; AL+hErG4UYmzu/Q1+XVMNvxmHXK+HIHccDnXKF8C1F8QWEfcfoPi46VTjwiG6NTfzxtExgpkBDyEDrYyL5S+@vger.kernel.org
X-Gm-Message-State: AB4q+uHtDr2hz0cmv+o/kBuBSjV/UDeZb+hrgOydB407GyycPsEllVoh
	kHddKTZcSVchwxtjCGiNAl2k5VTkxAzNYgDhF2E2w8vuo4ei1auQCeOX27dY9B6a4Ws=
X-Gm-Gg: AZFdTZfMYava+8Vh1wSScys/rRScLIlnKTJqvpmL/5GtoxLU333EsbNbl3u/buvAR2A
	BhPqCvFo8atYLk6nwYdyBGGYVH90dypoqnyVfI+lN612pcL1SHexgJPuqXVEbJ2B83CucIkIssc
	JwdNQr7LnvnLD7wrhK3ldAy8jjiq4w12V2aGQpF70JfEVfnyQ0NicJ3QQHShPwA9zO1l08AFx4Z
	ziYmN9B2VwVUMZbUy4U42yLSI7zS4udemU8Yl0uXDygRxogGz5MrPD+XpAkfs8CnVDw3utzu+nE
	66iapKa/TTmUsjneNgB99860HsqzmY8+ff7QLpRjtEMnEbt57vZtvujljBIkilRsgFH4Y81CYtS
	C2Y5O2mMklur9u6Pc8BC+cme1yNWCNHDy6U/pPCedzi/ZWh8pX4d35s2So1mJ9hCkC7Y4T9UUAu
	gNLrw3DpuCE+VE6y6SKFC/XgpIxuIlyWDIDSuDiLzetn7qxOyTOIFachb18NoI3u0xxJpTGlqU2
	sgqrzwUO+4QwjXNX56qEWH2PUNojxCmst6Yt01z228m6m0XCOhL0VxcQIApeQVGS8b94LVz8oKL
	4+Pbo9FkehymvLTVDMvcS2MjCc3J9lQo43uMSOPkV0/nGPufqmP0nL55q7ZRznuAEg2cl9CHp2m
	3RA8=
X-Received: by 2002:a05:6870:3c8b:b0:4a6:f698:df8f with SMTP id 586e51a60fabf-50c8c7a566bmr33740fac.42.1797466372991;
        Wed, 16 Dec 2026 16:12:52 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm6077088fac.2.2026.12.16.16.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:12:52 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk
Cc: Daniel Thompson <daniel@riscstar.com>,
	ansuelsmth@gmail.com,
	donggeunyoo.kernel@gmail.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	devicetree@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH net-next v3 1/2] dt-bindings: net: qca,qca808x: Add regulator properties
Date: Wed, 16 Dec 2026 18:12:46 -0600
Message-ID: <20261217001248.2558159-2-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217001248.2558159-1-elder@riscstar.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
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

From: Daniel Thompson <daniel@riscstar.com>

QCA808x has four different power rails (although in many board designs
the different rails share a regulator). Add each of these to the
corresponding DT binding as optional supplies.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Co-developed-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v3: - Added Krzysztof's Acked-by tag

 .../devicetree/bindings/net/qca,qca808x.yaml     | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/qca,qca808x.yaml b/Documentation/devicetree/bindings/net/qca,qca808x.yaml
index e2552655902a3..03daef1c7a4e6 100644
--- a/Documentation/devicetree/bindings/net/qca,qca808x.yaml
+++ b/Documentation/devicetree/bindings/net/qca,qca808x.yaml
@@ -17,6 +17,8 @@ description:
 
   By default this special PIN is set to LED function.
 
+  Additionally, up to four power supplies may be separately specified.
+
 allOf:
   - $ref: ethernet-phy.yaml#
 
@@ -25,6 +27,18 @@ properties:
     enum:
       - ethernet-phy-id004d.d101
 
+  avdd18-supply:
+    description: 1.8v analog power supply.
+
+  vdd-supply:
+    description: 1.05v power supply.
+
+  vdd18-supply:
+    description: 1.8v power supply.
+
+  vdd125-supply:
+    description: (1.25v to 1.98v) LDO regulator power supply.
+
 unevaluatedProperties: false
 
 examples:
@@ -39,6 +53,8 @@ examples:
             compatible = "ethernet-phy-id004d.d101";
             reg = <0>;
 
+            vdd18-supply = <&phy_vreg_1v8>;
+
             leds {
                 #address-cells = <1>;
                 #size-cells = <0>;
-- 
2.53.0

