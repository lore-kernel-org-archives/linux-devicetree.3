Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916910;
	b=FPcWuGuZ8I2kzrCeGA9wVMBR234vagOOhtP1rCExQtRVXObpYY5tXc3dbFPHYhTovfj4
	 eJ8z7X9W2E9DlKH2C3JTYSROrIW4YqibzncftgmwUw6FfHreJReffz5WxN50EOe2+NVA3
	 fwDqfbF3+tNnxrrdAxigFffYT302rzBilKJFct1bCqZJim4vemtq0OSTJfOKhCojX9HQu
	 hIuk/oBe8Oq61aOE+BKWpgtc/DyBLVrcNOqGzkxfgp9X2mCrIb1yKLL64XfLqKRKzjOUq
	 S7x6fpCOq8XHU21DVmRPghgNqBmY8zxthEqBaNtJ+xAoWwXmRovHGTOpzkklisb8kTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5sNch3Ca1VuSpi19vPNmZ+YS4QK7HNNzDOVsuo9bbF0=;
	b=DYOkyA1qD3fJJY4rqtUcstIZx6fuYN754HeJNH931HbF3QTmlKHMBblsfAsxoiS1vr54
	 ZaYirdWvT01UkoljdjqtZ/rrvx1HQPW/bDvI2Yyrm1VCLi26FSLkYc4/hIEyVUulAs3Fd
	 bsa9Jr5HUhyZqWKx4EwgitsckAYghk7OFVv8+U0G5EccJbpbybGBECQJToKomo3NZkguC
	 0HbxTrNmWj2etvVQQZMc50JlHZY40vp3bTIOBAOE/J/ti+lds9tOFiL1+71ZTAoXMJL99
	 maE/hyBfQIPtngPZoYTZDsNRi7DAxNezCZhxBZPzUx8Gb//3VkkKkWUa+0elrzv4UfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GM/YRUo4";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0F7606A32C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0F7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GM/YRUo4
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386d1859e1cso3492738eec.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916909; x=1796521709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5sNch3Ca1VuSpi19vPNmZ+YS4QK7HNNzDOVsuo9bbF0=;
        b=GM/YRUo4IZIqNNoUOsGoq98aQoGgt+jTb6zP6tVqD+Y86u+Wz5J+pTvl7tqeES+Hk0
         DEMqv4KkipsDVApqGnQGPGRlE4po0H266vWn2bbdpP4d65/Aq5M9WHCqxYIeqzFmDQny
         i2VxF13u9UtwERY3c2/u86Ty8HHfWauBcYjtaHvqbbB0BzRlzfcNF30nigZ6YHUdKpqu
         qLH350gB13dD6DEEU1fgtbgd8EaXA6xd11TCoa9ME11bXyct7Lna+CWstk8G5wPTyh23
         /bV2Wi8aR/zDwUIsqt4UywYFJZdMnt/onM8lTx8vsbfnMD9KN4Uc2h5ivmlmKyVm5iWs
         jPpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916909; x=1796521709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5sNch3Ca1VuSpi19vPNmZ+YS4QK7HNNzDOVsuo9bbF0=;
        b=G2NQxQsin3zlwEIrbV17pmTm0D3mNE8bgnP/Ueni+OZ+MzJff2XVS0Yp8BE8J066of
         zXQLo9PhyFp0YqBUeOnJcpJeF3mxeIR+LNsl1OfFnYKg8MBhmXbzQpG/68TWHmEbSBxC
         u0yy3Km7sg1y5zAAbMPhv44m6S0TbIeOAtmF5S47s+cpxjXvjXKke9uUmXpBNwEqdC3I
         We3AeuJpXajuYOBsW4zWRzPMfo2vt9PCwtpTY1N3plAm7uno8B+8HhWrR5Hk4m+wMAif
         pOzYN29VGZntDFXVfuu3cX2pYQAS8I0GQ4EeHDh+5i/3F3gTTCHBhZcFvuVrk8lML1Im
         OYhw==
X-Forwarded-Encrypted: i=1; AL+hErEOqXlNpizzIJTgdbRPUta3ojwHS9hnuVYArmuOBlSUFPeFvuZo9H3eMbbGTg/HOIQHYRuIYVOMEabT@vger.kernel.org
X-Gm-Message-State: APuU4Z+qeqtYUK6cf3Tgy038YNjYuwA//F2A+wvgtTIrQ4ZCbOU/si/8
	idMzAlHAxUcVmWuJ1MDX3gNDalgcY7Hl9fi9bgebIL8CJt3mXxcN8N4o
