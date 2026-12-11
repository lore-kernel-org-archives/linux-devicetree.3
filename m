Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997539;
	b=Q4TIen8msu882vDZhTlAWA84X1KfVOeGqeaWN94IZ6e0Gst9cud8kjOScc827WunzdLM
	 MpOG6IUcZQlYa67yFBHO6KMNiZ7nwn7k0mQ6emhJLRHfgW5z4k1iPnjxXlwLBkZGxg4lc
	 hoo+sfVDhxIqsM/aV5RjBHEt90ZImFh6wgEXP0ylQiU4ACmvH0iZvKfMOZSEU7wmhw7C4
	 TbKmiC1v6n8uHWqpkvsIi291C+qv3HBqdn3QFpKkiS0uXdqLp8EsaocQ5A2lclcLu3TdN
	 jvmCGr5FAFNcL2TCRMJdqpI67H5oxI5XiTfXJtaI7/qYK5xCSlQy0oJUr1kgD/pTqzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1tdIINhXcZXJa36dAgejU4+08yXKV0QgtrTjPJUHfuw=;
	b=fO/x3/toWlIHIQRSNZLDhrjV+gNqSL2lG0uPFcM+bVCPlubfUwSnL+1k6VcJ6mfo/RBh
	 fAQ7JBwQ0uqUmCdLGk1fEiXpzyXSDUMTxKHgmrUA/Dz+NApnPAr/kcYB2UU1xVEUCqyHT
	 lAKdkQGP48wHQIctdd6pBPAnDlb29JRabc/uM4W6btGnoaFoTg0j94HcTp6EUO0TK1lmc
	 /zi0+YUDm0rtICCxxW+4k9HeQWYjOUuA9dtOH3NJvu4qEkG8vgJXkVdP6eyESo2tjaa2i
	 uakgUr8sfbhY+zDbGJrIbBu0hGmeeNEepMxflxwGPOwZgPmvwuMkqtXtJg16RcyTm7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDxifdrF;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD07B606A6B5
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD07B606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDxifdrF
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc309cb7afso49795e9.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997537; x=1797602337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tdIINhXcZXJa36dAgejU4+08yXKV0QgtrTjPJUHfuw=;
        b=KDxifdrFD3yyzlG+QeO2voYdmxDpm+h3rQe2AxmhcgT8RU49zro7ztHVbdOJnGXUpA
         QmqnVQyQpLIPjq3fcyyfmLBo1QtW6y97a+8JnZXEOrBkODJgnLQUkuMK8uZ8IaG8FCu4
         iv4ocXaLDO25FeV34BrMvb16Xb6lJ5VfDKN1/hnwrcGHR8DV+eBHK0GKMgVE9MLPtOtN
         ov2x153qFVfXMYapq/iklqHqKsaxtwRT9sjmoff9aH/cZ5dPgtG1e8ZK02f/r+0FGKuM
         e/VTtOnO1lNI45dZJ+pzAA1rzUYHeBboOQV0PI9m3HX9h4m4gQyRSN2WOdgtGT4Ch812
         sj1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997537; x=1797602337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1tdIINhXcZXJa36dAgejU4+08yXKV0QgtrTjPJUHfuw=;
        b=jkz7UvUf4G6WOqKDuQUQmiXpwXWdT4xfLBoSl7xWyqyy3jEamnbJkCBtXnYxRHXDGe
         He51alNAf1qK1J6af0dh/kYGyGX1PcuWQ5jOwW1aV+nzP5hXNM7N6/wffg/gpS2gUsPt
         du2l5VnAV31j0bEfiluKrhL4EsYQWOI0LxZtKsswApjbsh1Ala6SJVpN27j4kWlTqwNF
         SxwevZ6otics949J2kwggbJSxkEifGJ1EIv40dEqNcnnkqCKVbHavYJQI6Gf4eUsXm0J
         xW+w2dPPW9VipphLNbecccsTXwNQwlbv29F2mGwHOE26IezuSfsfvEBPcYx9MONPBbsE
         Hh9g==
