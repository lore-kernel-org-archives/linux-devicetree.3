Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436233;
	b=OX2dRpfNyDS9BcRI6BV7ughZLWsbtgowLfSpzYXsqm5FfsPgB/7PN0nToG/X4gpS7NQD
	 jc9daPVgOwrYqbMWRFi/cEtPCkOYJFgCVLXsOO/MGJotS6BdT1/0Lz7e69PvzDFiZ3+Ga
	 3yABwfFWCvoicbRQmc8jFHc5YChihmmzPV4lgSpY0Eb9wLow8RwAgJEsyJJkOV85XpeNJ
	 hK0M3HByX8Ib6UeIJWtNXhl1eqltk0F5szqYKTriMsiwzkwrAOpNb204Lfp4gf518xSh8
	 otP4v/VfMdR2oKEK3MrQTKcGnMiaQ4K7OgwXVBW9YEGQezh/4Fiv3ZsXChrU7Vd6+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lZX3r6+hmtPFpINx9oLW1Z37225DYJizb44AIF5vo+A=;
	b=NUBkkECdSHb9AwagAriKBzip5A2czxC2ri8zSUetzHAPg6ba5YU2Wf2+kQQMaUqGacIA
	 DtPk8A420dnx5y5QvDbzTX894iK3Qcjkg3Pvk7E8bdW1S5WaAD8oOUyHgL5Lf6qoT7+qB
	 8fg0EnTe8bsX1IK3A+02Wl3f4buasOOlCz5C/cpjORu2pd3JrlscO4FEcWtopO5+gjFI3
	 lM4kpEWFXlMrg0fPA1xeWO1HG2Oq3TzL4oDMnt0eBfr5Rh73xlCDvL/XuvqT1NpUe5eRJ
	 6XAj9RcTjkPqqCCIiU6uwwJVODZdWdpLvl1/+B1iB47DH/WXZ4nrWvET8pmg9HqM8hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xcmzb2Zw;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3668606A6A0
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3668606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xcmzb2Zw
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso1541021e87.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436231; x=1798041031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lZX3r6+hmtPFpINx9oLW1Z37225DYJizb44AIF5vo+A=;
        b=Xcmzb2Zw56eIc5qeNO8jVZ58v1MsfyF4gn4M86F1Jusl5BPH0JkOoeIIuy1x1oMYu5
         9C8oyebXIrec1pDVuZTm+LjqG4daMyjIbtR4ykK//lp9PqLdtW+s5Z3TIoPu6V4QIsId
         QFc+Ly1OQbyeaTa1eXANv1iewwR451+oXPWSsKGdtio/ETcPwJ8XDWu6vEAz53T6EiNT
         Zs+Ismc4K9ztQ9HKYov+wvkQwNmm3NKL72J5kCZSnmM3h9CeGyqKOJ9xN7/Poi2m2J6F
         OfVkxwHEfvDzD0ps6GSsQJ5aa3bP60GW5oddgWFTF1k3YoQgzYtYDHY5NdF1ybb2HAY4
         xuGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436231; x=1798041031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lZX3r6+hmtPFpINx9oLW1Z37225DYJizb44AIF5vo+A=;
        b=DTpTUIN1m9aAWuR/ZCAIxeGNJ3EzBys7ZNz5XWI7ZQtzm7Wf+gjTctbTx0JHCPd/MK
         bOK480V/yxnbjudNQ92xUA1+O42Ydfq4ZDQgfGUQwxfHf3lgSd7puPK6hKZP/XYXGLGZ
         1hlUtNvRA0p2n/2OcdPuQCQ6fSE/ge50r+z+kh5+Z6tGBQBy9G7NuhxztE4nA1L/ziac
         Tlbv+PzKEikm8zmburQVvms31lyvdjqruVUxs+gOyeBrrY8CdXaxcEpJgAZS3mnMvUec
         TKzdbiKrpP5fltrCnL2TYX7Knw8ZDbSnZfknvbav0GgxvaOR+1JR9wOwk0aHN/F9PjTO
         syJA==
X-Forwarded-Encrypted: i=1; AL+hErGKHPj5dTAw2Zt0G7re0AJ+umjfrX1BDkHgSb+zdHmfEOdNp+2S/vydeVkZapotL0rMXfY6fgVtGyYM@vger.kernel.org
X-Gm-Message-State: AB4q+uGrVZsT0CvDrr3fnD6rK7X6zgjOuS0cB9sGJ96y3HfdeCVPVqXb
	DuVNi7Gxly+JMSwlXqoWqO2StUoaduYshtrhSu34KF0ywGAGMzqZWI9v
X-Gm-Gg: AZFdTZdjmQtoHdaipVWGqVWZBI2Nm/G4aHar1cAjfaRzmXfqJfNqPzc9h1XuqZSJLsP
	PSrcO3XGbKzDjbtSm2s8F0X03nvFfQ1tyDOXV06K1SMGbjuOJmVsj5jW423esGnONHxKGDKCf5I
	KCbLjA8woCsOOGdqG75x9jNK8HCPk/bjo0Y7KLRHqVW1vItJo4o3iL/8L8oUefDSsQ/E+2nnPHm
	zHudDjnZ3Hcb4UdmlWFQyXv2ypH9DyNa0HA16zNKUbq92fQnqbH0T0xiI7Fct0YIS/NBoPQd6B2
	PlkG91AvV3f5bQ3oLhe7RNZLiay+zJ80ZRPUTy5B/7qbqTC8H2ZqIX0bhDkCquNw/yQTW5fg7qX
	rsh3iyH7+wGBLLiqAOvmTvK3Pc2CAkGmaR266uBpT2IXGsO5rj3J2Y2GMi1eEBgDNNwG8TXzSpK
	+RWulI8sq9raZ/+bkZnBw88ITARA0tP4JNv41OcbJsBpAFyjoIgOTNTuReXOXlQoXLlKQK2XF1V
	2ANUWaZzjQSwk//CjvUvWbGwriC2PvgtBp00PWewXK0FQ/gX7XlMesrPPFmKMexFoqgho69YsRw
	YnfzNoLsDChbDkIqKmR5tpBFtaP10/yCt1Z0LrAOGwXnoNeo5mL2PfwMFUjXZPOHwC4UniWiWE7
	45olGQ2vOUMnzwBoS2kfoQN2qDZuPKGWCXKUjC3i9Yb0XpYdC1AlN
X-Received: by 2002:a05:6512:3b8e:b0:5c1:4cd4:8bcf with SMTP id 2adb3069b0e04-5c54dd2c624mr941671e87.45.1797436231044;
        Wed, 16 Dec 2026 07:50:31 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:29 -0800 (PST)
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
Subject: [PATCH v11 06/13] drm/tegra: dc: Add elements required by Tegra MIPI DBI
Date: Wed, 16 Dec 2026 17:49:49 +0200
Message-ID: <20261216154956.405944-7-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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

