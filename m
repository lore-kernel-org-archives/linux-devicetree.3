Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916932;
	b=jj2taoTloBYrKhVwNiA0xdn9DkiKm2IYaekRqW1b110NHY90BFYmKBAsO3X/8MMD8Wiv
	 8eeAxYbHd4Z4mRHzBqFMj4/t7p03jHTkTgkFXCCWz8o6OShgl9lmIeK2JXElZX83xZ2HO
	 WWcwPH3WwAVqea6xdgju71HrKjxaLHuilWU/Gbrikq4oJSDSaRjJf3bkxORNs0FtkTIEA
	 pgDu2uwnuEwpfSAzpapA1OQuKtCYLdP0yBQ8V6OyV9odutfg3owjO7rf1bGqiDe1R8kZV
	 P4NwOSugF1MtDXCry1Lgd5sDAhR90jVrcBbIG1xNSvSYZ/iC1LJQiHJrmceXTT28y2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VuuPdnGl0UxmqSbzXoSubxqhA0qs+SioG8naOKnSmIA=;
	b=AaeBCbsw3jnoOPWwsWCOgtco7/YDcjBiLpJCni+CMghlpe/scDet+ex4H9Yfb63/fioJ
	 Cv2MbwbO8Lz2Ij24hcqnGGwnB++cNeJlVXf7zLXt1jhJc4Pnys5MAaMQr0tbeWpAfA305
	 SD/H4CQPgGD2xyaiy0/FCmE4VAsoBFps2zTHb/R+sRLs0XV/HhI4IZh5Wuj9YP15+Xp3J
	 iV5gk9QuN1XtZ7Vq/xsodEf/7pTfTRqWAz88/FFRMk0VVsITkDaQh1OLKtAX+llqejEJ5
	 rWaAhOMal4v1DB/D9k9iYAekUq0+uLfE9SpzJ1VFJL96QN6aeza/JJDNR7SVrqCy5WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=raYgktrY;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0FE606A32C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC0FE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=raYgktrY
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3863db981d4so13184913eec.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916931; x=1796521731; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VuuPdnGl0UxmqSbzXoSubxqhA0qs+SioG8naOKnSmIA=;
        b=raYgktrYKKbTuqMMZBS1w/sOdyRVpfKxNSFZ87cV1W20E+CJFxdpWCZ/GmTVPOXbUo
         Dm8QE8YrZi+F5hucZKphla9ZJHTnFWS4HkVrltRt9+utrzMQIHKW79dXP08gsd5XL/+z
         m2EkzkzmMnF9FntBGdT0gon7zANNp1Npwb9VvNPdsHbIG8sWvLyxRdSacRhtXlY9u7x9
         xyLvJbZ3IWwBMGnBlDMO6wfGgYmqucJ0pCeVCoo1RuFbplvtl+Wd/8o+wrzBlQ1mRfGb
         oJqxBbFJAxQb2InbTdHa/EACPAP2FUmdrz+MthQH+REzi8Pg9nftn64i46wD6CC57VnI
         gAYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916931; x=1796521731;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VuuPdnGl0UxmqSbzXoSubxqhA0qs+SioG8naOKnSmIA=;
        b=Xx/bEDW7h/IYqtub3W1jch4gQiR2tqQXxwLniZCYsFMOT84LpbDN6PnN7zKhTqWOtv
         H8p1Pv4P6loRSM+UiVwYyRHdl6GZvgVy5iWTwJzdmdzMApSEL218yyNW/SmLRjTcfiBO
         iq6JeCbB234CwE6iiiHRYxfFUZ0pDJq2OIITj94IDq+aBv35BeZxSANgTQWNCaffJ1dz
         8s1XXlilTfktsgfY1Q19ghQuC92DVbOm+Q2kx0Cj817zAi+pePPBDIReZAnoBl8CrH1/
         GO0xIOMxH0Tox5GxhHm65YdtfbegKLWvCdiPtRGWlOcTOxdSL4eWsjBfkYbItCDaEUuq
         DGrw==
X-Forwarded-Encrypted: i=1; AL+hErGSQjNllCc80PlTCT7i43kLkXEdofyl/ib0A8zA3Zxuof76+xk3P9xzWDwW3bA8ixDEf3y9WOBLS/Fz@vger.kernel.org
X-Gm-Message-State: APuU4Z9q3MR3IFyVeW1EOXCM9+jq3hYRBu4H3lZWIPXyuPcPwFo7afDP
	RxyMsEN1H8xt3M1qZ21Jq0vTv1qpU8E2cY5Fq8Ym6oiM+59vgwIVu1k3
