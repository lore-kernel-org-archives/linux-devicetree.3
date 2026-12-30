Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619025;
	b=E99QX1Eqocnvx2YIRnGB48aWBr7J7QLSuU5cSGwn6jUZl6ok3wTzCtRE6zkyqONKeRbz
	 P8DfuXUiopJq5DhBAp4SHLg6xmkHrMs1xJmyWfR/gNjNfRY5HtegjPwL2t+tqdIS9c2VU
	 JkFcfpE+nNDIAkYiJ7nsMJwEJplw3dvj8zI+SjVfYWnE4hZEP3VtBbLrnzKy5uqiAH/Ou
	 KTgkHK8j+JfTC7mMToaPoEKrq0H6rNzvRIp4brOVV4vmwFEjiPIPB2TJkH2uIZzXyx6j7
	 SaZ4WKZ+pNxRM4aSp82/UfIi61CxsFhpETElyWpL8PjgiZcDidOJQxJOI41M207YJMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=vqeQxEZP9168bs5IwELSzAQux0x05ln7jpKHzx3Lv2Q=;
	b=IJA9OCNgn90NRfUV3FfYT7cO1QjiqoT+hb8oGiQHtE7jOK0LXt1W5BQVR/qAF7z/aULj
	 Uxc4fdAAQQuqVGU1A1TwLLPCvlMxx+8V9oVm293mEowtJkiqMSpLpjKU1SN1czzkouW9Z
	 Rc/Yg53Sze7VrAiNrAWHpxC+A9vcwF6yDrruHU3uuUKTHdvwbr3iSRVbUtocALsGyz7V6
	 YKQAt3kew1HrekfxEz8Mhpi5gd6jBFySrSrgfZONxlQtyZyr/U22RNq45jxcCliZRLutu
	 45xHrHp/NamtxDH0VSX91VefUv+k2SzyER8zZt93IcLp/SUczH0VWRwZq10Bnfrbnjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5fxLa1+;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4B1606A688
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C4B1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5fxLa1+
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso6242192f8f.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619024; x=1799223824; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vqeQxEZP9168bs5IwELSzAQux0x05ln7jpKHzx3Lv2Q=;
        b=f5fxLa1+Rx8L15zsxdWWCL8Y6tUR5/cc0fzb33pRVbHAwxunHTCuG52xmPTzDCssLH
         qtaHxn+dCbaoKtkUtSkZvPFf2FqACUi+/anpOi6/v6rS5Vk6b8yVzyH4dbPua92maC1u
         9AZfW37O08jTXx8bQpCYyfrXa9PjnFy3KqlaATQsD1snLQ1ebkRu1Hxghk1Gr2DkSypE
         535bPoNNGSvgOMlRK7b92lG2FRE2GeCUT/shLfx7cfBdPiX/FU4XalZEH51Z2a4DnpTQ
         FRdkl4J6OLpkkfW4WCVnwN2NxxctnSokSN4tUxguJRWb0UplaZzZJ9uxjjCfYFy0tToH
         q+/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619024; x=1799223824;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vqeQxEZP9168bs5IwELSzAQux0x05ln7jpKHzx3Lv2Q=;
        b=y2eK7OzRthiDFRWx8KJ+Jzl3rEjtL1IV5b4M69m+tpFK9v5WMQxsvdmJDiXZXSPHbO
         BlQxip5xc79un1+Sb+bt08sAdkHOXljpYbCcu4CAc2D5Q3nZSfl69jg3sztzX7xPwOUT
         yajeuARVbMf/V3umgS8Ps6t/eDSqJY3SCaffeB70Oz8eqc4lMmz7PFJ5cM1lBaChWwfg
         RIlHuOh0PtK+ZDXu0O9J6yqR5VezFzI+dosOWNr/ArfodyFaAp8+A0fj+VAajePuoiuc
         ejpm8K10BL2TZUMWTH6bEyQjWZ+Xl3BUPRHbad0jsndi78AIB+23Ty8/sXEDVt0XKpk/
         +0ow==
X-Gm-Message-State: AB4q+uEgq1Ai0S+StNtnUCAypISh/4RvmfTTFxVFhiPWxYZ/bvHKOsXN
	Tv28lWZqjbKy3IQ/O/u1Yysh6T2H9sHMgN8K72BWaUzfDIm4OgsAKCPL
X-Gm-Gg: AZFdTZfWL8nMa7IEXeCkwXP/LZn9cNLLIkrshODnX52Ld+mCLl1I1UT4ymdrMCEKSfs
	+SsYb+rrKRZeFRxneJYFtZ9LYOeOFOOSajUllyFqGBj+2bjBuiMNXWmLTpNOMbPBw9zOCcHB9hq
	EihiTKnEF81wL4wWNliZ8jxK5YhDmPkYp4D8FoBgKcxMqG2Y121gj5kVfms2EH15KZaNNYdTeK/
	7ET1qSEr1lu9pmi65XPHg0kWzJBB+VEbcD7AxlQi1TTkbhpPFp+Zk6ubqxSwWWdksX5kkRphyIt
	sXYvFbHBS6Mc/2qPlDRNMEs3oTcJ2vzFQvgxOkJBcNJ6CsM98EukR0u+dpfPI+BLDhwUb5Qu/ZE
	PYzdn/QmYxP9cmYPvXNzXjT1ZZUPAoyHVpK671fbCFVycu3bruUJgYfhcNf2yJHG0gMiO07nCIq
	ar9tOsfrESi9pI8PBYlmTW+rIkBbsFLZ58vnwLtr/s1nLZ5B3VoW7xMwtCuFWHWHPC47DZkF2zF
	3NcBcsZnd1hrQYlF03bbXRoYR+syUgzgCI5D12LJmgcLolUV5KhUyi0LbibV15zoC/g6Ay91sm+
	L2KqUb6Eiv+86r2MOVK6r+h3f1nYfRqyW4VZ6DTvzllOaVbX
X-Received: by 2002:a5d:5f88:0:b0:4aa:e105:381a with SMTP id ffacd0b85a97d-4f00e1d6a2emr41811992f8f.51.1798619023603;
        Wed, 30 Dec 2026 00:23:43 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm73305677f8f.40.2026.12.30.00.23.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:23:43 -0800 (PST)
From: Josema <jomadeto@gmail.com>
Date: Wed, 30 Dec 2026 09:23:28 +0100
Subject: [PATCH v5 1/3] dt-bindings: vendor-prefixes: add Magicsee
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
Message-Id: <20261230-magicsee-c400-plus-v5-1-6e6472dd33ee@gmail.com>
References: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
In-Reply-To: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Josema <jomadeto@gmail.com>
X-Mailer: b4 0.15.2

Add vendor prefix for Magicsee Technology Co., Ltd., manufacturer of
the Magicsee C400 Plus TV box.

Signed-off-by: Josema <jomadeto@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..d50862e7e9bf 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1035,6 +1035,8 @@ patternProperties:
     description: M5Stack
   "^macnica,.*":
     description: Macnica Americas
+  "^magicsee,.*":
+    description: Magicsee Technology Co., Ltd.
   "^mantix,.*":
     description: Mantix Display Technology Co.,Ltd.
   "^mapleboard,.*":

-- 
2.98.0

