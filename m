Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624438;
	b=4pYSuQcUuYfGP7L6ixi3ASe0rbOjnmb6gfx/f1Eqkb8PPZkr8qwrhcneCA+CSl2TjfLv
	 qXkC6xf7umpepRYM3nYupwkyRY8lxmt6cv1/D2cidVwq2LD3G06pzHJYG2oPd1NoJUNp0
	 AHwO5R5ij+nadoyH+hwtpH+tsb2qV0NHat/FtNmQ31rsKKy/eopmji62ltGqpNL5BFyr7
	 bOZGzc2m/2FDfNxbaDCSSJrwMd9aGmSnnV53kD4I+IyJZajzkOOtkxXCm5h1fnwl1J8ev
	 +VoIip4LSJGoYU8XrfvG01DLUsQKGbNUmcHpKLz+BhMfxECaMkiZ9EyQz+Phf8AUkkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UFI2FCNz3/OUUYdNi78KpI03W5/ZsojwTumlWb4jMac=;
	b=j/w5TdNbhxAYWrvWYrCwVdgo6dUFehG3HWzXPpOLBh4ND+KQb6vdN7DnSDO78GP6jlbM
	 xRaUWnz8gM2DQqhC/VglhEa7bjc1lGrL9MKH1cpXDYIWKdz1uyAuoqdkGpoyhYbQiz+8N
	 6n0ErFmF8GVAPfYcksnLltCES8tVq4IgfYh7SO9ZOKfVs6gvGekhsG4XR2Ey33eGUionz
	 33NPM0XwPdUnBT9BbnE8KdNDdvjDPHq2DwvliWr4kCQ0FnVmKvDodsdot/+n4no/jFzGo
	 OhGuk57TkDxqkO5gNCXSPomCsTOtYw7yYO2PNHUSrOdGG+pI973KXHfc9jV32PTtmXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzHeSR9L;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74987606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74987606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzHeSR9L
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f29820c39fso2155433b3a.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624438; x=1799229238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFI2FCNz3/OUUYdNi78KpI03W5/ZsojwTumlWb4jMac=;
        b=uzHeSR9LQpMiJPzgVXWESAX8DRHKnZYPEB8m/szAkKXmP1V2JLEFebRZfxZbb0ZaQf
         O7gF+FdqiFCGiDCiyNvT0XIjDIozVOqJJKTaUO26xOYjXizuIa+2kW1uBxEhYVyXwoTn
         z2uV7I1mSd2+dzj7qH+hyBTkJEns0mwEXtWobe1sLWRXWyl1OeM/j+lzi4ZnjheHlJXZ
         Jb9LsdpPpLz7g8RtsTIxRIPTk5bo3V6UkdF5ZQLvu8mVFb+ijGsNuraSN7/JP3xjKXyq
         GrTffDAUVOQVrz1FV1vMZ0OPPszMNZzqyGhrcati4pkVZTaPy3vWekCQ2HSTCyzZMw/Y
         Lb/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624438; x=1799229238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UFI2FCNz3/OUUYdNi78KpI03W5/ZsojwTumlWb4jMac=;
        b=QG2pVMBf0wDpj5jwAp9AO2ukceNmlRMne4tCb3MKrp0kMKVyNbScdD139YyhnTBex+
         Hi3ilBbSVg1yCJ3UWD/P4H3xo8JxiK0swgE37owCL6i+Yamk3A6ZdXSFGpsLGyQks15G
         T44WvqAYJy8lTEp5Q5uZREgcvdscP3ae0yvv+7FtRjZNG/In+fJ1Nj5schPkqMe0zMeo
         eUE9nC0IxxPwN1HblEJEYWJtJ4/lJPfGik0ubBl4mdcUNO4RW2mx7e4n5jW0ghGZL2ce
         m+JkjLSYK2d5ugX4xHsSpcloK7kY0ZGVuiaO2G8A/bXmOZDptytN7X7T/RdiZ7xgzSQu
         0+nQ==
