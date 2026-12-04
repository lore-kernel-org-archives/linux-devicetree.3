Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388345;
	b=bvv7NQzcAgOfJZ7G6eDXTAc1sddouGBWDFZdBkhjjUHil8KIKqzJDKEdPCr6wD9/VYAT
	 pijVNWkGWzlZzw+WJ2LE14Pth6Zd7jhFMnu2DuhqAfUiU0W+7fKifA3kNy6ngBWe3hv/7
	 7etOUaQD83kE/nlmCC+xyXDZ5Taq+SK0FBWXbCyLTEEEtDxXnrwYL34TUmeFPuEVuw8nI
	 5I/Bbhhp168H7tUkwOo3rkw4skkjwBq+dmu4l3Nxp2U1pcbLI7AT97mNMdxcnobpWeb0P
	 3A/6UlypuP4jKJCqB3PwJJ8NcYXwX35pJjCvsBOBrm3fbie4Lf/WbPthrt098LZL/Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RvS+k6KCeaCdXvPIF2HMussHaR8nvI8YBNmUKTSLD1Q=;
	b=bdx9wyezfuDVt5UMPRhF8fuKp17rQrJbp9JuA8u0McLMSSP4r1SjBBKt0MM+mEPpK6p+
	 dYRzYL5F2rZUpt7giifKBY6WpFoHFypS/G9t1wZcF98zTnCyDbNpRbahPToWvA+r05USV
	 YgWwJ+SBb0d2Pg0PxIQ1wVP6cxlh0lNc/FZ3UU23bgeY9oIc2j07R5pVkdx+WYrN9Jzz0
	 Tp0Maz537CT0ixOzT1CQt0wf8YdM8kObSGSEATyrC+hHkffBorB2mRXGhl+VJhCJ3vK2y
	 rTLRH8RROwxjCL+1jY1saYarMCHHQbRE9mtvniKnj7fcNskuuy5Zh+NXBAonY4aES9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9VNFeof;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED18F606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 12:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED18F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9VNFeof
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so575856a91.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 04:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796388344; x=1796993144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RvS+k6KCeaCdXvPIF2HMussHaR8nvI8YBNmUKTSLD1Q=;
        b=M9VNFeof51ANd0g9t2iElZMqaAxJqiLzjOogikSdnGohheOui4+gSm5fouLilFwQPy
         0s+3OI2Vl0D0J6PFA8a8NeyU/PrY5DOjs6eb0oNMrL6OtAx7KQTFmhzzzNN7H+WZXkp/
         2+dfHljblCcuyKR/KjxMQPOTw0DHyKYGC1rPepqnjdVgHM0/YIPeKFjJ2747Sh9qyO/k
         qs3O7t3eSlJYnu0/BNqA8rDZLTJpS0/IRE+auuVTiOhGdwatFWAfJHhMINKHaCHjta3L
         1wOjw8mjnthYyR74pFF7s6kNFaaE/78QbXWM2AC08pRB8YVF4So2onbgiBQRRRIJBXx9
         /4EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388344; x=1796993144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RvS+k6KCeaCdXvPIF2HMussHaR8nvI8YBNmUKTSLD1Q=;
        b=yZdronICwHd69U7kidV8x0iNAtkZmwSCT/UYaWhNCZqcth6xJmeUCKuj6eM6hXPDtO
         BSNvrCUML1nwfzUFCwSS26HMTyV8IbdgGIYV/EbiSyh4aqjEPbF6TH693jcOILkeHcGr
         c0l9mAIaaZNBYWDQiseS4IHWWHJEoezCDzsN4MuMYS6nuQZTmtj3G7M7fJTbDJnd15AM
         n3cgFLyUhj5ctNvomhXsl0l7gL6DCL9zgr1ND3sD2+2FoomBegXHy7ZL2YKVZGH6WeoM
         PWAR/yrEzkpJwQgP/pZ5us6Ydrea9tG7x8xJ70kL3V3hLOZkUEBVsCki+/wBVM5pbWvX
         Obvg==
X-Forwarded-Encrypted: i=1; AL+hErFhWoCaEfYiJp+Zvc5I9SunRNj40ShOkckRHTXPy5awZetCXtC5onm4/D80ktBVVRj7XJh5lJH6Sx9D@vger.kernel.org
X-Gm-Message-State: AB4q+uEvKA0JfyhlgFuVd90V1UZbcbYsN7frpSnJ7p2SR0Ucsnj+iZRy
	bLUilpY6Tje10Y/cshszyn6uRmNX1RK4lkHztQeHl3RhvLXHhWOgNOfMWofXH1keXjA=
X-Gm-Gg: AZFdTZc55OGm1edhDkfjt9NF0NWEhNOP2DlE2uFf9+koD/g/6i+hGP5Fg79adRR0kc1
	kxQMlKIIq/8cY+WrWDAgFKrbM29I1vKTzAl7YFNSF69tnadI7rSP+YQJgEoLidNWju1qfPHnZJX
	99UCPl4RiTgWNywD8T6AaVfzS0kdSgKMQz1ZIFrKjlVxbe4R1Sl07PBLmLK2p3a8Ork/ES0HDDN
	0sKM3j+14RQDZX+LtXPMW8nIusppVAbw3CnIQDofhXc3ISS4zB8BwseaaeXIEtJ5rCQRhbY02y2
	t9OYdGih6UU5hBqlol+jLGYq1T43VxQpULIjlw/E+Q48AaJmrf3zF+pJCpvfE0bS7xo9r1GykIG
	2deVc2aavrN+8tLd1YfYvb2w5tQnT4KaHWTb+NZY4Ez1LEd+euVivVb9zdTkVob5zwjZjUcZPbL
	EQo6n3ss5Y3+glDMzynkoKciJg4rJgd6L4zveWMk0NyA2PLFwm2ceAP/3HWOvRkn0kr1IMvp8Jn
	iTve+TTS61F1COR9JVy08G62z7DsqV0lJDsN6fmvGrQzed01sv2nU/UcrJPYVjBOKzxUXXn/v85
	Zk6LD/dUDB/UE/9kAkVNEpWDvMJiZDb246MKyCp5oyKwhJcFCh0Mwj7zhsWqBNwcdiz9JMN+/XZ
	txg==
X-Received: by 2002:a17:90b:3881:b0:3b3:fd13:683d with SMTP id 98e67ed59e1d1-3b5e064f71emr1351394a91.55.1796388344087;
        Fri, 04 Dec 2026 04:45:44 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfd04e53sm1684971a91.2.2026.12.04.04.45.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:45:43 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Drew Fustini <drew@beagleboard.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: pinctrl: starfive,jh7100: Require pins or pinmux
Date: Fri,  4 Dec 2026 20:45:30 +0800
Message-ID: <20261204124531.80365-2-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204124531.80365-1-zhiqizhangg@gmail.com>
References: <20261204124531.80365-1-zhiqizhangg@gmail.com>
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

Each JH7100 pin group is documented as using either "pins" or
"pinmux", but the schema only described that rule in prose.

Encode the rule with oneOf so binding validation rejects groups that
provide both properties or neither property.

Fixes: ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive SoCs")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 .../bindings/pinctrl/starfive,jh7100-pinctrl.yaml           | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
index 3f14eab01c..f70e2e5fbd 100644
--- a/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
@@ -154,6 +154,12 @@ patternProperties:
             description: enable strong pull-up.
             type: boolean
 
+        oneOf:
+          - required:
+              - pins
+          - required:
+              - pinmux
+
         additionalProperties: false
 
     additionalProperties: false
-- 
2.54.0 (Apple Git-157)

