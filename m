Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558061;
	b=iVyQ64HufCshySl9QXW4Sj0HFSppI8Z4QniBTBjgWMkz96xrukEp7dFX0hcXDyGxAtTM
	 rGCRYqBW5dbyTk5mfriOuC/F9J40eA0P9ZyvbJ/XTO/hGjNMAsN32nPgWLe7FEnKNoqln
	 HCXMW5TtH30RMRgpbLGM6BOHg90YYfLldHJnmgtV9Lq3mq5lDvG5pONOEIr3X1od5KdHP
	 iudil/fMbK6PADZ4SW4rEK8cHwcQpYFWeFCPWIypJqy+tPnhS3rE4T4duYkxs8JSfCFa7
	 cAZXTw6zBYs1GUL0rkF/8uDa3isYLnNycJpcO6L+OGMClOL9/xVtm97AG+aI04x5Mkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uPx550F2dhaRlFqOrjtU5knvzEB9Kqx9Yg4EAfjgj94=;
	b=JZWKwEWJXHZmTWCvGCIk8xoNn2dtcDwH5LibC339FIRJF0vVAknFeenWW7+Dpim5zsHg
	 nFSYadJlrzpR/HvXsbctxefCpex0NqhQfWtr708d6P8L06O29scclg3ISobWkLiFCUw8I
	 ZNYbuMmQqk8WN98mGuyks1CGwXZaHNluk4nPP4C/m018kNKVpazHkHYp6yYt2LaoEvF9v
	 600LXwY9X8MxVodhmWMDW9sBFjn5NM2TpCp1OMpm1+xh2081P9P28l6tj/CHVoHb8EnYs
	 hr0g2S+wiDheM0L6DoPXpR/fqEjbSFUw3H+LTpKXY1ZSIsv/yCGAlLiDXLQzpWchRig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVDxCmdW;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF030606A689
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 15:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF030606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVDxCmdW
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so54317375e9.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558059; x=1799162859; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPx550F2dhaRlFqOrjtU5knvzEB9Kqx9Yg4EAfjgj94=;
        b=hVDxCmdWhLN8c1ig9XRNoI+JHhHMzy5Jrxz3u5TkuNXJWzBCGJmx8LgjFzc4ngge7Q
         RHzo80SxKF2l4w56P6YY93q6fdOIFubsG1LUKJk9sCVoEmK4ZDiKmafTKbVMM3GRMol0
         DpToEDIDHv1W+xYby5mcSesydWr3wAw50f0SxrZxmgs/EM9YGu9mhW/SLpyFEzTVpmq2
         cg0jw8f3K0o/P90jjfX09mvTR1L6bqrQTk8mLipwkMkqiOWksniWxrflHB0BQ9/Zu/L4
         dNOQMZKT2vomFSTLvcuxAAq5uPPZAsn9ijOLtuHfaPKIbhOWIAV4dyW845BtTqnpznco
         2/zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558059; x=1799162859;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uPx550F2dhaRlFqOrjtU5knvzEB9Kqx9Yg4EAfjgj94=;
        b=xDwUdwZ93idoPmdzk5u2Dln/K18Qg1WV5H+YCSnlQJOhwiggbbzGwHlUw9rh2CHN7x
         1pCU3imZbDIcObrKUwhSC5wNk6iFFpPEFIojoNujmNbGFVcljRDvDVAVdaVX/vxQx43F
         bNABO7V4arRHWc9QZVWbDLsTT0K0HqN22FMqTwMlYvPyXeydF9WBTSce1FwiHU6o+AiI
         C7brBNk8iKGNjc48ZlUortLkFOhUXBQ7RW4EgK/8jmLZkQ86KPam0U5imMrLl5GXjtf8
         OFxkJQQwNsdHy+olyHfPlgprVW7AcrudHHw8ZdYyertqaOCeCsiiylUR7E8PDZ7jwLDA
         qsew==