X-Gm-Gg: AZFdTZcEbPAGFHJqUWXzW3rfQC+AQks2SKMf/ms/vacB47Xv0zSLg644zKwomLgD5KL
	Wwlj8x21PGeGMRG0DiLzzjkgscCKuolYIR/HBR3nI107cXuOYRm5MyS9sxijmGj64fUleTPKMs9
	MfLBZNDrrkQpSpOVVOq9T9YUDMOT+cygYoCrmbzNapBLzUDnz+hlykbRaiRDUE5xqKC0//bsKS0
	26iW89Nj2bMbkZ/oZPLc2Xa7GF2kv4G1RsrCFJtm0Atl2pqhbwJCEi5KiL0eSvBwVezevqQndl1
	O/Z4BB1/9EjLxDMBINAQNzFm2YJf1AH7UgvtIDC0M+Fkmrwm93ZfLo22iZCt7lvnf5qKydcz+Zl
	Twyz8AydxTzqMjz+r0ADATmG8ur9FjvwJGOrTz4o7ye87UgSiyZlP5tPFyi4Yy2X7WXZEi+KTRQ
	hVHW6vwUJ7nrc2wGBPWgwzQ/WbxdM444OCDh2TbYQt+el2UQixbKKqxXBL+GCsuOe99I6EKq84M
	MXEsDqwmlJgSYTa+uDrDVmAi8jGHibjDf4RC3zk6WQm2fehEDViydLAUofBRO1kp7MMnVI/pTRP
	Q3x6KLFgEmGYU/eYYBzm4LW1wek/woTRido574ttUQ==
X-Received: by 2002:a05:7301:6184:20b0:386:b006:c8 with SMTP id 5a478bee46e88-386b0060806mr19889077eec.35.1795916931181;
        Sat, 28 Nov 2026 17:48:51 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:50 -0800 (PST)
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
Subject: [PATCH linux-next 26/33] dt-bindings: clock: mt8173: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:38 +0900
Message-ID: <20261129014745.3375923-27-akkun11.open@gmail.com>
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
- CLK_IMG_NR_CLK
- CLK_MM_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_VENCLT_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8173-clk.h | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/include/dt-bindings/clock/mt8173-clk.h b/include/dt-bindings/clock/mt8173-clk.h
index 89e982f771db..4fd3181122dc 100644
--- a/include/dt-bindings/clock/mt8173-clk.h
+++ b/include/dt-bindings/clock/mt8173-clk.h
@@ -149,7 +149,6 @@
 #define CLK_TOP_DSI1_DIG		139
 #define CLK_TOP_LVDS_PXL		140
 #define CLK_TOP_LVDS_CTS		141
-#define CLK_TOP_NR_CLK			142
 
 /* APMIXED_SYS */
 
@@ -187,7 +186,6 @@
 #define CLK_INFRA_CLK_13M		12
 #define CLK_INFRA_CA53SEL               13
 #define CLK_INFRA_CA72SEL               14
-#define CLK_INFRA_NR_CLK                15
 
 /* PERI_SYS */
 
@@ -230,7 +228,6 @@
 #define CLK_PERI_UART1_SEL		37
 #define CLK_PERI_UART2_SEL		38
 #define CLK_PERI_UART3_SEL		39
-#define CLK_PERI_NR_CLK			40
 
 /* IMG_SYS */
 
@@ -241,7 +238,6 @@
 #define CLK_IMG_SEN_CAM			5
 #define CLK_IMG_CAM_SV			6
 #define CLK_IMG_FD			7
-#define CLK_IMG_NR_CLK			8
 
 /* MFG_SYS */
 
@@ -304,13 +300,11 @@
 #define CLK_MM_SMI_LARB4		50
 #define CLK_MM_HDMI_HDCP		51
 #define CLK_MM_HDMI_HDCP24M		52
-#define CLK_MM_NR_CLK			53
 
 /* VDEC_SYS */
 
 #define CLK_VDEC_CKEN			1
 #define CLK_VDEC_LARB_CKEN		2
-#define CLK_VDEC_NR_CLK			3
 
 /* VENC_SYS */
 
@@ -318,12 +312,10 @@
 #define CLK_VENC_CKE1			2
 #define CLK_VENC_CKE2			3
 #define CLK_VENC_CKE3			4
-#define CLK_VENC_NR_CLK			5
 
 /* VENCLT_SYS */
 
 #define CLK_VENCLT_CKE0			1
 #define CLK_VENCLT_CKE1			2
-#define CLK_VENCLT_NR_CLK		3
 
 #endif /* _DT_BINDINGS_CLK_MT8173_H */
-- 
2.56.0

