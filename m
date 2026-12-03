Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302061;
	b=jHtrvPVnQKYMyb3kzTlol/lHec2PKf0/Byu75yInWItZtXUSYwQfJxUbl6ikdkpsL2gu
	 z1t7PQJdWmwnxIg0SCQ8/8RAf2CSvoi8Dh1N8acBMPRDbaGniWUwjVUC0pIUANiDlphSp
	 ank9sJC/gJ2x2su6IbZ2rddGkvTJd4BKffvJ+U4Oc1nXzmgX3ZquViFxqqllf/2MDnspe
	 9rbNQax5Ito/9TOMNqF33+bfJozifGTPKrILajsFUNUhLf+83GEGc4ZCkD9OTcVGCx7DV
	 aoL2M2KE0BC8S/qPZQGIBdkto19g/zcQknxkig9oQHARB4MRyXPqtHG0zu1H6csTzGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=55eFSkncGFA1NcuGD6JtVCubCE1q4ALGAUlQDT4wuck=;
	b=mKq5LuXRc+Iy/jzprgq/lQSuzfpex7d/H4Q8udYbCKVda1e7gSpdNHstRmyK7hotMeZI
	 8JcyiooMpgp32yHEK1i8KEVqBccHbMbNCO1x7qFAzyTzRsRqxloKZNiVNyeNYBl6FJ0ex
	 OLH5q3wYSkLHvi6hLbHOux3XfIIMo+MplX059CYDnpwe+WIWrYbLxu3IHevhBK2z/s4cT
	 S22j34Drw+UT3rWGQJn/6XLaRPsCROJDaTgUXEcEfqBWaYZIWf57yak5dRmGWkGOdCv5L
	 xBmVchxvX9aYOiVDFT5QMrgHrRlA8RRsxpAIoRktSlK9+ZOdx4O03RheUhDLOSwNUZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzJ5q+5N;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B929606A6A5
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B929606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzJ5q+5N
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491846221ffso12451158f8f.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302060; x=1796906860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55eFSkncGFA1NcuGD6JtVCubCE1q4ALGAUlQDT4wuck=;
        b=ZzJ5q+5NXABwH/xRFmVKfpY0uT3jarRZIabjanWLvvzM0M2+plLyQ2E1UXybYqdeNt
         airMyqLWynaSN6pUp8ilXbCQL+guHjuSX5uZFpWuaqUGBVDjs6qKl1hzKwqmLiqB9BAa
         YUIMTISifZ9g7DAO/B+yXlayCyzwpMBo/lYNBsIIf1I0Jqe8PZgsfgFQ+MucZe5gW9Lk
         gmksdDD4vuzEnH+GCOnSn9X8vJtzchNstW+PZaAuFQjrAZvjV1Zep0ZsNm9I8SwyYRS8
         J3erv04BA918iZGi3dg5HpfCsgqfOongdNOYHovLtAnlgh0kZq7XgeEJmHcIwZ8axXt4
         DK6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302060; x=1796906860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=55eFSkncGFA1NcuGD6JtVCubCE1q4ALGAUlQDT4wuck=;
        b=CUAEZeuRcRBe+bIOSfBBLK0nVG0+mmZTotIE+DI6QAIopnS7kQik8UfbfI2K9/hV8J
         /c1L+k7HR6AQJ3h9HlVftJt6/8lr160RZhrFZEpAXFmO0NPfFxBSeF8Kbd232R9u5pP2
         1i02fwJDesVko9akfkFM3d5VbqPNglmQag/gCp+7n/4vT1t2RQuSxWM4dAK+JnhKgEwJ
         uRE/NpvBU1WhI8JIHb4IVxgfTSUMnGF+UT2Ethl3/mP+kr5iTVFmuuJ+Sq2FMECSu7xt
         G44W9MTJ/i4d+ckjANwFNNyuJWNG/Dgya51YKiYvxcAwJ2DwI5UeDeVgxg2oDiEP3SPa
         orzA==
X-Forwarded-Encrypted: i=1; AL+hErEz/SxujesfXfvibZL1XtGpZBqSRoiKsoIBV+2aehlzrRrn+6dDoo3dyQtMEt/3poWtZutXx4PrKpS5@vger.kernel.org
X-Gm-Message-State: APuU4Z9sFmMYfLD0O/oPZLGy95yLDrAM+Ff+ATJOnDQUYzWH5ufhAD2U
	JVpq8XSrPViLXlle3sZO1yn+jJne1SfmEYZ4NUVj7ZlQNc/vENyoMiBz
X-Gm-Gg: AZFdTZeUPM0QpqPOah/bItlA4MuGhzMwzkVCSxLyxCQDxs4A54krTWHFPzy5a4ty1tJ
	QC1qC3HExOW7duy3EJcgQMNSSQ6N2PegYdqXlcYWIXcN1xbksh0OC67sU8R110cmCxdZE1/J34f
	Ti1EbieD186skpH6QDn275UOG8gse16xdl1tAxLQpm1/QO1YSH7cXJ6CRtdNtdsGo6poKgcNx2f
	eWQV+9rVgcl7hyUhz4AUnCaMI/PbvKJ7snxW0/E75AZLGtUPA3tH0XxiEw9fDsdFHdQUNJ/w9Fi
	j61mRCzxpmiwDYAZ9U60Vzg2uXswBSMVRZT9PZyXVJo6PQhtvi2j30OP13wnSHArzajHmcyLGdp
	n3gxZPMBmN9NI6mmNQIpAKlTjXZkoDHXyXFEF2C7syDrPRRMfrbCxIaSfbVo+8CbPL+REN3nmzD
	4LKYSqvp3a3OpxQMWVxMsy5aoM68VO+U5TMZmgh60jn97wecfTxbMIhf4L9IUfTpQXcCULAYE0h
	arTHwanKpzw4m87Hb4WVO3uNa7ahW8WR2CIc5xNB6jAnKG3BxAziOnU8C003LKAZvzP52Hepa+y
	T+tzHyPh6hg9V21QUnahJVwXMWM759LZw1k=
X-Received: by 2002:a5d:5d85:0:b0:4aa:e105:381a with SMTP id ffacd0b85a97d-4abb58ec01dmr85959254f8f.51.1796302059812;
        Thu, 03 Dec 2026 04:47:39 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:39 -0800 (PST)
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
Subject: [PATCH 4/7] ASoC: nau8810: Lower debug print priority
Date: Thu,  3 Dec 2026 13:47:30 +0100
Message-ID: <20261203124733.2101884-5-mehmet.fide@gmail.com>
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

The PLL parameters are of no interest to the general user. The message
is for debugging, print it with dev_dbg().

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index de268eb68e53..b5b18994ebaa 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -567,7 +567,7 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 		dev_err(nau8810->dev, "Unsupported input clock %d\n", freq_in);
 		return ret;
 	}
-	dev_info(nau8810->dev, "pll_int=%x pll_frac=%x mclk_scaler=%x pre_factor=%x\n",
+	dev_dbg(nau8810->dev, "pll_int=%x pll_frac=%x mclk_scaler=%x pre_factor=%x\n",
 		pll_param->pll_int, pll_param->pll_frac, pll_param->mclk_scaler,
 		pll_param->pre_factor);
 
-- 
2.56.0

