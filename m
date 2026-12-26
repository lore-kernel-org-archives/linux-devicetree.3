Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304334;
	b=nhPZyY45E416DqRsV8JhzYaIQHWWbk0KoNmmezVJ+vDt+5sb61mS3INHSv7+pXkvoXAv
	 bRQQ4CJVJrJ6iY5jMXgihEKfsOEkpoTSNH6XEAjTriYlbuH8IBha8XpM2dkFpV81y4GC9
	 BSf3n0sAIjR/HSJ47HgxRYWlLjfPwck2RgCxUSienZcjcJPE1xlef8uW3EIzx3URgNUCd
	 aH5mdGYdI9CYObDsJ47MNT3vcYOTw9T7ZzVEp5Vxrrz0QyF2i9Jv6qUdI/cvzeAgnovWM
	 WF296h6eFB5f7+JUvtnxWptmgHSNwC2Svrt6ysMRm2DtXZajEgtFyd8EPM6IEVjhf1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ag29rOB30ETcNNJlIQANcrm8VfgMDFePsmnGu6ZEWjo=;
	b=jvLCwh0tmskvrkbc9tK6uJBvawEcCzZ/aT7Y0n+j8vHMBQNetxw+ukuD0M5rXA3htJCQ
	 Xd/ibvxUm2NwJ1v/oc7vWN479/8RBPm4Waw2k/ClE7RmmjCL2auMm67UJ/cVdaFS/YZLo
	 GMLhrbLypK1UAgM9sgpyprND6xT0r8eAnrYr0zz3T+Q9NR02njsuGsPWiP9yK/SOPSSlz
	 a5wknRVHlKNA9sXLA82w+VhqOFKXqnL2PDQLxi/JdcubBgHTvro7KU2XDratGSqpzaxcP
	 dCvtFhw+Mrj4UmNxb3sBgGi8RSB9U/xYyFURr/UJskjeDkVjzPr4Yy4g8WdYODEpTNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ka2BS35B;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B52F606A336
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 16:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B52F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ka2BS35B
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-953020da262so639260685a.2
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304332; x=1798909132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ag29rOB30ETcNNJlIQANcrm8VfgMDFePsmnGu6ZEWjo=;
        b=Ka2BS35B+CKSiTybPMDP6xJpGpHj8tAHBkhiZ7fVGA/AHEXG9L0CNxZ505KDYshOaq
         4XbOFSS4IENyNMuvVOKpbaV4tH467mqu3mknwjoGi3vXJmvZJd37/u0O+pFfwGPcMp5C
         lHlZFuNag/ZEKpnVlgwAUCvu3lvZ5sqs1zBNHorQQO9SEz2yJuBrrG2L1JJOsd+nDraK
         +9xCxi3Iyo7VklUs6SgJnrCemnAJy4A+KvnCsynk6+p/V7NRo+SLl7bSFXZS3xicRhEy
         GSm5UWqQl7nWftlWe5NxfxJ79w1Rk25sjGZqEFMdvNNM3KLN30VYpVb96XQGHtAGr+tV
         GSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304332; x=1798909132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ag29rOB30ETcNNJlIQANcrm8VfgMDFePsmnGu6ZEWjo=;
        b=RZus74h0Scwpdcr23Ah9ZE0j3YqFjfAn0yM7xk5e5deR0EmIQ4gAoqX4t0p6d945hY
         xFOUWVcT5UWVksAceobcfuxZ61tkgz6TCMkV/1OIxTBfFPPSrOpKa5UmdCqBzGxHzC+a
         UXFhiaBUTronxPDfJyCTW8rXvxLMQYIRpU4RwyDV+rl7BQPvF4h5dJapVnprJOwnNmiQ
         3vwXhBljfL1mm2w5XoPfuX9fPO+OZKQe5JMxMU9QlfBrHCJNB0OLfsJ8OpPURdsDIj8S
         x4ELplbalQgNQvQ1fondXdQ1S0r9bEiQArXQjIxqWF3Bp4OwAq8OdS5MVeCOI2cK70fj
         EAUw==
