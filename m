Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287913;
	b=4BCULKc6pKhR0GZJ/Tm+UUAMqjP3JzkDbDzfziVODyknvLa9QdK1e+XrvZgo4waNUf3s
	 /wnu/mKhTgYYZcSwo+J8FTJEB7L8IkyY3l+tOvhYpkSGBeJygky67RqSb8xnO2PNHFePg
	 iT2UmFGAGuET9NE5KZzC+dRgryH+NY+xUyMUuI7QWPQLdm+3iIHByZ1UoY4CT+GlWKMUv
	 LszpyCzP5z0t0m1LjxuipKNnyW7V5bHDS2TfChLTV8T5cY3B5qE9wlj/SwrJnQcJdyhac
	 YOr/YxLjMi54bwwkxqK+ccWaH64cgv8aVU4p2wHrLRV0spGttR/6BavKs9cc3aqqdug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+e3+rJZ1utwSZ20a/519xql+jvpbb3LlgRpBaywiook=;
	b=vGacmJWUgi+kL0X0iyGANjfOjXphogexeMSkfUHrS5TaJ1HEA0X9j+Qm3nFykS4gIm+m
	 A/X80svSYaUJfLsQnjemmXOO2y34cKRDo2MoeoL6mlc6Iq/XiivRlOaDOBvwSj96wDslR
	 w+4PKyW3xs+lKjRhv/62Tv+FOzzqQzeXceb1Xgap9MOgvK3XNmjlnqHDAYPd9Ak18jKDN
	 IYeg+KJP9N1NeSsc1nIw6IW54yfdyr/837dfQpI6JpG77xypttFN4rYw7c1Dp9+E1bLPH
	 CKrGnE3SO9MRiRA2pGnYDNiEcPHaFoPlEuHN/eqZfjmjjVHcpXeM8L0YWZihTRCyO3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VXvWR978;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF9D606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF9D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VXvWR978
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso169739025e9.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287912; x=1796892712; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+e3+rJZ1utwSZ20a/519xql+jvpbb3LlgRpBaywiook=;
        b=VXvWR97800mVvzrV9s6iHt10QbtmQO7/Rvt9eXrKUiVp0AglPx4nXRwnM4cM4GHz+x
         ktykLIWzJRf7oq5+LX/2PRK/YFFp7nFa4DROBCQDx0EgulyGtJ/Ao2WEJuw4BG8aTDsD
         TvU1odP2IUBdp9xkl2RZ5qmbSDDfQgV3ydslA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287912; x=1796892712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+e3+rJZ1utwSZ20a/519xql+jvpbb3LlgRpBaywiook=;
        b=EOHoaUJx/RLHWbuOSmNRP5d/5nkNs+C03lKtuYuvIDbd8uhqAd1HpcmtON+P+Dfz84
         i/X1hmQzGYNePq6WeCtMY0C7ONqWGLoDnMaOJVYdpiYP866mxvniOzXWmHn6PFxrJpR3
         yr5fIcSsTcjRBiUVuLUMeoszmyy38D1iLMT09N7bBaqm9btg8LsgvUP4EExufwwWm+LG
         hurGjkjbcwlrlge0KjMjtClqmbTAkq3cIY3mAIn3uj8VDgo3VoVzKyTdCsigCeOFnkiD
         zvbiCCzQoUs12ITz9vFM6hQsDPev/QCOJem4eOEwIxaj3M5be6R5/9Yms9db5FpPlkc4
         XACQ==
X-Forwarded-Encrypted: i=1; AL+hErGWr0F4qnTWoCrgG+/VwcvSYInwpcToVOW6PO6oA4AFy5o/PRUsH+wjPuxxVJDjkCUc63HP5wNJ+Gmo@vger.kernel.org
X-Gm-Message-State: APuU4Z9t+wgveyWAGvyUMP6O+X5tFFAldpU6tJTBxoSBM1/7galIwrPV
	3nmztRdlQ5WnkNWA/jZIUHdIYRiFSRc9rCUKYPKAhzTB9KSK7RL9j1ZbnekKoW6Qu3g=
X-Gm-Gg: AZFdTZcMNWh4J/shTPKGp+X7JsVVEFUyDIy3s2fvBABWNCVKsgnn+x+R5GdYN3qAbcx
	41sbST8xMQQkKgQtvtu6nFF3BTSxT6d4f0ahLtAnOQP7Eiq97mVcApylX0//1+JI3oEH2/h2c9D
	WW3aA/hG7uwdEur14UTirfwG9pmMESZT5OutzcwFBIilHKqfjQfS+WOww6bFDgUkXDpNWWFMITv
	aNk6eNq4pr1/bt2WrOyBpxx3u2yYcfhjhZTCiChqqckVmTdRFbcbpdtqtBpjMTCVKsbGvpUd2Xr
	ItGAvZKQsQZfOhZaum+Y3pIf7P1JOq9k+lsuhjY/kfQzYhtJOBQIMXr1/bp4pUrWweDJ5bvrRfI
	cql/pfWHy662FIoFK2mMP/HOFnHWfHMJmnuImIbh0563zVFKLuLO3jp0Ilj85o7jCDIkVu/mt6A
	nk8OfF5QZaoiMV4+o/al4rsE/KzMY0lV8A/YWjj1cDQGx293ucOPJxVPcWvcSNv12OPjNyjzF76
	BJ9V09NVnx9HTiYkspebHC6aHQZ5N5EvKFCJD8c17ypaOr07CDh/90hPthh72Pk+RUBqfOIIAq/
	aMZY6ww/sKCKEfj8s6IHOlYKo4OqHIiCDdilyyoStfh++OTtSlwCfly7T2+3VU6IolJiUXBQ33q
	GbLc6iVmr5g==
X-Received: by 2002:a05:600c:5487:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bb88813157mr842168775e9.26.1796287911835;
        Thu, 03 Dec 2026 00:51:51 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm80450783f8f.7.2026.12.03.00.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:51 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:28 +0100
Subject: [PATCH v3 1/5] ASoC: dt-bindings: Add ti,pcm1795 and ti,pcm1796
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-work-v3-1-e8a96f1c44e8@amarulasolutions.com>
References: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
In-Reply-To: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
To: Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amarula@amarulasolutions.com, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

From: Michael Trimarchi <michael@amarulasolutions.com>

The PCM1795 and PCM1796 are cost/power-reduced variants of PCM1792A.
Both are register compatible with the PCM1792A, so they belong in the
trivial codec schema.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 Documentation/devicetree/bindings/sound/trivial-codec.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/trivial-codec.yaml b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
index 9a35dfb17349..a24a21c855e1 100644
--- a/Documentation/devicetree/bindings/sound/trivial-codec.yaml
+++ b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
@@ -36,6 +36,8 @@ properties:
       - sdw3019f836300
       - ti,pcm1789
       - ti,pcm1792a
+      - ti,pcm1795
+      - ti,pcm1796
       - ti,pcm5102a
       - wlf,wm8510
       - wlf,wm8523

-- 
2.56.1

