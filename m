Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875403;
	b=NxckZMNimAz+Dz1zu3VZu3oQPjtCBJrEllu+FUK4vlNngUUkBBd6hcfIcTUxlxJ7eTNU
	 Ad5ReUpGBqhhJwjKMlHE3hCJmRjhKBJjHJwAlqHvcPhHTchOiDeZsR1tXeBSJuteTK0s5
	 NQx6b6vsSgnpr0i2KmLt+XoYw6cYCkTP1P3Uvm88Cga/DA1Krn5OEf5XhpJ/gVQUtS79K
	 J3rA33Rayv+931g5F6uxeSYKFsPuy/WOgyLYrxkIiozgqr8KJCP8vKL9DILlIi71fbziH
	 0LbkfhxM8PDcZkDLP+nzkaHTQ5CF3b4KzXotu5sZZx4gTuIAa7xbrWDn6a/qcpjwvVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875403;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kblomGqPN7IplR/lCG/Mc7o4El31S+MMHEFB3xO8Jjg=;
	b=nFyOrlDi92TndN8wyGRVEzyB02JQrL8+dTCHMuckgwfi0SX14UHIwWYKdjSHtTllxDl6
	 76385/vNrUIGMV+Mhit+cQk0FUlCLLNE8S7d688qO1biFBIzhkGlzrP/b5O9ZBWpN0eBw
	 Af/yVkYiiJin03Pee/wxuoOhM1Usn1kJV0oMYmfwVkphA0XFlmZRTeGegq5LbidtN82/9
	 tS766YfJnTmOhRVuDsrrWHYse+Po8awZhP1OhtrmO9e/8ZMeSu8tJruUA883O+KGmrt1R
	 vSGP6nrTYCxlLGx2gUoqBa2u29KYmsOZBVmogS/iahyYOVK3we0VvHIrz4fZuufc3uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A46608EBDF
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 17:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A46608EBDF
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so305105e9.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:50:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875402; x=1798480202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kblomGqPN7IplR/lCG/Mc7o4El31S+MMHEFB3xO8Jjg=;
        b=vM4Qb2kwjuztDei3f85UKGK+pXao5Ecou34haBwaK9kRY0bxDJ61rXFKjsD4M0sb7A
         gkCpMM5+JtdidTMxI11sOOTNqc/x0kDDvJMoxT+bkYsg0GMXmkO+YJqpaaNjxfRcRSUR
         UZmarJH75DjX/NTNCIB3so1p5xbnVAAV1xA36/sGSuNU+nXxRl0fhYgO9w6UPQhQu1eK
         chmv96+LB854VR05nb7I0uR8uIT/n4sU69t+E22jWYOrRHzZJFmk8vh0/1O/0247lHls
         H8IJlFegCKoPC6FrGrcABo43adGirleh2Gq0pdKvdaQzJLpK2IFCTx/s0hWovlDdsyeJ
         1m4g==
X-Forwarded-Encrypted: i=1; AL+hErGsmkWAGKXZ31gsSfcRRCO74Vpcx3AAZxCr9m2ANo3FKaJ6jC4Y3kn2jr42tlAIeEUMXJ7wEjp86u41@vger.kernel.org
X-Gm-Message-State: AB4q+uGjpGGOk+20bIn/yKc3Mu8jErwkYiRADfT6r5ybuzCOJnLmWcLp
	Pcu7wZNcOd9f0YSTrQoYl1hoDHzczsQ/aZxUxXMg/Emal8Fzw9zwHzjq
X-Gm-Gg: AZFdTZcxtlxaVBmthgLNo9aBhUAL1RnZDM/UjW60vqmKuWD3NH355B+0C2fS9pJKi0K
	W65lwJ9W6lmeQMftS7+TH3eaadvcB0zQnZECIhCx+1UdJzT4mxeSn3eXZ4H28YfqvdTOwbG9eub
	oPb0HSc3WuvPtZ75MMM5/65blAJjaEFYSLT/mwsSbjYy8KY7vZnb+dFlgymOPcRXbqf9YGUFKOp
	IA6cS1u8YDaGLfF8YlNbLTXNpmUiQx6TvHVlZjxJDCdZSEJin0RwBNIuYuB76jtafz5Hd8U+Cqz
	MwiWgc4XGJ5BOdhfGosk7e2I+MmedqziUYHxFX/cpNGmRi/YAOJ7W2DEdfUJ3JmQERrCV5Ftvr3
	mxGk/dxZOJQasYz7eOX7JowYVzREGM6iraal1QgQoidTeLw6o0mp2G/KtBZreCIzL2sSzZfhP60
	WuL4G/nc2SNTTA1jqFPD64iEwewvaawiMEifq4R2lF2K1/6qqHdKDiDXGrg3m8/VFTYYT2B6uUg
	KIq60rCNdVjKm8e8M28cGLOOo0tJj31G7KQtoadsWRtscvQZEQeHE9dnuajLxgjHWbR1NNzX3KE
	VxJqiNAJf1Hr9OY/TS7SuO0QU0nlldXu1qe0hKsDFWce/jlYVQPMy/5wxyedHfxxtpw+cQ1vuoT
	gokpRe8SIzLXhplyr7ROyGFKscMO4FG4516ohsHBpNCESyA==
X-Received: by 2002:a05:600c:e54d:20b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdca557424mr26984695e9.33.1797875401509;
        Mon, 21 Dec 2026 09:50:01 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:01 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	Chuan Liu <chuan.liu@amlogic.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v2 1/3] dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
Date: Mon, 21 Dec 2026 17:49:56 +0000
Message-ID: <20261221174958.478862-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221174958.478862-1-tanure@linux.com>
References: <20261221174958.478862-1-tanure@linux.com>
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

The T7 has a Mali-G52 GPU, like the G12A, and needs the same Amlogic
power-up sequence in the driver, so it falls back to the G12A
compatible. A T7 compatible first in the list lets the driver handle
a T7 difference later without a device tree change.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
index ece2b637cd41..dc26e2a9871f 100644
--- a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
@@ -36,6 +36,10 @@ properties:
               - rockchip,rk3576-mali
               - samsung,exynos850-mali
           - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
+      - items:
+          - const: amlogic,t7-mali
+          - const: amlogic,meson-g12a-mali
+          - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
       - items:
           - enum:
               - mediatek,mt8195-mali
-- 
2.56.1

