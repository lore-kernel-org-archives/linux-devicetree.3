Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687097;
	b=N2DituZpXHDaeDakdg28Kj9RuJbsm7HUMUWbzzqDJK5qKJ2odYw4sPOMY/ZZNGEAtk7A
	 KnTUre2WFSue1CePTn1tYbegOATDJq59c/NbxEwUblgpEDzx4Yy3JOsV1+gFC0VcQue5J
	 Tj9cXeqyincK6eVcYA+kKOsbbrAhd4eVjvssEc7gF7j+rlP9VXeUPr/VCsba9hcq7IbzQ
	 vNmCP3nZ5yQamdYsFPSjZauTZFueJKIaoKhh7hUR8Ft6ZlNUCl2sOs9itephEqxyRZHWW
	 TRsy6t9ixJ+dc0ZFSJtfdXABKAutgYtOd6yyO8gCZTs+KtKmsCtqkJM27i5yao61GOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WHtWifr8ihEcmhLmf1wbHmYhv5s46OFhwLu7Sl34vq4=;
	b=FNvPohqGdh5kRF3tGljOszPutJyjL3U1Of5SLS2EmHuMShvkpgeaNjfsc7wAPE5bgFUl
	 Br+jRdK4QuCftVJsr2D8f46kMB+KMYUveU9bOlkxus7QxGCn9BI52HT4rxtB9vR9k3bK3
	 qjmzBRvx/w206U5kPxOtRa1PEWrXWqjNdnCaT+GymRB8YDCsTE2e1thtE47fejeuKPz6/
	 90LJccXuXF27I5JuE9sA/AlLqCBNIwa1+nwaRmY9MHPfjV9VY+IBeIx/8J2cfX9yyEF/U
	 tncbMwkZvCcxpHsuj0z8CMSfKWhMlAcS37WV+Nq8giAPoDzirpaPkCxos++TWLPSB+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wOc/P/Bd";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EDF606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 03:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0EDF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOc/P/Bd
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f2a3f8942aso1992958b3a.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 19:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687096; x=1799291896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WHtWifr8ihEcmhLmf1wbHmYhv5s46OFhwLu7Sl34vq4=;
        b=wOc/P/BdIRjFgyKuVz8p8Y87yPGeQEdAt467078OMQVplnnoOtM4Wz7zrErNhiO2dl
         0ddIMeG5lTa/c4ibN1sLQg9UEjj8b/6vwF29O825SYhoTUnkQrGw4Qp0pH8XFYWJqXgy
         9yptR2S/fP6+yAavdMWPUAConwNnFt2lH2q9K8DKVQqc7jlJA1taPItl31IAoVB3pRDm
         1C38uDOsPa80WRHmCePCMdhuHhQSS0RoS3uk9eATpJqOQ5Zf7mJg5OLmrLaQvaQXdM5J
         7SZx//OnXJzQuSlGNU2iia5B8Z7k4Kp1NXI2vcWxwEgtJubcxhtTxkLKmL1ooxBaIHjd
         kadw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687096; x=1799291896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WHtWifr8ihEcmhLmf1wbHmYhv5s46OFhwLu7Sl34vq4=;
        b=qPyGtFneUmoYpVnsTJj34Uy/AdLhj1+2lHScDCbYFDUiiYeO84d3Vx04B8xlIe11vT
         YwcFT5f4TfJ22TrhkUcKl4N8DY23k04hq1EX1XwTk5+pRM4LJv+quvgzFImu5I5rFBu/
         1QvHpYgLzl+VslmzNcSKp+EJqiYHYs8JX7SzgA0pjU+SVMmiAT7QaUnJTXP53d/yra27
         JOC+re0JQWjt/D2EIunnmbWdRe9/2fXtLml1mbssHBvWM8BnGTZN2Vc0WyNWbHczmiZH
         D+rGh9rXazxJu94q151wma76t4UfWYx6ySX1RxVQkZ9rkDtssRq+mVXRtb3XJEd/e3ZL
         B7EQ==
X-Forwarded-Encrypted: i=1; AL+hErFdTKS2FtXAlvxHriiz3u1a51N4ku0M37J0T2l6NFHCj1QMz/F2W1Tbck/mAu/ENeolmHDRuPhgdoJv@vger.kernel.org
X-Gm-Message-State: AB4q+uF7yLwJie07XKyZJd7Mck7f4xZO5+wuFQsndnslDVMcwColOasJ
	X4sX9XxfYaDujzDFj6ZPl39NZ6JHIA2f4YTEz0BkOC3LSDK4tHzUwvsV
