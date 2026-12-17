Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504797;
	b=TkrugEMENG7wmyXwnrURYP8uMddnckgOMBYeL5nHW01xlWBwpVIjh1ZmUFi+VZL41uWD
	 4oHLz0Zg/Rk461BC0pH/PuWNYZHmGDfYs4gUZ4sA/qyak+LbjSxL8TuXqMEUGl2dPo3+X
	 3u0Y3X9CFnpsnKAYrPbbspLGhzqimCjKdMc5FZsEbj6yB0MZgACML0s5KPXjZUFnABu6p
	 yPLVhVWqVTloSE7s7X7zeqcgO1LXms3c0NOSApemAfwOmSG4YIU+ukHu47BLpyC7Mo7MY
	 xwvgvBJMrWiflfjbeuV6OnRM+l0dSIXKxPz2NLzYjZC+RCfwXpz7GxYIPGZR8ixai9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=PUq6guSf1vW0N104vzSKDGIDyA/kry5/yXLUcweHSW0=;
	b=aUTRk/JnZio9JWCLGPd2kW+iOzfEd2adZ5Kl36rSwrnyPj+DAwc13uq7QZZkv+JLhFyR
	 Xvg7BOrc+Hi+OYmUSsnU7IhP1UAgS0fqxrtdzZ8nQ2+jXWiqNact3ntDqUtK3ND8pfuoB
	 jeNNmJHioGr4hpEqDO+HTxfzVio3VVmjuObA7NEByiyd8G7ONQrXF8KlF2LtXgEH7g/aF
	 pkYSd/HBa/Az95suH0kE3CpRk7cYGkZ9rVJdYeewcLivSfIs7qglfMgdGT3F+loIyJ3u0
	 XjMJCTKOmGCMIHwgSoxl3BHRM1tCAOHIVX9dDz0mHKAgwiByT+wEx57zfhk5Coc6tGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cCZ9V5ib;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EDF606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cCZ9V5ib
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4e8cea62795so296059f8f.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797504795; x=1798109595; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PUq6guSf1vW0N104vzSKDGIDyA/kry5/yXLUcweHSW0=;
        b=cCZ9V5ibbrCjIFJeEiGKlQAF9V9hMTqUI58HRYM+V46V3ooDN7SIjk+EbzGodUYRxR
         nrmXozttViKiyqJk6KR+j36w1MDZ6a7c7NTwe5bj4Z7Q4iCyHSuDaIZVXVZRdPMkiCfP
         qhyOUinIbVMOEbXMwAgsNw8vS0NkRK3qmee7WNIjRynU3LzsUQta8suEu06RmxoNT/Sq
         DV5d8MdEv9uiSvXO4rCRIF82F7+X1VSBkQkJQ/CgnVNQkqpXnfJEomXOGID5jpJGTtJF
         3B+IUPv6Zuh4ZN0VPQPKsAkA2MdsdloIm526mqoZ932WxXvCy/hWgnDE55vKPuEbFBnW
         v/yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504795; x=1798109595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PUq6guSf1vW0N104vzSKDGIDyA/kry5/yXLUcweHSW0=;
        b=K8rhFCU2HK9Ue6QY8KDBpZ80AwyYhuubDom4d3Kuh43WEpVd9O7+a60MxOoJJ7uD3q
         +tq22cn9HM0RGYqLyLd51DX3sVynXfNGV81Q8kncF3UTb2IWyAt+8FZIhEUzpr79A+n5
         eMo5eQnf4HUHjnp4QuBjXPYgH7k/d5wbF906gIZqUrA7dNbUHIuOgKYfPCyraC6bnQLl
         46iFpb0u9nlUuoVHXst8b+fL3CWgD8Fvf4FkRkgkI8ZzNTMtGK6StUzsoQfYQ42EVauf
         nEWtgnAva5SYQDnl8dpfZE6fhjHseuP3bQZuo+wvyCyvZ46YAlr+xyYeMEIte+FU8SuU
         BUVw==
