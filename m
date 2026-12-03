Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302063;
	b=idGrz6sL53uNS93+3oTczmhrYt8opKTEFej+i7rrkNB3SPSR6akgW9vLx/KMzgRIi+B/
	 5ReVlh9L5AQlwWqzvVH8SDqgFMoYUM2G/rEAeUVKBNBj/j2IF3WLvyMYjnzNz76UK5107
	 60N9oFmwWjQrwTDbAagPIsCL8XgkGVBMxwvnMRv/jMw+TKeRwHBggb9ChLbAHwq8j4WlB
	 yLPrGfRjlXdTlK/yCtyFGqQrHy9mB2/xgxQlxyohjBNrQDtsvl0NWkpltk42pIrpQOGDX
	 oGhuS9Lq7ZV/gztOlRUAFcrQXg+8qziGgeCfCybaE1ddwpBOyXHhLWdOArJ9uZHCiXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yFhMSDSowMyLpc51o8lQd299L/NvqPa/UPUKDP1ywHc=;
	b=aBK3whzEySLbBF5HnnlCtzashq9CeksLTJVvFZEsEdo6VXoA/ZGpocPTEGcbfCuhgnqE
	 ujv6dLqGMxVCuqfRQ2JDPi0Y85CXoI55bzu14nZXF64pd89m9fxSVNDMTxd49ejKt91AI
	 e+0nCuJuLRQR9BnbMhrKsf0TltEG3sXtewaJEICkU0XMCjbSEz10RcmpDJTNjXRDxgwH7
	 +i4LvhZkdLu84eUPcCJv/fVPMgXDrhYYL/YDX5PXdMEW+Tc6cVgX013yPmf8EVEcVwOqi
	 VSjORhRLD7CR1fwK3OksZKiHnDWVUZMbL3DbC9sjdHy4gPkB4Zrw8+Q68+RHlMt9SyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKDg7lqI;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6849B606A6AA
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6849B606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKDg7lqI
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso100802675e9.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302061; x=1796906861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yFhMSDSowMyLpc51o8lQd299L/NvqPa/UPUKDP1ywHc=;
        b=iKDg7lqIDpNaIYLuQED0dk3VBUuXOmEv6TOVX+fjXqjhu29j4Ou1vH4650uhgPPtMv
         x53I4BT9dazD05XyDZUiwSX3x0iwPk4VDHstCiIxEuXFERS9uoOjbjlL102+UrBwN+Rh
         M0gnj9LI1UB2kBYXel3pTJ+LEDPL6lcyols2Xf4pdc8V5207uYOdNfZp3zOk9kiTvAes
         CLiJ6GCPHG+5aJjhYIC2a11vT50AZCId7eFAWwvf8JqNCo31VV4zLFMpy/o/v0Y2jrlY
         XIsmdVSH3Ev2mqXUmMNwFVfv4/NVNrWRJTCvV3HuWvTdh0OQhovUzAozb9vxq1aR37vf
         pnKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302061; x=1796906861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFhMSDSowMyLpc51o8lQd299L/NvqPa/UPUKDP1ywHc=;
        b=xeZuSrMfv8NBiULgH/wCAvnOD11yr2GWDFtz7U7T0A1CyPtmc0sHQhZK3sajoAhxgT
         WiDniM0y6g2iNk018fZHQKZZcTzSaeQz+rVFrjNlXWEH2/gKtz6IA20P5m+xX6GmQaWX
         9KRMbzLKL/O9nzEAKe1Qm2ia33Qy1s4yvaI6ySLAOGIc/BcDEFHNlgN8A74Vu28d+wps
         vGHzgnOjlv+a4GRjqWUs5nL0MrArQH29ZqVG+VNldfZvIAXmzSipAHLDK08HxRd+w0DW
         Aaa5S1SUOO3jkx9RB4O8bVUkYh1M7Gc1WuZ5XG+GgUimOHvwQrxK/rsXRc9oCUpjL8Ue
         5tNA==
X-Forwarded-Encrypted: i=1; AL+hErH94oZxJXdzuBKP/lScQFjDeefhZcoxbiOfMjA63UvSRjDphIXrfILCaEqO6e4h1vQW3p0MarJRFWnn@vger.kernel.org
X-Gm-Message-State: APuU4Z8WOCJYqHFC4q2j0RwokZjZtWcvg+JVs6srDOFVx9R/DvO9pBBN
	bj7Qw/0WKhE5q6ydzxjY9KzDucDf8psWQKEqbHK7VLUpJRKxcvy373zi
X-Gm-Gg: AZFdTZdRDD3WokinYiw6Z79CeXUzLOUwdhslg3YtQtLFgnq9I9fnq7zbAdFRjyeAteA
	qS0WvgCzfeoCL0PoEwcLa1UTX5HggwzqWcfL+FSx6vlMlbeQ5W9vIyVF7WWvu2YRV3rX+ClSbtn
	jMLVHCbo2x171a2NlXppCQuo69iqQkvQAphaQmxXxeaLZq4SjAXdGv8j0UeuxQLa5Xy6iIyp4u3
	Eq3hWKEUsiCa2+ESvnyBEcUGe1l8Xq7l80qM69dEnV5SJbct8dwQc/Bow9iwYrDCrUWAH7TxZ7A
	LUIqUNrWohbmTWr+W3qI2LROp3pvk7qzYG2Kb3WE7a/cBq3GiBXNVuwM3QfqeKDrZrksJRjF+94
	FE3NYF++hDHTfqnCkbZ5+N2Lo68grl4FMTUC7+pNvJodDm9kyEBIdEHIN2hTJwmLriz/nK7k2Up
	lDSPrrVs9cJGEUK1+8WZV40sOg5DHKqjupLhp+SBtkV3QNUa8p7xunDWOKlOgTdpKI4GETAhIVz
	BepF13e+dVUKzmp8xDz0qsbDp8rmk40eSB1F3llf/PashWbQfMvTg/PaF2LiDJ7hmou97hVyVhG
	BzrSpWuu3AQrrVcPXTnbgbUSChHvPWh7Ziw=
X-Received: by 2002:a05:600d:18:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bbb6a53868mr329891195e9.18.1796302060852;
        Thu, 03 Dec 2026 04:47:40 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:40 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 5/7] ASoC: nau8810: Do not configure the PLL if freq_out is zero
Date: Thu,  3 Dec 2026 13:47:31 +0100
Message-ID: <20261203124733.2101884-6-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

When a stream ends, the PLL or, with a later change, the system clock
may be set to zero. nau8810_set_pll() then fails with "Unsupported input
clock". Return early, as nau8822 does, but leave the PLL power to its
supply widget, which already powers the PLL down.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index b5b18994ebaa..1a309d5c7454 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -561,6 +561,11 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	struct nau8810_pll *pll_param = &nau8810->pll;
 	int ret, fs;
 
+	if (freq_out == 0) {
+		dev_dbg(nau8810->dev, "PLL disabled\n");
+		return 0;
+	}
+
 	fs = freq_out / 256;
 	ret = nau8810_calc_pll(freq_in, fs, pll_param);
 	if (ret < 0) {
-- 
2.56.0

