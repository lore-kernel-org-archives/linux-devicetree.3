Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772196;
	b=061XDofDsXVX5Zkl4GqhDwvoNu+xPUYHIHqFmDyN1nhi2tyddjeygORa8ijdd2eKuqci
	 n5eiFO6KpFDgXm5kAvzT1km0g38sDYj06bAlP+nJMYvB1jTPHI4MhOurnzm2wYLSwDJKI
	 ogTvAPxUBGpgP4c55HUXh8zS32M/ADwwcU4pTOe0++zq8gnDlGt+HfxXLpvvfnL5qGQxt
	 eeEmRLL45nk6HE2KNN62honan2d47VlqxIb66itf+mg5+vly6POwod1dDL9IY1kePOq1z
	 PNtMSSFRPuwSqWwFTRldEvYU4/MNhI/TiDrrYWQc+/OZt+AP1rfusQzX+bzuh+4LNzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
	b=cvyKtCPv6D6ZeWufVUwKnaO+wpD2loT+AgbAs2iZJ5Q2P77TL7y1SCUvoC7vgCAdCtum
	 EQRV2m4MMR8JjQ39pnbm7blYIAjo5SjXB3Q1EEBu7g7WgzjHb0riB+fw8teVtPAMUE8HO
	 tCG8ERSyOpvWyrWlAgZmdO+ZStoo/Ae3A9hogm7PIj6RqJSeMHbSERYht9NQ/yia7DEl6
	 8aZ9cPuheWfSb5e71VFZdXZLRaLbsS6rxYxK8FSEEzbbSmW/2NGGGfoZHBQAwzTVnwHpH
	 A5ELKt59fiFd5EVAL+tnzkF1f9svpOTzOHhGoccTKfLi7j86XCopI8FAm4HnZBeJv0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWQjxVaD;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA67F606A33C
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 23:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA67F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWQjxVaD
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so288490b3a.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 15:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772195; x=1797376995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=rWQjxVaD4IB4EJ4k/wYzPq5cQHyW2BMN4anxnEeqM4Q+k42wNSql569g7piccaa3a2
         d1lAtyVzu9hgS5cvCLU9uKb7mFSwZ4Jeqfk/O3Qap1pSNqzInr7sHKrw9sfrcnWH8EK2
         wDEOQ7B/uS7YVVwBNieH7MMRPGwCi1l1Y8zInQq9zN6DQ8nLB6u4KCxh1+9HjLO18w6e
         ZgvJE+djMRjMiV16zr7wab2flNzT3MceeHMRr3yp+vKqwowWmCA19FLvXuZUIbJdnfy/
         h2xATlGctOV4S/tWKY/ba9llPWR1aqpLqeGpv1dpMD1DVxf3pAsazJx9Osve8kjYJM5/
         VdzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772195; x=1797376995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=WZ7jutfxZ1YhEH3YYjUcXL9rj+4uv6Yrk+ZBiRFAW3fNRMhnOj3K5RnOftXGOMTH3i
         GJ4CK6oMx8sfNxzUYuMqZgwHM56ur2Y0tOvtElpBTp3bTZEbKBr5ooUJ3amtu6O3p7gg
         N6/bo968W1sRl1tAvCFrvov+28/zzLGtqzcC+VbknT/j5ykg7he92nGaMjHMLdSeCfgB
         GEhVFR/bEj5aMSq4alt/COXZF3NLe31g7FR37wKdGCEl0HGW2Jd7li5oJHxP+nEVq+sE
         QlUZ2OoRU9wLDdhZoYJTEeM1NDZP7xCrQCq4lF0pa1/5sUn4vafzamyh6bSLVQG331Y1
         Qrdw==
X-Forwarded-Encrypted: i=1; AL+hErGanLDyTtTHuPmuEOVi2kz6SyBou5iLHliev83NDDEUtpeZJ06jLggubvRw3WIyBHRij4IC8wEtD9ut@vger.kernel.org
X-Gm-Message-State: AB4q+uEG7lkQIPu82SzOrHwzoP5B60dN7822Ko8y2cUGbOZ4R7E5AyY+
	x4dUKI0bAIXmnGMKeKIIKZ3pBUaLi2G+CbTe/ljSVJl5DOsrq4oENgjw
