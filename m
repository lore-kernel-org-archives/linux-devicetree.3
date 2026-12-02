Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200254;
	b=DA3k7iwTcV3NvMx1uayx2fsY/JhRIqMFJpU4ZpW95XdKD7e6vxM5bKcQLEIIsNf4I57V
	 t7iE0HqAhtLXZWGJGA0DF6jnXqGt22cGDV+4KmioWBn0wASJlAAUISDchMGnznsoYEZJP
	 dTXmK3hFhNCDXRVfUELip1xFYAkm43nGX4B1caY2nToYcD6YSF/yluipd2yMPyYlPc7HM
	 yuLNyLTkNoa40SGE17suPsahsIv7fYHjna+QyO/DpOsLdCqvOu9ulp9z2cB3kv8+1cY5V
	 xpYtzSVXIl/XpWLDRaDfMO+j2s7plZB2/MTnjMG6uMQ9cibHEoMWg8teT+cNlOdz6gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sLQPdo0iq6FSHAmXfBl4VsMLwxnjqBI0BZBbWtuIu28=;
	b=J+YGv69t1GxcdP4BDJciQTvunlELXy4/9yJU0GtPVuJy8F3IitFoH1pM93mCZnNq6SAY
	 iFtI1ezFgt0Hs+qMjiz5SnQQ/44V22g56tZWB6qNbYoXY4PsRQxxrfkeE6LoHPmWn9x5R
	 uX2xvBnCQih76nvI8BgF297uM8nGZ3dA/uOwLJUQGRAoN2ffcd8+WkEehpxmtxioUKeTg
	 9m32U/zlLSsD+329gklShOUnoTxI5YiFndcARDquLuoHVFrdQ61ITJOchDpc1uy1peBYV
	 w9O65iumjUCrWu5oy6vf5FBfAUihffQrAxGgTg+YnTgkwVFZpPjBgiAgMgopiv1tZug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAIJSkkp;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F306606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 08:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F306606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAIJSkkp
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso5364540a12.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 00:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200254; x=1796805054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sLQPdo0iq6FSHAmXfBl4VsMLwxnjqBI0BZBbWtuIu28=;
        b=yAIJSkkpx+AD3/9Ya7BoA7nziuT9xMHBy0OTxYDGSwbfqLSLYwzYKe6mEyFUi5nClO
         LJfgC/+lQm543iQAw4CBNwR0ciy5TgFJkUnvzuvE9dcEYo/UrfbdDOfGKr1pNlh2HBJS
         U5nvkW3qvDd29l5NuHnuIZbbTwas/t/mgqtvve24Wit/UHAfs+hVynzIVdRpyEjsjTe0
         bxpS3hILE4zVlu4Ljmijy2VGULqZiLcMb+aaTwbTS3pkMzy0b8AGa6hBKcX6F4VRlI59
         lfthWtfKrUZgmQjOAVXmiXixZiIH7Mtz9vD/Eb8bfd+GATmBUYOjWM3urb2hGW6miMTg
         beww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200254; x=1796805054;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sLQPdo0iq6FSHAmXfBl4VsMLwxnjqBI0BZBbWtuIu28=;
        b=WnzAp2UTRvixOCEeMxqI60R1X4J74cRgeZ4g3F0/N6TNF363hZOQiuG2FrXsLTx7Fm
         bfnrL3lMoS+h894RsaperWqOLFCFFy0yvKKjT48vMnXfT76vBdxvpZ7DXeUW56acUue9
         BA2bu/aqsWriVW9R5/xZN9bBSrrfJQj5ZyUGLPvybkiO8vugnqu6mclmDYqByTQr5PeV
         ydC32rMB4zXzKkwOQ1SOn1oIOcp28Plof7wwFP5IjmoZFXtJouN2sa5ipnRKE5dC6uES
         2/SwImgSJiR73UsVjqOGbsvGEay+7N0w48VRg30Zy3L1g2Nx8tgH6Rgq1TrTEPyQuGLu
         5RVg==
X-Forwarded-Encrypted: i=1; AL+hErHCpAOmmJDrvhQTBFfk+fWqE28lMkUTrsXmoHAnUTIk0GGtn7giVBU+P1+PuxxhYhdkloQJueryIcRJ@vger.kernel.org
X-Gm-Message-State: APuU4Z+20jmWuacFD3M4CZ126GsTgYlGD+pbwXTO3VMtmm9bI8S6TMNi
	QGonGPwaByhPdML4uInscOLi1YbTI0j9KHw/Edb7DNvTnBjzWPalpCKP
