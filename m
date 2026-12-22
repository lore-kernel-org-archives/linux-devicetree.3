Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945945;
	b=XoznUKcPYA98ahQGX/FysjNwC+3fKIslXIdtV4tLYM1TLXpjlCa+FGn+njInMk3uT+vA
	 P71IoeCWSLTekXuqRTuMYYUwNrL3K9nku0JND169Uwd82OuHOZ8KNKwSPoBvF9ieiyvGj
	 +qS/ba/95KM1DijNRHJ1u+sWjcFpigHALHbH+f5BamizgB73NgpSxWO1Rq3ea4rVV9AoC
	 PVxmkUxk4lKpOzM18Rgo3YkAvDu0xzTSZAVR5FZux/3bBivbeoNC1JiA/Ko2+x+cQgI21
	 eTcZxIrW1pd8UBD7qSdMxgRuTDFd9e7/aGtn0Zch+/f0maTbKD6YbldsBfg83IWJFyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jua+qmz62WOAN0XgatVWf5/flkiNka5f25XrZajvR/c=;
	b=bbccACj0Zm2bbbQa49P9IBaqZdyEXFIxbkLzgZ8MlnkqN6Q/9GqF0XTCGFZtelntwtHq
	 2o4UgtMyyVGT/NnQwaWvwhPP1ohCXW14yTvBuwMyeWzii99HfTxt+cRcgVMkDV5gFx9eh
	 I9Ck2kT+hwyAW1Jxf3Iv+6AKtbpsUrhgy1Mr4cJoszKHL3NFH7fyozW1pG9htpFWyM5g5
	 a7ii+jGvldQfz02USCeqRu2Mrm8Rr1+I9j79/23xzAdBH0vHawWsLWC6ZebRTu304Zn6U
	 lC8ISaiuNMC4tri5UlrWDblEEsYdO4by111fsLu/I4NKyrFZy3AI0mYyISW5yzsVoTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hpw9+c2v;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE28606A338
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE28606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hpw9+c2v
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso409447a91.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945944; x=1798550744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jua+qmz62WOAN0XgatVWf5/flkiNka5f25XrZajvR/c=;
        b=hpw9+c2vjxy407+1pNtqxCGRoufmEZUQFfXkGgtbCE06tQkywimob8NWK+UoCFSype
         s/+tYFH06vW8coZruS8G2EogMdN9jK7PNF4+LmZFPxRyZloPQFZPqd02bxa62divL9Rn
         6YPuX3MB+CJJJxiO7Bk7JHCuQfyuq108H76+Mn8gOBlnrOCKnEWk8yLIyg8uJOGHVsTi
         rKpy/b6me/OKckG2quMj6Q52VifBjgIOc3Y43S3Z6H3Fmu5Kvi5+qyJcZPk7SakzyAIP
         n9JiT2rOYxq/6di86aHpY8I6TTAYg4yoCRBabhWNrcwbnbhzuYrrYLy14/aUpWyHRUBu
         4XXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945944; x=1798550744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jua+qmz62WOAN0XgatVWf5/flkiNka5f25XrZajvR/c=;
        b=KitycWk+6sEZKHZD56qRI52SZKe2DtHFJKw6o3ovieSON5byXS5fBrAapw05SIkBUL
         /sNPwve+DGL74ZalAHKrs3S9jSjdIjA1Fhl4libPNbZxoa1Em7SDD2jhywU8OBHtj8TV
         VGqpqY8DtQgKCKbWi1SEWpWFJ3sbvuFpmjECywGQBze7xKvIJF7DseVQCOYPZN+4+GRb
         dqBrniUV+UKsKMxUKN0w+LP+lLt8nQyOY4Bnovwir/MfLqKXWECuIjltg/8doecM1l3m
         qvcKqMvGpTDM6UIjr6lItrYDZFbTtP8AE7/cBf7ztJ4tuo7cy9xV0WbuKYwmpqiPu9R+
         Jlbg==
X-Forwarded-Encrypted: i=1; AL+hErExA6ql7ZttjPBJHKKrg6wO+1amI9+2gySBAPKpXOdu1Voe+Ogl0+7/JYBv+uxOH7crrqp7uNvvej1x@vger.kernel.org
X-Gm-Message-State: AB4q+uF5BOFpvurIJRsxxvdvlBheOAJrqCIvCJZ66VdrSopQhswWsWKP
	12wqyO95EnXpNM/iReSW2DI9zPEyConwvhbY42ZzN0FrRtcNkOHau/Wq
