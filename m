Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916938;
	b=zP/84cSJO+9goo59igwIHg3haVPfNGW1Uo5xALiwF/YRK+1JNtRJrdvHhjhgHEpqkIXA
	 dJhhGKIuw8LkdF3jX0DExwPsWLVlvmOQ+ypCpfCCWKwIjOtx9l2CxQTBptrYnUynuXbd9
	 BJfK1wsaT/yVHpihj/xJPWMV9OSovpvX2VgwfAjWwsT2wqp7+ZL/krOB5TFaki/ie85Ur
	 MzEewEh5cPEZs/1A3oAdR7DnTRBt7AZCLc+LNFCj4DfcEd7QGP6ZHvlzCcfyUxkFwnjyT
	 mIonBHv1QfuI2QzkOXYyyaTHbSoJ6o3IldUOKZrRRKmHIW+mGJAvT2NqWTy7ZsOBzqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sNOtzdPKGfmbohlz+ZJXg77FFplqTjzsmG+kFFyDD1c=;
	b=U7HNvCveuHlH7rTfBW9NKwQIfECo8Lp/fF+hZ0MJSGwkoUvqJwbxww171/XQE7LSr6pq
	 3ND3XodAkSkeRn2WYKQ6NwJdNrdxNsBjOcBphbis/20IDxa2tj56Ad19W65GUEAe0aYmD
	 Vp2FblToNHniy6ZJKXUk2cfvJZViQhCGjGT7WZCpqFHaA9afrEPGjhPyORCveU1qQ/wFA
	 vVbdWz348L+mG8zkujLN+5kFrWeh/OiZ8Op6kL0wEo5x8jJQFgbd654aFPNUmx9VOOPdV
	 P5pkrVsITTFJvez1cbDJcjh7SRxcZabIw5oMxBPnMJzSwzyv0hmMv39pu6OcmiDWQBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N10YR+Ei;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEBE606A687
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EEBE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N10YR+Ei
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b59dfe466bso1749219c88.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916937; x=1796521737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNOtzdPKGfmbohlz+ZJXg77FFplqTjzsmG+kFFyDD1c=;
        b=N10YR+EiMu5G3gzAMXYEnZnyp/Boc6HPRibfyWpBe44ySlLpwt6wxFtq0nRL6tbHaf
         tLy85FAVT7au1ztfpWOUE+60wSY/rzFb/gaG5Cdi769jOD3JTyMxwZHJy/duAiN7B2Ph
         lxzwx7CYdHQ4gaIQDysYwlKSSqcvm1AXLd1DTsCXgeIlpsBt77iBGiaqjc+lmdZsP0tU
         otWhXR/trlnziUzoHyD3IwZ08boKFTJrSyWNW7ZVhZebWJfC7GHIv7NJtQUP28kvOnmB
         C4evrGFvXSM98nY17NTBnkCfhaKr1TcV4ZlCb6hyBZpRgkIfS/FnbEWh8yh9mqYElxNt
         enCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916937; x=1796521737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sNOtzdPKGfmbohlz+ZJXg77FFplqTjzsmG+kFFyDD1c=;
        b=AfPbtv8TwNI7dqfYwhk99IYo0o70g5uAwgK9veN99fuMtuLH7Qq31a9b6+GfFKkQcB
         eaaYAFpbJlivyH9m+gTxV3XfCbBMz9FiPuibHq2h+9oXoe+ZXngC6/a3HCZkK7k0RUgp
         2wap4jRD9XnSIys5wptOniK/oadWuGeyBqNekY3oQT5vOEQxiNe+DVIPo4fZ/oHKokmj
         86C9/PMhGz7eL7Am/qi5zKHau9ZmnpTWcchJRbqYEu7jY4VHo28n0t9Mf4tTm5f3h2zl
         KJWaUYUfDJQckg9rc86faWUkuvMsmJKjRuckCMhDf4z8yyliJs601AAjUEl1hOmb5XEA
         zqqQ==