X-Forwarded-Encrypted: i=1; AL+hErG6tlgZg2vWlQAc2e7bffvKmux4PSoi4DfsaJ086voxo6nUOJYOq7R5/0lWwInAWyRUNjVuuHhk0wFJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGBMu4rK+X4PUqYoPtTb6ywJAgRnaHWXa5LZeFKFVZHvdpGp4fa
	9p0FLfPHEggJnKnM8sg63ISW+3LIDrsj9jN6Hw+HbhEIwhNq9E3DSI+/
X-Gm-Gg: AZFdTZc2Uo7anTo1y+sOGIKFxtiWXOfcYCpiQqKcsEp74igSVsUCKUkvgzAiQU0R0TN
	WwbpMDu5LeR3gLhWHq98lGJg0djfKNSF+C0ToKgrlC2aKxPUYEOZZGZpNZkPXB7aU6WOj+CIUPf
	nGmumwBHVSM5vJNVWzC3ic8XuFtOgyWE/8TQdyhoPeSC4plUN9uAdto5Wr5ABqIJZ/qXtcp14NH
	AfDpKP3LjJFO+UZ7wHQ91Uqx8R54dgPuSRnT3sMPWe+TKMSoBxXaz0UWLa9adMU3dQyCoK64tqr
	Y22/UAZz7YTdud5hk7Jg7Nn3ESgbEi+N4qUvPzr9WzLGX8AyEd8C7SsmfXgQSrUnvpVSnHmrOdp
	wGFsuuG7GwDPopBnkngVQGB9J1Sbkhbiyj5iYvmRPuZA7Edfp4VW4xQkj2hNZ1akrPp3yA3EV7D
	JK/HwJHCgdwjNrAsr+x7/XUwxweiw+N4sm5w9+mW6ZjxRF1Zb0b3tigbj6Ppp1HTx3Tjpzl3J3k
	9lzG7tYzsrvMTGf4BfPQ8Lj5jv7oGJ2yPFYs0ffBLP0/Cr/o2+lEud64HnLOiPFgzreW8DvWQWD
	F5veec1qGJxCNSfulwIVpn5/nz667NBSbQAl4uLFm3yupRmFd/XsoN7qPPO2pbSZaD6Fmc4zN+2
	Qb6F6/vIyEWj1rIHtkdq4xRVamIZ8j0mtjnMf6ZQ135yXSqTNvVUsPTS6lF4FCDzsLGKrp16fP/
	soHdOv8x2FEbIkyFQwQ8WB5+hhcHND8mdsBLtPiX2NAeNYfKxT8XFpAD6yT8xRxIziiuDhT+q16
	yE=
X-Received: by 2002:a05:620a:298d:b0:952:e017:382c with SMTP id af79cd13be357-9562a7bddd8mr2726463085a.26.1798304332597;
        Sat, 26 Dec 2026 08:58:52 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:52 -0800 (PST)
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
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro pinctrl compatibles
Date: Sat, 26 Dec 2026 11:58:37 -0500
Message-ID: <20261226165841.95848-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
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

Add the "google,zumapro-pinctrl" compatible to the dt-schema bindings
documentation. Like on gs101, the registers are only accessible while the
bus clock runs, so the clock is required.

The pin controllers of zuma (Google Tensor G3) have the same banks, so add
"google,zuma-pinctrl" with the one of zumapro as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl.yaml     | 64 ++++++++++---------
 1 file changed, 35 insertions(+), 29 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
index 7e49ca7b560a..b2c2587d5971 100644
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
+          - google,zumapro-pinctrl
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
+          - const: google,zuma-pinctrl
+          - const: google,zumapro-pinctrl
 
   interrupts:
     description:
@@ -140,6 +145,7 @@ allOf:
           contains:
             enum:
               - google,gs101-pinctrl
+              - google,zumapro-pinctrl
               - samsung,exynos8890-pinctrl
     then:
       required:

base-commit: d795f062a8d693600b8bda45ad820ac39ef2b9e9
-- 
2.98.0

