Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916907;
	b=VvHF2Yo6Xp2T4Fwf1y29DX1CIta0GMlXMFGrO/gK+CDSCf3/+usHdIp5UjPYC3XJ66q4
	 qPWjXhL4xGPc0Sx0titRchyiD6kEWSWc1En/BRo64ESuIz/riCBERNKbKJbSt+nvS6q4Y
	 eswFSi0+PhLm17MRO0+p9XS9pINAYO0eU0O/ny+fBJt6Udwu+A11loPpHspvcr44dsvrR
	 qkZk71WzoDrhCH4ut4+VvFT5pE4sTgSxc7lsaqDzihI/QAmqGexgfjeDmxI8YSOdViAdm
	 1xPUCIRmx2gUW6mYQ6nnaqEVX05nq8uZdiwgQpz1J5AfNJgG4n/aNCC994Im+MDob/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WytHXh1lj+GKIYVq5Z+FIANt1xKLauSAjBE2TA4Tdcc=;
	b=LLRiU4dUpVMfoBQWNCPrKIeS9NNMW2TNs6hRVk9VwB1FYEDhWMEg5vmEiTiCB0v+D3tB
	 UJz9XqugdRrx6NguNhdJs17XxNrZGH88QmkM6zJdqx6iip6ALsiKN0bJygVuazqhM3aXo
	 zXbs5di+395rmAmUKWNHxu5IhAQFgOgQ9Dy2HhZEBiO2Hv+pRSLXmAKPghGyE7t+cAinA
	 G3gXCSSysc1CNPMbsPKxHbZmvBkUOPc+pxcrqYI3Xn5WZNcIPP1rGhZAJfFOEY6Ykc/0R
	 rj58f1+InXTyBKHOeWSvlHiY8b3phqHSxMweAaB0faEVsrniDRyVuxy+Bq1jd3KYu/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVYtpNqF;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49164606A32A
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49164606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVYtpNqF
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so15294381eec.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916906; x=1796521706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WytHXh1lj+GKIYVq5Z+FIANt1xKLauSAjBE2TA4Tdcc=;
        b=mVYtpNqFvAMPEdZoqkETXtdvvLaY1tG/TJfwBgBWXBDMy+hhOdDUmOvRqJ1F7R2F4U
         If3M6TCD1VY3DKwkDj4YbbFUGGhbn2XiYygyZmPFjKSRS2BwOKzXm1bOCk43kEBBN6PO
         fWsvr7stlTMInjjMwcPTH7VZdGk2dEX/qaRhHS88eyakffUxP1+IB6MJLj0FnLCuMrG1
         yqvV4SpGHIcoHicXax5pMb8Q+qF939J6d0dNuSt3TnNXrsH1JpAPalA7IEbH09LhK4nk
         quS8DDViVSmHhjH4X/22JnMzKTIYMebzC/zKE/yrWitlvSygnLnMrJnlu+Db5fY8OZVk
         fufA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916906; x=1796521706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WytHXh1lj+GKIYVq5Z+FIANt1xKLauSAjBE2TA4Tdcc=;
        b=pyWT4pzn5OG4hkJ1R0H9DZOn9EFKzNmpCjiD8oRt3uVRBDxv8CaKUzrj7ftRenB6Zu
         LNSkx6vTtrAYRtXej3Tp/AldeTmoIcQBGK1pmd6cvA+qwW4GHg59chmlCKCppziKhX8Z
         M5kYlPhinhkx8e9UCAsR0ngv+vil2Up2kCTCC0M8DsBi+1MYVb9tXX0KCuZS00NYepbC
         MBc9OpruzU1Y0pRCvSGjA/O3ymkmwyezMxS0fxZgnlEpcUtP27U35ScqtS++n0Yh5Hdu
         gvviugD8bHzsgVMox0OCkSBIYKm3OcW06XT7faposmepHKzGp7fPWul+0fUVf/3FnNKr
         +v8w==
X-Forwarded-Encrypted: i=1; AL+hErETmflCq5WQIrE4TuZz8bT0QC6qzbu8zfKVAEOdLlGdxwNqTos72+pHzI77VfC/mdNYs5IKPJdKJ3Gg@vger.kernel.org
X-Gm-Message-State: APuU4Z9i/YW8tbwmZUpjqQNSqSfIMPYTEOrXsioY0W837PpCvMrcKtbN
	QdfOqeME5270abIoBxzirBobN7e8Od58JWjF2Uzlre471ZQBnvdAOAY0
