Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733720;
	b=DPdFCJXuIYH5AHqpxy5DEdspJ+7ZcMRFlQjC8KPXHVwl6rvaFotQTTaDHkk+UvYbdiMr
	 DlPvXqrVWKW6fvFyrUxQh2ts9RQMdO4sVJs47YMdL0ZjIx9kaBzKvqDZGbOs2zYW9m0XY
	 iLSX4LyjcdGPWJHV3wn0HlrKy8xGAoYFz9YZZvRkL49jY64FbaO5x4zHXCXS0cqbvZvDb
	 s7K6+QwNBY5GLpvB+8cq2mz/pwdfDeCEobRpGTyrfSpuf0hXe7EVGa9OZMycueQInp7jb
	 F7MjtzpBQ6PiVA9+ydS05losgCROBxHAge/CIAPbrf7OWkID3/YDImqFVH3QLxb296Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lZX3r6+hmtPFpINx9oLW1Z37225DYJizb44AIF5vo+A=;
	b=c9qxHOfBpSgAIo9tjAkHjxmSIz/BqmLlpwdVZ/D22nZPny9ZyFQ0Sq13XAoghI3UbN+t
	 hWePr9up3hPadvIp92g/mN7NB+5PY/F0EVYzYZFLJJdYVl4YU2sWbgninVndL92UwCOrH
	 aMal3cZ/6ZcWj0Af5XP+vPga48Wb5w/Xio1m01dtvYQQwlXyIPur2zCyuCUOUcSs2h2g4
	 VNR+roixwX7+Ex6af+fgN7trPAvHHkGc3e9AeAByMqPIuFFXsmeLCeCq4fZhjFIOF0g8y
	 H76amLLQzEBFfOGg9+vGlpY0POtsg7s+AJS+wHjgAoNsUmX0/+4dXwiAho2Piw+IyUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBu9F0hF;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5D3606A6A3
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 12:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C5D3606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBu9F0hF
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5552751333so336454166b.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 04:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733718; x=1797338518; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lZX3r6+hmtPFpINx9oLW1Z37225DYJizb44AIF5vo+A=;
        b=XBu9F0hF20lHLZcEEyLvqtL2c6LxnzxWcqIW/2fH8C+Wb3Vr7TE1K2cMKoJrKPyUoQ
         WfPRyn21IdFLwOFO6bKrpCcBblj5d0QucSC72Y9a9aIdczE4dGgwDfOhQYAwC+Jp1TnK
         la8imOkZz2yWqtROZkROyWbF6zTbDwswlabN+HVantRyY5Jgp5r8La4V4ga17+0JOg6J
         2YlOnfdAlxxLKkk0FrO5OH8MGHJYTWfYvUxaKCiewbF8VOsHF8e1Mjou3wTfcJD0yVZ8
         O+g5xS+oH/p8ElWNV9GoVUms1sHgTKdBAHr+XjfuT1BYY/M9p2B4YjVOlmYVxOao0Tw1
         arLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733718; x=1797338518;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lZX3r6+hmtPFpINx9oLW1Z37225DYJizb44AIF5vo+A=;
        b=cPyx1oaF8kF5+0uumh1JokmD5p+zhd+fqPtMg8KyUkSFdxbdMOB269F/hVINB+S98m
         q/5CgbVscm3GJwk0CfFp+hZbc5aECBvtxF8AqUaF1SEvBMmmv+3RVCseXNXjJwPCgtcJ
         pU8P4JZ8f459MRtVF9uKdJwa9aL2/bJ/wf2wFq7yLoa1eus9bKWzWbqrkv4Ctx7Wo+0k
         1YZp9shH/zFZ3G8Q4m6Swe7huJTrGEBZFbWuXY2tu4s7qrdARzlvbhIoZDEO9CB5jJCr
         AvYsAeU6LQRqg236e18IlkLBgYTbpm4ju5gkXTVAT6mQFHI9Zo/f3PZ2eG3BZBeP4vRH
         28zw==
