Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916935;
	b=d5l3TVdceXQUQClUDFW3dBr1ScC7xXHT3Z7iK+p+50npPsw5fXnYGQq6L157Buf4moYL
	 cBRla1lT2Pk+ODjOUBrGS7l01JUUBlZJxxGqT/ZdxicGFj4NV8sZ/MV+sH41o+aOkPjSw
	 3G59/CIH6iUhdvvRHusZ23eZ0IzmCjh3Yt8wORAWYpJbXOiIPbgKiLz1NBdbo8uHTH7j9
	 3sqrYd8QmabQFe/gX+z++GIRH+joe14sdwXXpv5iaVxA6g4XY3mKa4NlISwH+5mdxSORD
	 pk52ORl5J6GJY0ceYxrwCzUhw4MycS3auAHoF0aN/Kk4VwDQnV6cNi9QlLbeJTQs9BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5fWL/ACWqvr5wSGbdy243Dt2YOLge26yNpYCtfNjmXg=;
	b=p2wPTgX5z++UwqnFqO/gxQykiAGGeaTD7bBQsYDWvWJ+I7gOvKmZ9iDw8NCIuIveFSRG
	 gI6fSpiPSAt6iTlUiQMkPSIDiffee11jCf2lBOJJHC+QIUfS3IvKj8WbxMBj7jiMA1Kc7
	 NSIGv5ppI5lvngshG5K7UM5mQE/iLm94G6N19gs8FEhCf8KJDYt3j1/KKR1KpkJeLpcGF
	 N62p2HS9Z2Z4FvSZwNh3JX4lqkRTWonYmPfQgKlEQnDVsYhwMflaac37LhEo9NOhYoe8O
	 8BDM5t+lYnJEmFtSlDfBCVuDaoXBR6R9P0qKEt4Uh4u8mgzIV34Z8jdU/4i14x++DSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MiVPPIfz;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9DE8606A69A
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9DE8606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MiVPPIfz
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2af4c8d00so11465250c88.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916934; x=1796521734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5fWL/ACWqvr5wSGbdy243Dt2YOLge26yNpYCtfNjmXg=;
        b=MiVPPIfzXm7Rml2y4q7AhS/QsVdxqtxbm7a1RHhjoxxf8VsFgNQae4RYoYJ3fEu69B
         giU3O/HhfCvwj8HLIavEafgPcPpU5C4ha5f3ifYa3f7vHrvWo2qLCPKnYXZ59n2whC8d
         0olcxoZS65cx5e/X+p4/f3FfecHwbkWqCjRBbIVw9DoYDOtBoBICm5NwKKMxH1s1mzJn
         L7SgRh7jYmaylnnL6CjJLyCUnjY6ODsw40tFuE0OdSTvwqUELgd3U3WxW3YgJ/5tEFu0
         z3FXrYwp/4Wf5aVKM0ftOOM98Qe/s/Xn68Y/g99GxfRttH/luP6iiS15FIEjIZ8sKBU+
         A8jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916934; x=1796521734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5fWL/ACWqvr5wSGbdy243Dt2YOLge26yNpYCtfNjmXg=;
        b=jnmGvPzWiC2bQGOLeQFJ/dboALzdUptcbuPTRu7Y32K99bpCqsVaq6LjLgO3XTokUU
         hzkbBPzwQkdsWzoZUrhS5QxboK40RTPYQFQ3IgQWYuMq7wz2VDx+EoaduHRwFMQOFpAD
         bcEiVnRlddReeT64a3ra4wT4pFV4MfWSO5PY8HgLp25dciZfGMoQXNW8zu/EppzRxcdH
         Hqg5GHxGDgHIhcLWhfG4/JSfTSjQrcUp+LoC4OAiPhNmL6nOwX58TJB702PA6+YV1QEw
         7mKzgZjmD3Im1iPyBTi14SvicOqb6TVE9wjgDPa/IyW8bA+LN72EZgCnT/JQVpbrNHI9
         Ad6Q==
