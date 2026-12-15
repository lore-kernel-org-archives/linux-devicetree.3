Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343956;
	b=edC/ZNioZNFMn6nyqf4nGSZdXX8j2LpAPhY20p72vi8KvllMZAcDL53RE1upeNzLZJNg
	 KWxYY5t1zZrmqMOp5aqaAnhhaMzZyuHgGbWxwlyXkAAQXHoK1DmwM+ZWUQu+5gHhqY8wp
	 cBXCqOezECykaYK0xylQShdm2DETlqretMqcBPOdM9c95wPUi/XM7/S2Vrbr2LBu0osfc
	 VHernIDFbSCK74MihqPFYWMsfimWt777KXDK6eWs8PUTx9acEnP446I2X1Ly5P62pX/o+
	 cJ3HHF7Oh0UQqj72KetR5zCPIyMgGexIYedxS2JaQ41mFsGNMecmKcVoBSwnmnrTObg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vmZ4bCV4LsBE7A0G0zyire8vheOkOXG6JjQXt5QbcAs=;
	b=YjKedhEM1y71hNendGkyKbT4v73CvmznT1OzVHlz6hbBRd1YGBpJXzjh/waC8jYmQP1r
	 XCWokbAlcBt/KA04CKloTeK2xE3T+KXPDz4R+4bz6Xz8uk6hEurZ4zOk2McWZyChJrSOF
	 7Wkudm7GCUy2CCVUnUBqH/lEuOPHjg3ClZHd6vU+yotBc4Ipm8cBVmibsYKeibEpYEBCi
	 Mi0Vy1rsRe2ByWxs9LgdtwhL8/K8gexNWC92majZOsN3RA5DJOUeVRZvnkqU9jEYuvYYJ
	 7leDX2CES3Iwck+rHAZJlSfkYQghOdRTUswe7iEYmq3OQftB0fGrbUdm6t+PAUYozMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZUWvt5K;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FC6606A326
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97FC6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZUWvt5K
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e62bd929acso386339b3a.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343955; x=1797948755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vmZ4bCV4LsBE7A0G0zyire8vheOkOXG6JjQXt5QbcAs=;
        b=FZUWvt5KB6zxxGUU9u95pYqtEgy/cBMFYeG+eCysJoRw4lareRyJ3RU+pNxbDSFpB2
         uW+rSppD2+/wiPbuHXlIroEkhiclapVA2PvS2N9SVaNmzZvFX2sTOZ2Z/9izZEOwHYk6
         /ONrOVruxQteKp1XpV6dzNJDQP+HiGSJqe82xV12x8Jly0W0v8Gs8NGFQevdx/2EfmSf
         GQglPte3Gf1ZZifBt78jskfyzjmCM+ROczCjuvRPySGq0Lndj8B1+PrGUCeMIZiHYoRe
         P3Lz1j9qwpKlYQC9REi7MKXSsorCtnqG+G6qLsucXE0qFimzERY4bOzz02HjtDlE2Lmp
         TKsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343955; x=1797948755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vmZ4bCV4LsBE7A0G0zyire8vheOkOXG6JjQXt5QbcAs=;
        b=zYYPRuc7UuDXZLU9Vxq6HXS9XoS0X3EutaVCP2bYbIGIps9+E3jopQhUv44CSkPv/e
         yWXA8+/Q5G8d7xAkyIWFxkaEqMhKNztcw6eU6Lkf2Cj2FkGNBVMBGOVS0IYKQow0Xipf
         vFC5ZZak8DUGKMzdUvCnwlvMWp/4tt1ztUYu1OrHqO6IIRSzP3M0pcW715baViL4qIET
         MTK1Q5WMoaujGrLY9nM/4F48b0PEdkgRiFdQzdtGuNH528/E+37jaq4lYIEKIw3EYcN2
         5jfg69RfWW/RDgeNLvCqzZCdHNXrJfA1wrhV9c1tAf6CFLQQS1Ob4F2yTHAvSoJJEmP3
         3CQg==
