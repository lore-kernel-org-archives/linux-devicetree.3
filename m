Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117482;
	b=IVKozMBSvqq3lW/F6l4946YIcNnGDboEOagMCr4YbZMlS5+0EyQa2nvtSwWtFL9j2r7p
	 fEjRDkKBzFx6kti8MBSYvZjeRf6nHugtxtGXX3D8TaNBvBrbMyoCNsaK0qlAwWn9TEUnI
	 EKKH8nh5qe4eSdMG4HBc15XIU69RJi571B0XnCz2PCGMMH/TZtwun82kMhQLB7sErLUFJ
	 SkihKQID7sKctV+sQNauAOXFVyUelj8V5CLDQaqKalIGwbDykC5elHm4BFAfmYDNfjA/l
	 dKUgfRUnD5vjymW8BR/KdjnQRg7FyV1l2YaLbtzn5Rv8574hbjqzzGcRQGaLCeLtDKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p4QrhBUqUb3LYLN09NdEWucTaE2UVqcbDBpcxJV+j2o=;
	b=z578NBOoTsRVfcx1pbWUjCpKeF5l9N45PkbPXn4gtSHzgaguGAhYA28VA9HRhfiJrxZq
	 +SUjP4jSxGfgpFco6CP2O8kRk3wOmZaHSmFuiEvU/ffPE0VMLVgsgSHzzi0luZ/bXt0W7
	 mVkBHTqTvbX2yPMguMdrIeS1nt2wpDEwf+xYrzQy9PlWvHTg6U6mrHPjZIaJh1Xqw50Y4
	 zgvLzgNC/3UkMDJtPKBpGVyg9rYbvwYUNk5sT4n4MMNy6vy0UeL1H+k0tOsEejPQ1XYNM
	 Sqal6JAqljyehYnSsp0iwChfCJy88N0dyatiAsnJl/KfTJnKg+r6/ErnTfKcbVe2U4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=hbjyyFjL;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B663606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B663606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=hbjyyFjL
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efb90d8790so1832914f8f.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117480; x=1798722280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p4QrhBUqUb3LYLN09NdEWucTaE2UVqcbDBpcxJV+j2o=;
        b=hbjyyFjLKIDz+PkPKQf8B9rT7LgWdmc+BuiTzEwK7cnTK+Ra9mO7n1uoF79deip2w5
         CCvLE/yrdlgnUy8aOSCBzXy1uqJRlYQa8l1YetiWkkmOR7HiPs42XpDlTDyspOMTVnkJ
         qAiXuRTyPJrGu8j4S6G/iLmEe2EbUVkBE2MeFCVPtjjuQWf35+GHIpOJ/IxZRVv3CPnC
         H6/+ce6mEtVKHF0IOR6WfwGIbPDzGsycvJRpV0H/TEXKWIUyjYxkG3XuToashjG7UCd+
         M8wf41W7dBM+UIgKYqaXUCpY2wMOsOB2VGEeZNfOTMzEGyag6IKNGwg5VHlo6TZngTxw
         W3MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117480; x=1798722280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p4QrhBUqUb3LYLN09NdEWucTaE2UVqcbDBpcxJV+j2o=;
        b=dAt3qNZu21z9e98+Tu88B+K/TSGVKkF+iKTuyZiOxH6xyfoYW79GEdEudIXXC1Skrm
         B56nSI8/SaG/1Pk0TjejKifcIduT25/avxppFMnnwHaqZJMc5hkwriJZ/tQung4Un1XV
         JMsbeSWTep95BEvXSPH3nSw4Rvs4g3Psg1RoiMZdlFB1OjXN69jtBTujM/TtFqhq+qmu
         ABo5k72YrZLV4KWRVviHGztvra28dh3Wti9uax/rcUyK0auVaK5Is3GOrF9cayWFDW/g
         2DwAkpwl1N0HTPZ3bKZWrCdNzsSvfjwKMcnm3LtigvgTezV0JTbhyFczKJh+ew3h7lZL
         iCjw==