X-Gm-Gg: AZFdTZfYbiOeZXTEtM8rsAvfLmJCXd2/OGWodOStWy7rf7enrggPPJ1lEBel/OE43oI
	u/X0/JwbtQTHLry2xwnDYKkkjVmHCX/PjPqF2/rXwosIRsEZRKEdnTYNhh4/qPqwbh33lkunL+z
	3Vx0aHHZgGphk2xJrx4NcvPrCudaQ7IKFXMWPks8lHiCoVz/4U0UYB4OQkXg0bvILSTUlMdhh5m
	LVZKFuaflFP7rb8/jc4Ds4ZBoExtcxOeWA7phUxeOStBqeqkvvugk1gaAqCfd+oW3MVJK1VAeWq
	TaGiM2/qnYACbdiNCxWl85/KWAFeSN6jVT50J+nE9pkcjMX7nWybegtHP2Ao7gCoRLlW/rAIOHT
	yXCeMOxTC9xfRQSCqGsMO8mvj6IM8dzKiAjmiuayiYeea+OMEWcW1MjyUYjxz1DNUSDljBBBv4k
	Zt3W/UYc5D2vN0HRbD85W5qoojY7MrJ5UVCbL/jUQwXeUsV68GCgCx9b7+6ZjOKiPA+zuc4Fh+O
	v4sSLBo9pjI3Rt57SwKSNJCh1cE/HXgpAvjjOSDFC61Zs3v8+4YNjUe9Jr1lsKDuf+HeUEM0FmA
	TI7DUeCCcAX/hcmX9yuHKEXumEPa4fmFeW+VAanGL1+/NY9am7DdfIzTYfmkgDJye67SoIeEOcW
	cFlaC15wFG042MOkkE0TRzhwEzg85HhE2LsSNzi3vvFyTT0bX1Vc5YbmLravPpb/qnbZyyWGJkf
	kE
X-Received: by 2002:a17:90b:1a8b:b0:3bb:a838:3e3c with SMTP id 98e67ed59e1d1-3bbbae4f788mr1982337a91.0.1797945944073;
        Tue, 22 Dec 2026 05:25:44 -0800 (PST)
Received: from arch.localdomain (ec2-18-166-215-70.ap-east-1.compute.amazonaws.com. [18.166.215.70])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm9091501a91.3.2026.12.22.05.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:25:43 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 2/2] dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a
Date: Tue, 22 Dec 2026 21:25:06 +0800
Message-ID: <20261222132506.337248-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222132506.337248-1-jerrysteve1101@gmail.com>
References: <20261222132506.337248-1-jerrysteve1101@gmail.com>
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

Add the compatible string and datasheet link for the IS31FL3236A, along
with the optional issi,22khz-pwm property for setting the output PWM
frequency to 22kHz instead of the default 3kHz. The property is supported
only by the IS31FL3236A.

The driver already supports the chip and the property since commit
758e743362cd ("leds: leds-is31fl32xx: Add support for is31fl3236a").

Co-developed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/leds/issi,is31fl32xx.yaml        | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
index 79b3f73c84e1..e02c284af7dc 100644
--- a/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
+++ b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
@@ -24,6 +24,7 @@ description: |
     https://www.lumissil.com/assets/pdf/core/IS31FL3218_DS.pdf
     https://www.lumissil.com/assets/pdf/core/IS31FL3235_DS.pdf
     https://www.lumissil.com/assets/pdf/core/IS31FL3236_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3236A_DS.pdf
     https://www.lumissil.com/assets/pdf/core/IS31FL3293_DS.pdf
 
 properties:
@@ -34,6 +35,7 @@ properties:
       - issi,is31fl3218
       - issi,is31fl3235
       - issi,is31fl3236
+      - issi,is31fl3236a
       - issi,is31fl3293
       - si-en,sn3216
       - si-en,sn3218
@@ -41,6 +43,12 @@ properties:
   reg:
     maxItems: 1
 
+  issi,22khz-pwm:
+    type: boolean
+    description:
+      When present, the chip's PWM will operate at ~22kHz as opposed
+      to ~3kHz to move the operating frequency out of the audible range.
+
   "#address-cells":
     const: 1
 
@@ -64,6 +72,17 @@ patternProperties:
       - reg
 
 allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - issi,is31fl3236a
+    then:
+      properties:
+        issi,22khz-pwm: false
+
   - if:
       properties:
         compatible:
-- 
2.56.1

