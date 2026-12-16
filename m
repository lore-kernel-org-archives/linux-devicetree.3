Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419799;
	b=vBW5wQEyq6veI42VNZLnmCSw+30bNaHLU/DHPopkA0qUKq/r/YqC1T5GOONRhniLo9l7
	 JJ3MBN939thwPUWKNk93vLjo0wcD/EUNKxN9ZCN3j81q997jUwrD5cr8wofxsMoJXtpe6
	 YRmzePY1KLDUf4ThGszSMoijt6hkg1Y9wn9KOIJSp6Rl12XfCIaA6uGrA1pu3q3lbRApJ
	 f5uTS1/Xmy7rEa2iIh+iZcvoyWtntGB44cN4FMqdzHmLwCI/pZzJe0Sm4fRqAyCEJW0VR
	 Q+ObGhDwRAdfQg1+GP4JV7oYiVJF76T+5MP3eXiD8W6oggI00hLxC4EMGK5d+qNpfbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=H7fZ9zZuHpF5ebq4/2Y7LxMado2rOXMprTEOu0oruwo=;
	b=HNP9iTQoeo+Nvi8gMmq7T5aQMEkyEIBPF3u1b7wbT/uGNKrPLJhMiEUXPOdU7Vylbx5U
	 THYVIErILhXcq2B2mI2BMEMU9Z9gRc6S2yYP5wluc/dVqGsDugfwbWqSfa0N5kvqZmjzx
	 5KGwsL0wtvsU6C6gkDngFGu7GvuBnmTXNEsBsHXBr576Kiir6IvyAcivu0qztli26fq9w
	 5gQ8FKKKteY1/QhTDqXhETUw+lXCjK0kjA+hdDsA9q7VyZhuxTL1e7kN05TJQnVJJgh9P
	 KdaC+kyBAwbGHjV2IhfsxHlnGqSYVcf6Quxlm3G8ReDK+SZmOyfox4Wv168lA5ohdfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E7ClBgrp;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2AA606A69C
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE2AA606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E7ClBgrp
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c516a192844so296351066b.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419797; x=1798024597; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7fZ9zZuHpF5ebq4/2Y7LxMado2rOXMprTEOu0oruwo=;
        b=E7ClBgrpZa0aO8TqlIJrMJrV56ikP6SQMkYQUs2WumEhKQaN+mnmW+kOH/QlbXQsYg
         UKpVld7uzc110uaE5XFR409POXjwORXnX38wRmxC6Zqusp2qwE5GMf+zqGWpLZJBlKgn
         tFUdgWcZj5TOWjLwN54yYO8LaKhJVTR+pOQ5M1zPfJXQfprcMrQ9/HpvbYIDd0nEj9GS
         LG+8A0IAESlNfbhdKI8GUqi/t947RPX6igsG+gyV4XyxpfXSnxZVgmo/apfirynXLac4
         rRgV/252zYKMt1gKxoCndzQY2T2W4JHMrH0Ro3Gzg4LUMC5cB4u3xuN9fb3K+i3j887G
         DI4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419797; x=1798024597;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H7fZ9zZuHpF5ebq4/2Y7LxMado2rOXMprTEOu0oruwo=;
        b=UDiV1z91srIJp38ROGZwokKibyanyTYx3aw8j2WFlq2EzeLMAgwzvPJsN6CWrxQu19
         TPbUog7kPXTIlUuCOagU+3zA6epqgpLapE4cN1HobXnUnwcbHrpPS7mThH7hoINcMGPB
         D/H7BZPBrOiNy4oNCxXbuMsq3dCQmRaZ2BW17fRffYLruqPyiV6c1d6Yz4mt7F9qm5+Q
         s9Hdtv0BHmced+MIoCbsAoy4rAuC5kY4hwZnefxQhnV+bCHaJmFbhf1lALnno7ylc3uQ
         hGIEdOfzVOQloZthInO6uzS4u1Tj+xbv/cZc4w6Ws1ApUHGom236HDT1K9jB6AR/6cBu
         3DAQ==
X-Forwarded-Encrypted: i=1; AL+hErFlQIlefBmGprbSsN7PdH5P30UWgCbY/1KAnhPF1swEQJA9r+An/VmW6J3ER5lllTFStiR6l15b9scs@vger.kernel.org
X-Gm-Message-State: AB4q+uGFhqIDiuhjKrSkzDaPaOPz+l0z5T4e7bLS1+CgHnv1YmuCZBu+
	ajTB4M5iBAIWeXc+n4GwNskcMbr7YGyeuJFK1yikvNdwKH7ZBalcdRaOpbMUPch3xvE=