X-Gm-Gg: AZFdTZdAwYgH8JjKbPvZ6tuqNTZTHehUvmEsn5QD4N+Rp3gSMAsylUG0O9L8WJfBxTi
	fH5gALaDP3R0DZB9zJXtgd6m9mWVuvtwt5T7IsIjav5bFDZoZhebfy3SOKUAVO55kLwcNTDCg0m
	OtBZwfFlOEjqozcO6MFp8vwP+TxsDxAGrRT6r74FvhRXvQajv4mTqfcn3rmtSyxbfNNtAOHHRYc
	VFa3Ndj+U3cmDfUlWtqReXHieIK5KgOEdwxuMoi+U0RFbj0Bz3OwnQMys1xqRU49ThR022HAtp6
	dJvxnrvEknJBv27wzU6N/6qUfF9Xm1xlhjRbweI+EMKq1KLWJmnH+9S7tC8bqCSWqzvUHGoFJs7
	hoJwRqnfsaVTv2i9zIPNvJswyp/K4/yQzjkLlYBPIdDhtFWpxQ1C8GnRf7tyepdNyriD5wWePo9
	mJj68imh+xND5AjRMQf4XKiLToELTTguyXWa7vUrf740Creyr8buqCXNAmsSA+D//eSiyNBgdyN
	/mCf4OOuDbwqzsynwlCHnPr6BlhRM9ziw7qvS8Yx9wc0wMsaQ5Q3UU1RQrnaXf06uhIGRFJyS15
	2vrjkJJ45Ssr8o6gu/09udrZE9Xcyk45GgfokQ==
X-Received: by 2002:a17:90b:4ec4:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b41c8fe148mr34965482a91.20.1796200253607;
        Wed, 02 Dec 2026 00:30:53 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.30.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:30:53 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v2 0/3] Add Phytium vendor prefix and FTC310/FTC664 CPU/PMU support
Date: Wed,  2 Dec 2026 16:30:43 +0800
Message-ID: <20261202083046.13304-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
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

This series adds the Device Tree vendor prefix for Phytium Technology
Co., Ltd., documents the FTC310 (MIDR 0x700f3034) and FTC664 (MIDR
0x701f6643) ARMv8 CPU and PMU compatible strings used in Phytium PE220x
SoCs, and enables ARM PMUv3 driver matching for both cores.

Patch 1 adds the "phytium" vendor prefix.
Patch 2 documents the phytium,ftc310 and phytium,ftc664 CPU and PMU
compatible strings.
Patch 3 registers the FTC310 and FTC664 PMUv3 entries in arm_pmuv3.

Tested on Phytium Pi V2.1 (PE2204, 2x FTC664 + 2x FTC310), where both
armv8_phytium_ftc310 and armv8_phytium_ftc664 PMUs probe and count
standard PMUv3 events with perf stat.

This series is the first step in upstreaming Phytium PE2204 (E2000Q)
SoC and Phytium Pi board support. Follow-up series will introduce:
1. Core platform support (ARCH_PHYTIUM, cputype/errata, reset, pinctrl,
   mailbox, GPIO, and base PE2204 / Phytium Pi Device Trees).
2. Peripheral drivers per subsystem (I2C/SPI/QSPI, DW-MSHC MMC, Cadence
   GEM Ethernet, USB, CAN-FD, audio, and display).

Changes in v2:
- Add this cover letter.
- Fix DCO attribution: use submitter From/Signed-off-by only and credit
  the vendor reference in commit descriptions.
- Link to v1: https://lore.kernel.org/r/20261128035504.760778-1-idleassetsd@gmail.com

Harry Bit (3):
  dt-bindings: vendor-prefixes: add phytium
  dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
  perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support

 Documentation/devicetree/bindings/arm/cpus.yaml        | 2 ++
 Documentation/devicetree/bindings/arm/pmu.yaml         | 2 ++
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 drivers/perf/arm_pmuv3.c                               | 5 +++++
 4 files changed, 11 insertions(+)
-- 
2.54.0
