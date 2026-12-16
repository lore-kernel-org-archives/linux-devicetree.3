Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419794;
	b=SFo+wDIvFEGs0phMJ2rX9tdKpb3tMvZz15QrgOH1Q673wMdoVsDQLodLyjq8w5E2me8k
	 /o/4ZwJZrcSHAZv8SUwxWmjXq9NQ6s8piasAOW1F5Satx25ECkLlL7ZmdYBk4cXFlKPzq
	 4MaR6Rozf9gmmH4r+ODnfVmyl1CyKCWPYmpJ9ZjSwvFXIGopJeZxQYGm2ypRYhFUHo4PB
	 UfrYCCJBzMq1oELn7DeK/NGL1+MyjyyQ+15d05vpsRowclcfUZuCdYY1Q8DH+49JJ2V8a
	 sq7jkmWzqR28mirI4VoqMdk+F5v8Z56Pll7XbAlIP+xuJ+RjwflOZe8xgozQPkPwB+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=cVwx+REo4oP2hUQJEGirJO3Ud/RFSvEUaWEM/krdDAM=;
	b=j0fVs7GrS4txIUFb1drq455eDOjtXwydhJvSbIusn/Pe3gUi4nq+O2mmoQpLOM76G8wK
	 pjPHdF+zHQWjZPcbusvwfAR6Ji+8a9LJ/+4unIqGRp2+TBDoOzLM+6KG5Q/LUbsVUVcJM
	 8Q2PdxcLqGx8BJmb8Aq8EXcSHEZ2gk19/YovPqZ9DL1q50nx0wPC87FqOJDDsHBPtNf4Q
	 Jy+aV5MwWgyiBBCYXVJDSfiaR2jvRofyC1BdQzunSUM0PqGOAC5J1IyrfHOiVuyfmFA3J
	 HYZ3hj6S+Y6VCX8xO52iDxUM8B/bmxwIUTcxaGBjs9iQJW3PqXsvwqYFNul0smGN9Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JGFwKqFI;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0A6606A686
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C0A6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JGFwKqFI
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c566b9e2899so153845866b.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419792; x=1798024592; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cVwx+REo4oP2hUQJEGirJO3Ud/RFSvEUaWEM/krdDAM=;
        b=JGFwKqFIRIUBdOYTfg8+S5ClTqOjjcC75z1ldXeGhj7zrXnalpILHJZWaY9l0l9mMg
         NTWivruGs6vhIO9qjd4zZztz7SuorOygy1ktO+/v/XmEaQLf9Z1bxCJyHC9MJ074E0A6
         4OaO5t6o366eJc/tr2DdFwItgJJWJ04ounFKL+fwf4OGJy7e+sn1RLjv52kDY7DOIYLZ
         fV19YOuuxes1fiwgfNMWqcY9ijMEAoYi4GKh8nWkBNze7yV71MzAfaVDoSkl8EXWsNdu
         qIH6u0P/GQswdPQfBJW7oM4wHXJSBZXFOIeIt19doYrcv3LENcaUWE4YKz1LwPoSG80U
         6brQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419792; x=1798024592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cVwx+REo4oP2hUQJEGirJO3Ud/RFSvEUaWEM/krdDAM=;
        b=z/avPSPCL8M2m85J3ANrj5MaBVB6AmdmIZ+qOW0TAVzb9kRij6ycK7b/Eifx70YMou
         Hmh/FeoVje5HWFP0cJsLFCC725SSWdhP4zdXVx7Ik5TWnnMMxT2eNlrlf73E6fKyZX7Z
         oefsmIDcXYk18buHM60Uj/rvr2yOaCjUjIuMjt6NiMOHTGxnEKQkNHh6F84jAtOQ2Oe4
         EgA1tJYlLG9quKB0oK/1gJBsjDYWlUbZMfkMPrCV+FA9HtSATKR0Jcqis/Ek/giFxFJm
         NY16JmIzXnCai+urnmiHMbsMwL0fEntqQhA1Deylt3gXPDL8HTwFgWoIFmQbu/pbGxVG
         7BAA==
X-Forwarded-Encrypted: i=1; AL+hErGUs8Go2rHPi+SBb51Rpub3Hn8NoPahz4jW8uhh+UJ4b/54ghSJ/cFk3KnnBP/KlC1qEiAXg1HgzcdJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFznipUKBb3GRctwwjhw8dwvggc64ulfbdJrNPjK8J7NI9p+TxY
	/3brY8dc5vY76IRdol0LFBKQc1onWocEo5TA+XtJS86JArhCjVwR2w2UHZ/u/3uoUA8=
