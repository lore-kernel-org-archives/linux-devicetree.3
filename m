Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916943;
	b=qx4Sk2YIJDifz2wUGY0VLHboUI2gndDXrZMZkK0fKidGW9YyBkc+fqoBlyVuLpKjfv6s
	 mpzhGNvWv/LoFLmus0DXPx7RBVaXWJz3dwFI1lwZXNQmfV/KhU2LjcwwoYaS4+67DP+U8
	 EZRDYRAcAXyoJ/o8s8eiqx+CFzJhCDmQAJRg+ZvG3HGW39zed/CyEPbq7k9zFRLWEb8si
	 mQ6sepliUb09QnZfVuJlNk+DO2guz84ClcfpcxUvX14MRKdUNe6X/H400TKhOi7kSa8b3
	 zhIJgm7VVClbUxeaWYhqu6kXKE4RBzJ2xHAX8KNxFkcUOAkC5D4klB3q9Xp7NoHyYeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dj5h3Q8hBpf2nU+rqWSn9P/DaX9tdcuLbHKOcPT+VnI=;
	b=ElFM2CUIrc0rLbLLrbSkMZKeK+JWJxIPqlyM/fN6m+pLCvdhmBTnt2FJI5ZvEDe3mfkP
	 /rqM3Xw6fnlpx/M25Otx40vDdPSrhDdQUfZ0PT1e973U2dwkehgfp/eUmXd8HNLFwyPEp
	 EQQyokUoYPWHtprEKRf5Ifpd+5AkffTyucUqGAxfu1sJ9qO92MdLR3K4srWHFRFIqxc7Y
	 cHvdEiM/02MXrkE2ivgDB/JQrk7B0T/1msZeoeaFjwjMGESN/zgwiIhUbE0xfruWbw/pu
	 tHFzoAhGxQZEvN8TLSkhgq5pDh1xkST2uMxtfGCmqyne07xkcEbSo5ntSlHMumGzLog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K/RZXkbj";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9C5606A696
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D9C5606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/RZXkbj
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so15238501c88.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:49:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916942; x=1796521742; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dj5h3Q8hBpf2nU+rqWSn9P/DaX9tdcuLbHKOcPT+VnI=;
        b=K/RZXkbjYDWIkyavt2UKoJa79bR0HLXOi7RjZo7PFTnf2XwCNUlmcjaNaOuZXm9u3X
         Z+Vl77c5mXYvBMDfKdKQbr8T75KTx1ZFUUmaXpX5XJjIoAXsSGS6i0ATGCniOWsycygf
         8QeVT2lNk7neuVDcYrOXezI1ib8f1hopNDVBHVnE/vFnfgm8ksl6/8Wdeu6mYB/cgxqe
         8Emx9AWHJjL5qObSlpao+cjcYhwQZ526hxMpUUg3R8nWCzK9IR+OGSVmfKGgksD+CRhr
         DC7IqrsZZkIKC8nZ+Gv5ED4pXQ0P/kXrQaKTF3CoO2nWe6aAW/m/nxdia7cY7jQ32mKf
         0k7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916942; x=1796521742;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dj5h3Q8hBpf2nU+rqWSn9P/DaX9tdcuLbHKOcPT+VnI=;
        b=Ox99N6XfSSfW3bGhNJJETh28fp52+7tYtoxAoo9HqcHaiToJh/TFYTmnfiqjoTk0k4
         vIqvDFKFE0pjdRmVk95/OFv63WiAp9FTCJz2EFW5lkt46W9zwyFO5B7hIcGqxZvTisBB
         lP0pBaFhc3xlIsImvy/WfvUcDg1hsrxrAKXhK48OOQGP5rdPS/HaIQd+I755yHTT9BEp
         DLI6Ih9DI4X3hlG4YR9+655AYnAoVUWOGsuWXAHw/CK17jXoIV+9C7VSJxPC8FckVhnh
         B5WMNCOa2Ui8ZqlJnPb10e3Lx2q/TrdSNxeiONIBH8ukCzeOXcux/Ozn2WhT64zPBHBh
         ow6g==
X-Forwarded-Encrypted: i=1; AL+hErFh/e4tQ2QIo9JxsJ7XlusBw6hZDrjXFt0EgchKlWgrFtDvtMc9incO0H66bt62m6SZkAg2yV5/cqM8@vger.kernel.org
X-Gm-Message-State: APuU4Z9N5X+CNvuvWCC/UUMpGiWY9rFp9D3lHqMhRRgRR8ct9YxULa90
	zyd07lgoXNSv1ZR/HnJtMlpF73JoB+aTGAa3RCIvntVbOy6+G90VYGDb