X-Forwarded-Encrypted: i=1; AL+hErECT0Q+ccGLa7xZvm7W95AFer/BYHkCk+Q+iI03ROSb9CoYOio3iHrGfe5UKioq0rmw4RuCpYciPQPC@vger.kernel.org
X-Gm-Message-State: AB4q+uHHy7hsPtmGEyR4YxUh7PlvYzsj4E8h/xhjmEz7c8Vp7uZ1LszC
	ubSzVIOMGA+DI7YOs//Ss9qYE3kynexME2BjHOONMb/4QyiG34L00PRZGZH0b9OiAIg=
X-Gm-Gg: AZFdTZcbYyBNSkiqHLoJiGW3HiBX9zhO0DtSn+p9inQ0mHct4+D1wJ0wSYcDinIkk4A
	3L123cq7HDLwydzmEumghx0tYxgx+EipgQz6N7AIH76XCCh4A1syKPKTQEWl3aftq6/vX9XKksv
	gq/qYYLuFo915cIlYm9QmgWYyWRjOXDZy1Wwg4YxtL5+AMx5xluNwwpYzcubgQizwEWfjVsRJ80
	EqWXBFCvioG809HOblG5hpkR5qFVSCj6MCwtoU/OGjqpFVGnGA+apg1SYNPKid0KkJDmcMGGJVz
	WV4r1QDEX0+C0H6ek8PgrPw5f52sewGSe34odxy14BV48D53PhF8SmIcYGk00wNldhQUit6CMJG
	yq41w4eUz1mDTMPlOdTkUwZbVAnEsuk+UAvMmY1hB4WC/7n+oRuredjKBpdOY/c0uoyMQWj1YX4
	5cxqxwR/U13FznyXz4uJMYtb0gYAvPY0v+fkoHfL+AA0k97EO0hAqKuSgulmB/5LjPg1ZZ4w1EP
	eRmsjUzLo7l12Vq7+NiOQDdt8ooo96dpmt2CNDldTZ7E1UJpOaE0HTx1Th4Wsts1OKc+46P2V7G
	AGRy+ckF8uRtdthHjeA2l9LBJZVT/YYnZH505hbuKkR9+lQ=
X-Received: by 2002:a5d:584f:0:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4eb83caac73mr6465376f8f.9.1797504795290;
        Thu, 17 Dec 2026 02:53:15 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm14343606f8f.44.2026.12.17.02.53.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:15 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Thu, 17 Dec 2026 11:53:06 +0100
Subject: [PATCH 2/2] ASoC: meson: audin: extend regmap range to 1KB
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
Message-Id: <20261217-audin-increase-reg-range-v1-2-701446172a8a@baylibre.com>
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
In-Reply-To: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=794; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=V9svkmtDyJTnSsALPbwQ0CEJP6wkT2WjfU1nQnajcnE=;
 b=kA0DAAoW3kuTbdE6AQAByyZiAGsjvxigHEUE2wwoUSxO/I+sd5b5CAFahDBZ/SxvHtaUFZYmR
 Yh1BAAWCgAdFiEEBJfe+3B1JuEzYMlw3kuTbdE6AQAFAmsjvxgACgkQ3kuTbdE6AQDHEAEA7oh5
 U9b6qoGEhGvD77bE5gBIWbqC250H1OI2FjWw/JQBAKrldYJeWaGk2TAKEwU9U7GxhyYyr0dZUfb
 EC1V5CeAC
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range. Extend 'max_register' to match
the full block.

Fixes: c8874647313b ("ASoC: meson: add AUDIN driver")
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/audin.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/meson/audin.c b/sound/soc/meson/audin.c
index 808e7d4fd31a..88532dccd976 100644
--- a/sound/soc/meson/audin.c
+++ b/sound/soc/meson/audin.c
@@ -120,7 +120,7 @@ static const struct regmap_config audin_regmap_cfg = {
 	.reg_bits	= 32,
 	.val_bits	= 32,
 	.reg_stride	= 4,
-	.max_register	= 0x148,
+	.max_register	= 0x3fc,
 };
 
 static int audin_probe(struct platform_device *pdev)

-- 
2.47.3