X-Forwarded-Encrypted: i=1; AL+hErGjMDERg1zJK/Nso619IGlCqPOzxwVJHZ59kK+84eAMMxAKUbjJVdQAueYTkUPLm7znbCieZN3C5VB0@vger.kernel.org
X-Gm-Message-State: APuU4Z8/vT/j91m0i/cqAnODudniQ53VunjXvr7yRrMOl12ytLRROzQ4
	eORKSxHBYNavBRMk/+4Pidix2V0JK9cYzglVgK6o7Zxxkyb09JzjEogF
X-Gm-Gg: AZFdTZf4FDc4NUKRyvCLVxxfPn1Ntte1fQ3TiuJ4JKbfOwqK+wUsKlfuPda4xCqpkmZ
	2Egobuz1oHbuoP0CH7xO0V3aq96CfwjnpCAmU+woWuP86W/9OzoUV5cButhg6fjGNt0rLPCVafO
	U2yS/SUf1HZgbhB0F6yswrb8JlkYXT3Je+UIG0P81TDHD/myZ5/EQJTA1S+fBAt4m+ZSOF8Ie2h
	Dp99hoL+nTULile8kydCoXkfmLwP7bl/DzIz8N+RY4KDVUSgPriJFpFzP4+fEJWYyLFQRgQWhdU
	3Ah1g4cn4bgX1eFGoAPredLiIOImu0Isn2Y6ut9JZO8cagmcACaVFu4oQ4BWOgDTbPCbdocfv9r
	qxgERy0Rp2AgBq5uyxmK1LUWb8Jc0oW8pau52BEoz9OpEpNd2vbByXdWIgmVZ9eYUNcRaemjB9p
	scNs76tVT99fwpoP4ONmaG0B+ySfvC9DioXzTE10ILrzbbsavFzfH9fSn6HVtczQv2PriB4Uvy8
	fGWgORjOnVCiYLI9tnHnV+AjMfy+wjdE23PvkWGqtbwjj26YFllpY8eJ9QsNApJD/tuJpb4XqZA
	P+bYUXOHkCnf4od3NGqDCCgOoIqRq4Mwth/yZCAZqiV6MA3g/a/BweV3sGECA8pIcSCSYGaZQI6
	9xJMgYEaRBA==
X-Received: by 2002:a17:907:3ea1:b0:c50:a7c8:9541 with SMTP id a640c23a62f3a-c5262002fc4mr870167366b.2.1796733717825;
        Tue, 08 Dec 2026 04:41:57 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.41.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:41:57 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v10 06/12] drm/tegra: dc: Add elements required by Tegra MIPI DBI
Date: Tue,  8 Dec 2026 14:41:35 +0200
Message-ID: <20261208124141.181932-7-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208124141.181932-1-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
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

Add DC register definitions with additional fields in preparation for
adding the 8-bit CPU interface (MIPI DBI). Perform some cleanups and
alignments within the scope of this change.

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/dc.h | 126 +++++++++++++++++++++++++++++++++----
 1 file changed, 115 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/tegra/dc.h b/drivers/gpu/drm/tegra/dc.h
index 0cb0515968b35..f6afa48e31b0b 100644
--- a/drivers/gpu/drm/tegra/dc.h
+++ b/drivers/gpu/drm/tegra/dc.h
@@ -272,14 +272,82 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
 #define  DC_COM_CRC_CONTROL_WAIT (1 << 1)
 #define  DC_COM_CRC_CONTROL_ENABLE (1 << 0)
 #define DC_COM_CRC_CHECKSUM			0x301
