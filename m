Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364389;
	b=tG7bgbm9F2y/DMftm8XAPrhrP7kqbBMCgBWGny/MyhqeTbtqba6Az0iRCBNBWyvbSZiB
	 BavJe2qE+L/xGdl9iUDHD5r1k+GYf+zWOxynbeEecwFzUFtCdqWTnmDtyiaE/6JjEyGe2
	 MgdqLCCzgcORB8zikrRp7huadaNsWLLpL7EqKLdpgavX7FukJ+ctJ2HVlvtQPRD8A/Xhn
	 sZBbot4aTj0a+S2EbrkfW2K8PSh0ZzxUd5yD8rAeIyUD1KbOajHwrF35vHrut0EmVJwQl
	 yuzFLg+yGkO5xrThoviepSfVtgr0rncz8C6AbJ96NqHZ/Tyd6vG8aEsR1k0q2pNe8pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mTOsy4eZlBWwASL42QAqLXlsd9Rb887ffp7FN2DUMMA=;
	b=jeJ2YMjpcpjUTI/VXY+eW2FlzWFeDP/WZYLB12dKKdxvaDQ+oQ/iIa6bU1ck0TdDV6b0
	 GI8VY9UB4+oNmQAOX4TE3p+lFZFOkYRcGN2L30cG29mKu2VN3tNJAt8qdn4jZY6u/ghtE
	 08ooNgfAGB+ncnZC3JDvJqABLwdCKNDASdRq0Go3yJewtQKFeUjbJ9VK47pMTDeMBzq21
	 S9Gya1NMTy4iQibBXGN58MbMtiYGoaC7Ws+qbjCH2OXX15KSa3kFwEZNAqEWH4/8rdL2m
	 iDdhbQhF8UwlgYYt1OPDaRCB/3pRMyvXZt6Ek4oFhkJ5Rww2actuIcdxL11dzIbIpJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/qzJjVo";
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113CE606A332
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113CE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/qzJjVo
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c10dc41270so547380e87.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 22:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364386; x=1796969186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mTOsy4eZlBWwASL42QAqLXlsd9Rb887ffp7FN2DUMMA=;
        b=b/qzJjVo26U8WGc5E9WJkA6OcU0pByhDmGiTBKG1EvhrLr4ALmtRsJlw5qiBYrLhbE
         3MFvRl2B+xgU+5MF3q+m8h/d1gRlHgfWsGjcybpptMmvrieFeONf8d9xot5nPGTO23eT
         6QsXnIliy6okMTnudMpIuHKXm3iJzir0WIezoygRxL5JPni8UzqB19v2R77D4pRac5Si
         h26bvgd16BkIoa5rGPRHJFgasmLEP8ZvTa+F5uDbXRH0ntv5AgTpdVjh8JiyDADHhysK
         RYuCYk+Wwt874U/D08aPgNMCR2lLkfex8ZCRN1w/FRybdp7HUW5hKGb/aIGj5kTt+6Zz
         EvGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364386; x=1796969186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mTOsy4eZlBWwASL42QAqLXlsd9Rb887ffp7FN2DUMMA=;
        b=2wwnvazvlYsM0M2sYbJjUq8oiAolelQcmgOWpYD+lG8GPOC8eOCw322o1uqifFfmNS
         XzPymQuCWnhGia3sOYg4FWsXdWblc3G53TVSgtb8smEQMipq9JpHbhaC5BZTezHg3rdY
         kWu4P+RAgBqJY0FFBUxboghF5NODmbuMRzCCtoFY1t7m79od5nZGMREV3uXxG3sgY+pN
         4rpR+GBcG+bvhBeFNQyX9bf/syVbVv6m5JpmNXecv/OSvT93zqf4yfxLMtIOE0SJ0T43
         Y0TNuECkiDsYz3ksQCoNZfeeC+ydnDdNYy7hfVKkLyXhGYIQOdZNPlCxFnWDQRmmDzUG
         uSHg==
X-Forwarded-Encrypted: i=1; AL+hErGXDLTRYVGBdztckPTUHn2lvGtV2dsZB+/waZXCXf22VaXR8MMWycxwskpLn8kMS62dXKkF2oIXOy3C@vger.kernel.org
X-Gm-Message-State: APuU4Z9Oui0HIcaZPPz7hx1N1X8U+ZOrDc13XiKrPdF0Wnkv9HWLThtf
	3AYzcp4xeViuzAqNjPlxmHAhO9KTyimDPpPXH7ISSdjBXiL3jhtWWAgQ