X-Gm-Gg: AZFdTZeAL1pEVS0701xYX6NTuNpcysjtpmMQjbhpVxklXetYMGd1l1qt8gj7NvDFko0
	lHR/21cZMxzchMm94W0yk0C6hhOktDR9wloxxO3vnd8vzBdfkmrwUvMKe4emSMjPXyI/apxCdKu
	nckf8IpyJdtHJcXRJXDx5XEm3aR7t7niav8056p/5LRZtS0qXhiK7w10PMy78pP7/m741X1untT
	fWEUraeie5yqGoLX4UUc9nuQTlSFTx6PBn6Z/ufMViXkSRLhxnkrhs8DVCpSh3w5EmyB5STkBqJ
	Awo6F2QHC4DllAQxgYuli6wB4dZyVYa9ndKmLzodLEt/H4QqDuZzmkmq8t0JXc8orD8T9yqYMmK
	c0eTRpANU1nruR9+ucW0TLxK9La09ipVxAVOdJxd56AALUtsg3CORHlJQZEu0+PXz3sWda0hj91
	ua2oPz7Fbb3fcy7WLv45EtZeXJEqsu+puswtJ44Fvt0r9wjnMjWaj2FzVYwpyYthBnpZ3kDxGwg
	zyTaKUy6IEt6Vqh4mP5T29tdaJSyxx7NbTfJi5XcifVtIrJLsEgFyLfnIFdjJAWcZCWHPSbxkUH
	q93FE0+5A7wDsyfMkBtr6dEzFHA1FO0aqCUYx8mSHJQ0MiGKSaxrHenRZia9irhYfIm1uKhYstG
	HvAs5pkiJZonEaf7GoKiizlOYVJRz2xXJk8FmHsK7gv7fX7KKqJ9Sf7CoDYbhxO35/A==
X-Received: by 2002:a17:90b:4ad2:b0:3bd:c18:3c57 with SMTP id 98e67ed59e1d1-3bd0c183da1mr1116803a91.10.1798687096183;
        Wed, 30 Dec 2026 19:18:16 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm5108586a91.16.2026.12.30.19.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:18:15 -0800 (PST)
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
Subject: [PATCH v2 0/2] ASoC: rockchip: Fix audio sample rate support  
Date: Thu, 31 Dec 2026 10:17:03 +0700
Message-ID: <20261231031705.261930-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi all,

The ES8388 audio codec on the ArmSoM Sige5 board currently supports
only 48 kHz for direct playback and capture through the ALSA hardware
PCM device.

This happens because the device tree specifies a fixed MCLK frequency,
which, combined with mclk-fs, adds a PCM constraint limiting the sample
rate to 48 kHz. In addition, the ES8328 codec driver rejects SYSCLK
frequencies outside its predefined MCLK ratio tables even in consumer
mode.

This series fixes both issues by removing the fixed MCLK frequency from
the Sige5 device tree and allowing arbitrary SYSCLK frequencies in
ES8328 consumer mode.

There are currently 19 Rockchip DTS/DTSI files referencing the ES8328/
ES8388 codec compatibles. The same issue may also affect other boards,
such as rk3588s-roc-pc and rk3588s-orangepi-5-pro.

However, I do not have access to the hardware for these boards, so I
cannot confirm which ones are actually affected. The issue has been
verified on the ArmSoM Sige5 board.

Tested on the ArmSoM Sige5 board with aplay and arecord using the ALSA
hardware PCM device (S16_LE, S24_LE, and S32_LE, 8 kHz - 192 kHz). Most
rates matched the requested values. As expected, 24 kHz, 64 kHz, and
176.4 kHz were negotiated to 22.05 kHz, 48 kHz, and 192 kHz,
respectively, due to the intersection of the SAI and codec
SNDRV_PCM_RATE_* masks.

Link v1 : 
https://lore.kernel.org/all/20261230095312.164558-1-phucduc.bui@gmail.com/
Changes since v1:
 - Reordered the patches based on Sashiko's review.
 - Updated the Fixes tag in the ES8328 codec patch.

Best regards, 
Phuc

bui duc phuc (2):
  ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode
  arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5

 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 sound/soc/codecs/es8328.c                            | 6 +++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

-- 
2.43.0

