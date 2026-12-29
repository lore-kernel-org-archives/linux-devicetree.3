Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575995;
	b=OkhAuzjCGM+mEySrSuDS98PhiNAEGMEWLYLv8xFrTaBXgU5EoUvibzZnN/fhlIgn7eU7
	 /7KSElljVlN00a8pkVkHnFOkJN2qZGnqQ0p/jgroDWAey+LUEtT6+ThexVmN182vuvo8L
	 7IWn09i9DMq7z9sO+4K6KUWDjPfFWmXYllQoAKUfsKeep9x6nBGs31MCHS2B776N4Lo3i
	 nvK9Deo0iEvB4daU2r4nQgK6+yCjgkeYbfJZt3pLkkJC/5lDz83HYJwTh1ZPruLijnQ2f
	 ZQjVime3v6agLpqfFFXj19Oqew+JQyBcNfJtgi74Ax4gZ38JuuM3RdcqR8y9tK/dy4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9IesRydZmTXBUIn68Td8SxF44TTT+Ep7EF4Ftz8wCOk=;
	b=pJVuGcALKbRGp3jT6ufTUCZ4/PMaOXpn8MnZ/oudOa/z3NBrzk88WC67c8GQOtv94kaA
	 jyhnRPBQwM5vdq63hLsPrqLL7Lh+gnBnddrewztmMkujk9xq98Un6W9Emr8BjYbxlnEhj
	 iwRbwqfLVCS8PuLsWOSx0b4iN5GtukH0E0pOdso2+NCJLpQiS+wExzhji/fHAki1njBoE
	 1KvrmAAhjklb4ipV97MwyZkJ+xF8qM0Z6aIWl63DvSLWqigzxuXYRqtrjdEXffcdEP1Vd
	 leP6tbjBsfdhkM81XglTMV65JfKEGgXUMG1+VaVLYPMO7jnWYLRcGRJXqvAojxqOBJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdaubSzL;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16A2606A6AC
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 20:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16A2606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdaubSzL
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92446832f5cso54907016d6.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575994; x=1799180794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9IesRydZmTXBUIn68Td8SxF44TTT+Ep7EF4Ftz8wCOk=;
        b=MdaubSzLNeBKbD2tOC2t4EfjvKacbXmCsnBpfIxOKAUg5k4uizJlii/WKi7KNwQN01
         Zq1FfqkLOc34LJ3/eYofDL4WRc0lxBqhi1PRMVYsm2UG0q3lTBHz2ECkWEfevpJ9Q9Jt
         Hvbw7Ckw2ysJT8qWd/UoOu4DUMb3rfUlFX6EeLJaelPeumFLnndRwOftNBV7wtIXs/OZ
         entCAmyrdaK3dPPsCnNYx8tmuxFMEXz5Xi2kAR+xT4vx/55337VnUbzH9Z8V5dlmOZCd
         JXc0S5xGecVGOiLM32t7cyirbh6sjX/2Dq+N+p1zgTBVuseU+5XyxStPWO3vftio2iwg
         NYuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575994; x=1799180794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9IesRydZmTXBUIn68Td8SxF44TTT+Ep7EF4Ftz8wCOk=;
        b=M4CZ3SKzZUkeei3Nfti5+ZcmvZmpeOPVDWTn7RKTNf85yMPxsIFTlYxgvYv1jpG/B8
         WU3D8eaTVGYRbA+cpN3cO+7oau4ogcmPYVTpcy4kOUCnLW0+Nkqwu4NjIPfYByXSwcGE
         uehgxqv8z419jv9jDtky3U/WiTU07wuu7skDiyBNhZRP4LpYHaoLUNrbfRqcqboNt+x0
         H44wRoCOgHYHEOvny7ROHFsO6aW7amBjMv/nZywoCohE1gX8JP11JSVBntpK3ct2/P/q
         7dQSvKtru9czw3SXV3cu+pC5Et3zk9BKMfCcqPwxhJe3MPkFWqp4/vR3mwMUv7ge67Uq
         R6Cg==