X-Gm-Gg: AZFdTZcva4IlK+Tj+U5aQP6oxmIxpd6yTbXHAqEm60Jv8xgfUCTDdRL9JCcsGMrDY5L
	4s/oTDRbe2n7zPkDs/wSOdfr10krjMAp9xVPRd4A4dMrzv6Wm3ScEF5S4/bYhHdFowiSyWIvu2U
	83wqM4uBqoN9/ow49WaJWHSgQpo3cda61O2EvQ53OYLmjhZ2urHZ72NFryEk0Zi/MOFcFftx0CY
	Mso3OdxghEbPhwIAcXR4dvt5x936HEVdOXu33z5vo5JOp1PqJWn1McySz9UNgG2crJbSyP62++Z
	UTdQtcSuYeXTNkVGhxIAbvpOB1hO0J8uqvxPEVWn/g8IP6aqJHHTl60IZ6DbH2qQXsHObb+Qn6c
	72y2GRTt7Q6pLZfFZWozM6xXI+W4xNNJhFEQdXwgxrQCdkCQPaX2o/wp2+egSjyI6adDVfnEA0b
	W5W7CZfvuFh+q8Oefv0omQ0r2GgWiEDh+Vy+ZTrXbQp4FqP8NOMsU5fd8EZOSAXckaSQV3NbD04
	ZgCcYqgndUPIlGp38dbL6VLfBnf8rUunhymHEhiuOETWlrxFElLlL6xjaA2Yw8tZc8iumWDxNnP
	tiH/+q1BVmiD8A+eopgJgbY73JJ4cZN0El1vT+BSvw==
X-Received: by 2002:a05:7300:89:b0:386:c880:19b1 with SMTP id 5a478bee46e88-386c880248emr14240710eec.10.1795916942208;
        Sat, 28 Nov 2026 17:49:02 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:49:02 -0800 (PST)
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
Subject: [PATCH linux-next 30/33] dt-bindings: clock: mt8192: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:42 +0900
Message-ID: <20261129014745.3375923-31-akkun11.open@gmail.com>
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
- CLK_TOP_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_SCP_ADSP_NR_CLK
- CLK_IMP_IIC_WRAP_C_NR_CLK
- CLK_AUD_NR_CLK
- CLK_IMP_IIC_WRAP_E_NR_CLK
- CLK_IMP_IIC_WRAP_S_NR_CLK
- CLK_IMP_IIC_WRAP_WS_NR_CLK
- CLK_IMP_IIC_WRAP_W_NR_CLK
- CLK_IMP_IIC_WRAP_N_NR_CLK
- CLK_MSDC_TOP_NR_CLK
- CLK_MSDC_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_IMG2_NR_CLK
- CLK_VDEC_SOC_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_CAM_NR_CLK
- CLK_CAM_RAWA_NR_CLK
- CLK_CAM_RAWB_NR_CLK
- CLK_CAM_RAWC_NR_CLK
- CLK_IPE_NR_CLK
- CLK_MDP_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8192-clk.h | 26 --------------------------
 1 file changed, 26 deletions(-)

diff --git a/include/dt-bindings/clock/mt8192-clk.h b/include/dt-bindings/clock/mt8192-clk.h
index 5ab68f15a256..e9d4711f37c7 100644
--- a/include/dt-bindings/clock/mt8192-clk.h
+++ b/include/dt-bindings/clock/mt8192-clk.h
@@ -164,7 +164,6 @@
 #define CLK_TOP_APLL12_DIV9		152
 #define CLK_TOP_SSUSB_TOP_REF		153
 #define CLK_TOP_SSUSB_PHY_REF		154
-#define CLK_TOP_NR_CLK			155
 
 /* INFRACFG */
 
@@ -289,12 +288,10 @@
 #define CLK_INFRA_FLASHIF_PERI_26M	118
 #define CLK_INFRA_FLASHIF_SFLASH	119
 #define CLK_INFRA_AP_DMA		120
-#define CLK_INFRA_NR_CLK		121
 
 /* PERICFG */
 
 #define CLK_PERI_PERIAXI		0
-#define CLK_PERI_NR_CLK			1
 
 /* APMIXEDSYS */
 
@@ -314,7 +311,6 @@
 /* SCP_ADSP */
 
 #define CLK_SCP_ADSP_AUDIODSP		0
-#define CLK_SCP_ADSP_NR_CLK		1
 
 /* IMP_IIC_WRAP_C */
 
@@ -322,7 +318,6 @@
 #define CLK_IMP_IIC_WRAP_C_I2C11	1
 #define CLK_IMP_IIC_WRAP_C_I2C12	2
 #define CLK_IMP_IIC_WRAP_C_I2C13	3
-#define CLK_IMP_IIC_WRAP_C_NR_CLK	4
 
 /* AUDSYS */
 
@@ -358,37 +353,31 @@
 #define CLK_AUD_I2S7_B			29
 #define CLK_AUD_I2S8_B			30
 #define CLK_AUD_I2S9_B			31
-#define CLK_AUD_NR_CLK			32
 
 /* IMP_IIC_WRAP_E */
 
 #define CLK_IMP_IIC_WRAP_E_I2C3		0
-#define CLK_IMP_IIC_WRAP_E_NR_CLK	1
 
 /* IMP_IIC_WRAP_S */
 
 #define CLK_IMP_IIC_WRAP_S_I2C7		0
 #define CLK_IMP_IIC_WRAP_S_I2C8		1
 #define CLK_IMP_IIC_WRAP_S_I2C9		2