X-Gm-Gg: AZFdTZcXcp6Ods1GbrTZVdri6qQakUOfQuabW7ovqq/DVqRRyzcaTWkcJQzpSvbswXY
	syiohbiFQWKwFSdsje/PptdSD99Eou+v1+3HjXvbvnHyFGDsb3KA/Die6JdIDMPiupR/Kie3+fk
	e2Mm1XVcw+IrTXqlHaO7bXkilvPxKWxztI+J3Hhrz0/qF9SQTFrbKndqfmQJVKeZXojdShHdRrW
	huTMz1qenOsq51G0sHSmB6ojYptLmkM3GGSHkkOqqxw1CTDI9op6F03Pw05qHo8xTkGI99qohG4
	bSKZthSSlISCTXnttrNgz11OYCyke7muDrupWXi5x6/SeAoxR+8THaZ21Ekf2efL2B+oRCb8VR4
	UK4bvf/TA7eVk5Gvf6fhRO40EvhNmSAxHlvH8/pRtE9Tp0s+TqO11kXKx2h6cJP34KPuZeppzEj
	LVfyT/wCyHzknonFB3JhEga49BUw4MZNPWKTiQCl7k8sEaIC01SosK9jMUad060tHfm2wHHpUlb
	NQN5Nz9KpkRdtPC3gXPR8jdvK1EDK36l86dFaD47kNWzlUIf8sWGk54d2ioIri/V0zZKbM7+78L
	pLMV36BJ5C6dkshoZKcKk6FTj6t7TFATo45fDhktJTGJlQ8=
X-Received: by 2002:a17:907:3ea9:b0:c55:7046:e095 with SMTP id a640c23a62f3a-c566e429193mr213069866b.2.1797419797264;
        Wed, 16 Dec 2026 03:16:37 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:37 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:24 +0100
Subject: [PATCH v6 6/7] ASoC: meson: gx-card: add support for audin FIFO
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
Message-Id: <20261216-audin-v6-6-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2209; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=llzBv11NHDcW4PlscjTwbkI6FuBtTd6N4cTFUZnvLc8=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxTwHo194nrxUu7HszubSztMsR39+3pe9JEjdS0Tvo
 MmHZSbOHaUsDGJcDLJiiiws0+/9LihVe2iccLIAZg4rE8gQBi5OAZjIS0uGvzKfP/xasO2kg9ys
 BKOzEy7zRl84w/JqffqSIz6erVpauucZ/nBcPfbnbq5Qmv6C5pCpfxvZ3dYoWLDbnV4osNZCdmp
 EDDsA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Slightly modify "gx_card_cpu_identify()" by making the compatible matching
string an input parameter. This allows to easily support also AUDIN's FIFO
with minimal changes.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/gx-card.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/sound/soc/meson/gx-card.c b/sound/soc/meson/gx-card.c
index 026f8e9fb680..c99cc7adb92b 100644
--- a/sound/soc/meson/gx-card.c
+++ b/sound/soc/meson/gx-card.c
@@ -66,10 +66,10 @@ static int gx_card_parse_i2s(struct snd_soc_card *card,
 }
 
 static int gx_card_cpu_identify(struct snd_soc_dai_link_component *c,
-				char *match)
+				const char *compatible_match, const char *dai_match)
 {
-	if (of_device_is_compatible(c->of_node, DT_PREFIX "aiu")) {
-		if (strstr(c->dai_name, match))
+	if (of_device_is_compatible(c->of_node, compatible_match)) {
+		if (strstr(c->dai_name, dai_match))
 			return 1;
 	}
 
@@ -96,21 +96,23 @@ static int gx_card_add_link(struct snd_soc_card *card, struct device_node *np,
 	if (ret)
 		return ret;
 
-	if (gx_card_cpu_identify(dai_link->cpus, "FIFO"))
-		return  meson_card_set_fe_link(card, dai_link, np, true);
+	if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "aiu", "FIFO"))
+		return meson_card_set_fe_link(card, dai_link, np, true);
+	if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "gxbb-audin", "FIFO"))
+		return meson_card_set_fe_link(card, dai_link, np, false);
 
 	ret = meson_card_set_be_link(card, dai_link, np);
 	if (ret)
 		return ret;
 
 	/* Or apply codec to codec params if necessary */
-	if (gx_card_cpu_identify(dai_link->cpus, "CODEC CTRL")) {
+	if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "aiu", "CODEC CTRL")) {
 		dai_link->c2c_params = &codec_params;
 		dai_link->num_c2c_params = 1;
 	} else {
 		dai_link->no_pcm = 1;
 		/* Check if the cpu is the i2s encoder and parse i2s data */
-		if (gx_card_cpu_identify(dai_link->cpus, "I2S Encoder"))
+		if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "aiu", "I2S Encoder"))
 			ret = gx_card_parse_i2s(card, np, index);
 	}
 

-- 
2.47.3

