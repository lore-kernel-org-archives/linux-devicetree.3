Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916503;
	b=fBFD5sNOEgYfSuw8kF66PcPWhzIwhPB/UrtfBWvg8ecItZjYDiMLRNWDH/Jy6Wtg237/
	 i1pzHQ5ZvngxXBuMysu0sPq0bcetEMqKmc4COYAnXuZknn3pmFoK0sGMdaQeq7kxbE7jB
	 wO5Ts/3r8gK+oyoUV89C3jSZEZ98DvlI+647qvBowlZqZSwL7oIpDm1U28hbyXfpL2fJT
	 4xjBJRTpIgXlIws1iA7K3AyamaGPRg/0MTTqhNkuZgaIa7yYWphCYD8fc/zqYisq4L1Bi
	 dD2wuU5BA3Ao44xuoHsNuCkmbiSkZYSy4VkGToSccngBTNHtqYNmmIKHGyAQyS98mmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ERz+7d39QrWBXSIHaDb+h/HkiaxDRemKHbEpai5Bmg8=;
	b=ZrGK89lykiGS2hUOiFPcQPfhjgowQy0FeHEAZrccxeHp2OaOjDenfrD+xdNQpHahBIuN
	 PtYm9F9RVllqW8468ZZqzHySR8fYP3SgNYh4weP2ptJLHzKYh8bCGioGuYBzsTJof7zIm
	 7PLmTDaUDVYhhuW2OYfEslGNCRQHCZrkDtPHQUszPVFbfE5p5vJc66ScoCwzaavSccHAy
	 Dup9b5vz/o/YcDf5hUAW/rE3ktQvu+LghR+henKMAazg/MKqjaPzlOjwnpGLtwQYuwnN3
	 rUgntH+OEEoFd6lmzK3JujHwmP76u1xQC7SUPZ8MvKAStEBUSJbVfYoOZ5S0DyN7byA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fpxgv0Bq;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F7F606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fpxgv0Bq
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f037bc348dso19228935ad.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916502; x=1797521302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ERz+7d39QrWBXSIHaDb+h/HkiaxDRemKHbEpai5Bmg8=;
        b=Fpxgv0Bqtj5MMxTskxsbE/F422ImlrcIUxvoDdTZK2RVh0+pF/nb8Ygkyl/PKUemuG
         Tth9ZFEq1tZ07H0SKKADX1IH5rhS+47oIDitXRZcwacrUkM/cMRMCyt1PIvZPc5GsnIH
         pSwgXg+VbgaS3FsGDIfXkOFshvx1LVyoaKavlQCgD0++V6hsN2f3w4Qa3iZkC1Ij2s86
         L0X8dWbQMsVORRPzraRcWPgZpTrSideUWyjxu2t85z9nBzTbUpt8xzpV1fYfcXdiBuWx
         RTTDcOPc2aQ5CaKtWuzGIaQ0DMmkOpV1MEyiEDbq4JJIsPShjkcBaUyxVRp1BAgosHQ1
         v+1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916502; x=1797521302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ERz+7d39QrWBXSIHaDb+h/HkiaxDRemKHbEpai5Bmg8=;
        b=DSJVjzsB7eiozY1uKd1A2J1bGRa3drU5Kh04k3fqxgydj8iyy3/ppx4ll5U3sWKdjh
         nJMABV1E8YqqqqPvqpGiclJTdqo1TxjhUzs1K3MIZ1Dwl7re1pKDforoE+1cW7QENN0R
         jXIiQGp3fl0D1rFoy69AOzmrF63GgM/DX646o3E0fyu5ScejffEnk1HnbsBmSNVeCz8h
         oj5q8TT30JF92YehL/V8iBtUPMGJLeCGnVDKd/IqlfyBqb153YDQxqNtBq2PEToOnT/U
         i/p+LJMcElSkdaslaXuK+mjRXOlpQeawLFSYYepU5U1Hjhc20AJeBCnYixvN8E0fhVPq
         RdCw==
X-Forwarded-Encrypted: i=1; AL+hErGL7zRS70hpJMjx28IjfHTdWBBAzFVBX+xh/cZYUsdSM61xM+H6mjoFoV5cc0Jk1VNKpvMqohP8o3k3@vger.kernel.org
X-Gm-Message-State: AB4q+uH+5TJ8E5+QsHW0LQIeTiTfVjE04J1y0qN7tqwPyt3HoU7Q5UbT
	uvI7FNfY2tSX7OI/gDjSCzk2MgzV2dmLjC47CB7gIOxp4JHsZRP69JUb
X-Gm-Gg: AZFdTZeYMSztu7gUlta/hWztg0GcNVjyDnQccKacRKY/Bb0bFLE/9QJ2oLGTa9xFqVb
	Rc/LpB7zC4rurTtfl4AgtF0i+1yLhwvla6Pn0ndagw5HCS7zWatx7kaxDNXZOlLdHQqthUsmyVF
	D2sD6qydhhnDPje97G0jAkveBh8KfwaZ3qjhJ1pqvHCutodW/Dx/mIZORSIXfBT4x4by6Wk2LKK
	Phq0CnUhvzL4UxE9F7tUDE2YIh5MG1wu0NOkfsx9V+FCeXJhfd3/vgANj1e5bxbwl0zJ7qR9UJW
	JwSlYIXMHVakjOQ5X96SIxp/WHzlkbd6ZZ6vSHDob6Rmkh6GTwfs5hyAnTG1kN40QHRvf43u2Zv
	AOxGNuHNBmTuu7sNtCc79oJGN8kZpwh6KKhYz3Bt8urJcrq+RDWUc4sDHV65QmDmuf/G/6OLUy6
	QBwdIVnSyEnge9bF/aPoMI+ERzCIFKQnJGyk3jwkfT7BIkcFpRijhYHbDVHmO9MxLLPLYrazhC6
	yb5Rfyq/kUBAG7Ohbv3G2TwJb6+FU744mTf8dPTekuRy3H6XRMEgH8ExttsO4y0sVWtr7rIb75K
	x00kY9msBnLMzf4eBiFOlU4=
X-Received: by 2002:a17:903:124f:b0:2ef:da10:bea3 with SMTP id d9443c01a7336-2f42c42f497mr74539105ad.11.1796916502253;
        Thu, 10 Dec 2026 07:28:22 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:21 -0800 (PST)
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
Subject: [PATCH v4 6/9] perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
Date: Thu, 10 Dec 2026 23:27:28 +0800
Message-ID: <20261210152731.95070-7-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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
index 03359e078301f..b19dccb1a9198 100644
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