X-Forwarded-Encrypted: i=1; AL+hErG2tvUJuGfun1hwBZHG8Chxr/GsoPHLWUbeDFDDyZi+tHt1MMHsJ14fS3XlynLJXTemNoW/Ogkbez7x@vger.kernel.org
X-Gm-Message-State: AB4q+uFXXiy+iR3CNlp4su22wj6xDCqo/LwIolIs6Le6yRRW441CAk1j
	i+zhFZfGZVcWS2zHlVpzyBK31zfWrcUVyWC9+53tbmrOkzZOryS+7XhteeJGwkDRm0U=
X-Gm-Gg: AZFdTZdDsh6/Kt1fuUkuw5vnSHENTpLQnf9xa/uBjVk19bEcTNkRn6I4bk6g/9AcKiJ
	a8Cb9b/xy1ur24PYRPDYq2hKLETc63trHxT7izE+kzGFeYeKa1wWkFSTJ1CrAKSrA2OnhWXDE8/
	KQYi/AmuG6impqFeDp9SfbKHdzszG9iX/9L+uqFBEA3AICFtkfK7/nuTCa1JkWJ5gIspnzvnq9o
	lPGWSmUqGwCuXFBp4piGtmsoSPakEtghharvIGQtOAr7qrWryT4wck6eAmxLAKLn/vY/m69wKnb
	SErlNLws7MXSwj7waNPgWdegybe9t7TxxwHs3yeVJPiml7RQePevA5P+rtfePcjBpLghDcw9UBU
	HoY+QAACpAiSpznFmfUFAQ8m3caRYtakTWuM5pAHSHcNzGL7qJQEbkCeYwsyA+DT7euui+z4pOE
	/EUDXH5BPsuOOFmCyrUpuVNmkJNT8CgTXaleOdtMNYSXXOWkZtCFThUMbiAynUUFw3xs++N0GOp
	KECpEzfCiJGHdxMeToe0KazyjE6HJ32jvdKY3UIFAZvvmvYkdemAwXXZOf8IlPlq+9o7B4S444P
	7clvSz535wTyzUOthc1iTWG+UEnMxTTTmmpAGhC1Ek5Np6UO+SO+xC/8jf/NWcUiYyMYZdAqYpR
	D7SGNCxRZj4cvVbVQ1t0/Y66qLy4u
X-Received: by 2002:a05:6000:2997:10b0:4b7:760c:70db with SMTP id ffacd0b85a97d-4effb7a700cmr12168811f8f.4.1798117480611;
        Thu, 24 Dec 2026 05:04:40 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:40 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: geert+renesas@glider.be,
	magnus.damm@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr
Cc: claudiu.beznea@tuxon.dev,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 3/6] arm64: dts: renesas: r9a07g044c2-smarc: Document CAN transceiver standby control
Date: Thu, 24 Dec 2026 15:04:19 +0200
Message-ID: <20261224130422.481754-4-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224130422.481754-1-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Add GPIO8_CAN0_STB and GPIO9_CAN1_STB defines to document how to enable
standby state control of the CAN transceivers on the RZ/G2LC SMARC EVK. The
control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
set to the OFF position, which routes the transceiver standby pin to the
SoC GPIO.

No functional change intended. The defines are added only for documentation
purposes.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts b/arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts
index ee5bf2c58051..7fca19232308 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts
@@ -50,6 +50,13 @@
 /* Please set SW_I2S0_I2S1. Default value is 0 */
 #define SW_I2S0_I2S1   0
 
+/*
+ * To enable CAN transceiver standby state control for CAN channel 1:
+ *  - Set DIP-Switch SW8 to OFF position
+ *  - Set GPIO9_CAN1_STB to 0
+ */
+#define GPIO9_CAN1_STB	0
+
 #include "r9a07g044c2.dtsi"
 #include "rzg2lc-smarc-som.dtsi"
 #include "rzg2lc-smarc.dtsi"
-- 
2.43.0

