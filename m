Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575993;
	b=Yq510rUWCvtCtr6rOnV0z7u++OLi6LCD0L0zVDw560dwJDeciuo7B3E/VJ/Fxmy/eaT2
	 jpjGrObfnHgff8obQKz5wGiNacsqvpWckTkDeBbwMlbypXIkidHIPnZIFgVyeFblqPJgt
	 uJ6JYobjpeOZeiVPMdW7UYcXM/ll3zYB97KJONzRV7709nhcHMmRnFNECgJTHTQ6e+52f
	 iaX/W5Hg8q6Omq5BxBsbWGQs6gp+4f5V89rXPEuyLwl4HxPmMLquQbYyFwMlAC8hm9S4P
	 baet/XxClM0PoTaK2MwxUd34n73IKhoNd5tXaCSisx8Tb6dPTCfScbvhumTs9Go07tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8tg2JOKzsPfttWd+9k5oRFM14j6w++h/2U6njQvliQA=;
	b=hnJcNitU0gBm3xUlcM3oVuc+w/VA/1WZ42iM14kml/n8LEGKF3dnWdmlc3uSNcMlPhxj
	 HsA+OTdltDoJyT0JzjnhbiBeiqZhuLSh7Y+uIT/RIv6mLFlUnJMbTogP4cHNQjyVdBRs1
	 uW3L8wJiWP3NTpXwOThEtFmcoQ5HBi3H7+Al8Wn1S7b9PBkF5rXVLOnLqkTGkWpa5CpIf
	 PKSdP8YzOHqM55yqJ2s5zl/s2ZEwipGC6MqJmfI6omrnQR4MZjwlrshU/v2fQm1quE1pE
	 MggT5CZdojDB+PLQtgzQnL6IGK1jslkAnBwIEi+NjsoBTCfrj1pbb6AM6f8vl2lW9qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIneRKNr;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C974606A691
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 20:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C974606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIneRKNr
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9249ee83464so50556976d6.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575992; x=1799180792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8tg2JOKzsPfttWd+9k5oRFM14j6w++h/2U6njQvliQA=;
        b=dIneRKNrMDeDCYBpFf0zNNrFXA5hDggMDCQZUmPXQfQ/17km1p+e/rnsDaipa7eepn
         2koHEVYy3ZTzIWg6uGqBnXIu4PwR/u9cYpuI9NanKIHCIXdXlwU5CGCryoWygyBd0v/9
         d2oq/N+uOaIqCa4Ency3rnPJtWcjkcTk0FDC/9e26fY4pu+L3HrRqBjrsLruUlxMd4kZ
         Q9Z+RlnaOYAQW6I+CNRgpzmPbyOa+DmWlYmM0d3LDYbl9RszRSvx452Ql60WML2Zj2Nc
         au1bVZAGwinyquwjW8XSpNT71dzUL5S0w+tGUzpQvClYln+nIbOhW4iiTKj61iaBOvS9
         fQ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575992; x=1799180792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8tg2JOKzsPfttWd+9k5oRFM14j6w++h/2U6njQvliQA=;
        b=jcLpAUe0U5KyGhM/wWfoZAD8Z4eekYL/Z9o0w0SKXh05j1UFHT4RrwZCZmwaCx8oSM
         6fYS56xewQBEnKZE6jIIQO3fFeIa4tE/hWZeaFTAxSl6MRru77oFPWC/FgH4QLi+ELN8
         OKWwPkK0podttAjizKo9FeZ4u/N0y67a7bW87v+cNGLZukWfJF8kzhsTkBER7THfs/Y7
         BttWFU/wt6pMyHsj4d+MAsBgoMaAaxehdDoqFY/Ctfzdyewe2YmpANdJL3XwB9TvNFKM
         HmbadbsYz45y/D+D3TfmezPTfEQqtdlp0Gr+BnIa3Kg4Clq8t0TLH5+gUoDLAXEOSU2m
         aYRQ==
X-Forwarded-Encrypted: i=1; AL+hErH9FkDjHxM9L/q9sNhHe8uQPxdlvDMOkPj04SIDRiOpRMmQebVlD0TdVZeXdo4mN3HQ1Ugi+Jk+lJOt@vger.kernel.org
X-Gm-Message-State: AB4q+uFb1QYQyddcBfPjmcvAtgy4D/JDBiQgneof/Yb97c0pzBdFAuwy
	cZBhT5dieuNeeKDiY2DZx0deNw4tZblBQrWnvX3n9ssxwQ4Ep7WewcQr