X-Gm-Gg: AZFdTZeiy8ADWCqCpvrKT0oodXfWLdTxMT7ijcVauDIN0YI+DoB8HMtvtP3yS3FdX3W
	OS6mcydIUUuDL9eE1iGR+JMb3aXyccb8sinU335r3X5vEZxtABhWPneKBuFXg1SoXmtv8W5A6gy
	BiMlvn/hI/h5ryiA/ypPs8plBtabp314t13SUIim9TguG31pka0ZU8fvywX6X+LTCziIRVXXryK
	L4jBDBvWvpGQLtyhAi3FXvHmxKRiF9Zs2OWypYieYElO+0lWRl0ftoFbFfUcWrIpGt4U0gweJCy
	wZiER0D9gzF6cKniK6PNRKYtWD6V9XZDrGORf/jxi/bAwnwvSCyfCrS7Vx1p6SqqGrRlXCZkJkr
	A0YzMzo8qaBJbosoF+J/953v2mCfUgm1ao/e2daRz7yZa1aoZm7LoWgBEJOH8//jPGVs+8RPsG+
	Olf8yxBXip4qfOXWqmncyredxfE4sR0+5LOLKwnXZqLkw6rYfJg7XIFSQj9aBol+nU2jLdkx2Mf
	VhQb74NvN/I6eE+21yedKLPXOu+EExQRGB7L9+zGlyhH8V/2kJ+Sjc6d+56eglo+cRwuEIiQfWr
	inpOUtao1qU55b6Lga8K4LDkhJIvfE/O1EPFmLcBvJo=
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr17417506eec.4.1795916906369;
        Sat, 28 Nov 2026 17:48:26 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:26 -0800 (PST)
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
Subject: [PATCH linux-next 17/33] dt-bindings: clock: mt6765: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:29 +0900
Message-ID: <20261129014745.3375923-18-akkun11.open@gmail.com>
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
- CLK_AUDIO_NR_CLK
- CLK_MIPI0A_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_VENC_NR_CLK
- CLK_CAM_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt6765-clk.h | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/include/dt-bindings/clock/mt6765-clk.h b/include/dt-bindings/clock/mt6765-clk.h
index eb97e568518e..22b46efb4000 100644
--- a/include/dt-bindings/clock/mt6765-clk.h
+++ b/include/dt-bindings/clock/mt6765-clk.h
@@ -239,12 +239,10 @@
 #define CLK_AUDIO_I2S2_BCLK		8
 #define CLK_AUDIO_I2S3_BCLK		9
 #define CLK_AUDIO_I2S4_BCLK		10
-#define CLK_AUDIO_NR_CLK		11
 
 /* MIPI_RX_ANA_CSI0A */
 
 #define CLK_MIPI0A_CSR_CSI_EN_0A	0
-#define CLK_MIPI0A_NR_CLK		1
 
 /* MMSYS_CONFIG */
 
@@ -278,7 +276,6 @@
 #define CLK_MM_IMG_DL_ASYNC_TOP		27
 #define CLK_MM_DIG_DSI			28
 #define CLK_MM_F26M_HRTWT		29
-#define CLK_MM_NR_CLK			30
 
 /* IMGSYS */
 
@@ -287,7 +284,6 @@
 #define CLK_IMG_FDVT			2
 #define CLK_IMG_DPE			3
 #define CLK_IMG_RSC			4
-#define CLK_IMG_NR_CLK			5
 
 /* VENCSYS */
 
@@ -295,7 +291,6 @@
 #define CLK_VENC_SET1_VENC		1
 #define CLK_VENC_SET2_JPGENC		2
 #define CLK_VENC_SET3_VDEC		3
-#define CLK_VENC_NR_CLK			4
 
 /* CAMSYS */
 
@@ -308,6 +303,5 @@
 #define CLK_CAMSV1			6
 #define CLK_CAMSV2			7
 #define CLK_CAM_CCU			8
-#define CLK_CAM_NR_CLK			9
 
 #endif /* _DT_BINDINGS_CLK_MT6765_H */
-- 
2.56.0

