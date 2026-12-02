Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200265;
	b=zC4yTl1/SgR2HDaHU2FgtJ6lGSj9h26DhNvOgz77en68DQVrPe+MMoDt+kdu92DSJjAt
	 7VNMB6fFWjKVA78+zHEI5UiIwSEEz68A0f+TYRFz5oaVQE9+0DZCZnRGuzAbzSkZrDB9g
	 NicjdBFPzprD/Nka1aAhcAR1Db64SFqH21SUvlBxZHC1uiMeU2TsTGvLiWkxbPMWbeWqZ
	 lGrSvy36UD4I5x+OYuS08KUsj4zrDUIQgVgErpgStzmqY0YG20Le/gE7ZRhD+6iVDs+zW
	 NAvbhbXwhp5uq2Dn41oktEG8I5UeNHsXfu+Oznudr6cCC+TVrqtiXkvc+WoFJxxYfvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=luX/vCNMpbfQ/2csxO/EYiLUMoNjBtWiQg2Q8SWQa7Q=;
	b=njSnlak8sVn1Yz+xC6XdU0fsNsJNDLpsZk5PjGU0GgY63x43YEILspjevHxJtjOi45uJ
	 C01A5cqCq6VxOIzXxSyXHz+gO99PGxDCuLV9zHSZtixwdwJ7kuw5mooiVdHEVc/kL1h6J
	 81MrZPyg/sIjPstPQrAkazJpuWXUSKgN4GAWIdxewEv/hT+mxz1VDdDBaTYZw6s4SsYZd
	 XIJeL38Mabu5CWqKdqnwfno93VfEzT2NdmVFS1Nfewc+0Vmpo6PyTA4+t6JaKWJxlUVAW
	 qRPIVAIUtVHsI3wu7qAIKzPGuSf3j48AeHTGSS9sVnqPhGhACdV9/A0Vyp9x/Evn5gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7rP+Epp;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3976606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 08:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3976606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7rP+Epp
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so6031668a12.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 00:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200264; x=1796805064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=luX/vCNMpbfQ/2csxO/EYiLUMoNjBtWiQg2Q8SWQa7Q=;
        b=r7rP+Epp+X//3f7HlnmRib4TPUiJpOtMQHvbSoPZqFrVsmtyp7bRRpplEqNqXArKHh
         DhvRHnFTg8VdjpehAImKjywItH5dCBctzeuiZ6p1PhaPGdmE1IHGrykxmkA7CLBosxFx
         BWHnHOyrzyJTlTFN/Bv2erOiqceVZhaWNhdG6I2WWsCXplyW3i6A3oFCWKVdJKBhwS+R
         lPviE8ml/IJCCN0J+zuDs7eKkjW6LbmEFVEBMoXXrMR7Nar98ZttCVqpjI9+NTOwgjZP
         v/oCyckUtH+iT4xhOezNvaf+irAhn4Q0jzKH95fuKazxYjgq5SstdC4qsGCiono3jgh4
         F83g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200264; x=1796805064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=luX/vCNMpbfQ/2csxO/EYiLUMoNjBtWiQg2Q8SWQa7Q=;
        b=ti+liHj7reaBPvrdUglVAgF39XW22GUQmM4tCyGzMwKzR9y7ZxYh9ABV8qAX7rQvwB
         DLfUCfoNHLVCS29u69jD8AJwLztkeeyhWirHCyygmJzZ4k82NBfyEamUBryFx/F6V23I
         LVDXV+N1bkDQlL9ilN6qdNvW31Yq7KwiCQD7Vs9qIOfQbMPDkz3P3brNCHsbPaJ/9itx
         bSFlMDnApTCV6h8UkjDtC/DH0OzDPs38mz4n0skbi38eKrl+7PS92iBGlBIHvm1JbFst
         ZEbH9CB56/GJjWmcees1huQtDZg3j9S9Y1TjZfaM+PskYSJTns+Y9FbvbL396SIEgIDv
         enNw==
