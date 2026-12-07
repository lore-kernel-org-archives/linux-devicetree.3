Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662570;
	b=YM/6nB7ERL22BEYMAE2gHltH4TdinDGsnkN33pyNdtImo957htca04kGcN0Yv/dM18Kn
	 geIu+iq/5x1khxL0gieH9sfsvdZww2vC1tojWTFhOEfVKXouelsxiEVPGft1eWBG2sn43
	 INN4Kr9P6xT0r4YThtqYGvn9akjqmA8CAwnd2nRE7wvKniKnDqwDv6I9JGgXqV8kCtW7x
	 PyIRGqnnRJ/XmiAMPAp8sHUZptEb6/YPLwIjyGC6jYwUCsp8VZNeAlF21wCEOMWAvOyMy
	 FGSNn+j6zsynzw7jvJ1slAtOd7u5+aZgIqd6SWpFhecnHvGAGaG0O0RLBT7HqZlay9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
	b=zsfm82Tn9cRt+IVecUpiHffR3GlUTlRzen7B427htVWQRJ5aGlOVWJd+uGwgxPgzLmIN
	 JTaehrtAKvhu8nMtvNH0lF5LYAYzi/85V5M6SPTuOeq9AAptJKdaRhEc8lyXtq2oQ/GcQ
	 78BKx/Pjgie52xPD8D/T2JZJMnO4410Xt+Zp+qHou+8iASGyRIyU7KcmoFUXDoPjKW7+e
	 MLc3TuYesRJsGLGpI8J/yEpKmVbMGwDzhX0QhQovphcFuyRrdHNGOxxLQaTFyvsiSkiwx
	 xitA85BIxRALaP4/EU2Q24gpkh0eTX3lZGPjLWS+dSylnJGOUOl99oIu5ngJfgIhiDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOIClGZf;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EE3606A335
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 16:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96EE3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOIClGZf
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so24330355e9.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 08:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662568; x=1797267368; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
        b=cOIClGZfzjeP9Bhf+/688WQfTCO5cBX5JNLeA2c7pzH9iZMk0zLWJ0HkhS4Xtj72Zd
         63JrMWPT+5MwXISLc4OiXBMt/wJ0enUNO5z0bGyohVHzneqpT1qNbjpuwnzRYoqj+khm
         86zdI4C4N7LhVVnOue0XRQwWkl1m0UQ4y4mAR+gvgBry+1hgNxD7X/n4np5BPjg/Zjsl
         fNQUK/ZO9ZwWoM8pNFt8sMZf2Uaj3TrZjNi6sr/pJRB4xzUSPCOhBs1t87XQTEbisiUY
         oUXRNCuWv860lyXkai7/+AsLT1BswY+xSGNoBu0VszGJH0OhyDGpCQV5mvWfAuV8CCBN
         PMIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662568; x=1797267368;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
        b=izDOli5+Y7kRlZPVGWw2MD1bUdm3HtmBbWZFgz5I7EHgOCw4J1b2X8kmYFS55iymBJ
         ZfGzeJpJP/j5ylNA7fEcSrYj27MyNI0Qly4Lao63qI6oVpjgpJMmlfnOFwPZHfaO7J4F
         7/qdrgKzH0wva8h2cVLKaGtFrchHoGui7xAphA/xoQxcOXnofvHnmUAek0Fu/s7DawUd
         CFQx0+/HFsnCKOQPJw/iVxDCL1jpLnAR7hVSPnLv8Rggz8ASUaTgXnVjFRzJAYb/NAJK
         8Zvwhr1m3AX5NnI3p/JtwVakYb7JqNiW1+ZmhtOWp6iw9RLtbhkQFWYD+LyIpiDOBHZF
         LJbg==
X-Forwarded-Encrypted: i=1; AL+hErHR/EbJN38evKHTfqaMKzrNts7mLBEzU+jyl72OWjtJRD8U0GwKQU/E+prjgR0quRIlL/laW4hTQqgh@vger.kernel.org
X-Gm-Message-State: APuU4Z8lHrsnjDH+7oqnmtfiDetPFZi3AY0LAEHK52erucxu8/Mb6iz7
	PIvZV4HNHKb252zV0hN9Gje0XOKYNAbgWg2k7Xn/10qrFBBYka1MHtvaj94ic+bQ
X-Gm-Gg: AZFdTZcDRtIYxPAtPl9dM3ar4tihNNxFL8Zg/Ar9e/ZmvMjx0HzyRnnD4lR0WwWtbd/
	sPZ4e7WqL1geWTsHrWCVxaYR+qkhRtRyqdK4s4iFCU2cF5za841EWQVu8ziRXj7gW9h9W8nkztk
	IIXeAQPc3QN7Jn3gjJySaGDlGFjzl271YWnnDSVrTnydGAtD397QV3flX1ICsEnX/iY5ebXP3CJ
	GH8S2o6zSNqqnB/LwVIz8oVYyCGDmYueswmQw7vEu0OqV4j1wi1dBbPbl3uHI4eDLauRwYrpvka
	sp9cK0rW71BIIO1reny1Psd/s48mSKltHdkcOIa8pOwCYkFYExKbQZXWfNF87ByzfAU6I4XNz1A
	RSk3rbzuxgOn7XNcBAmJ+hsDpOQdts+ZnRWC4VlJkGI8aNuKS83TnIV2UeZjXzHyK0qDOI6VsPY
	pFXEGBTiLBGp/vNh/w5anXW0cl4AdVulYjeOQphsTpJ55Z8udwLD0vgNjj/Y7vOoLaKKsN1MPN0
	aCvFUx9rcwj1NaQ6HLB6U+dO7FEV5RY4G1CwlyE+lwIfgyET113TNdbvsdx+ehPnBMvM8jyyXG8
	WZRFG8Q23norHm96lTZwNinwpI5t5igVoE8/0Fi0B4NpfOqIk4KL5KPt4z2QbUDMxAosfFY5uSm
	7ssiFL4QvWd1C6RTHTw==
X-Received: by 2002:a05:600c:4514:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bbeb8d1ff0mr234360235e9.19.1796662568047;
        Mon, 07 Dec 2026 08:56:08 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:07 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:51 +0300
Subject: [PATCH 03/19] dt-bindings: mfd: syscon: Add MediaTek MT6895
 hardware voter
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
Message-Id: <20261207-clk-mt6895-v1-3-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

Document the register block of the MT6895 hardware voter (HWV), which
the MT6895 clock controllers access through the mediatek,hardware-voter
property.

On MT6895 the voter only collects clock votes; the power domains are
switched directly through SCPSYS, so there is no power controller
function to describe, unlike on MT8196.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..85c9f024f23b 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -92,6 +92,7 @@ properties:
               - mediatek,mt2701-pctl-a-syscfg
               - mediatek,mt2712-pctl-a-syscfg
               - mediatek,mt6397-pctl-pmic-syscfg
+              - mediatek,mt6895-hwv
               - mediatek,mt7981-topmisc
               - mediatek,mt7988-topmisc
               - mediatek,mt8135-pctl-a-syscfg

-- 
2.56.1