X-Forwarded-Encrypted: i=1; AL+hErGGXZ4l2egf1BJK9ohUBQHMlcAfmRRaEWb1r5frk4gHmBZqqQTPOM8P4kufiSVi6NooFzcHkGUAbCgb@vger.kernel.org
X-Gm-Message-State: APuU4Z8Mp7jVXU7/kkYcCWM4fvCEXxDH2zVoki5d0WGkHleIY0KMAvSL
	JmlPtT0S5ButvbmC3vprgviRlopx7+v1pCMlg0ULNh1EgKmnyz39YfXH1GLY+mFG
X-Gm-Gg: AZFdTZfGOY60gYwf1uNzRcou7sS6BfURSYbMCvv/Upn+PJXxAy6GWY9AXUelXpIky0/
	wCiJ/Emg8IGFl+KxD6V4/sTSM/CRXfTYZpGGENX/ji1Nv2gfc2boS5HElPNACanlbx5Ai5d4gh2
	CTVbG8pbkdlNc7e4Qtijs70XjRDgP5Yy37uamwmcuBsRMX+wCXnWbxi+0FxYTMnmYPBt5cZYh1e
	YSLNq7hJijMWj+iJzwPulpJwOSsBiqKZZv5e4hQNqVbeLpyUAsXzBn/xqv6xu6bYarD4HN/mBUZ
	0+kKvsl9K7HvYY1Zq7/VCEuOsUP/B6xzbzqJ0hdUglGbWexCqYL9b0DwNlPJaLY46LxQXc6gp0y
	G7RmjL6PxLFW0wt93fI3me9r/bLtFwk2225MWPzuaCrFm8o3WTifN2mTsPKU2fVNEDpAln0x1NX
	lRkTh2pZRIGH5CLTEJQsCxN2FjeHkBdxFKKn6AazTxH4ccSzWYGhT4/WcFyfYNf6tIhUJI95dm6
	NYgawqAc+BzNL/h24Gw18ONK4T9DOAmpGFaU6wWxQz5mmHSwW/za51uGFQ670RnNukP7Y1dJGfI
	4a45bSZEknc8J3KTJBxoZ+rPNJEOfEbgb7GlynSK9Q==
X-Received: by 2002:a05:7300:d083:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-3857093f06cmr27703073eec.38.1795916936682;
        Sat, 28 Nov 2026 17:48:56 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:56 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 28/33] dt-bindings: clock: mt8186: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:40 +0900
Message-ID: <20261129014745.3375923-29-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_MCU_NR_CLK
- CLK_TOP_NR_CLK
- CLK_INFRA_AO_NR_CLK
- CLK_IMP_IIC_WRAP_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_WPE_NR_CLK
- CLK_IMG1_NR_CLK
- CLK_IMG2_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_CAM_NR_CLK
- CLK_CAM_RAWA_NR_CLK
- CLK_CAM_RAWB_NR_CLK
- CLK_MDP_NR_CLK
- CLK_IPE_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8186-clk.h | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/include/dt-bindings/clock/mt8186-clk.h b/include/dt-bindings/clock/mt8186-clk.h
index a70bf67af47d..b2f650653d0c 100644
--- a/include/dt-bindings/clock/mt8186-clk.h
+++ b/include/dt-bindings/clock/mt8186-clk.h
@@ -12,7 +12,6 @@
 #define CLK_MCU_ARMPLL_LL_SEL		0
 #define CLK_MCU_ARMPLL_BL_SEL		1
 #define CLK_MCU_ARMPLL_BUS_SEL		2
-#define CLK_MCU_NR_CLK			3
 
 /* TOPCKGEN */
 
@@ -152,7 +151,6 @@
 #define CLK_TOP_APLL12_CK_DIV2		133
 #define CLK_TOP_APLL12_CK_DIV4		134
 #define CLK_TOP_APLL12_CK_DIV_TDMOUT_M	135
-#define CLK_TOP_NR_CLK			136
 
 /* INFRACFG_AO */
 
@@ -257,7 +255,6 @@
 #define CLK_INFRA_AO_FADSP		98
 #define CLK_INFRA_AO_FLASHIF_133M	99
 #define CLK_INFRA_AO_FLASHIF_66M	100
