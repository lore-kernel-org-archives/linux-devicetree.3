Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916902;
	b=zNE1utbV4VfYozrPJmiGAHVATpKto0wV0KiXDY3+nBkxI659sZg9uw0IlyXz3v50ATH4
	 Ewfor4SFtMV0WfglPLKzC+27+oe+JfpAzRV8owxfOFaRwNRPPqAeMNB75KNahvycjVOtD
	 qAG5pP5GZ3CcB24QXEAJDSrOOrXfaL2VrKhtRlmiQQlKzzGo394KLOpBpRV5Pj9LVzBUT
	 T8p1CRXXCIw3NzGA9DjxEHxOwzrxAH9cKhFFk3kwNsCH136gAMcrenFjeLL9/niQ5l8rP
	 aoJ903RkakkKir1hpYEygQljFMPG/QEv+u8Ym/Nopf+OXmuFfQ3PiGJevjCRNvKGfmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZWtmOcCphh/kfp5JF7aCO1J4sI4WqOXHRjpcgMnWCQ=;
	b=wvXYgBoQ1b3A+/7YHHAwKYw8l63sDbJGXDkk8EUZw5lMiSWgM9Vl+zBFZVzA2/g72ZdG
	 CvCjR2Y33Cu64dExVRVFpa3ZA50vlX5voww0fPuoQMm75yV8Fjbmw27kKGa9j3yxz/kn+
	 YgWdrynnAb8ODOFHkMX7/1oeMW9v9y/N2rd6XF9ql5qVYueCB42QyqcZ5t+OsAK8ZV5Qp
	 CAYwEIMpPnsf6aCk29wbWQmubF2Ds/QOaqHH+udgwB1ccbw5w8b0nMEGGYtOioD/KvMIP
	 aV+VT8uwOKF9EQjtDyYngMh6DnWMH+X9T1erU4W3S1pFe1jmXZRMxBwsE5q5HEsrSEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMwQXdbn;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4289606A334
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4289606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMwQXdbn
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385c497bf94so10914391eec.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916901; x=1796521701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZWtmOcCphh/kfp5JF7aCO1J4sI4WqOXHRjpcgMnWCQ=;
        b=WMwQXdbnndAEMlxqQHR+xGdb5wUl3FicX/5JBkkrTANqCw/ppvfoqDPi6gxMl46LFK
         9XyktUMaTzPAAf0TlYeF0ALKqn5aMsteT3s/oaj+M+pfSjrwnFMcfNyuVD92WyO1AmJR
         TTtPYVnDk2+pKLa69TBcJK0yoLSMkBM8kyA3bmaphMrXhTgZrbjm83kYOazMKK0QTHDS
         2hjE6gPZkix01be25sK29X9E3oT+eYYJJL7AXn+JKIR1tYOM3cwM8WPWRFsdyH0El5Ig
         fPU1OArSsnzqdCYZV3dl9N85HlmrnZzQ3e6YJdtgo+OcUhwGxKYsM0XITS33cVbsuvNM
         shLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916901; x=1796521701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZWtmOcCphh/kfp5JF7aCO1J4sI4WqOXHRjpcgMnWCQ=;
        b=svfPuI+pwv9pezBDEnvxfpN7gPv2Mw+lYLmT6xyaupzF4cf1up0IRqW1q/zAW7YPLa
         oixuWUka4WvUIqpYsmP/fSErX7XhuOW4X3ZRc0TduEwqB0ln97DMsfoDZb36zSB9yN9K
         lWW09UQfCn7LSlzNUFXHWS9Es2+BIIPwsS6YoDdqhb8dDDGceueXlxxznE6sIdmiNYDq
         6KnUrScrbaXulnlxC+x1BHXn32y+/SSfRNRTBSc8OB4HQ4oDPVKItdXVVHv0UDe2Jkui
         /RWujx0zVM5ObPGw+lgRTok8kUZmZj/VSkpC8SonfWWN3LkbyJpmWBNQTvobOJC5Cbu6
         ipMQ==
X-Forwarded-Encrypted: i=1; AL+hErFZ9YlkfAEzTlaTzgESXSzuSD/LWK+RoFbUUYxZAvpfWLQxH2vO2xxZHYU2ONTzwNimB0M9usEhrtYa@vger.kernel.org
X-Gm-Message-State: APuU4Z8WKGXThOFh/+Q/y3oecG5arTRXGefCuAph8ZhVdT7tnZrGX/E5
	KLrjLCCqjkQJdYt11ZqkBa0NWpGRR8Gyxd55u2gojZriSgvrV2FTaNFj