X-Gm-Gg: AZFdTZdaITagCc6B4rwtrfjliLLdWT4sMuIpk2aELaBudGDwJgboA5WDFzTjrqo6WC4
	nToKNvYuld5h1k0/jPaWCrvE/YcbvbUYgFAUBC0+QLpZWxRtvf4VdZ61K6CbNwQp0x9/CqODvTo
	I4iwjYI6H2nGLRbN2OgVaVfg2yNq6unmpwnmfKzEE6ti2ihp5SbfxTv6+3lnqxOYeYOUQYGb6z6
	UhtJKonDm0xVWv2ty1w+qqojVh2L0w0/ku6R76bo+wXwJIE1shhCfGEOkeqO0pt6bQCHEEg+Eqn
	y5i87r/wHJ1AAXFUWDM29yZasZFJDsdbXfSesSl4RDApJRKZU9YxviFI+/MmGWKKKSjB9QtQcMO
	X0aIVOsJ/wKQM8Z2eZ0bHQEDui9ztHdVmvyyc62lmSjQmc1hIM5cfjacSo5yOY0jS9U+3SyRlyJ
	bHgG733mJswKHmJnfW8w+XmqQpm3vZwzlWH3w1eRBvDGAHD99O7W4gY1521c8at9w0iWnyRIBlh
	ytJOwhKYO7bc9tCJD3kqkjfx1++dhDpII3Ry/mFbijZc9Cxi0IBgUNXAG3cqsFf5IcQQ2g232tM
	QbItEIWB7j76L0wJBI//qEwupnHv0ZhX16WIKZUFLZcbWjs=
X-Received: by 2002:a17:907:e113:b0:c55:8a3a:6410 with SMTP id a640c23a62f3a-c566e4ef363mr166792666b.12.1797419792450;
        Wed, 16 Dec 2026 03:16:32 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:32 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:20 +0100
Subject: [PATCH v6 2/7] ASoC: meson: build gx-formatter as a separate
 module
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
Message-Id: <20261216-audin-v6-2-8589dad916ff@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2235; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=gp+vPFwKoObTRx5uxmOtEsBDwa0AS9lRbJLhcbnAOLQ=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdzCGncqm+fufvrOenq8nD5r4N62vbXHXRt/Cnpee
 H3/hXtCRykLgxgXg6yYIgvL9Hu/C0rVHhonnCyAmcPKBDKEgYtTACayqoqR4Uz/j3jtCd+KFdfF
 emcwcQW/XPJEKMB2oun/TqFQBf0L3xgZlr7LiD512UihcGfec16nYJUbhW7BNgGn8zY7zfvQcky
 JHQA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Instead of including it in 'snd-soc-meson-aiu', create a separate module
for it. This way it can be independently selected by either AIU or the
(upcoming) AUDIN.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/Kconfig  | 5 +++++
 sound/soc/meson/Makefile | 3 ++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/soc/meson/Kconfig b/sound/soc/meson/Kconfig
index d9a730994a2a..4c40bf60dc4e 100644
--- a/sound/soc/meson/Kconfig
+++ b/sound/soc/meson/Kconfig
@@ -2,10 +2,15 @@
 menu "Amlogic"
 	depends on ARCH_MESON || (COMPILE_TEST && COMMON_CLK)
 
+config SND_MESON_GX_FORMATTER
+	tristate
+	select REGMAP_MMIO
+
 config SND_MESON_AIU
 	tristate "Amlogic AIU"
 	select SND_MESON_CODEC_GLUE
 	select SND_PCM_IEC958
+	select SND_MESON_GX_FORMATTER
 	imply SND_SOC_MESON_T9015
 	imply SND_SOC_HDMI_CODEC if DRM_MESON_DW_HDMI
 	help
diff --git a/sound/soc/meson/Makefile b/sound/soc/meson/Makefile
index f9ec0ebb01f0..1b1fbe8a0458 100644
--- a/sound/soc/meson/Makefile
+++ b/sound/soc/meson/Makefile
@@ -4,12 +4,12 @@ snd-soc-meson-aiu-y := aiu.o
 snd-soc-meson-aiu-y += aiu-acodec-ctrl.o
 snd-soc-meson-aiu-y += aiu-codec-ctrl.o
 snd-soc-meson-aiu-y += aiu-encoder-i2s.o
-snd-soc-meson-aiu-y += gx-formatter.o
 snd-soc-meson-aiu-y += aiu-formatter-i2s.o
 snd-soc-meson-aiu-y += aiu-encoder-spdif.o
 snd-soc-meson-aiu-y += aiu-fifo.o
 snd-soc-meson-aiu-y += aiu-fifo-i2s.o
 snd-soc-meson-aiu-y += aiu-fifo-spdif.o
+snd-soc-meson-gx-formatter-y := gx-formatter.o
 snd-soc-meson-axg-fifo-y := axg-fifo.o
 snd-soc-meson-axg-frddr-y := axg-frddr.o
 snd-soc-meson-axg-toddr-y := axg-toddr.o
@@ -29,6 +29,7 @@ snd-soc-meson-g12a-tohdmitx-y := g12a-tohdmitx.o
 snd-soc-meson-t9015-y := t9015.o
 
 obj-$(CONFIG_SND_MESON_AIU) += snd-soc-meson-aiu.o
+obj-$(CONFIG_SND_MESON_GX_FORMATTER) += snd-soc-meson-gx-formatter.o
 obj-$(CONFIG_SND_MESON_AXG_FIFO) += snd-soc-meson-axg-fifo.o
 obj-$(CONFIG_SND_MESON_AXG_FRDDR) += snd-soc-meson-axg-frddr.o
 obj-$(CONFIG_SND_MESON_AXG_TODDR) += snd-soc-meson-axg-toddr.o

-- 
2.47.3

