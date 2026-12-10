Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909003;
	b=tJ8yGuGQHeIu+fX8BxFlXZtev6LKM7DAnkzYxeTvdUdIozsx6GXP1+QUNWUA6sut64cL
	 8/aWhsS4QpQacIZoNzc5ME8S0pocfFr0C7KRopiswEGj2/KCw6Vpi1iX2cMZI9jtdhEwm
	 wt+Jiyq9bZe3l8lBSqo7+FQhHFRERSPaUOGE43RqFgdItf5pdS0X8BDaQsgmeOqnaLqqp
	 /rGYon/pPEvZDQZZRfyH0U8yiQ1IY4q37lx1TEWhmhH1TMrttCr73/qOnLruQOFOEH5Nm
	 3F2UmpCNay7aZnKXtneqVyR+/xDQah9RQ3ugjbmBPK9pmaGfH0nV3dNDyrnivHje9sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hG/yg7GQUXmpsuRRuEK7rLw9RvwF3mvR2zfsgrLGiMI=;
	b=Vg/5sRwaZgCPvncC22jMYy64Q3pPLpcF5b/9A7gB9YdWl2F/h2qCkN7v69SaD7zlAWwv
	 NfhC59M004ZHoP8jC46ObWPZPjp6YsKmEjmY5pYhpbGYbC2zxmXfEeYxRhSd9nck1bTKr
	 krZpmGJ0k5xB8YuoO642kv6pwd/IJrqT3UzJ7c6VE2pwB28vR286gFCkSCi27HtPE6LK1
	 NTX44OiivfVbxy7Je81c/Sa7Ao5En50D66jrH9d9SNCHa6wekHPLEF4IN6kEbtrZPnCHX
	 Zta2enmgIw0lDCsWoFFICvC3hPvPt/mC5jPEZmoFI9vwSJo8bZA8rnUAjugcAq1uoUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxzrdcJf;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92316606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92316606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxzrdcJf
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc20334795so5756215e9.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909001; x=1797513801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hG/yg7GQUXmpsuRRuEK7rLw9RvwF3mvR2zfsgrLGiMI=;
        b=VxzrdcJfQ3y+VwRmruILJg1JPTaEi+v92JdIX8qqhJgsZkzpnBVTypJ4qhW1IY8iaD
         1fE0sL8YvDMniHwTER3VJA7KAO4BL1AwGGdnNuZN5C9/cfJaywlVEf9kES/EUzHi/wih
         kWvauPAcbNNd/x8bFuAAo4jXSNC1uDZoKe5zSVbcTbw3wCI5DUfqm8Mij+NVeV0fITr3
         TVeYzm2oFuKlJDxf01n6hLmx2+yKN9osNqTZ9+OmQxv9z/gspSCfM6epqqyFkp4qoeNP
         UJ8Tfqn/qohUnUrunpI/y9TLrv54rVLGAERj872vR8yzoukheli0yUjH725f0Fg+FeCR
         9T0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909001; x=1797513801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hG/yg7GQUXmpsuRRuEK7rLw9RvwF3mvR2zfsgrLGiMI=;
        b=X48Yo7PirPJzuI16uHoMrgj+YMiKdgm39mtOGOICPkmKu6hfXeDQc5f36q6Oj4V0os
         ivrOCwIoSnR4KEoOIlh0VjuBI84ThdAke/AknGTcnTh7Di3B2TyjViIJdFWdg3+X7GX0
         B3G3LiwmSPLZVpwENANPhOtzZk2eubWgepllJqIbbn2XB70etANC3Ujmd5fbOnHTekq+
         iqnnwLh6d0MiY3jL4rGsZLVbFKuUaXVs6zoeS2sPgj2QP8k16Hqv+Z8Ng/L8P0VzWPp0
         g90wwYvMeB3nAiWTwQlbbD50wgGrSHuUHQLgHBPgLHowb8Q6Q5VQLuhG9SbijimxIE5U
         gdFA==
X-Forwarded-Encrypted: i=1; AL+hErFnu2UfKGKfpsFVCUCUugasr7b78BgCeeVjfXP0rKcU07DzXYrBRAm8EzcWhVuY+yFPiT7VN+XWfeRZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/wUtHyXdyVtqMEtokjxkVyEIPaWn3hd6OApRdoyLN8QGiCwwFu
	8XTA9cGAp11xWKeWTjREomVp7W56+OYdCVGBl40e1padYOfIHfJHGC8h
X-Gm-Gg: AZFdTZdCsO9qMyWyYG7BC8ipmi8troehoe45m3wX3mYPT1NYXiP1IdJSuHLKfOiQ9VG
	Icn5Al72R9Jp/HY1TKoUwxuKO3LszQvgltxc66ARpNh5+dmVEv7ZyuVB5pwaUULlOoRrpyKd1eK
	tYPBvhaOBQRNEGxqijs31puVPZD2fs6GJ9PlegagU2v3odB5LLBsa9DcKGALXu/eelzAWZ9gwvf
	W/UaAbj2GBQmqq0UVdKj50Oybs4Z4CH+zYuJOm6cZPelF2uC3GkaWBfA3vW3IdtrGRS5nnGgA87
	eJmlx43EWTQpwaPTwbEoEzGPSYsazwx0Wc9fAGM+1uqlTYtWlZ4t1/+yA0cJjOHt2mnyHIv4y9w
	0qHmxdnD11tvwbZax9V8hiZODsCb/84YasYiEqbsESOcUFwxeqTY3MPjIWWRf/shLETukZ7nqTI
	lspvl+EG0+IPWs8T1tdqLUUOP6BC10HvvIp/rDCYUTE/3WHN42vxlITZW5KvUhB0o2Qi3/dIYKJ
	xilDVoElzQp9JPabnF9zpW9ZEe85QAqK0X6/wiCEbp/N/FtODxaknzsPyMm+/6QtF8dVVul1ZzM
	R7iz1fjHfU2pNUjUBsv3WwwiQV1NqEb7UoM=
X-Received: by 2002:a05:600c:a087:b0:4bb:a5f1:fc5f with SMTP id 5b1f17b1804b1-4bc0ed3939fmr114540445e9.26.1796909000819;
        Thu, 10 Dec 2026 05:23:20 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551bbsm58157695e9.2.2026.12.10.05.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:23:20 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 2/3] ASoC: nau8810: Turn the PLL off when freq_out is zero
Date: Thu, 10 Dec 2026 14:23:16 +0100
Message-ID: <20261210132317.3605139-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210132317.3605139-1-mehmet.fide@gmail.com>
References: <20261210132317.3605139-1-mehmet.fide@gmail.com>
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

A stream on MCLK sets the system clock to zero at its end, which only
returns from nau8810_set_pll(). Turn the PLL off and forget its rate,
as nau8822 does, so the next stream that needs it programs and starts
it again.

Fixes: 04618f0ed2b1 ("ASoC: nau8810: add MCLK support")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index 1b462042a110..87ff5011b3ea 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -568,6 +568,9 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 
 	if (freq_out == 0) {
 		dev_dbg(nau8810->dev, "PLL disabled\n");
+		regmap_update_bits(map, NAU8810_REG_POWER1, NAU8810_PLL_EN, 0);
+		pll_param->freq_in = 0;
+		pll_param->freq_out = 0;
 		return 0;
 	}
 
-- 
2.56.0