-#define CLK_IMP_IIC_WRAP_S_NR_CLK	3
 
 /* IMP_IIC_WRAP_WS */
 
 #define CLK_IMP_IIC_WRAP_WS_I2C1	0
 #define CLK_IMP_IIC_WRAP_WS_I2C2	1
 #define CLK_IMP_IIC_WRAP_WS_I2C4	2
-#define CLK_IMP_IIC_WRAP_WS_NR_CLK	3
 
 /* IMP_IIC_WRAP_W */
 
 #define CLK_IMP_IIC_WRAP_W_I2C5		0
-#define CLK_IMP_IIC_WRAP_W_NR_CLK	1
 
 /* IMP_IIC_WRAP_N */
 
 #define CLK_IMP_IIC_WRAP_N_I2C0		0
 #define CLK_IMP_IIC_WRAP_N_I2C6		1
-#define CLK_IMP_IIC_WRAP_N_NR_CLK	2
 
 /* MSDC_TOP */
 
@@ -407,17 +396,14 @@
 #define CLK_MSDC_TOP_MEM_OFF_DLY_26M	12
 #define CLK_MSDC_TOP_32K		13
 #define CLK_MSDC_TOP_AHB2AXI_BRG_AXI	14
-#define CLK_MSDC_TOP_NR_CLK		15
 
 /* MSDC */
 
 #define CLK_MSDC_AXI_WRAP		0
-#define CLK_MSDC_NR_CLK			1
 
 /* MFGCFG */
 
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* MMSYS */
 
@@ -457,7 +443,6 @@
 #define CLK_MM_DPI_DPI0			33
 #define CLK_MM_26MHZ			34
 #define CLK_MM_32KHZ			35
-#define CLK_MM_NR_CLK			36
 
 /* IMGSYS */
 
@@ -465,7 +450,6 @@
 #define CLK_IMG_LARB10			1
 #define CLK_IMG_DIP			2
 #define CLK_IMG_GALS			3
-#define CLK_IMG_NR_CLK			4
 
 /* IMGSYS2 */
 
@@ -475,7 +459,6 @@
 #define CLK_IMG2_WPE			3
 #define CLK_IMG2_MSS			4
 #define CLK_IMG2_GALS			5
-#define CLK_IMG2_NR_CLK			6
 
 /* VDECSYS_SOC */
 
@@ -484,7 +467,6 @@
 #define CLK_VDEC_SOC_LAT_ACTIVE		2
 #define CLK_VDEC_SOC_VDEC		3
 #define CLK_VDEC_SOC_VDEC_ACTIVE	4
-#define CLK_VDEC_SOC_NR_CLK		5
 
 /* VDECSYS */
 
@@ -493,7 +475,6 @@
 #define CLK_VDEC_LAT_ACTIVE		2
 #define CLK_VDEC_VDEC			3
 #define CLK_VDEC_ACTIVE			4
-#define CLK_VDEC_NR_CLK			5
 
 /* VENCSYS */
 
@@ -501,7 +482,6 @@
 #define CLK_VENC_SET1_VENC		1
 #define CLK_VENC_SET2_JPGENC		2
 #define CLK_VENC_SET5_GALS		3
-#define CLK_VENC_NR_CLK			4
 
 /* CAMSYS */
 
@@ -521,28 +501,24 @@
 #define CLK_CAM_FAKE_ENG		13
 #define CLK_CAM_CCU_GALS		14
 #define CLK_CAM_CAM2MM_GALS		15
-#define CLK_CAM_NR_CLK			16
 
 /* CAMSYS_RAWA */
 
 #define CLK_CAM_RAWA_LARBX		0
 #define CLK_CAM_RAWA_CAM		1
 #define CLK_CAM_RAWA_CAMTG		2
-#define CLK_CAM_RAWA_NR_CLK		3
 
 /* CAMSYS_RAWB */
 
 #define CLK_CAM_RAWB_LARBX		0
 #define CLK_CAM_RAWB_CAM		1
 #define CLK_CAM_RAWB_CAMTG		2
-#define CLK_CAM_RAWB_NR_CLK		3
 
 /* CAMSYS_RAWC */
 
 #define CLK_CAM_RAWC_LARBX		0
 #define CLK_CAM_RAWC_CAM		1
 #define CLK_CAM_RAWC_CAMTG		2
-#define CLK_CAM_RAWC_NR_CLK		3
 
 /* IPESYS */
 
@@ -554,7 +530,6 @@
 #define CLK_IPE_RSC			5
 #define CLK_IPE_DPE			6
 #define CLK_IPE_GALS			7
-#define CLK_IPE_NR_CLK			8
 
 /* MDPSYS */
 
@@ -580,6 +555,5 @@
 #define CLK_MDP_COLOR1			19
 #define CLK_MDP_IMG_DL_RELAY0_ASYNC0	20
 #define CLK_MDP_IMG_DL_RELAY1_ASYNC1	21
-#define CLK_MDP_NR_CLK			22
 
 #endif /* _DT_BINDINGS_CLK_MT8192_H */
-- 
2.56.0