X-Forwarded-Encrypted: i=1; AL+hErFcUYDM7g9hkdzkFlXsy+Mbs7TtG9jvNi20U0Y6hUdig0sNv8oO+KF95iD2Xc5V86ff2XuSWaherE3z@vger.kernel.org
X-Gm-Message-State: AB4q+uHzP5B2vpjURRWdyXDPRzYmmtplP3CiyFoZAFQRRs7K7E8XBT/W
	aCGSi/U4ry4Gq4rTvubCRQz7hQ+2R8MdVHEFhL9NpDn1FjVH38sAcSMo
X-Gm-Gg: AZFdTZdcOdD4JSjhLXfDTEl0jCTQoZVBil3Yabj26XkDeSaYUa2zyjvECw6z0POvBF6
	zfvUfY7g3F9Pu4sC8ncYDGs+1hFQFo2LfBfpk/Ee+xOaJLf6QClK/GvrDJ0mf3tBfPyCFUSQXr1
	616xlIgNRrqD/DEfY81bmI7HZcsJguiu9+kVDRIWjjejsTXX/r3f7q7NwKMp8Uc2/NIYPbxHsLi
	Oey3CIyYc5h6D2GmpZmu1srt6EHWHULlbSEN9X4ooTyl7HiP303PnMFE4CTKDMUWOEheNzVg2/F
	s3X2fhGdgKNfYhhJSxNKWuTXvDNOxJ/MQgsYiVdW0wNT/UeYCHAjJvz26oT0W4oVwcq9E197UVG
	xDFOxVhBqn7yzqQTGtOJ2pyGD68+KhNkEWW4JAHb58abEX0LHWMee9CPtwckX4/a6gre0HuM2zc
	jAyy4YEV3YFtQ4LjHuIsyeoxu8uechMSZUw8oz9o7uIegtqy9IudQhvzy6HvxTJzwvqynDg98MW
	RRG0/H1g3ZcP1OEggXayvOgJ0JPeufmr2PJC+XpR2yY9zhbuly4T9J9aPdgnpwTEdfrVqMuPJ6X
	GSP3pl98Q2pW7ofhsGK2NeYzDD4zZoNUzzFYm9v+JaqGTKS05fPKQQg=
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr378026305e9.28.1798558059381;
        Tue, 29 Dec 2026 07:27:39 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:38 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Tue, 29 Dec 2026 16:27:21 +0100
Subject: [PATCH 1/4] ASoC: mediatek: mt8188-mt6359: drop SOF links when
 there is no ADSP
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
Message-Id: <20261229-mtkaudio-v1-1-07b0e52667f0@gmail.com>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
In-Reply-To: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=1381;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=FGM291YKTUC4/p6ala86yCQ74yKRS0UypsUqZpKPHAk=;
 b=8vpE0oayZfK2pFOZ4tFLOw/e5bzcdrAjBuuhNYZtESVUSj7taxZCQ4F7p87W6KAiJGdvwJswk
 3vhxR7XiataAfkJzGXFitOmVjqoQucjyq4nXXyMBLHeUERKgJsUqVuR
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

The "mediatek,adsp" property is optional. Before the driver moved to
mtk_soundcard_common_probe(), the card was limited to the regular DAI
links when that property was absent. The conversion lost this, so the
AFE_SOF_* back ends are now always registered.

Their CPU DAIs (SOF_DL2, SOF_DL3, ...) only exist once the SOF driver
has booted the DSP. A board which does not use the DSP therefore depends
on SOF anyway, and its sound card never shows up if SOF is not built or
its firmware is missing.

Restore the previous behaviour.

Fixes: aad45b8aa973 ("ASoC: mediatek: mt8188: Migrate to mtk_soundcard_common_probe")
Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 sound/soc/mediatek/mt8188/mt8188-mt6359.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
index f07aeb637108..0406e3bcaa40 100644
--- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
+++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
@@ -1336,6 +1336,9 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
 	if (legacy)
 		return -EINVAL;
 
+	if (!soc_card_data->sof_priv)
+		card->num_links = DAI_LINK_REGULAR_NUM;
+
 	for_each_card_prelinks(card, i, dai_link) {
 		if (strcmp(dai_link->name, "DPTX_BE") == 0) {
 			if (dai_link->num_codecs &&

-- 
2.43.0