-#define DC_COM_PIN_OUTPUT_ENABLE(x) (0x302 + (x))
-#define DC_COM_PIN_OUTPUT_POLARITY(x) (0x306 + (x))
-#define LVS_OUTPUT_POLARITY_LOW (1 << 28)
-#define LHS_OUTPUT_POLARITY_LOW (1 << 30)
-#define DC_COM_PIN_OUTPUT_DATA(x) (0x30a + (x))
-#define DC_COM_PIN_INPUT_ENABLE(x) (0x30e + (x))
-#define DC_COM_PIN_INPUT_DATA(x) (0x312 + (x))
-#define DC_COM_PIN_OUTPUT_SELECT(x) (0x314 + (x))
+
+#define DC_COM_PIN_OUTPUT_ENABLE(x)		(0x302 + (x))
+#define DC_COM_PIN_OUTPUT_POLARITY(x)		(0x306 + (x))
+#define LVS_OUTPUT_POLARITY_LOW			BIT(28)
+#define LHS_OUTPUT_POLARITY_LOW			BIT(30)
+#define DC_COM_PIN_OUTPUT_DATA(x)		(0x30a + (x))
+#define DC_COM_PIN_INPUT_ENABLE(x)		(0x30e + (x))
+#define PIN_REGISTER_INDEX(pin)			((pin) / 16)
+#define PIN_SHIFT(pin)				(((pin) % 16) * 2)
+#define PIN_VALUE_BIT(pin)			BIT(PIN_SHIFT(pin))
+/* Pin unmask is 1 bit above position of the pin in the OUTPUT_DATA register */
+#define PIN_UNMASK_BIT(pin)			BIT(PIN_SHIFT(pin) + 1)
+
+#define DC_COM_PIN_INPUT_DATA(x)		(0x312 + (x))
+
+/*
+ * DC_COM_PIN_OUTPUT_SELECT(x) is a set of 7 registers that allow selecting
+ * one of 7 functions for each pin using 3 bits. Clearing all bits sets
+ * the pin to its primary function, while setting them to 1 configures it
+ * as a GPIO output. Other functions are unique to each pin. For details,
+ * check "23.7.17 DC_COM_PIN_OUTPUT_SELECT0_0" in the Tegra30 TRM.
+ */
+#define DC_COM_PIN_OUTPUT_SELECT(x)		(0x314 + (x))
+#define PIN_OUTPUT_SELECT_MASK(x)		(0x7 << (x))
+#define PIN_OUTPUT_SELECT_PRIM(x)		(0 << (x))
+#define PIN_OUTPUT_SELECT_OUT(x)		(1 << (x))
+#define PIN_OUTPUT_SELECT_F2(x)			(2 << (x))
+#define PIN_OUTPUT_SELECT_F3(x)			(3 << (x))
+#define PIN_OUTPUT_SELECT_F4(x)			(4 << (x))
+#define PIN_OUTPUT_SELECT_F5(x)			(5 << (x))
+#define PIN_OUTPUT_SELECT_F6(x)			(6 << (x))
+#define PIN_OUTPUT_SELECT_F7(x)			(7 << (x))
+
+#define PIN_SELECT_REGISTER_INDEX(pin)		((pin) / 8)
+#define PIN_SELECT_SHIFT(pin)			(((pin) % 8) * 4)
+
+#define PIN_LD0					0
+#define PIN_LD1					1
+#define PIN_LD2					2
+#define PIN_LD3					3
+#define PIN_LD4					4
+#define PIN_LD5					5
+#define PIN_LD6					6
+#define PIN_LD7					7
+#define PIN_LD8					8
+#define PIN_LD9					9
+#define PIN_LD10				10
+#define PIN_LD11				11
+#define PIN_LD12				12
+#define PIN_LD13				13
+#define PIN_LD14				14
+#define PIN_LD15				15
+#define PIN_LD16				16
+#define PIN_LD17				17
+#define PIN_LPW0				24
+#define PIN_LPW1				25
+#define PIN_LPW2				26
+#define PIN_LSC0				28
+#define PIN_LSC1				29
+#define PIN_LVS					30
+#define PIN_LHS					31
+#define PIN_LHP0				32
+#define PIN_LHP1				33
+#define PIN_LHP2				34
+#define PIN_LVP0				36
+#define PIN_LVP1				37
+#define PIN_LM0					40
+#define PIN_LM1					41
+#define PIN_LDI					42
+#define PIN_LPP					43
+#define PIN_LSCK				48
+#define PIN_LSDA				49
+#define PIN_LCSN				50
+#define PIN_LDC					51
+#define PIN_LSPI				52
+#define PIN_LSDI				53
 
 #define DC_COM_PIN_MISC_CONTROL			0x31b
 #define DC_COM_PIN_PM0_CONTROL			0x31c