X-Forwarded-Encrypted: i=1; AL+hErGXnxyo+0qsi3vHUew6HYg6C24Tj3V49LxJNgBEHpo5PsWD13HCZVLFqgR+0FZOthy5Xl539YhQXC66@vger.kernel.org
X-Gm-Message-State: AB4q+uHCmMAmfO0d9X3c1rK8oYWzwbjjI4/1xdOb2koVGyqpRlhU1cla
	F3DyBGuIw8sLU69Hr+5beEvqPZTknEU5IqaI7VB+TG3BAWM/9QRRV6zH
X-Gm-Gg: AZFdTZdROBoyDmKgWhYQzf/YhpmT8aP4gM2/uCWDaA8yAGaAn0Njw1YD825pGwyei4m
	n3fJHPeLJO/c6iK8/rLVLK+Pr0/snckaHqmB5rXu3SN46uISAWrYKM+i5VVlxdH9nWQsMuPE1Ey
	H36NuBoWdPPCghi7ASrFHjXUl62iu8AYTRmURIU62FwSzD1fbL7ebWlNaQZQp9LDtKILImY1XEx
	w3/Bp1Fm2Hx8koNgSoB7NGl1HXrg59sZsdruYQJXCoNLD8gJOykMWeh8JASUbkQY1Hc3Ryaj29l
	KcqloUbyv1MLJ7959lDoB/5tKOP030eNJLwBnW5EY1A1W1Elqsqh5ZU6oO/ecJ85+Rdue0mrg8B
	wf8mo5MNE7tZqDQzkh0NJTV20MZmIQJYvgkPoUe897TIu/wUVBDPYsnfXcAM2jZd51JCjK8ppes
	G56Gl1bHfnaKQtUPWL4TvCukQdkyFDy1XBYAyR9kllfjTfLiI/C2kRTxCr1pTmwOiqmovgDIwR4
	NeX4CEEuZJUbcj1dPS4vuY6LaKDGzfSlylr+nALCFaHy4jyVfNiRArm1+6RIhKgtbCCNLD6iThB
	TZzl0DSWVe65yeCQrvYV85aqou2HIJNuE/kL1nbiUj0Ae7KV/Pg0H7TTNFn/vforjHAtlwe4xUD
	TtA==
X-Received: by 2002:a17:90b:558b:b0:3b4:1b37:ac89 with SMTP id 98e67ed59e1d1-3b8e9fd4f9emr8135917a91.34.1797343954806;
        Tue, 15 Dec 2026 06:12:34 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:34 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v3 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886/SC8886S
Date: Tue, 15 Dec 2026 22:12:03 +0800
Message-ID: <20261215141210.617139-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S share the TI BQ25703A register map. Add their
southchip,sc8886 and southchip,sc8886s compatibles and document their
OTG voltage ranges, 3.00-20.80 V and 3.00-24.00 V respectively, which
are wider than the BQ25703A's, with separate const conditions so each
part constrains its own properties.

The generic maximum is raised to cover the wider SC8886S range. This
does not affect the other devices: every supported compatible defines
its own range explicitly in one of the conditions below.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Link: https://archive.org/details/sc-8886-s-datasheet-v-1.2.0-en/SC8886/
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/mfd/ti,bq25703a.yaml  | 58 ++++++++++++++++++-
 1 file changed, 56 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
index 607873e270b4..fe24d72b0687 100644
--- a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
+++ b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
@@ -13,6 +13,8 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - southchip,sc8886
+          - southchip,sc8886s
           - ti,bq25703a
           - ti,bq25792
       - items:
@@ -61,10 +63,10 @@ properties:
             maximum: 6350000
           regulator-min-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           regulator-max-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           enable-gpios:
             description:
               The BQ25703 may require both a register write and a GPIO
@@ -79,6 +81,58 @@ properties:
 
 allOf:
   - $ref: /schemas/power/supply/power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 20800000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 20800000
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886s
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
   - if:
       properties:
         compatible:
