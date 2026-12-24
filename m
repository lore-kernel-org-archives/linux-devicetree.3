Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117487;
	b=cfAk1wr33qBkAQCeH7kpQ0oSMSroTx+CQHmRorV2bBlWDuKM8Cye/u6wC9uE2i/vu9cS
	 /dc3HpU4iVOjkf+klj07TbooWbzJNDZs5bym2xJ5hikNinkPKiWfYQAjZrhnsw4poz4g7
	 Id47Mx42nfYHMoa71JY23mpZrvmkT2Y12EH5nFUmGXcXcqBngeX9IGJq/xxLTyZ7uZM2B
	 hj7kGDP7qaZ4I6md0v+mRc3EEdGRMHTMbjX8uGkvVN222BkZc3zecHr8dA2Qdac/y/Q5u
	 OgwGfcalPYZ8FjjHlR0/ZTtAM/Ut17jHnSfNCQq2/eXESrspXBzUjxas4qIcIRgn9oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FB3cwtuKhj9zHBMTS8cquzOjH7E8haFxkVXkkZXllRk=;
	b=X2WV/WGCyiOvs1ppCBYLGs9Qfc02VWV2MHywNubH4F2bxww4JvCJAlssLnxblL1JGYRf
	 Q2GMaJz7emy9mHzBL6j7XNvB69gDBInsfw03jw/jfJnux3tBJbMnB6vxCqeXkKnLrXQt3
	 HWdsqZD2OqA46mQbV/YezfKJdbXWtHL+9Jvj5IMp9lnQPlgaorE3kjH91WnqVHxwPPzEH
	 YWCTMXR457wLYAsiJDIe4DIYzgS/Wyd//+Y0G8OylNhJzNmBIDo28fCP9CgkeUIVhYF0g
	 qhoQYJsz9cE6QFY8bti8Knfm4QAZWJWv6bnaQL4BwBRV8p6se71LYPfc19glIH/TOcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=ZulrXe4e;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D2B606A320
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D2B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=ZulrXe4e
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f154008758so131507f8f.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117485; x=1798722285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FB3cwtuKhj9zHBMTS8cquzOjH7E8haFxkVXkkZXllRk=;
        b=ZulrXe4e/O/k4IZrT3o+/RU1//mTK5n/I892r9vPK6hxlWS9G/RphBYpmlQHy/oTiA
         AGoyDg8GToKCGSeotxyiIh8NtkaHOjOYJy8/Ka+vaAyuiYjvkHMBuLLVzuQaOfHOku1E
         j+cKRA0uuD9YuS3U435d//Jvw8deA4E4mnONsYP/nYC5JGHE5rTByki4dQP5mju9NNkN
         3Imrgn1dv7bH9ItOEzuBR6p5oG+Iz7eQJIv2G3D3gshcMKg7dWPCC+uOiIJs7X01fMxd
         wRg2WurWSGSAa7tk4+1BwH4cdBEMPZIkMdKVV+Y4ruprvqrsS7NlfmUgAXfNd9QBHXoB
         qy0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117485; x=1798722285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FB3cwtuKhj9zHBMTS8cquzOjH7E8haFxkVXkkZXllRk=;
        b=Pv7WP9gidoucb02Jr5Z8loGejac3n5X77II1aYugVyjoHEbDhAVkaAexs0/wQfBSlT
         EzGRSp9CwDf0dzF4j6AwXw2RwaFd+5wGQ2id4OhVG48Gin47qN+ij/0xMqmZAtgM7wiG
         fCCEpOpxUAKQf+y72CftmWFTno3zwC4lNutQR3q2XxXQPLFere+tlM7K6t4Pq8Od4s0O
         9WvCknVXXtPV2TH/yd1mikwIvlmgQO7YKVFGAhvUyKLMOHB05xmFuAbtKN6UKpj8jQhN
         noDVeoIXTvyrJAQu6xpjuf24cthqvIAudEuoyIy7lbZpVuj3LzNPcD2DlbnjQDLLk44i
         Yb7w==