X-Forwarded-Encrypted: i=1; AL+hErEX79PXMD26vxssok3JMpQ1/8E582hL8UNmInH/UhjJ8ABOIfLmc6lDDZsleYCq8H1GDEbfXna2zGuE@vger.kernel.org
X-Gm-Message-State: AB4q+uEAFv1LK4Uo+LXLuGiJ5n3YimqPbLGmKjd6FnwbxOZFUC0As/2i
	3HD9TOYEV0SmkhsZo3JO6InqG2+MGqQKCY0etZn6+y/KklJRb0K3HU5E
X-Gm-Gg: AZFdTZdPbuz7SEoVvflfAgHRmrl1BRgYqvCq3Nm1QfyBN5DRAQM04VDDbHnTSOBlc3Y
	JV8+rR234P4BemADQvyJOiPaFcdSA+D/18tLXHZBvhumsJ82aZ6bNVDRlJQ5df+7gX6SAtSRJQk
	p9DxrySqKySUchLN0ula/PLigxUKPO4cJ5MCLtABp96uMBoipOU4fl14LwoOfoikvtrS7XmwkHV
	oO1IY3Zo5jHk97c0QfDESFdKZkY9PnaYTKimB580AmSp0l+2EHyB1Y6UYLVHZqD43SQq4xR08M3
	SJ74zVdp0+J3zQq7lYkdNvXD369G8gQT3rPlSxfCJrTIwF50mUL77eh3Y0AuP+oRuBJYwVtv8ed
	2+s/odCHwpnFGG/qyjhQ8s5R0ooaCMpmRLbenzY2RqGb0s7akdEiQrUcI1MQOyszdf7xgdjcuL3
	KW+4J4h/3+1a7nsPuhX/TYqyzoG7bjR/Agy77JJQ164Tc8jYmqOvGSnuphEwkuIEr1zn5gdJZ2r
	ewdBg0LeWPMgfC2XG3x/+TAFBMlkC9QHA7yadcEzQMnbYPQ1nqZV0jv8My9hmohDNJgqrhmOlt4
	8DQeVf3j9H3ATL5r/D/aAd533lVFzQ2KxME2PKjeR7zOI46zHMaQ4a0YM18GyLZ19gBzfS75SR7
	2MgQ7958CWwnTRpH92Px2740yi0P6U7JyAbwshzE5s6T+oN6vRPGbhXgWG/9U
X-Received: by 2002:a05:6214:cc5:b0:926:9247:afc5 with SMTP id 6a1803df08f44-9269247cbf3mr54606706d6.47.1798575993729;
        Tue, 29 Dec 2026 12:26:33 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:33 -0800 (PST)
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
Subject: [PATCH v2 2/6] dt-bindings: pinctrl: samsung: Add gs301 and gs401 wakeup-eint
Date: Tue, 29 Dec 2026 15:26:23 -0500
Message-ID: <20261229202627.735341-3-trijalsaha2012@gmail.com>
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

Like on gs101, more than one pin controller of Google Tensor G3 (GS301) has
external wakeup interrupts. Unlike on gs101, only two of the wakeup mask
registers can be written, so add a dedicated compatible for it.

The wakeup interrupts of Google Tensor G4 (GS401) have the same numbers, so
add "google,gs401-wakeup-eint" with "google,gs301-wakeup-eint" as the
fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
index d5200b04a1dd..9b2b52ac717d 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
@@ -48,6 +48,7 @@ properties:
       - items:
           - enum:
               - google,gs101-wakeup-eint
+              - google,gs301-wakeup-eint
               - samsung,exynos2200-wakeup-eint
               - samsung,exynos5515-wakeup-eint
               - samsung,exynos9610-wakeup-eint
@@ -56,6 +57,11 @@ properties:
               - samsung,exynosautov9-wakeup-eint
           - const: samsung,exynos850-wakeup-eint
           - const: samsung,exynos7-wakeup-eint
+      - items:
+          - const: google,gs401-wakeup-eint
+          - const: google,gs301-wakeup-eint
+          - const: samsung,exynos850-wakeup-eint
+          - const: samsung,exynos7-wakeup-eint
 
   interrupts:
     description:
-- 
2.98.0

