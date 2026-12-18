Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611153;
	b=Gy5dKUgpY5jbp7l4KPStm/B940gNC2S//POlLD2LNgKN684wWBOm6gMkZ6Juy/r1HobD
	 fQRWNyTXgkfH/94IPDxzPY4b5GnsFIVM8D11lEVecuOGzFXVZKA+sB7v8SSXBoExVqzqK
	 X2UJwe8Le1ACLFM++UU8urjyyQseGImiAox7thhZdKcrTVIMdYv6z1Pz0P9ALOG2gIIdV
	 9QFvW9NWEIF1YK3iUwHx0MISKC+EQPX/k+FJzFnmgKHONwQ1jLamJQnBIyNKZVI7XXRkx
	 cdGbOsyw7XumQE+r5pNnU8rxgaZ3kJ2sLZGz0OYdxMgHO2bN96J5ukE9VXJg/+RX94A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FWtKO98DcX+4NSqMzPxmiVdHSiXq2AsvIN3cIsMpWCY=;
	b=RuktlcOLlZVuChZXknf6KbCMFXIWwLCevODTW+h9dU9EIhS7/5cTtTtl03TzsryzqwPB
	 oGT+dUwKEHFPaHqmkoNXT2F5n/MDqgh0DwdbKuyDDe34dstl7ezOvkiscFcsjoV2e8kF0
	 U65IXReyvuTTK6JB2i6MmcUNWKG6bdprlZ2l593oGeM5v1hvl7XrLDASf/6fWns9qs1xW
	 Yvb4OhEpw+/nciBpKpWnrO/nlZ+y0/SkXP/pH2L7cvX3EzKDjU08gITpRzu9WqxE7675m
	 oFifCcs2DWjPueFT42P4/LJb/5athZuPoExz40W85HtEMkLG52+KKNDaZebeQxX0L0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wv76+Ifk;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9DD606A336
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E9DD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wv76+Ifk
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3bc6a51ef9cso11985251fa.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611149; x=1798215949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FWtKO98DcX+4NSqMzPxmiVdHSiXq2AsvIN3cIsMpWCY=;
        b=wv76+Ifkk385fa4zFsq4SZfoqsTEbhMo55ttuJMUxIskLEljvNN1xeD5YAxtMPvFz6
         qoNZm7w8VjakuR+6zmOVL5LhJMcFhP6Sikk1qSVBQnqUDRBqF2DVSHfv+/4r2/y65I9d
         /jFk1Zrk6dQsLgd+Xarzzu46W6HqigVG3qZXDvtBmzEp6H86zYHEOdI1S6i2P5prG/YT
         wdulhEDcCMzQoedYCZvmgnlP0CPCD8DrLyWeAgPiuBHQXPLHH2VLjiNL1MRwHMT6ClCW
         pVtL8MqFJE4l5IwivsfNXUICOojV7rJ13KxGUP4VIY+CjYNtv1Ue8okpcc1uxyeceDz2
         sWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611149; x=1798215949;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FWtKO98DcX+4NSqMzPxmiVdHSiXq2AsvIN3cIsMpWCY=;
        b=RAz0/clC5z5QTnIVZsxeMJC/d8Ip2ACpuR6uMZdSkwuA+H6ofClsOLllCRa5nnlYGa
         GrMtgV1x3b8Bcmqw2wxYvMrMbC0OrArqJQ42GpPNiM4KIooHuaVUPJXvUcvgPFdQxgsq
         YYoaxps9uVOrD7SFOL2stj0aDygLLCp3KxWOz5zNhvKrTyj2VooUlzbYUSjo8ovaio04
         kYSGzizHpssLElRQQpHHWRV0kq0+msX/GSfJwGZQ+tB6xsmLQYqbn6Elfwqf/u4IbMFL
         qsKZ7ZlISpTPKxbtxGjtjVj41s9CqJlQBJaZ7OPJjTuA+f66zloUATZhKNF2u5iAmOHb
         4kNA==
X-Forwarded-Encrypted: i=1; AL+hErHoxaDJr1fWCj7pI4MiIef1MG82IHWqiH8jgB1b3rdtVAxvw+zQ5lyPz0miWm2mYw2geoebgNG8G0Dy@vger.kernel.org
X-Gm-Message-State: AB4q+uGKH0q6Kz/EWikKFDfmFbMRtwp1jn8YNbn2KuZFMO11oHMPG8x2
	Pe5eoz+HN6qSuwl1/ohOjcM8Ow6jvT78VJ8/FhR/QySZAXCJ5lEZRcvo
X-Gm-Gg: AZFdTZcB3DBrJMNcCw4Rnnyb/20uOjYzP4n/un3+lRCsMbDLiRJIoQZhJYnTVhU1gFU
	0KQbqbgtx6Tttjb2x69ivbozuFghW/8Awc1cjaneja/JfAgmEQI4TWnIVBdBcF9urE2WipQpFAZ
	yRQQk4/ZqqAM34Mb5ICIiJfTEq61FPoBLZardUbzhSvQacD1Jg5xOCgnq/VrYFxvyXGgZJr0nY9
	dakzkLKWjw8lkzA/kn0Wg1ir7tn5vksyLvGLyJU6qEFEyTgAKbdsYHzkZI6l91MrAB7//+hP+Ax
	/Xi3WsmoDTC1qdFWes536FUWfn9hFDHCN9ywKTytfYx5QEl+J8BMcpxW7hi9LJfjb50KTrR4jPi
	OHv5X9wrjQc9z41QxiHqCuIckKLVwOYVoGGnqCFe2dwFwjpFhN2uDqR3lZmH8d+FewOI4bIWoNI
	ycExHYimsiQ5iI4MYX8DaqzAeq5oDC5OnXgLlKHMmYdx7OBlC5D/nzBo6CHzHp8hucr3wTzsip2
	KePN+ZYesLdZKIDdPrjHvcuraS9a4JyB+LsJt28bQtT7pyZB7MnGRS2p2M4xDU2sHwHXLgsiUYt
	DvnaaOf7bXtTQA0KH+uGenOZ/61/sbpj/CHzvfwTwdzKlZsWU8PJ1UKSgzFLeBUQ+Pvy4QY3fTq
	HYahRE8luoDFS2+E3DiKHH9+D9A9VwAk=
X-Received: by 2002:a05:6512:65c4:10b0:5c5:4c68:1372 with SMTP id 2adb3069b0e04-5c55ac81ccfmr1223396e87.8.1797611149367;
        Fri, 18 Dec 2026 08:25:49 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:47 -0800 (PST)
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
Subject: [PATCH v12 06/13] drm/tegra: dc: Add elements required by Tegra MIPI DBI
Date: Fri, 18 Dec 2026 18:25:00 +0200
Message-ID: <20261218162507.144870-7-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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
index 0cb0515968b35..d22d96f316644 100644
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
+ * one of 8 functions for each pin using 3 bits. Clearing all bits sets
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

