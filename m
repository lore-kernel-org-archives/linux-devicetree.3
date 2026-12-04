Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346004;
	b=dif37zVnMjxCy3SMEkBYW0FxjR715ax8wQEbAbA9kRQ0Ne/Q+jBCCiUFqal+oySxtJCz
	 dFTA7pvupcqw2qKTaiAvohrPLRfbR9xgNPwWmIfBOXIsA4GYyggZZMb73nnW3T1sFoVdk
	 kfLJafUUb2BH7sklU1WwDLXqtYexeO4nbpLU+EE3flO+H5QzAci1/DS2dPjr2cRJSyUXW
	 jK4um3i3RZMkFhaKL7A6RB0yrE/NXLFavXIoW4Z/qJxrBtp2AcyUvXtRyENtOLt807cQy
	 Qp6npFB1OyiPNO2ysnnmfRjHFVBijlNzOBsjy4cWKAJ94NzTLfw26Evdxj3guYkaobw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tjs4UQc28aQdd/3nDX6PAOVjHjKG632N6rYcbrVC+X4=;
	b=AwUkU/YP2cNhxwwtzKu8wsAn1an5gmes1aRheqSL6nWwT0z6JX4wpDicmR53OBds8lc5
	 IwVSQ/lFldPZihJDZTbTn/0ptMdl/GI57VODTUo5zRMUxPBz8x/umtHmKcLVkhINquaUK
	 Wg/MDLTtQUi4JzOtMYFRz98FjxvMvMkmHCa6Thvan5tOO9AlFwjOW+UMKLOVuQEEktGDU
	 1cdOhZgp0GKFPQe9edE1i7KjynyaaQBGjqsFld2puwFpZmtk3bAbc3OWjJSeDdHbatst0
	 cysDWKsYeDiNIhJtKayIfXsS593jOngp/sHV9Hrl9qhW2cn570b7zvgkc/WpBJTY+UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zzoEIa/S";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3514C606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 01:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3514C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzoEIa/S
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso186690a12.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 17:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346003; x=1796950803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tjs4UQc28aQdd/3nDX6PAOVjHjKG632N6rYcbrVC+X4=;
        b=zzoEIa/S/I9gPUrz2mzmw1YI2vZBi4p+ZdiidJxL7XEkRvJovKrCOjj6Ws/SyClbHT
         I4lkjv2UxaQ7zpqfAOi+399ZbxiaXk+17ITi/r/2SeLRcbXkt6LTqoGgjK+bN+ximNsz
         N5gBEktPerppysiQCo4B/ffQKIB+Lgf6wWqb9ygXCOUdESDf1Hr2BhYT6Ktla8qe9FQ7
         7IGqL5MGzTlsKWn7W9Ce9glAko3EBTw+lFdj9esIL7pOMhcHOv9nde9gek6R8xdOvnLJ
         8GULoY+HDttbqYmRluF+EB5NUuScw36e6S24sisw+yDR3Ga4X+roZMP4k+HleH1T3tW9
         OAAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346003; x=1796950803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tjs4UQc28aQdd/3nDX6PAOVjHjKG632N6rYcbrVC+X4=;
        b=wqjxRZPKqea+6P/lWxkpmTry1wtMbU3hAFGSL4ueYLywc6tW/mRaHYF3TT9Nm7b5e9
         xjF0W/6oKcWg/HdO3GvRhk0OryrSxGm6ESdvHxylZTk+XBRNY9ccRnMa8/jKasT0Mhv0
         6GvZEe0hDcKASm7YkriG1lCK1I2qPZhMDvY1OJs1EtlCjLDEnb/4VTja+OzG+1vd41YF
         YcapfsUFM7N6nLuhRksfKxDjmnHXhRLrlLuosZHosETb3HdoizPEZ60Sst7OJVwYabw9
         sJN3gqedaeaSnSoqKLD+lrDpy2cMKxL2R1n9d/GdHRMIediImbKd2HR0u95MCzNhPeA9
         GeVw==