X-Forwarded-Encrypted: i=1; AL+hErF5ZshUP6ElXdd2DF8aOjcxeZ1hm7n29U01uZOv6ynVnvV/ooyn/d/NWbQgxxZhAGaFhHOyUtBIprAd@vger.kernel.org
X-Gm-Message-State: APuU4Z/NqHYQk63f0QYJpKWGBErSwtKiffVBkLkU7jWkhAP2ryXe06LR
	CuBrLq9dV3GBpsnukpAAP6K28jAEETnlOuueetlLBe8jJcI51UeNACNW
X-Gm-Gg: AZFdTZeC47YfexFzCuP1KGhU5VyOH/NRe3Ufpy3awDy6oNaRs77kfiGaYhTWIuPxO2B
	NiXXm2LhtCnnjC5vto2Kr531XDfvIYlJVcrQBYSeQYkbCthd/A1O9luboguX2d6FF7od9GQbO1a
	IPrl39qDlwoB7h6kFXlfWK5DGyDKQ59NzQ+SVAKhlXIBtiPn0+XqYlLCSrPMRnDWlGyiv5fVT9I
	LiHU4winOv49vloXvAyWAF6PCbJIytT/HX2Goc+fVgjvTbnVSheFiPZVDwVVvipK/4RE4lb2lKQ
	sXbd4+KazMghzEf+CgsKCKDRl9mgcoPb9FWyGnX3syeT6QVxHuGGi2RxztArjstqR6l6JNRBZcP
	KIVkJkHtUiQ4GWFLDVurqL5vZhylawzswJKjMsYpvNkXkfdPPFJWgm4p37HPVfTT3ZQTW2bWp8n
	QakCySJt58Met0CP3z8w1MWjTwaReL4psajUa2HRvRdIXabuWILUTBRyt2ZeaLjWaJ2gHdsnhKR
	n1IoENi5eGCHK2vzIfy9YPFnLcW/S1Ytv0emLmTMjEw2y1IM67aEZX40pN5qoc/1WXBGexZADFd
	zYRoSu60mwFkPd4Z5hz+oxd1TMn131D9X2wofw==
X-Received: by 2002:a17:90b:390c:b0:3a7:9e3d:b3 with SMTP id 98e67ed59e1d1-3b41c9beafamr37842998a91.66.1796200264254;
        Wed, 02 Dec 2026 00:31:04 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.31.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:31:03 -0800 (PST)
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
Subject: [PATCH v2 3/3] perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
Date: Wed,  2 Dec 2026 16:30:46 +0800
Message-ID: <20261202083046.13304-4-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202083046.13304-1-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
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

Add PMUv3 device table entries and event mapping initializers for the
Phytium FTC310 and FTC664 ARMv8 cores.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 drivers/perf/arm_pmuv3.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 03359e0783..42f043444c 100644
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
@@ -1613,6 +1616,8 @@ static const struct of_device_id armv8_pmu_of_device_ids[] = {
 	{.compatible = "cavium,thunder-pmu",	.data = armv8_cavium_thunder_pmu_init},
 	{.compatible = "brcm,vulcan-pmu",	.data = armv8_brcm_vulcan_pmu_init},
 	{.compatible = "nvidia,carmel-pmu",	.data = armv8_nvidia_carmel_pmu_init},
+	{.compatible = "phytium,ftc310-pmu",	.data = armv8_phytium_ftc310_pmu_init},
+	{.compatible = "phytium,ftc664-pmu",	.data = armv8_phytium_ftc664_pmu_init},
 	{.compatible = "nvidia,denver-pmu",	.data = armv8_nvidia_denver_pmu_init},
 	{.compatible = "samsung,mongoose-pmu",	.data = armv8_samsung_mongoose_pmu_init},
 	{},
-- 
2.54.0
