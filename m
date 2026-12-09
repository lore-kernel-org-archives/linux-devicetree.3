Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843945;
	b=I94JR3tM4NwZA0q7eMIQzImOPvd6KVY6qcMOKHosY4zKSAYn7eOCT5AfypNRUmDllV0I
	 GltPdcWzBPQGU1Mw1TZJ7F/WOxSQDV3iGSeo4TeNGM3XtsJKlHuPp3G20YrL7qLFEqJQ/
	 Vb41MvsPesCfJpzDYzDDT3fIfeNzbmXr7mYrgKwsorEfHk8jg23HivlUS3noMJH7QFXlf
	 fvCU4J8XJ1BJbpcuzhi6LdayRuX2tRmaMl/PJDlAuQTIkIYyptsF16woZZDxAdt1Ivvhx
	 4j8MkGBtyC6myAHptpsJoCyrC9mXbknNkYMTjC8KMYGqM9kyL5GeIQy96Hotzv8SSKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=l6uz/IjuB84a5p2cPsc8t01uXIgAEJaswkAj6OXtQHI=;
	b=S25iFXxCM5/nmJVUT1nMeZBMCDmKyzZ9qijwg2cCpKPAg04eIPtN9riNzhiWvGWC56mH
	 xrbJ1JL+l/cNmMNu1Q/oRgT6L6U2ptAc1BXarCIo5PbVXoxnpdVTGpMtNC+n/fvDKYx0Z
	 c3N8FCxYerxXE31Y2lITeuQ4LT2diDtV7JnAzVayNd8Jd54Tselt4KD/xG/SyBv32L2Ub
	 B4VeI6MvACyoPKLhL9NoW2aPvygjU2crLKaYv1D5gxiPMDTnYvsry1eGm3gSF+LHkChPX
	 HOeYct/m3Ty0nvIA9AkAL0EVIsM0eCHBblJQRPtimd1avAxZ7lhnPlcZjHahqrQ996Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2SsaJg0;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4B6606A6AF
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB4B6606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2SsaJg0
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so13319291fa.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843943; x=1797448743; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l6uz/IjuB84a5p2cPsc8t01uXIgAEJaswkAj6OXtQHI=;
        b=R2SsaJg0c92RKzxJG9Le1EtWR8tpm1t5KqvapjW+7ZL8j5+Rz7PrnOGMMVe5bEpjW4
         Qmfura+bf6jTOa/DX7TdbstL/LSHQVzFpuwcT9UJDToDv2kXePQxes0XnEHGQfQJ/ZmC
         THLLU5+BQQInlxf9GHmGutCU/wHVLWocW+apblGop1ExGExmaE53/cwgRp3nIQ4qKPZF
         9W5dehJ/4M8zXsh8KQvhtuDzoOc8QZcf4vJ8z0Mp0D2Wg475CNO5K9OylIfZcygTTSlE
         BGs+Z4FFVStl7a0wfsSBq2PKqDyxBdBpGVQcJe9JWGXQ3yEL99ZySuXQi9/bjozVUpmt
         3O0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843943; x=1797448743;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l6uz/IjuB84a5p2cPsc8t01uXIgAEJaswkAj6OXtQHI=;
        b=aX4/G58a8Qv1wKnqyHWklzC87micW85ANXY61fVbxnmVwq8pNUsSql1eVXaDxJHuB5
         5KeAnxjTWdSC8nOmpJK8Y84zsbd4vqI3XFK5TTkUNpuHxgRlbfyKM1vcSeFgqL1m/H4z
         kABXTkxsPjGmpSbxzwEhwYO489slWTfBUNDj13k9ZiUXc/rMRXk1D7gNrE9K88d7whG/
         tZUgEKe2QJP6/oQIqwVuHfU17fEH2Cki3V9f3FJLnaJBxAPdWHjJzQ8/ylsPDdxBdWWU
         MKk+mr6cWMTcd7o3HdXzF0Yk98PP++MOkZ6NLpat2Z8PgQbdkLWn6SczBvl8aM5vcNTo
         nq8g==
X-Forwarded-Encrypted: i=1; AL+hErFFyu+Hi0dOqPbGXoKlI9EWwlPUKMFsoG17RsHAk5FB6orTr3bl7viK7CfY8+oBqCMzsrsisxkcpn5J@vger.kernel.org
X-Gm-Message-State: AB4q+uEKk7qn2MC8Wx5PgWlCzegS5Xo6qxi3CpVjuR35bR8t66BQIaHT
	P/cGm75HWhtCTLkUGhAgQi8SBNCFDvWkq2n/geV9Ua1Y50KR+Nhr2JcY
X-Gm-Gg: AZFdTZeor4UZfXBHinn2OxTfiinRUIhpSRoldpUKw4o9ftFT69xSN5BrxDmHYgu33C6
	HqHH13gwsiKDigfK1Qqqq20MvdbY82cvcrfyTZ0l47Y/Fdiw+1AzYENBY2/scg/hAhdJDjfl1VQ
	w7BmHkKJOoZzBzocht/uuQqg4ty9eRtkfKFzVSo0WVLci6K5mMpP6C7UKfZu9wwZotpy+c+azMB
	UYVNjYNn3aBmsRZputdglwWJWH2mEtobyZPjXeNodmZY4EuHuKBR8E9tHDLg34cKLVBJVvikFfp
	B+e+s8MTWD2SQ32RgEoUNR5CAI1Wk5K5xFz920tEUIrHONIfPlY3DAfOezpnsKsW76nQbI8C3S+
	1XxWK1dDHw/xK+nzzwIRSegBwVCzRuNJe0pXAPrhMguL+r2oT8n9IrrOgsfeJmKS4ADtRgsK7c1
	gGKqPQFaHdr3goO6PecWwE7xJ6+cgAYEam7Uc+2vRlZGuY5OiT5C1TvkkqUOtTeQMe3alZC1R0O
	2AfNwuHgeZMVeNUStGW2Ouhb5qKDs5rCJqViDu+Fr5sQ5CrrRSFtJR+aeTGKI2dMQig2p3TuX8L
	dhmT9gqNi5acSW+6xuDoi7EFKHpV5ZgrlU6J4sxblcac9yb1iHJNJ4c=
X-Received: by 2002:a05:6512:3407:b0:5c3:9e64:6e51 with SMTP id 2adb3069b0e04-5c3b49f4f35mr930658e87.2.1796843943102;
        Wed, 09 Dec 2026 11:19:03 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4468e43sm739267e87.9.2026.12.09.11.19.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:19:02 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v3 3/3] MAINTAINERS: Add Cortina Systems CS7542 TRNG support
Message-ID: <20261209-cs75xx-trng-v3-3-e53888ee6ed0@gmail.com>
In-Reply-To: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
References: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Route changes to the CS7542 random number generator driver and binding
to their subsystem mailing list and the platform maintainer.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2b8..46d0a5778a38 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,13 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS7542 RANDOM NUMBER GENERATOR
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-crypto@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml
+F:	drivers/char/hw_random/cs75xx-trng.c
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>