X-Forwarded-Encrypted: i=1; AL+hErGEUE+aEe7IpCOIIgcGRttiPjIF9n9/QgOTBsSCt7orR72ssIXUVO36aq/q89Q3m6TNffPkUSHKU+EQ@vger.kernel.org
X-Gm-Message-State: AB4q+uE265FVQnhcUneMqoTWAEMKUioDFdXBVgR1L4pC90ASBUQ2lOLa
	eh2bL5mULDGldgTKNjr1YtfcOD/cmdSLqCqa4vH0AghRiDsnASJ/n1N8Xxq1dbRrdDM=
X-Gm-Gg: AZFdTZdYekjsLGe3IsFCtEkZFruNohxCazC0PpbN6iiIjPtQ4xrr39LY0E4ONO4xk3S
	XQUw0qI+/SRjSF+qnD11duKXf7tNCx7XT8/2nhUeRCtovQIj9qenABrRgVLVLZQ+Uv/mLX29oI2
	gNglg7/diUt6gNgmxz+k+z1w/H53Cwd0+1nqoJyHle2ua5PyPM8ox7IwppO0rmF92Qn6xjQBNoD
	hOw9BePtHBhW1ODNfePwT/cWEbYyL5UVETKZKhbQeGmu5GkKy0BFR5TIQRfogV9yH4Bh2T5ElcJ
	pR4MbjUUJWOgbw8E/dOUOV+FQloh04IAn5FG3GX3H+3x7KuL+XrsUK958+Bq24T16UBKIP/Cs/s
	gML8ap9F7MREf6JIIVqRqjJxJSfuVBJsyPw6nTuuhBy51tM4V61zjd/qVrxySp6TqNeXnvQ5ECW
	vCK831XFGJFZoAhrXwBm5ziyDSVXAtR5/S5jvdzs/z/wh8Jxm7ZnxWAWH87/9rMXU4qlghirUoa
	NRDZ0pvVFBB/QykGBNsAAABj7dc1LD0xz0CtTPzBPNhmQ0o4x5N6Ofx8+nDfql5CI/lOqCDFmlW
	HSR/nut0zACEZbg32b3HLTV9WhV7SMW4UeXiZ1qApncVeLIRC8OvpOnTYEiT0IeWTpqr81ohDNx
	uLJxNi0UoSsCYcNjQyKVsUQLBi6k=
X-Received: by 2002:a05:6000:248a:b0:4f1:3f79:2dd0 with SMTP id ffacd0b85a97d-4f13f792edamr9911096f8f.18.1798117485444;
        Thu, 24 Dec 2026 05:04:45 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:45 -0800 (PST)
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
Subject: [PATCH 6/6] riscv: dts: renesas: r9a07g043f01-smarc: Document CAN transceiver standby control
Date: Thu, 24 Dec 2026 15:04:22 +0200
Message-ID: <20261224130422.481754-7-claudiu.beznea@kernel.org>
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
standby state control of the CAN transceivers on the RZ/Five SMARC EVK. The
control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
set to the OFF position, which routes the transceiver standby pin to the
SoC GPIO.

No functional change intended. The defines are added only for documentation
purposes.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts b/arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts
index 2aa8515451d3..123f6e3fafad 100644
--- a/arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts
+++ b/arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts
@@ -17,6 +17,20 @@
 #define SW_SW0_DEV_SEL	1
 #define SW_ET0_EN_N	1
 
+/*
+ * To enable CAN transceiver standby state control for CAN channel 0:
+ *  - Set DIP-Switch SW7 to OFF position
+ *  - Set GPIO8_CAN0_STB to 0
+ */
+#define GPIO8_CAN0_STB	0
+
+/*
+ * To enable CAN transceiver standby state control for CAN channel 1:
+ *  - Set DIP-Switch SW8 to OFF position
+ *  - Set GPIO9_CAN1_STB to 0
+ */
+#define GPIO9_CAN1_STB	0
+
 #include "r9a07g043f.dtsi"
 #include "rzfive-smarc-som.dtsi"
 #include "rzfive-smarc.dtsi"
-- 
2.43.0

