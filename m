Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624431;
	b=JYUElbhqGr8w+Pm70lcexqTdrggS7llkBHnzwLW7cPc78GHcUGzBUlN8uosHGfs3Z03o
	 2/WoXWbiI8Ryr5GgmFvvRjDK9lcHc27A9XYOx2+yRo997hJbgfciJJT6NQoG/wkndl16i
	 8E3pQuvVzkKt6k3jY6XExMK8jtOtMfpyt5a1sjgg1IXMPPRtCdsCDuA4xXI2663b8F6YC
	 sQYJhN+Uz5nVAmigk2+sBRXFpFFfr9seu2bFwg2jukfYRYi1pW/9wC0m/Ewhdrhfuvq1X
	 enbCEsUkHjCTgBE6ZtmAQAd8WoVyltbsGp5SYvCHJEkXcvgyWkJbq63CS3MRnzkbFbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
	b=ULoEwLHKRX0Ydnnr0DjKyrVj3Hgi7eK3R8rsj0XuMFUvaSsNUPcFlxuuG3wH09XIO7oA
	 6yDnbVQZaCO6K7qgqvtqPAmgwue6ioY8qpv/MtJMDJ1d9PRMPT/ftaVDMDO82C4imMteN
	 gXpXFw1FV7c4BSlhUKDwyYICffBWfMtvZ8TsTytJ+BUm+i1v963Jds4fGy1O1RJQUfryL
	 hS3VYYiQbz9gG2wVJGA2hnkpelsYOOEJgfBVjhnvEMR/JuCV2OBA5kPSmAAiOuM/I9zMK
	 EANHpu5uIMlef/SAj7Hde/SIz1FKVOaPTL8fLq3yjwK5Q/2Y+Dna8by5vlVJYz4qATQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ufc2hKt9;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6753E606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6753E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ufc2hKt9
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f71743cfafso41360855ad.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624431; x=1799229231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=Ufc2hKt903jgvw0QOL9/opF4l2PGY+cubRK0EfRXk7Lz6Q0DwavO+oLOOPPpRtQxv5
         P01x9bdmXwXhAYuPslyVIAt7Kq9e3wfJFteMkiTfRN7kO6weShu2CFBcG0MAnkAlGM72
         oKftR3tyEqNy9tOV+Z1CtaFtUyGUFsUGjnvp9ye1o9vGDV1wK8d93wV2dvwez57o2aM9
         tm/kgxQ6evUGGb3o6Vw2L27lSpi4Y/4qKL8VzNek7UsFJZMevZCUuXhQBir9+R3BG5Y2
         rTaaWqZ8HKOcBrycKLc2x/PwJMm+yKxci1+Q/k3xD6PtPE3fjKEUZL89luksll0g89C/
         2kwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624431; x=1799229231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=oK2Sft25zF6sVEk/d9+XIrMcUAc/5XrXHv4kMj4Q1TfxfWx3n+Ijmpj95XTX7jMgaS
         kNT0CVhMCYCZ/W0ZSv9aWAPwNoc5k/ULTKqlNpLzfxGU/0dF4AU8+073hpNerw6jXpEq
         Kwj/45pnoiRUZ5+tF2z+/y4P4v8Fskr6YIpFAmqTIY14tfBG1McPBOGyoguEjKTIsqOU
         2gUpr9M16QGXr2jSTfCZ9J/Eekd1wxK3KQQA8FWY3QUao8pRjm/rMhnyA0gR33wIOdGT
         iMzvulHuTIy/IYlccnsSpII9aR3XScT7OoVjdT6DrcJrF4zahjB9w1Q1AqIfyuVkCReV
         VoDg==
X-Forwarded-Encrypted: i=1; AL+hErGDn0FaVL7oS507e9Ku9P/3HaKEPPlk+A2N+ZjeLt0rCdcwtZWvdAHpuEGPw3OPP3EoiYv/doE607b4@vger.kernel.org
X-Gm-Message-State: AB4q+uHEUXxR3W9+9vQuG0HoUIek0jJek3+WRMDVHqevGVanKs+k/PJD
	krFZgftm3miZeta1Phu1u2N/cAAVtITA9PjxMqJbL9zE7x0xeIplWGk8
X-Gm-Gg: AZFdTZeZeKFIlJuVTwxxF6/Zg7ak+nqY+WqSs7r/ccKrb/QROqyoJl1/+P/0tV6rbOy
	RwXNPbxIW9rbfAqDBtpUFEkCLCkAo7M7mQFJ9+qhbfAV+k/98W5bHre6xIfVtzeyI//QQGW/VhP
	FATzi1DD7Ob2RyofGMPuZw0hfJLSls73GoUDl6YTyhVm7ATdAmlvPkaMqx3B6qotzrFKiUkCyPw
	mGudQTiHIjcy0gUFbUsJa9PklMDc5iFx7fSRNx7JkMgV9NlXRptEIdM/k206gSCeWDK4+K1INk1
	0XwkdvSQEx1Ej+rppgvBN4qX3xHE/9emnVgbdbfj+2xPHCC5RO5nqdpavhK02RaJFjpRqQULGf0
	Cy5Z0zInyEqa6tx/SJkqntB1I08AAK9udC/v3ogPkXyqrAT4LNMbZB9Xa7FJ6pyM/G9olpDirFX
	kA1JnKWxECaWGfuxX6Tup3f8rwcc5viIXSAs1LxybmCKn2eV8m5rd7DylS24Ieu+IiiKwZ3NGFz
	3qBfRBrVynVLrlVjla1VMdXW67uS8a0Z9Csbh+AOnC6NrkIYQLkYgxyjbo0pGBSCihc29Aj2/0w
	RGBXuM/SJ3zIwSD9GI4jAgyrXWFFsL2ervU1fhkrko24ebWvdyimTA5hQD/5W6tJ02Ujuy38LnB
	DDkzuGMXkNVALODS62HvVp6oMzthY+1D2gnAVeiHBYMtQnKGpHoigJbcFHv6v6xVKug==
X-Received: by 2002:a17:903:98f:b0:2f7:20ac:dc77 with SMTP id d9443c01a7336-2f7722fee26mr222961465ad.50.1798624430702;
        Wed, 30 Dec 2026 01:53:50 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm24167047b3a.20.2026.12.30.01.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:53:50 -0800 (PST)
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
Subject: [PATCH 1/2] arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5
Date: Wed, 30 Dec 2026 16:53:11 +0700
Message-ID: <20261230095312.164558-2-phucduc.bui@gmail.com>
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

The ES8388 MCLK on the Sige5 board is connected directly to the
SAI1_MCLK_M0 output, rather than to an external crystal or oscillator.
Its frequency can therefore be adjusted by the SAI1 controller
depending on the audio sample rate.

Currently, the device tree specifies system-clock-frequency as
12.288 MHz, which causes simple-card-utils to treat the clock as
fixed. Combined with mclk-fs = <256>, this adds a PCM constraint
that only allows a sample rate of 48 kHz.

Remove the system-clock-frequency property to avoid treating MCLK
as fixed and allow the clock frequency to be configured according
to the requested sample rate.

Fixes: f4a9c9fbf02c ("arm64: dts: rockchip: Add analog audio on RK3576 Sige5")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
index c5b2f22402f5..4308e6e712b6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
@@ -82,7 +82,6 @@ simple-audio-card,cpu {
 
 		simple-audio-card,codec {
 			sound-dai = <&es8388>;
-			system-clock-frequency = <12288000>;
 		};
 	};
 
-- 
2.43.0