X-Gm-Gg: AZFdTZdr5z0rk4wMqNg/44T0CRoTht6Ffx+DDyRYuEefRIfZvve603KSw4yEqIlI2mj
	zz+c4AteDeq3Z88OC6nDWjeXN5yDo0UL801FiTKwEG8bhi3IaycvXU37oBh13NtFSKObuLlYGqn
	ofLchAzxj7Sl+4NmptAY51zakg9x8+aMiNXZ5BE/TmDb5mCpcDzNhknypHev4epHZDrJsWSPqIR
	DYqHy6OZ900XhEi++iY/cL6QzDtMCWbrMjCSf0SYpfHJXQTpmGvr3hhSIVTjmDRkp83HZ9BC7mm
	ATRcw4q3EvMdflRcTDoVwNPOclwIYBpEXns3Or/gA35SPB6LbaMpTC2SaUUm2nereaBk1U/qAV8
	NM5nXWpfHUihJUTEogu5IEGuyiT4QDl9WCa46EGixjIv6Zm5cgRiVmNWWDSkBnE6vn9ayOGp5cb
	QrMVv6sqZIQ4VRTCPBlRx7NEjEaB4NzAGAxGGsnWDsx58zD+2cDomYct1qnACYNI+3PUeExpOFj
	F3H7OabiCmI54Iw/AAVOnPQR5kEMlv6qtdbkr/OWEPmBpq++Bk/J9I7D3nYetP4JYHZv7CfX5wV
	Q6dEVbXalQ6DuCaGpZDr/i01FUAZcEwhC6eyC5ZD5g==
X-Received: by 2002:a05:693c:884d:b0:386:d9ab:5cf4 with SMTP id 5a478bee46e88-386d9ab6c21mr8890374eec.3.1795916909176;
        Sat, 28 Nov 2026 17:48:29 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:28 -0800 (PST)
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
Subject: [PATCH linux-next 18/33] dt-bindings: clock: mt6779: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:30 +0900
Message-ID: <20261129014745.3375923-19-akkun11.open@gmail.com>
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
- CLK_APMIXED_NR_CLK
- CLK_CAM_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_MFGCFG_NR_CLK
- CLK_IMG_NR_CLK
- CLK_IPE_NR_CLK
- CLK_MM_NR_CLK
- CLK_VDEC_GCON_NR_CLK
- CLK_VENC_GCON_NR_CLK
- CLK_AUD_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt6779-clk.h | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/include/dt-bindings/clock/mt6779-clk.h b/include/dt-bindings/clock/mt6779-clk.h
index b083139afbd2..f8a4475fbc1b 100644
--- a/include/dt-bindings/clock/mt6779-clk.h
+++ b/include/dt-bindings/clock/mt6779-clk.h
@@ -160,7 +160,6 @@
 #define CLK_TOP_ADSPPLL_D6		150
 #define CLK_TOP_OSC_D10			151
 #define CLK_TOP_UNIVPLL_D3_D16		152
-#define CLK_TOP_NR_CLK			153
 
 /* APMIXED */
 #define CLK_APMIXED_ARMPLL_LL		1
@@ -187,7 +186,6 @@
 #define CLK_APMIXED_CLKSQ_LVPLL_26M	22
 #define CLK_APMIXED_MIPID0_26M		23
 #define CLK_APMIXED_MIPID1_26M		24
-#define CLK_APMIXED_NR_CLK		25
 
 /* CAMSYS */
 #define CLK_CAM_LARB10			1
@@ -203,7 +201,6 @@
 #define CLK_CAM_CAMSV3			11
 #define CLK_CAM_CCU			12
 #define CLK_CAM_FAKE_ENG		13
-#define CLK_CAM_NR_CLK			14
 
 /* INFRA */
 #define CLK_INFRA_PMIC_TMR		1
@@ -313,11 +310,9 @@
 #define CLK_INFRA_SSUSB_XHCI		105
 #define CLK_INFRA_SPI6			106
 #define CLK_INFRA_SPI7			107
-#define CLK_INFRA_NR_CLK		108
 
 /* MFGCFG */
 #define CLK_MFGCFG_BG3D			1
-#define CLK_MFGCFG_NR_CLK		2
 
 /* IMG */
 #define CLK_IMG_WPE_A			1
@@ -325,7 +320,6 @@
 #define CLK_IMG_DIP			3
 #define CLK_IMG_LARB6			4
 #define CLK_IMG_LARB5			5
-#define CLK_IMG_NR_CLK			6
 
 /* IPE */
 #define CLK_IPE_LARB7			1
@@ -335,7 +329,6 @@
 #define CLK_IPE_FE			5
 #define CLK_IPE_RSC			6
 #define CLK_IPE_DPE			7
-#define CLK_IPE_NR_CLK			8
 
 /* MM_CONFIG */
 #define CLK_MM_SMI_COMMON		1
@@ -388,19 +381,16 @@
 #define CLK_MM_DISP_POSTMASK0		48
 #define CLK_MM_DISP_HRT_BW		49
 #define CLK_MM_DISP_OVL_FBDC		50
-#define CLK_MM_NR_CLK			51
 
 /* VDEC_GCON */
 #define CLK_VDEC_VDEC			1
 #define CLK_VDEC_LARB1			2
-#define CLK_VDEC_GCON_NR_CLK		3
 
 /* VENC_GCON */
 #define CLK_VENC_GCON_LARB		1
 #define CLK_VENC_GCON_VENC		2
 #define CLK_VENC_GCON_JPGENC		3
 #define CLK_VENC_GCON_GALS		4
-#define CLK_VENC_GCON_NR_CLK		5
 
 /* AUD */
 #define CLK_AUD_AFE			1
@@ -431,6 +421,5 @@
 #define CLK_AUD_3RD_DAC_PREDIS		26
 #define CLK_AUD_3RD_DAC_TML		27
 #define CLK_AUD_3RD_DAC_HIRES		28
-#define CLK_AUD_NR_CLK			29
 
 #endif /* _DT_BINDINGS_CLK_MT6779_H */
-- 
2.56.0