X-Forwarded-Encrypted: i=1; AL+hErHG5VnDNx4yRgwF1vVY+fU1u8osWXoFeX07rLzsuoJAGDnmFmpm0Rn27bTssySKV8SJKTVr013tXVyj@vger.kernel.org
X-Gm-Message-State: AB4q+uHhXywphNYJycOOWqoyc+rucHewOQ8hvxiyOOP9A5eJEwjwyUZk
	X4MAsKu7/zAxqYL0DT5peYbkqpdmbkOenQ/x/nRVCa+TOdPjoKgvrpVc
X-Gm-Gg: AZFdTZefs6N3RnT/HvzCP7hX2pGxvHJPdVAIp0rstqBQ1VTioUd+UVqPc57A3Q9D0Jj
	NSJCK7Q9ooTvS2fcsfo7rrTcOxs95pfhzAork/SzWSREKgYpiJMY7wiPglCz//vayaztNG/Yrwj
	TfGsBg3HTHUzFf3Ht/ixQD6YAsoTN+xhhFF5FzFq4+FxGNACzkZDgBAVydgxcZNy0m6kynW/X4h
	e6FfkEoarK/E92QTEXrR0WzT5I9B9TB1lOTSDhkr1v042b9Vd1rTcg8vq7XU/F16cgkJ3TZm/mx
	szbVtiFtlgBEcXlr/bdwMnE8JKQo4Pz3D9b867BdBJyWL2EHnSwnUsOa2hlYfEa6LSHPPeo8KnX
	lEpT4/KYn7wJqBmupp1IOylDJ/yAhT1KJCj0rIZzhg+DUWkeW2cf1asWi598cDPsXj0sGB4fkzi
	HJ0Mrk7vwNxuTeTeRcHz5H7oPgJumtoFgoyIADNTgmQIPEgIqmqm8qLMjBODuhepWKpNqBV3aAD
	mJ2gWX+GowDCxAvn3c1WMm3/7v5Fen33+ObYxEXmjjDMtIMCXZeGMxs+Mg7SSj+4C5DZ97HxXr0
	xv0lUyOH4c67A7nQ8nyy6LqrMmM7Vn0LUpOeFO2FuKJZT3a/26h6fAZO3RRyM/1P5QdaZl4vOBd
	s0qqCxzTAQweOn/4+DhqYhaqQdskemtnnFdXwWhpv5iPX7LxLaY3xD1jJZfHXypGbl0mPIrbKLv
	Iog4HCisruNz4=
X-Received: by 2002:a05:6a00:181b:b0:8f2:50bc:d27c with SMTP id d2e1a72fcca58-8f274daf8e5mr20904612b3a.54.1798624437638;
        Wed, 30 Dec 2026 01:53:57 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm24167047b3a.20.2026.12.30.01.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:53:57 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Bob Hui <bg9oxa@163.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Romain Perier <romain.perier@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	John Keeping <john@keeping.me.uk>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-sound@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 2/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode
Date: Wed, 30 Dec 2026 16:53:12 +0700
Message-ID: <20261230095312.164558-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230095312.164558-1-phucduc.bui@gmail.com>
References: <20261230095312.164558-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

es8328_set_sysclk() currently rejects frequencies outside the predefined
MCLK ratio tables regardless of clock role. In consumer mode, BCLK and
LRCLK come from the CPU DAI, so predefined SYSCLK constraints are not
needed.

Allow arbitrary frequencies in consumer mode by clearing sysclk_constraints
and mclk_ratios, while continuing to return -EINVAL in provider mode.

Fixes: 45749c918129 ("ASoC: es8328: Support more sample rates")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/es8328.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/es8328.c b/sound/soc/codecs/es8328.c
index 5a0fd72bd00a..74ae1eeb2783 100644
--- a/sound/soc/codecs/es8328.c
+++ b/sound/soc/codecs/es8328.c
@@ -599,7 +599,11 @@ static int es8328_set_sysclk(struct snd_soc_dai *codec_dai,
 		es8328->mclk_ratios = ratios_12288;
 		break;
 	default:
-		return -EINVAL;
+		if (es8328->provider)
+			return -EINVAL;
+		es8328->sysclk_constraints = NULL;
+		es8328->mclk_ratios = NULL;
+		break;
 	}
 
 	es8328->mclkdiv2 = mclkdiv2;
-- 
2.43.0