X-Gm-Gg: AZFdTZc6hRlh/E+5y9TVJsF1bGETsmA3EyIDmQyNq58m4vtraNRmYHOpebGOY7fpSz2
	EW56mCb0WmJ6mYKw/6rBK8ScOGvLbndgZgYgzaZDm/j9Uf24kDGtsqk9gccRX6vyoUhXbXsDPsS
	KF5p9MSZ/oqu0gzd4LV8kXy0zbyFc3zrv2L912Tf00v6BeQaNyIplrZuvizHyhbrm+jJ8UOey55
	jmm17YNyO7ZXL7y79M3xQdZuFnrqn9h2GusWieJd8ckE/04BBiy5HqgdplbS9bfV0jlkLwUy/Z8
	Izd6CiNMmFE2B0A2BzQjr7lmDFiIsajWhXlPm1TKIkJJ/Rp084+oshghGQD6zmg8eBZgOcA3e1E
	nc9QZKzwAXay0pyotzXhcfK9VnoAxjsuAZgWdqRtQaNrwxuGGKFv1HUmsolC5gNwZ6cXD1uJh9x
	UNbXDttco8RP8ZcMyZG+CMXJJwwx6DGqQJDsKtbHq62RJf5s0JxIKnqeM0DeAVhKe08XUHAx6qK
	YpEckdKXpskn6EqsMspc+Pt0Zr1rS0WtsmG01Jtk6hNsxlJyJDpb4R1KwG7nNrlvpmU73ki9ZpY
	LTnKilLQqajWcjzXrGoUYZUVdmN4XPP/V3qMtuFy2g==
X-Received: by 2002:a05:693c:61cc:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-38698bfddfemr27287414eec.26.1795916900802;
        Sat, 28 Nov 2026 17:48:20 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:20 -0800 (PST)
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
Subject: [PATCH linux-next 15/33] dt-bindings: clock: mt2701: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:27 +0900
Message-ID: <20261129014745.3375923-16-akkun11.open@gmail.com>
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
- CLK_TOP_NR
- CLK_APMIXED_NR
- CLK_DDRPHY_NR
- CLK_INFRA_NR
- CLK_PERI_NR
- CLK_AUD_NR
- CLK_MM_NR
- CLK_IMG_NR
- CLK_VDEC_NR
- CLK_HIFSYS_NR
- CLK_ETHSYS_NR
- CLK_G3DSYS_NR
- CLK_BDP_NR

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt2701-clk.h | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/include/dt-bindings/clock/mt2701-clk.h b/include/dt-bindings/clock/mt2701-clk.h
index 6d531d5ae065..df501373f2ad 100644
--- a/include/dt-bindings/clock/mt2701-clk.h
+++ b/include/dt-bindings/clock/mt2701-clk.h
@@ -168,7 +168,6 @@
 #define CLK_TOP_AUD_EXT2			156
 #define CLK_TOP_NFI1X_PAD			157
 #define CLK_TOP_AXISEL_D4			158
-#define CLK_TOP_NR				159
 
 /* APMIXEDSYS */
 
@@ -186,12 +185,10 @@
 #define CLK_APMIXED_AUD2PLL			12
 #define CLK_APMIXED_TVD2PLL			13
 #define CLK_APMIXED_HDMI_REF			14
-#define CLK_APMIXED_NR				15
 
 /* DDRPHY */
 
 #define CLK_DDRPHY_VENCPLL			1
-#define CLK_DDRPHY_NR				2
 
 /* INFRACFG */
 
@@ -215,7 +212,6 @@
 #define CLK_INFRA_DDCCI				18
 #define CLK_INFRA_CLK_13M			19
 #define CLK_INFRA_CPUSEL                        20
-#define CLK_INFRA_NR				21
 
 /* PERICFG */
 
@@ -269,7 +265,6 @@
 #define CLK_PERI_UART1_SEL			46
 #define CLK_PERI_UART2_SEL			47
 #define CLK_PERI_UART3_SEL			48
-#define CLK_PERI_NR				49
 
 /* AUDIO */
 
@@ -346,7 +341,6 @@
 #define CLK_AUD_MEM_ASRC5			68
 #define CLK_AUD_DSD_ENC				69
 #define CLK_AUD_ASRC_BRG			70
-#define CLK_AUD_NR				71
 
 /* MMSYS */
 
@@ -385,7 +379,6 @@
 #define CLK_MM_HDMI_AUDIO			32
 #define CLK_MM_HDMI_SPDIF			33
 #define CLK_MM_TVE_FMM				34
-#define CLK_MM_NR				35
 
 /* IMGSYS */
 
@@ -395,13 +388,11 @@
 #define CLK_IMG_JPGDEC				4
 #define CLK_IMG_VENC_LT				5
 #define CLK_IMG_VENC				6
-#define CLK_IMG_NR				7
 
 /* VDEC */
 
 #define CLK_VDEC_CKGEN				1
 #define CLK_VDEC_LARB				2
-#define CLK_VDEC_NR				3
 
 /* HIFSYS */
 
@@ -410,7 +401,6 @@
 #define CLK_HIFSYS_PCIE0			3
 #define CLK_HIFSYS_PCIE1			4
 #define CLK_HIFSYS_PCIE2			5
-#define CLK_HIFSYS_NR				6
 
 /* ETHSYS */
 #define CLK_ETHSYS_HSDMA			1
@@ -421,11 +411,9 @@
 #define CLK_ETHSYS_GDMA				6
 #define CLK_ETHSYS_I2S				7
 #define CLK_ETHSYS_CRYPTO			8
-#define CLK_ETHSYS_NR				9
 
 /* G3DSYS */
 #define CLK_G3DSYS_CORE				1
-#define CLK_G3DSYS_NR				2
 
 /* BDP */
 
@@ -479,6 +467,5 @@
 #define CLK_BDP_LARBRT_DRAM			47
 #define CLK_BDP_TMDS_SYN			48
 #define CLK_BDP_HDMI_MON			49
-#define CLK_BDP_NR				50
 
 #endif /* _DT_BINDINGS_CLK_MT2701_H */
-- 
2.56.0

