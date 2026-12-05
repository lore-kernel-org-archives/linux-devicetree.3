Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511136;
	b=VHYVF5e1YKfmGV02zsQl7yhKY6YTIqPGt2BWrgAH+0dXQXSec7hoLAST9OldfhGn19s4
	 DBeiEE5XbRACu5jeLHmDuY/kgCwBBInoTtTroqlmnDpGZWfwqnc4eaKPm8kg8oHSgS5L4
	 g6jOncvn8aTvKhI8j6r1irM5iKbl7rb4nsHCmYV+p1snlRdKtzFsKynaZV7eELyYmaJ4Z
	 WZP8U7nMmjROQsMwoo2/K+Csp9jEyHciIfX2zBtLVOAIjp9ur/g58xv0wsUzdGeCPv+Zz
	 R3AiA5JM3sEpbbKrY/WiI8rq8I8KqFY8OvbQc/JG+ztEGAbumFJ77IbmHudRKmoVrnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
	b=bm6GblWg6tVg6g6+VjX/Zvat0ULpkN9Fkb4bbt8IbEZSeP4mdIwOifyLjzzOX8CHL9xL
	 MlP4qHIZKIogS3hYZi1ZX1DREsiMUviiExIURadIXRP5c//Ve5gmZy/HPh7uXPyERND8v
	 /cZvSeSowEAsL0MU71ifQQ6Xdtd/azkvmx/bRyykqFhGQ4BKFWynwQgbmltt+ZOcGCo/X
	 IByznsGBZ6Ma8BVluMuzFG7B4KSgcBpnV6fL+c7TFdlJQ8/nDOspYA8BN3z9zCBdZ2cTw
	 /Qpq9eUYLLWWZqw3gHdqAqYZJiIcbv8FUpurPsr9Gu7gQt8P2M/7w41xaquUCFBHcOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=babYIVZj;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9782E606A332
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 22:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9782E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=babYIVZj
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so15220045e9.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 14:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796511135; x=1797115935; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
        b=babYIVZjVTr3jztIPqQI2BqKXMTQ2KNn/chorSvv5n4e3lHS76A7B4eZ43TqtyCsSB
         S2EqtpUDbv/G9cAyFsBOnpghfWU2WkC0QNqjfC4brxjfZTuoXX3vqZBPG9LfY4QQ5NKw
         uujwJdNKK8WqCYF1kdTL5l8bhIKO3UPWOCRDzRkfnUgZsmH84lxZ+hEOD0fk8+5XnRdd
         1gA2LJXl/tYvDoqmiKNoPRGVzZR7Aw42bMmDkgGyMEFhjBxO423Luoh9Df4JYLPznZaN
         WZrzrKBYZ9SvlSAstk0wn2UhLxeJXNDQtltPxJoDJBpGToEQnQdNGYvP06LfiX29HKN4
         uQ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796511135; x=1797115935;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
        b=ibCazDEhskvN4h7P2ReHv9vhFwo03TSHP3iB2iYGoRnLR1ril6sHVL51V+FuM3qYFp
         bz08EnSs3y91gaTdxUgkNQjcBLzTqMHQkjpIbRAqV3NjvHinYdNI4AhLSefmFUzUZznl
         lcS1QJNvGCZIKioY/GgKdoKAyhZBBUJahXCl0zjT2qqfKWfZfRdQ8D3ZFtUn24JRcrQU
         Y4oSX2ntvqezEU3C2Ph8VzlQ+sx6QURKoj2eh8vd4sDRDqAkLQfvyYrqbM370VfjU6gn
         kTTVyFpomflS2vShf3UhbyaUI3p7dfp48ugNZdSZIPSLLCkSg5kD31cAj58G7yoYcZ8q
         KkhQ==
X-Forwarded-Encrypted: i=1; AL+hErHo26la7SQFjf2kgUq6N324dr7+zRNowHDC0WOpjYASouxt9hbmvVHqZ26s6FlYJlewJf/P2U1HsXo7@vger.kernel.org
X-Gm-Message-State: APuU4Z8Y45/uMsoi49UUMjOJdpsCustNVWOOhaePsNXi/D7xGLjrJrjl
	/5s3ReDqrLZ6DkbmhhUDAFHIfd+z2BhhrHqSn1JlMYqj8SlE70392V/h2AYwPi9dnurJkvUXyqc
	dF8VfHyKz