X-Forwarded-Encrypted: i=1; AL+hErE+QcGDAK0sEyIwNBW/YshT8wMlo9EzrlZdesyeLzNQ5aBAnkzu7ZGraKPh7DkpkNp0+Aya2V9uZtT7@vger.kernel.org
X-Gm-Message-State: APuU4Z8aoPPLMoC0qDOrou5SzBXX62AXcNT+4fgcsFqWO7Jo+SH7W+T0
	lB4cb8+py3dHrw973KJ7Eg8bIMfyFNZ/YFqNcOZ+mh6Pt8SHXpI3YLhu71RBQi9Xekz+fw==
X-Gm-Gg: AZFdTZc7AGO7if5kWHYP7bKO0rDNErP8knt3UKBMNZTGL2yM/DTJ6YbctrNQnsmleBr
	Z1k+8nTm91Y2v5cP/IM1zhpOFUxrM9Am70nBV5/4OuiOIGkTT7LUnO4k3qwG9icsGCb3DZh85dy
	HbZt9cPWZu/Fm0YYXWKldM7eXeoB0wl3gRdje5E3CeVUO7gFsgcxo6i5eNuD9eG2URZ5Ybb1iyy
	oS0D5m++UxLJuOqVAmfwiaRmv/5LaPu60Q16GS5qM2oxS2bec5gRi9bagwd7U35S673p571OHJx
	r5o+nYj77LO85HyXJqPtzfOnKfNvpHLcm1b3CfpGObtYA/4Ssc5zshmITo3o156lodLk3/jxV24
	zNtKGvEnIha5NJeKKwJQ++wG/RsYbRoBRCcIjbq9lMjfWLt3nxetpw71e2RxfDtbfHYdNcUKP9h
	9olM0Y/zyjYaKGtdKDKPjeIklJVMeQL2e/qCz3YQGDV2k1O1ftJS6kb9p6p6LHf8kSvyn6NRZKF
	nLPY4nSfb3W4JwPXzOAP/tJWa6FDsmzQjK0oGFr/+w9psgGweiaTfo4Cpnyb4q3ZuVF3j9TUZ+j
	iZaMxswHL3DACotUaeFMI2khGdPgIDPZTznDmg==
X-Received: by 2002:a17:902:f549:b0:2e8:9820:80cf with SMTP id d9443c01a7336-2f1ba22372bmr2668695ad.58.1796346003399;
        Thu, 03 Dec 2026 17:00:03 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:03 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 6/9] perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
Date: Fri,  4 Dec 2026 08:59:02 +0800
Message-ID: <20261204005905.29740-7-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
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

Add PMUv3 device table entries and simple PMU init helpers for the
Phytium FTC310 and FTC664 ARMv8 cores.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 drivers/perf/arm_pmuv3.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 03359e0783..b19dccb1a9 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -1559,6 +1559,9 @@ PMUV3_INIT_SIMPLE(armv8_rainier)
 PMUV3_INIT_SIMPLE(armv8_nvidia_carmel)
 PMUV3_INIT_SIMPLE(armv8_nvidia_denver)
 
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc310)
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc664)
+
 PMUV3_INIT_SIMPLE(armv8_samsung_mongoose)
 
 PMUV3_INIT_MAP_EVENT(armv8_cortex_a35, armv8_a53_map_event)
@@ -1614,6 +1617,8 @@ static const struct of_device_id armv8_pmu_of_device_ids[] = {
 	{.compatible = "brcm,vulcan-pmu",	.data = armv8_brcm_vulcan_pmu_init},
 	{.compatible = "nvidia,carmel-pmu",	.data = armv8_nvidia_carmel_pmu_init},
 	{.compatible = "nvidia,denver-pmu",	.data = armv8_nvidia_denver_pmu_init},
+	{.compatible = "phytium,ftc310-pmu",	.data = armv8_phytium_ftc310_pmu_init},
+	{.compatible = "phytium,ftc664-pmu",	.data = armv8_phytium_ftc664_pmu_init},
 	{.compatible = "samsung,mongoose-pmu",	.data = armv8_samsung_mongoose_pmu_init},
 	{},
 };
-- 
2.47.3