@@ -303,9 +371,15 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
 #define  UNDERFLOW_REPORT_ENABLE (1 << 0)
 
 #define DC_DISP_DISP_SIGNAL_OPTIONS0		0x400
-#define H_PULSE0_ENABLE (1 <<  8)
-#define H_PULSE1_ENABLE (1 << 10)
-#define H_PULSE2_ENABLE (1 << 12)
+#define H_PULSE0_ENABLE				BIT(8)
+#define H_PULSE1_ENABLE				BIT(10)
+#define H_PULSE2_ENABLE				BIT(12)
+#define V_PULSE0_ENABLE				BIT(16)
+#define V_PULSE1_ENABLE				BIT(18)
+#define V_PULSE2_ENABLE				BIT(19)
+#define V_PULSE3_ENABLE				BIT(20)
+#define M0_ENABLE				BIT(24)
+#define M1_ENABLE				BIT(26)
 
 #define DC_DISP_DISP_SIGNAL_OPTIONS1		0x401
 
@@ -456,6 +530,22 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
 #define DC_DISP_SHIFT_CLOCK_OPTIONS		0x431
 #define  SC1_H_QUALIFIER_NONE	(1 << 16)
 #define  SC0_H_QUALIFIER_NONE	(1 <<  0)
+#define  SC0_H_QUALIFIER(x)			(((x) & 0x7) <<  0)
+#define  SC1_H_QUALIFIER(x)			(((x) & 0x7) << 16)
+#define  SC_H_QUALIFIER_DISABLE			0
+#define  SC_H_QUALIFIER_NONE			1
+#define  SC_H_QUALIFIER_HACTIVE			2
+#define  SC_H_QUALIFIER_EXT_HACTIVE		3
+#define  SC_H_QUALIFIER_HPULSE			4
+#define  SC_H_QUALIFIER_EXT_HPULSE		5
+#define  SC0_V_QUALIFIER(x)			(((x) & 0x7) <<  3)
+#define  SC1_V_QUALIFIER(x)			(((x) & 0x7) <<  19)
+#define  SC_V_QUALIFIER_NONE			0
+#define  SC_V_QUALIFIER_RSVD			1
+#define  SC_V_QUALIFIER_VACTIVE			2
+#define  SC_V_QUALIFIER_EXT_VACTIVE		3
+#define  SC_V_QUALIFIER_VPULSE			4
+#define  SC_V_QUALIFIER_EXT_VPULSE		5
 
 #define DC_DISP_DATA_ENABLE_OPTIONS		0x432
 #define DE_SELECT_ACTIVE_BLANK  (0 << 0)
@@ -493,6 +583,20 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
 #define DC_DISP_CURSOR_POSITION_NS		0x441
 
 #define DC_DISP_INIT_SEQ_CONTROL		0x442
+#define SEND_INIT_SEQUENCE			BIT(0)
+#define INIT_SEQUENCE_MODE_SPI			BIT(1)
+#define INIT_SEQUENCE_MODE_PLCD			0
+#define INIT_SEQ_DC_SIGNAL_SHIFT		4
+#define INIT_SEQ_DC_SIGNAL_MASK			(0x7 << INIT_SEQ_DC_SIGNAL_SHIFT)
+#define NO_DC_SIGNAL				0
+#define DC_SIGNAL_VSYNC				1
+#define DC_SIGNAL_VPULSE0			2
+#define DC_SIGNAL_VPULSE1			3
+#define DC_SIGNAL_VPULSE2			4
+#define DC_SIGNAL_VPULSE3			5
+#define INIT_SEQ_DC_CONTROL_SHIFT		7
+#define FRAME_INIT_SEQ_CYCLES_SHIFT		8
+
 #define DC_DISP_SPI_INIT_SEQ_DATA_A		0x443
 #define DC_DISP_SPI_INIT_SEQ_DATA_B		0x444
 #define DC_DISP_SPI_INIT_SEQ_DATA_C		0x445
-- 
2.53.0