X-Gm-Gg: AZFdTZd1pUbQfKBwgw3xvGoEu5kCrb0Y/+GVqt4sU/VsHiMmxkhyuCtSBzYYIN1/rzR
	8y2xRmNfCF2D59qlTR4Z9f00rZ1+C0KxMpoUguPY5/Hc8SOFPGPZ96yNgekK0d6rhZV/ZAD8ton
	cDCDm3G7aUI3YRmy85TroTVm/PfNQV0AzeWK/wftVfzKwUamO0WFITu7OK5ItcUmLyHFPWnFCS8
	sYHFB2+iB8yi5bPzUXEXg9vCtKoscg+u5UUlURfXUBwKpRmk4l2ckg7+/kFslwX1wwLV6Sd+fI5
	q5jbHW/uF+lnEJbqhv4y+/7NM9t1N0B49VVbR22y44PJVzNFY2QhDalAzLbRYQV2Y2O+1U06WMQ
	wn8gzqXMOoRonKVReeDTsapzaTIJiJxgC6FFoLFhx0/PY6bWFpCfTjDmgTjTlnNi/2/CqNbCmU0
	ejDCadhNOOhSelVd2otnlXXusT78o86xZGoeKF7nzgNFwwzsBJf9iF4z/GB11Tzsv7s0XjfmTse
	pbyZg1bedfVv4sgbH2II3nljZKwufjJV7E7M1s/KyKrteFzY0NkbpNCZ9PT3RHzX/pSv8US1hL4
	rPYfdnnGNK7XT0rbOAoGFoAZdkS8CpqsQ65YthoB9qs5PgK39NbDNLh4YtNyUc8sFu2NeyiX6Ke
	J4qsqCJ6fIQ6q7Y9sjRiITUOkXsCUbpifHTzpuXfZ727pi9UHTCaOtHHmIImE
X-Received: by 2002:a05:6214:234f:b0:926:6023:3350 with SMTP id 6a1803df08f44-926602336e3mr275722616d6.43.1798575992122;
        Tue, 29 Dec 2026 12:26:32 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:31 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/6] dt-bindings: pinctrl: samsung: Add gs301 and gs401 pinctrl compatibles
Date: Tue, 29 Dec 2026 15:26:22 -0500
Message-ID: <20261229202627.735341-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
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

Add the "google,gs301-pinctrl" compatible for Google Tensor G3 (GS301) to
the dt-schema bindings documentation. Like on gs101, the registers are only
accessible while the bus clock runs, so the clock is required.

The pin controllers of Google Tensor G4 (GS401) have the same banks, so add
"google,gs401-pinctrl" with "google,gs301-pinctrl" as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl.yaml     | 64 ++++++++++---------
 1 file changed, 35 insertions(+), 29 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
index 7e49ca7b560a..af82bdeea5d3 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
@@ -34,35 +34,40 @@ properties:
     pattern: "^pinctrl(@.*)?"
 
   compatible:
-    enum:
-      - axis,artpec8-pinctrl
-      - axis,artpec9-pinctrl
-      - google,gs101-pinctrl
-      - samsung,s3c64xx-pinctrl
-      - samsung,s5pv210-pinctrl
-      - samsung,exynos2200-pinctrl
-      - samsung,exynos3250-pinctrl
-      - samsung,exynos4210-pinctrl
-      - samsung,exynos4x12-pinctrl
-      - samsung,exynos5250-pinctrl
-      - samsung,exynos5260-pinctrl
-      - samsung,exynos5410-pinctrl
-      - samsung,exynos5420-pinctrl
-      - samsung,exynos5433-pinctrl
-      - samsung,exynos5515-pinctrl
-      - samsung,exynos7-pinctrl
-      - samsung,exynos7870-pinctrl
-      - samsung,exynos7885-pinctrl
-      - samsung,exynos850-pinctrl
-      - samsung,exynos8855-pinctrl
-      - samsung,exynos8890-pinctrl
-      - samsung,exynos8895-pinctrl
-      - samsung,exynos9610-pinctrl
-      - samsung,exynos9810-pinctrl
-      - samsung,exynos990-pinctrl
-      - samsung,exynosautov9-pinctrl
-      - samsung,exynosautov920-pinctrl
-      - tesla,fsd-pinctrl
+    oneOf:
+      - enum:
+          - axis,artpec8-pinctrl
+          - axis,artpec9-pinctrl
+          - google,gs101-pinctrl
+          - google,gs301-pinctrl
+          - samsung,s3c64xx-pinctrl
+          - samsung,s5pv210-pinctrl
+          - samsung,exynos2200-pinctrl
+          - samsung,exynos3250-pinctrl
+          - samsung,exynos4210-pinctrl
+          - samsung,exynos4x12-pinctrl
+          - samsung,exynos5250-pinctrl
+          - samsung,exynos5260-pinctrl
+          - samsung,exynos5410-pinctrl
+          - samsung,exynos5420-pinctrl
+          - samsung,exynos5433-pinctrl
+          - samsung,exynos5515-pinctrl
+          - samsung,exynos7-pinctrl
+          - samsung,exynos7870-pinctrl
+          - samsung,exynos7885-pinctrl
+          - samsung,exynos850-pinctrl
+          - samsung,exynos8855-pinctrl
+          - samsung,exynos8890-pinctrl
+          - samsung,exynos8895-pinctrl
+          - samsung,exynos9610-pinctrl
+          - samsung,exynos9810-pinctrl
+          - samsung,exynos990-pinctrl
+          - samsung,exynosautov9-pinctrl
+          - samsung,exynosautov920-pinctrl
+          - tesla,fsd-pinctrl
+      - items:
+          - const: google,gs401-pinctrl
+          - const: google,gs301-pinctrl
 
   interrupts:
     description:
@@ -140,6 +145,7 @@ allOf:
           contains:
             enum:
               - google,gs101-pinctrl
+              - google,gs301-pinctrl
               - samsung,exynos8890-pinctrl
     then:
       required:
-- 
2.98.0