X-Forwarded-Encrypted: i=1; AL+hErHcwLFKWL41iEifyoZ72fmvrSGA1hIevhtu/mx4Q2VWu/p9eyBif+0A/4Adp4rLZVpuLNQ8q8XbR8+u@vger.kernel.org
X-Gm-Message-State: APuU4Z+KnFFIOiJTK+1dwYvgpZLfLwuyt3DdVS8zQxJaOkXXFts7PkX/
	t3DJQ7Y0Sw+NVmX3m7jBiiOwgH0fAMgfyLSV5d6Dv8qgzICZ313dESsq
X-Gm-Gg: AZFdTZektz5EbUf1yFv/Jie9D2rKRNci/ZQH7rCjN46c27OeT0Xfi7aQUA29YPOzlAd
	yYLzU34OVJOdA2XJWXZ/4T9KjpwWzD9Mvno0mdLQxUPg+V0l8Q6FhvtRK/o4UfNpul/ApkbEioY
	7zMkaO/fG9+cnkPv97wfSZbGBCiq3abAoZlcg4GVH5DW1O/Ck2w3MIz8X42uVf8N0PvdM7eCqsH
	5fDWNRZ75VIneMlwxTRUUT0yNT9jfJXaHVtt8f0w/8CLuj69wntJOk+umCnMhYXzmp2ACtfdnY+
	24eoKS0TX0yH3xITx/N4S4b4HEl0xdNf+7VkGTVgMxiXKkHXETZhTuiynZLmFvgH8TcHUfGJHGj
	pAhSV/u/x7Y4LSMCj7zSgm0RJG0CBLhatn0GYbKYJuPJYo2eIB5Ko1wbXSfEnD8DoBcWH0pIxP9
	Ijkhqz2mBasuT1ol3F6T+SMofKN2ajopHDsJGlKoOe8Rmb64Y9JIjY7wktpaqyUq6c1S1ysY9kt
	nqZo32otTTXUl2V72Ke4o4JX6bCDSTF5DPfxJSeetm62htAEIKRUWHslHzM8ClavB6jEHR0/XLR
	qgTMR+wJHeqaziIyNG0Rnh+9bAvyzP9hsIJjNXQ0AwpJ/6AKx1bf2AkpvIoy8hI=
X-Received: by 2002:a05:7022:287:20b0:1a1:47b2:5512 with SMTP id a92af1059eb24-1b5568d3d0cmr28590308c88.26.1795916933933;
        Sat, 28 Nov 2026 17:48:53 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:53 -0800 (PST)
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
Subject: [PATCH linux-next 27/33] dt-bindings: clock: mt8183: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:39 +0900
Message-ID: <20261129014745.3375923-28-akkun11.open@gmail.com>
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
- CLK_APMIXED_NR_CLK
- CLK_TOP_NR_CLK
- CLK_CAM_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_MFG_NR_CLK
- CLK_IMG_NR_CLK
- CLK_MM_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_AUDIO_NR_CLK
- CLK_IPU_CONN_NR_CLK
- CLK_IPU_ADL_NR_CLK
- CLK_IPU_CORE0_NR_CLK
- CLK_IPU_CORE1_NR_CLK
- CLK_MCU_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8183-clk.h | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/include/dt-bindings/clock/mt8183-clk.h b/include/dt-bindings/clock/mt8183-clk.h
index a7b470b0ec8a..e5813611bc12 100644
--- a/include/dt-bindings/clock/mt8183-clk.h
+++ b/include/dt-bindings/clock/mt8183-clk.h
@@ -30,7 +30,6 @@
 #define CLK_APMIXED_CLKSQ_LVPLL_26M	19
 #define CLK_APMIXED_MIPID0_26M		20
 #define CLK_APMIXED_MIPID1_26M		21
-#define CLK_APMIXED_NR_CLK		22
 
 /* TOPCKGEN */
 #define CLK_TOP_MUX_AXI			0