X-Gm-Gg: AZFdTZdLO0TzcL5H8xwsuxd9mR7XS7ijbzcVFwrX9R40oZX3H4qvgWnrF+z/bDswY/J
	55sw1wE1u4hhBIDH8e2qX+D7A3C7Wm3wzgZrjTTPW7Y5XgdoB/PcjMyAFqvNE77Vg/wI3vSU/zP
	SXp3ZmEcDe4MN+oCvjOXDGi3elGVe5tS3o95KKLCJn+0WWWxYWOFpkx/056sTP7U3cBmyNAqUd7
	OM2kv4SuyojtD1Ps9wBhO1T/8uq5eqJolK0A9Bx0Ja0DacRNMOSPsowfM+vmec+gY3Q8+OS58K3
	e6clJk5JEbuYUJnRSBrHa3e1d8b4so5wdMv/8f49z0buRFMQUAZLRdgPcb9TTNwgFSetfVfqVr1
	S7TPuilahtqlOfaPTJC5oZiIS+tntGm6bxZmlVzCStHe23CQcLecQO7FagsGYW2gZq1KAtksODF
	no7XCn0dyPyru31V0+XQM/8/BcF9yPqmjNzD94aAQGv/J1C+cGzyt8t3a0dupn9M/MPNc5PHIoP
	ADLuYmdbLuUR9jMYHHpcyPxREImWBImo1YpeH/qknJRw1BjCTG7L0k1AY3bY9qkgDaKAzKFma9N
	uMHY6GGQaTYA0Q33J+23RIh4wLhhr3kuayyfCoFasF99nphDlSVSNq+ylcVDY5SYkrC2vztr
X-Received: by 2002:a05:600c:3556:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bbeb8cb001mr125428325e9.16.1796511134585;
        Sat, 05 Dec 2026 14:52:14 -0800 (PST)
Received: from [127.0.0.2] (5073F89B.static.ziggozakelijk.nl. [80.115.248.155])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm163082845e9.2.2026.12.05.14.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:52:14 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Sat, 05 Dec 2026 23:51:38 +0100
Subject: [PATCH net-next 1/5] dt-bindings: reset: add HPE GXP reset
 controller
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
Message-Id: <20261205-umac-v1-1-0796aa6e51c7@9elements.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1545;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=VFaa/Xy8B8aRmXvyNvBJnj+osyfLKgrRHbfYJguuQqU=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrFJWU3dR/ui+0otpmPJQINWd6c0FXzr+ziHIGv
 sjl42wlDgOJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxSVlAAKCRBimpLMgN6T
 y4JFEACAIeSO6jlqKaXpD/xDgoK2BZlsDh80+n1NZogs1p0BunqS2kqwJ+LCkRIkTTHYRZWCwLi
 py86JovMtvysK4CSfwvR5v3QMAQ4Dw2KMUp+ycQsRrR/ou8/DwhW57PbCdNm+B7cmGRWu5VOtRf
 mf/MF/iGdc2eA1Sjp2DDvoDQhd/VxyEZQ9Yd5FXVuf5fFQr9LBUclv6GHULBtm1UUxGC/473zuz
 CXdZywqknWWWBRNuMge+96w0I+G4wLIlRTgILYxFK/DIBi5k6Me1H8bujsum9f8Qlm7t3/iyUOP
 ks9zLq+0+QnjTraBvvUHcyOX1c+i4T8uHNBgmcdbyWlAROpRyJwhooDeLbGATMciLwOHrAL1dnY
 5sCHqHV2MmRgJX50xnMILwjzoQo/2uuiiL76dgRMlMrMLkYwDuKoQAC3aOJMHBcy4Zam/Uft9SO
 gESdKXbyazLD/F5XkqTYdVkWinQ1mYJKgipZeABZO5gkgFYO5TUn13NysJ7YthTS2lmG3+3og0d
 doghLa0cKKVCizWBRYYNJR49JQWLanszQBBktRaelkgtY3s8lmzLhfyQvHRlRrfzyY8m9tcPF7t
 P8a+HoEPBI1BwtrN0vv4B0BpdW/zLBnfv4L12gdPVh/RmvbYINGzCWdf5TP8zBMgYfrvN4mt25G
 jYFOetpwXh76ZeA==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Add bindings for the HPE GXP SoC reset controller. Consists
of a single register which holds one reset line per bit. A
line is asserted while its bit is set.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 .../devicetree/bindings/reset/hpe,gxp-reset.yaml   | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
new file mode 100644
index 000000000000..715e26f8fe41
--- /dev/null
+++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
@@ -0,0 +1,40 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/reset/hpe,gxp-reset.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HPE GXP Reset controller
+
+maintainers:
+  - Michal Gorlas <michal.gorlas@9elements.com>
+
+description: |
+  Reset controller of the HPE GXP SoC. The register holds one reset
+  line per bit. A line is asserted while the bit is set.
+
+properties:
+  compatible:
+    const: hpe,gxp-reset
+
+  reg:
+    maxItems: 1
+
+  '#reset-cells':
+    const: 1
+    description: Bit number of the reset line.
+
+required:
+  - compatible
+  - reg
+  - '#reset-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    reset-controller@c00000c0 {
+        compatible = "hpe,gxp-reset";
+        reg = <0xc00000c0 0x4>;
+        #reset-cells = <1>;
+    };

-- 
2.56.0