-#define CLK_INFRA_AO_NR_CLK		101
 
 /* APMIXEDSYS */
 
@@ -289,12 +286,10 @@
 #define CLK_IMP_IIC_WRAP_AP_CLOCK_I2C7	7
 #define CLK_IMP_IIC_WRAP_AP_CLOCK_I2C8	8
 #define CLK_IMP_IIC_WRAP_AP_CLOCK_I2C9	9
-#define CLK_IMP_IIC_WRAP_NR_CLK		10
 
 /* MFGCFG */
 
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* MMSYS */
 
@@ -323,7 +318,6 @@
 #define CLK_MM_DISP_DPI			22
 #define CLK_MM_DSI0_DSI_CK_DOMAIN	23
 #define CLK_MM_DISP_26M			24
-#define CLK_MM_NR_CLK			25
 
 /* WPESYS */
 
@@ -331,7 +325,6 @@
 #define CLK_WPE_SMI_LARB8_CK_EN		1
 #define CLK_WPE_SYS_EVENT_TX_CK_EN	2
 #define CLK_WPE_SMI_LARB8_PCLK_EN	3
-#define CLK_WPE_NR_CLK			4
 
 /* IMGSYS1 */
 
@@ -339,7 +332,6 @@
 #define CLK_IMG1_LARB10_IMG1		1
 #define CLK_IMG1_DIP			2
 #define CLK_IMG1_GALS_IMG1		3
-#define CLK_IMG1_NR_CLK			4
 
 /* IMGSYS2 */
 
@@ -349,7 +341,6 @@
 #define CLK_IMG2_WPE			3
 #define CLK_IMG2_MSS			4
 #define CLK_IMG2_GALS_IMG2		5
-#define CLK_IMG2_NR_CLK			6
 
 /* VDECSYS */
 
@@ -361,7 +352,6 @@
 #define CLK_VDEC_CKEN			5
 #define CLK_VDEC_ACTIVE			6
 #define CLK_VDEC_CKEN_ENG		7
-#define CLK_VDEC_NR_CLK			8
 
 /* VENCSYS */
 
@@ -369,7 +359,6 @@
 #define CLK_VENC_CKE1_VENC		1
 #define CLK_VENC_CKE2_JPGENC		2
 #define CLK_VENC_CKE5_GALS		3
-#define CLK_VENC_NR_CLK			4
 
 /* CAMSYS */
 
@@ -388,21 +377,18 @@
 #define CLK_CAM_FAKE_ENG		12
 #define CLK_CAM_CCU_GALS		13
 #define CLK_CAM2MM_GALS			14
-#define CLK_CAM_NR_CLK			15
 
 /* CAMSYS_RAWA */
 
 #define CLK_CAM_RAWA_LARBX_RAWA		0
 #define CLK_CAM_RAWA			1
 #define CLK_CAM_RAWA_CAMTG_RAWA		2
-#define CLK_CAM_RAWA_NR_CLK		3
 
 /* CAMSYS_RAWB */
 
 #define CLK_CAM_RAWB_LARBX_RAWB		0
 #define CLK_CAM_RAWB			1
 #define CLK_CAM_RAWB_CAMTG_RAWB		2
-#define CLK_CAM_RAWB_NR_CLK		3
 
 /* MDPSYS */
 
@@ -428,7 +414,6 @@
 #define CLK_MDP_IMG_DL_RELAY0_ASYNC0	19
 #define CLK_MDP_IMG_DL_RELAY1_ASYNC1	20
 #define CLK_MDP_IMG_DL_RELAY2_ASYNC2	21
-#define CLK_MDP_NR_CLK			22
 
 /* IPESYS */
 
@@ -440,6 +425,5 @@
 #define CLK_IPE_RSC			5
 #define CLK_IPE_DPE			6
 #define CLK_IPE_GALS_IPE		7
-#define CLK_IPE_NR_CLK			8
 
 #endif /* _DT_BINDINGS_CLK_MT8186_H */
-- 
2.56.0