@@ -165,7 +164,6 @@
 #define CLK_TOP_ARMPLL_DIV_PLL1		129
 #define CLK_TOP_ARMPLL_DIV_PLL2		130
 #define CLK_TOP_UNIVPLL_D3_D16		131
-#define CLK_TOP_NR_CLK			132
 
 /* CAMSYS */
 #define CLK_CAM_LARB6			0
@@ -178,7 +176,6 @@
 #define CLK_CAM_CAMSV2			7
 #define CLK_CAM_CCU			8
 #define CLK_CAM_LARB3			9
-#define CLK_CAM_NR_CLK			10
 
 /* INFRACFG_AO */
 #define CLK_INFRA_PMIC_TMR		0
@@ -282,15 +279,12 @@
 #define CLK_INFRA_I2C7			98
 #define CLK_INFRA_I2C8			99
 #define CLK_INFRA_FBIST2FPC		100
-#define CLK_INFRA_NR_CLK		101
 
 /* PERICFG */
 #define CLK_PERI_AXI			0
-#define CLK_PERI_NR_CLK			1
 
 /* MFGCFG */
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* IMG */
 #define CLK_IMG_OWE			0
@@ -303,7 +297,6 @@
 #define CLK_IMG_DIP			7
 #define CLK_IMG_LARB2			8
 #define CLK_IMG_LARB5			9
-#define CLK_IMG_NR_CLK			10
 
 /* MMSYS_CONFIG */
 #define CLK_MM_SMI_COMMON		0
@@ -352,18 +345,15 @@
 #define CLK_MM_MDP_CCORR		43
 #define CLK_MM_DBI_MM			44
 #define CLK_MM_DBI_IF			45
-#define CLK_MM_NR_CLK			46
 
 /* VDEC_GCON */
 #define CLK_VDEC_VDEC			0
 #define CLK_VDEC_LARB1			1
-#define CLK_VDEC_NR_CLK			2
 
 /* VENC_GCON */
 #define CLK_VENC_LARB			0
 #define CLK_VENC_VENC			1
 #define CLK_VENC_JPGENC			2
-#define CLK_VENC_NR_CLK			3
 
 /* AUDIO */
 #define CLK_AUDIO_TML			0
@@ -381,7 +371,6 @@
 #define CLK_AUDIO_I2S1			12
 #define CLK_AUDIO_PDN_ADDA6_ADC		13
 #define CLK_AUDIO_TDM			14
-#define CLK_AUDIO_NR_CLK		15
 
 /* IPU_CONN */
 #define CLK_IPU_CONN_IPU		0
@@ -399,28 +388,23 @@
 #define CLK_IPU_CONN_CAB3TO3		12
 #define CLK_IPU_CONN_CAB2TO1		13
 #define CLK_IPU_CONN_CAB3TO1_SLICE	14
-#define CLK_IPU_CONN_NR_CLK		15
 
 /* IPU_ADL */
 #define CLK_IPU_ADL_CABGEN		0
-#define CLK_IPU_ADL_NR_CLK		1
 
 /* IPU_CORE0 */
 #define CLK_IPU_CORE0_JTAG		0
 #define CLK_IPU_CORE0_AXI		1
 #define CLK_IPU_CORE0_IPU		2
-#define CLK_IPU_CORE0_NR_CLK		3
 
 /* IPU_CORE1 */
 #define CLK_IPU_CORE1_JTAG		0
 #define CLK_IPU_CORE1_AXI		1
 #define CLK_IPU_CORE1_IPU		2
-#define CLK_IPU_CORE1_NR_CLK		3
 
 /* MCUCFG */
 #define CLK_MCU_MP0_SEL			0
 #define CLK_MCU_MP2_SEL			1
 #define CLK_MCU_BUS_SEL			2
-#define CLK_MCU_NR_CLK			3
 
 #endif /* _DT_BINDINGS_CLK_MT8183_H */
-- 
2.56.0

