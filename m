Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933834;
	b=Hu7JwXr/emzMR9RL2fYhtMKj3d2hgwBG2m7uFPBg4iJFz97JEYBGmHdLQdnl4VGLwxMy
	 TWPry4o0E2sFP1agFUWd2sczf9A85o7X4wAIkNKefr1d78oetQIj1/egnWhRqJI0E4MR0
	 dhiqVloUfvIKdC9J08WZeX2QBxVrLmayXPXAbxt6FpEL1rSjPxFvrxBys6mH1YOQslWix
	 Ng3GiRTb/DQcUNkid19Gbz3Q24YkAlWQdFe+gPRY5S52TC774ymBsJcNZ1/sdMzjcXV85
	 +Ww2oiy5dR1ALbsDkjiervk+InK9lTvyQVstvFiuI2w1/MYADETW+08y+yaz966YS5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
	b=PWsz+kBlSa/nrItpuFSBtnPeQ31JybJ7UcBHIlYXXdjD7Qox4MXtoaULPUznLR/r6ikv
	 XPDn5RASudmaIoMfHiSFhq5yJlrpMvozy3CyY38OiVEq81fIaT6RCdSoaF01PtcoFziFl
	 nlIqSE+anPxlYoO1GNQkuetVq17v2VYMprYbaOwvdW/5vKecS2Q4Z3QxZ7T7b13AOJdCg
	 TdAYyN2pdTmAaQ8dqTRaxPHzXowVbhRklf0OBNhRIdynENDSE2GMYjOs7pHdBX5o29IO5
	 v49xqUjUccReFmmMss7RVrfoz3U5Eb3lDN8LY4oP/hFFWuSBt20iKesdcS8gfcEi2Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DurqvLNV;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE6E606A33B
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE6E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DurqvLNV
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso511894c88.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933833; x=1797538633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=DurqvLNVrcHzjg8gCXbjeZn6w6jgyrml9YtYs/BLMUklLdDRn7CmG1bcP2+Nx1rlNT
         pyK075Fd/DZFIS6Z5PTTNEue9lq0qDSIzM0xQr6Qv3Z+JQTTg0Qigf5BTArCSoYje9Pc
         OGaanLCs/dwYZL0fzqMJ163ng6QDGE7yeEZtb16fH2eOAClBfDvU+Yjhf/VfLrNIwew7
         l9W1oBrXs8sd2UQ8jiK2p3BOHBymB9h1V4MMj14PrTgJRvWek5RzJFhl6DZnrNUpF6ja
         7tTpNUlwfX5bQOTRGI/6XbnO/LJWkW23M+tqW2Td3mCHU6ogzc/7QgVFJtLuSk8Y9YUn
         69LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933833; x=1797538633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=NE4vwJCemvwKAx9SExxLspK65fxKybCfFbC1uFhq75gSP9HlPauOELiWn+fCnkt39w
         DwMk+S9zYjjy01Ix/r+sDzHImu5RRaIFUbMSuctvJDKfWPfaV9NH5EDysGeLo94yQNOW
         GpG8KuNyBMX1GzW5nqPKkYTDHPgy1Jb9tt6q1YQlIUJLXjjU7+u6ZRU8pDiIbBoeqkcv
         yFqJjV7r5H6aEBSaXqa9691eVSHhFYcHd8Zo2HK/gdGiU3ujLWlX3bMjL0BBrmHRRXjL
         SHn8ukBR17RyoLaMbQsvbknmpyeZxgboR0gz9hYDEGyRkzPI5LHGw0KO1Q2ecSbb9w4R
         EMew==
X-Forwarded-Encrypted: i=1; AL+hErGeI6E1wNCvRHTT5X3A+oFnBaAVsO4Y//CMAyAiH6/gCTDvkZjLUyTi112axKbjsLqlIXFMDnbTd5Si@vger.kernel.org
X-Gm-Message-State: APuU4Z/TYFWotmHuefhSxBUYVDUepxCb4kPNJhj36qFvDTbYYdELoveN
	K8HrIWGerung5HhABjZpD76OKSdxPrp48fDytFu2oyK/OBQwOL5dlQpG
X-Gm-Gg: AZFdTZciXJQtHxNly6rbB3ASn78P+DK8q9zcjbVKQlKSUlLZ53b/uJcPBya4UbRhzCc
	muNy03bdJPDmezWAGSfYCkn37I9orJ8NIdjummZrqreYX+hyHKfFQ3w3BKkXGbZDjrJf+bz9C+0
	CMhJYpxCPVPt0NhQ2vxYD7zV7eHUp8fpukE4TT7jF2kKvmgedZSnJe4xyHEXA3bsR6nsxfaXUNS
	NkqNXxMHtZDua4q75yvufTYUDPO2UpypCBwG5bVE5cS5iEDcGNXlVadK85uzc7s0RQtdr8GZ1Vh
	XgUvDYh0t9E23MNIgdeHQ2DbLWZq1EiqhrjxzqzrD9SbIYXwwlzeNWr8KXi6C9wPUOUYXmYwtdI
	RozB/hxD8whCvPr7iLDva7/hn7XfqUJPXaTEbvQXDj1iBUhjIwjAbsc+AhqjafXsUiXAjQP0sxl
	Sq4xZIJ8qrpZm1JxD8vQzqcgJ5SwIuaYDvTcPWGM9pyJlVdXodUpqkDXLrKga/0wOVXLMImyJlw
	2H8wwJ/hx6yZSFKRazcBgoJtXliYJohyKJYJ2homsrY9zI0cnixa2YXwGOkrcSRel3zq0KSR8f9
	G1Y6ZK1j22ijD+zSNzEpKGbSmgYMK59VJ8r16LXVikunwI0/SidA+YycAuf0q1py5Op+qevBuj0
	KgHmeh7uCW9hztDbvDD2Yhd3YlzjA+7qwbPvCE7IBQ/UxDnYiXPfVvNKg2mnlqAP2t1yacbKHd0
	/ohNY=
X-Received: by 2002:a05:7022:b194:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b614d05e4emr597555c88.1.1796933833107;
        Thu, 10 Dec 2026 12:17:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:12 -0800 (PST)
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
Subject: [PATCH v7 1/7] MIPS: ath79: apply the QCA956x timer workaround in setup
Date: Thu, 10 Dec 2026 12:16:42 -0800
Message-ID: <20261210201648.76083-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201648.76083-1-rosenp@gmail.com>
References: <20261210201648.76083-1-rosenp@gmail.com>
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