X-Gm-Gg: AZFdTZex9wpbyzq9VuLRa3laS+tCrjSvXFyuAlwVYobwBB73iukB/UaBMSEVwJ7vsV2
	bRhgmNGTlUDoQcfmXbB92qwNrgV/ozQEsF6+EpZu+fK5oFR1Zwvg0OtztH8zV1McqUCW6wGIfl5
	l85IeslpYJS7v2ESWRrkchZK9zgNTHDMKRvDT8PP2yScVhdtu/VNGx0WAWXIYvteI1vwGM+Sm7O
	VWqw23CGKFf9GwtnQUBuh6Jz8Dwv/I7YKlq/qFWFk7OyK4nGR8YxbWfSv3DpI5IKUU4lbpaLJGo
	tLN42UmkLTOWLh4TLatYqWXDfT5i+f60XiH9/fNboWIXU/PKhGChY1vyR0xtoeqr8GE3ZuLYZgU
	e0XllM7HWhYa0xI3Fi7lgk82XO44FS+u9LEMRLcNvz0yf2jawG2tBYY27G4ZGhvPXe8GgRnKdxQ
	uPxk0kgibuljewuJe5l8UXAztyhO/niOoMEZBGzTVB2u89ESEEDQ1ressGGdQ8ufizqyWdsZb+d
	ME26ga4CnKYnAWaIZQphvZSucdJ9juk4q/Qjl+N3dtYnsR5w/ws117C+/GQwqFmVHFLWlQMcOAA
	VEQCTPi2GWuPy0VqfS5EbUQ9hMQ0/RMibCBGh7Jv7go7xbZZqMpowgGgFsIMqWgWvI+yFiZw5tl
	WFIwD2KJgCw==
X-Received: by 2002:a05:6512:b9a:b0:5c3:3776:a345 with SMTP id 2adb3069b0e04-5c3861cd7eamr212788e87.61.1796364386084;
        Thu, 03 Dec 2026 22:06:26 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:24 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v8 0/4] mfd: aat2870: Convert to use OF bindings
Date: Fri,  4 Dec 2026 08:06:01 +0200
Message-ID: <20261204060605.20688-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Document Skyworks AAT2870 into schema, convert existing driver to
use OF bindings and remove platform data, add support for
in-supplies.

---
Changes in v2:
- fixed led-max-microamp scaling
- fixed max_brightness parsing
- fixed regulator init_data and of_node passing
- of_platform_populate > devm_of_platform_populate

Changes in v3:
- removed max-brightness property
- switched from dedicated max_brightness property to dynamically
  calculating brightness steps
- update regulator registration to use mostly core regulator framework

Changes in v4:
- set max_brightness form aat2870_bl->max_current instead pdata->max_current
- switch gpiod_set_value() > gpiod_set_value_cansleep()
- constify aat2870_regulators
- max_current in bl switched from int to u32

Changes in v5:
- drop max_current from aat2870_bl_driver_data entirely
- remove legacy gpio and mfd core headers
- headers in aat2870 sorted alphabetically

Changes in v6:
- led current set to default matching driver behavior
- max_current initialized with same default value as pre conversion

Changes in v7:
- rebased to be applicable on top of devm_kzalloc_obj conversion

Changes in v8:
- removed GPIOLIB_LEGACY dependency
---

Svyatoslav Ryhel (4):
  dt-bindings: leds: Document Skyworks AAT2870
  backlight: aat2870: Derive brightness steps from max current
  mfd: aat2870: Convert to use OF bindings
  mfd: aat2870: Add support for VIN and IN-LDO power supplies

 .../bindings/leds/skyworks,aat2870.yaml       | 124 ++++++++++++++
 drivers/mfd/Kconfig                           |   1 -
 drivers/mfd/aat2870-core.c                    | 133 ++++-----------
 drivers/regulator/aat2870-regulator.c         | 160 ++++++++----------
 drivers/video/backlight/aat2870_bl.c          |  78 ++++-----
 include/linux/mfd/aat2870.h                   |  95 +----------
 6 files changed, 264 insertions(+), 327 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

-- 
2.53.0