X-Forwarded-Encrypted: i=1; AL+hErGtsZEvmK06gBOPp+l/Jfu2zzW4sHKRAdc78CImYq+j7d6LS6HGhCasMlIQMZ6mjwWI8O1RfIFS10gu@vger.kernel.org
X-Gm-Message-State: APuU4Z+gIc11QAzQ5TLP8UwlH+aLS+tJaq20JiMZpnmicmd05jq4fr06
	XlOYD0sm2yUJqjyqjpupDCfRnsUDf6RSDM6KOsva8m7a+gmx4XYSrAT2
X-Gm-Gg: AZFdTZexOC86F+Ime7uc629mh2X72toSQMgqglG2Jj7ekTFlXQN/RZizWjr1VeNtziR
	3Uo8Cf5BBCLaChotmI0BgVRf4ezKgsfw8fSED3NJr8MSaKSnDE3Qq5l5fZPuK9+8sU00p/EPrJO
	trR1Rjy1tNOWJu/GbsEIfa5ZEkGvzU7yOd2Ake8adZWiWm/5oqTiWVYFy7KVqiy+dCiHPzcdVNp
	APX9Tkk6Lc5mwVgZv91GPwxUxxvNyVPbpcCn5DnbTgd2ftCltKU/baqboCtgFDUJYvrJ5xfbnYn
	gvbSFNQBGadQj3T1O8CKtrCa+AzZ8BAIczp/QNFaQZrZSW1ZCANxZ5iChBqZwcrZJ3fQvqTYUIf
	BPBxIV/cGuNaOlbMLorKbhItKPKD6UVcIzHI4BdbpQUHLj7J8w8eNIN8KEXifVosmI5WacHAKH7
	NxzY/0Mt7TEaR3trdZptFaad18K6GE8lR5iliq4/nMkN1t/wnzoauiRkZTSSsh9mQG29B5imero
	Zvze79Sqxjv9TNtLhX1RvMyD572A6VwZBnD6xrIv1LrtIChuAfA7khJtojbf/2LgjxgwpMs7kFE
	IDGOHQKWPxOPfSXy/mmfKaeZDvM65OLbpOAjxcVTpjqjzQ6F8HE=
X-Received: by 2002:a05:600c:a110:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc27a0df03mr45785315e9.14.1796997537118;
        Fri, 11 Dec 2026 05:58:57 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:56 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 9/9] ARM: multi_v7_defconfig: Enable MStar/SigmaStar Armv7 SoCs
Date: Fri, 11 Dec 2026 14:58:37 +0100
Message-ID: <20261211135837.1216279-10-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

Enable the MStar/SigmaStar Armv7 SoCs, like the SSD202D. Mainline
supports several boards with them, like the BreadBee, the M5Stack
UnitV2, the Miyoo Mini and the Wireless Tag IDO-SBC2D06-V1B.

ARCH_MSTARV7 selects the interrupt controller and the MPLL clock
drivers, and the CPU PLL, GPIO and RTC drivers default to it. Also
enable the watchdog driver, which has no default.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/configs/multi_v7_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index 069d5a49f01cb..9f7c442a082d9 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -72,6 +72,7 @@ CONFIG_ARCH_MILBEAUT_M10V=y
 CONFIG_ARCH_MMP=y
 CONFIG_MACH_MMP2_DT=y
 CONFIG_MACH_MMP3_DT=y
+CONFIG_ARCH_MSTARV7=y
 CONFIG_ARCH_MVEBU=y
 CONFIG_MACH_ARMADA_370=y
 CONFIG_MACH_ARMADA_375=y
@@ -586,6 +587,7 @@ CONFIG_RENESAS_RZAWDT=m
 CONFIG_RENESAS_RZN1WDT=m
 CONFIG_STPMIC1_WATCHDOG=y
 CONFIG_PM8916_WATCHDOG=m
+CONFIG_MSC313E_WATCHDOG=y
 CONFIG_BCM47XX_WDT=y
 CONFIG_BCM2835_WDT=y
 CONFIG_BCM_KONA_WDT=y
-- 
2.53.0