X-Gm-Gg: AZFdTZf3TzY9LUKmeNaFDXCQ/u+Yo7C6K65+qTOBrShZOteNjAkzqamTYJJf/7F0kMq
	2iQxbaGuU8aDjxXCmr2q3xZgP0xhkD7+55uGlP2o/X4onZ/mtYunk7IuGP+HlG3w7kZDT+tFD+z
	DB7h5R3ChCBs3nAN40GQy2m1ryj7zxMVPlVDNl96Yt25gL9JFl+qYuUqcJKLhv8jG+he8FFQZmG
	TvY9GD96FCQxF8C9JPqIclX3tlbIEp8xUzaqPTKpZif+M36vaAPIciORyO5F+H1iMGzs3JV7ERT
	VlqrdIN26BhwznJzPMI1xoKDv0OwGEYA9fj0pSHU+7tUzCQopTuwkBPooZiTkWpgKARRaTWEVbQ
	1lK/vGCb3S8LXrvgUM8g0VHhNqsz9npEQS8bDZFUX+ShZ2FHlZJ/JB5+4ZnHJ5yHUB/2fK7ZE08
	A7whcRpuxtG1U8xyiuH4j1v4RPTlmdN/X65LTReeRObXyDChC9Dvj1Sk/i+dCTRKGprYS7geOzJ
	dWPGrn/PX7HL5/H9BtyFjd5xeSTjrMpmFBmVV2mR1lxTNqwkTWQ6s/Y/fq1Ssxa2fuH/gPCkOHc
	/yFNW90sYVSgVZYKC4sFtEzZRuNAxRKBJVpw+QzLtHIvvfPi+fUjPGZczT6kYc6/E+AY+dm/Aah
	ptJtUuJqQOw395j55BMhMDNHI2iQz8DXMsrOgfGgzac4vqmU4HHNy1QiSEcqYWRDz8tHyjZyXIX
	D9WQ==
X-Received: by 2002:a05:6a00:4006:b0:8e2:4cf:d44c with SMTP id d2e1a72fcca58-8e4fce7fd80mr1287561b3a.17.1796772195234;
        Tue, 08 Dec 2026 15:23:15 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:14 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v6 1/7] MIPS: ath79: apply the QCA956x timer workaround in setup
Date: Tue,  8 Dec 2026 15:23:03 -0800
Message-ID: <20261208232309.156415-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208232309.156415-1-rosenp@gmail.com>
References: <20261208232309.156415-1-rosenp@gmail.com>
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

qca956x_clocks_init() enables the MIPS timer interrupt in the misc
interrupt controller, which QCA956x needs before the clocks are set
up, or there are no jiffies. That has nothing to do with the clocks,
and it ties the clock code to ath79_reset_base.

Do it in plat_time_init() right before of_clk_init() instead, which
runs the clock setup. The order is the same. TP9343 boards use the
QCA956x PLL and took this path too, so check for both.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/mips/ath79/clock.c | 10 ----------
 arch/mips/ath79/setup.c | 13 +++++++++++++
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/arch/mips/ath79/clock.c b/arch/mips/ath79/clock.c
index 1ae8b21ef04d..dfea050bfa6a 100644
--- a/arch/mips/ath79/clock.c
+++ b/arch/mips/ath79/clock.c
@@ -538,16 +538,6 @@ static void __init qca956x_clocks_init(void __iomem *pll_base)
 	u32 cpu_pll, ddr_pll;
 	u32 bootstrap;
 
-	/*
-	 * QCA956x timer init workaround has to be applied right before setting
-	 * up the clock. Else, there will be no jiffies
-	 */
-	u32 misc;
-
-	misc = ath79_reset_rr(AR71XX_RESET_REG_MISC_INT_ENABLE);
-	misc |= MISC_INT_MIPS_SI_TIMERINT_MASK;
-	ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
-
 	bootstrap = ath79_reset_rr(QCA956X_RESET_REG_BOOTSTRAP);
 	if (bootstrap &	QCA956X_BOOTSTRAP_REF_CLK_40)
 		ref_rate = 40 * 1000 * 1000;
diff --git a/arch/mips/ath79/setup.c b/arch/mips/ath79/setup.c
index 4e18cdcf65a0..d9e1cc77ad04 100644
--- a/arch/mips/ath79/setup.c
+++ b/arch/mips/ath79/setup.c
@@ -241,6 +241,19 @@ void __init plat_time_init(void)
 	struct clk *clk;
 	unsigned long cpu_clk_rate;
 
+	/*
+	 * QCA956x needs the MIPS timer interrupt enabled in the misc
+	 * interrupt controller before the clocks are set up, or there are
+	 * no jiffies.
+	 */
+	if (soc_is_qca956x() || soc_is_tp9343()) {
+		u32 misc;
+
+		misc = ath79_reset_rr(AR71XX_RESET_REG_MISC_INT_ENABLE);
+		misc |= MISC_INT_MIPS_SI_TIMERINT_MASK;
+		ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
+	}
+
 	of_clk_init(NULL);
 
 	np = of_get_cpu_node(0, NULL);
-- 
2.56.1

