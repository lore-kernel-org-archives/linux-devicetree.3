Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916951;
	b=aC9u5f6aNuHzyhT7PzppWRAdAx+R46lrWPSbBaMosPnQI9K+sVhCG36xZbOBr7kYjaRZ
	 kSisgx8pFvdwADJtXiTXqrXGls8zvvmnE36M0iKVrUdhpwWKnEJulgfAKxB49MT+bnaXZ
	 phKQs5nJGVIis2CV+HBMivno6aX3gfHPm8LWssKsw1f9JmDbR3NxVk/voJmwDxkCzhEsM
	 vKpImKZMXusJu0t7hZsDKvPx16nEui4rd+7QeDLR8V4qsuobkhLWg8ESEWNxk9cBB1LWX
	 gKQEvrxnfZWB4W+Z0DafzHLvGALvv2UAExacYWz+FXOkaBVDrY1uUN9V/euOxZ/wDPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=efcsUJs10pKd7xBb4Vhm70nkt2vvo1YdPKexwxObP34=;
	b=ykVWNncAa9zHvPNFRHVjca5OF5kZxnjDMWC9wZBm17VMqtwmP6O8mIolLFjPgcgTx9UO
	 dEszAErp6ycQvb0vfrhnLW+kdmSVNr/s+tnZ2iAidAjmM7Tda5iPvFxyJchT3VwasZUE8
	 FKzVmycvglbAn9YIXq6IVhNKElmTH/4DJkdKaW1+BbzIcY/R+YV8zLThAibUIzo0HYnm2
	 LqdInOtbCf1T+poQlIhRJ5EO/AC4CfXTS+fua5fii73sTzuH8Z282i/srDmrBV7aXIXRj
	 HMkZWIJlPglMGr+bMkVbfwEXL4Pam/SFOj4MfXb5ig7HKpy8l5J0+2rk20kU491uYdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOftVeYy;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CFA606A683
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48CFA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOftVeYy
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so854184eec.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916950; x=1796521750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=efcsUJs10pKd7xBb4Vhm70nkt2vvo1YdPKexwxObP34=;
        b=wOftVeYyNIb2wvkfELDsSo7J18SzhHIZq4vDJiU/PsSCP4WcbNlgG4iATIv2xjxWVj
         t+HStZHy3wnwYvaTz2yTZWR6oikmuzXjZDa04ImAYvUK9W0+dHiX6SWBfp6qW23zM/nf
         ADV2BfRL4k1UL6CBlHS9DSFQkUrOtcKni/8tq2E1SkI4hiv8k34Xz35LZFsakzUQUJC/
         tyhDcdnSVKSXMckfp9e7YDD/zxOAGIXdzoDOoUqTvjMXjDi+mfFOLAS77wiN6wYm5nhx
         nPwhu7tUVjppum543mxOYq3CK/hVlhrMPiOxL/813itcputUFIfLSlcPDvT5s1AKD/6U
         tzuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916950; x=1796521750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=efcsUJs10pKd7xBb4Vhm70nkt2vvo1YdPKexwxObP34=;
        b=yirqkS7r804R1sKoPDdFPhGIUnZ87cVuEgWtf+tSgwBePzwLCKITJAIOpSUmxS69JQ
         YLCPMewJns4GC0XjWW6pIMC3etwRDo18qfmsYwojMIynj4+TS+O+Lh8EldERtRwfi1GO
         6xC7Wl+a74X6UMoAZJUE37/5CXmKGlyaVoVUJDl9awXawcYPGcU+ONe4wjH5EiMxhT1m
         CCM9IIpBZ6ncFR2nlfK2RJpRFQv+yugIBH5u6XwRHMS1b3czIqz8dCaWuxf/rbahVY4d
         f1UITcmMFD9RmanV8hNoRBxvYQNS7Gur0xond6SW4J2TWbpI+u66B/g3xRZqt+CIVCcn
         btqQ==
X-Forwarded-Encrypted: i=1; AL+hErG8EhZJj5/kNq7PsQ0WjXIUATcyMAHR95iozfQkan1FJexkkDoAPNyVtNSfPtDSYo5P3JCntm7OM7p9@vger.kernel.org
X-Gm-Message-State: APuU4Z8cmB46+2zF6avlpQdknbKPxxXvb2BQi/qvUY+m1ysDnd2c8SHU
	VDyKzEvwKogx5ywW0+B5qfQ14AmFEnBL7H8FXwuFWud9FVN6cVTaseUl
X-Gm-Gg: AZFdTZd5JiordqkDsR+n5qw5IqX8Td/uS6U1I1HMpozULEDJ+dtbWx5vRgPnPl2sy8I
	mLrWdK7U349Boq0NHXW/lcv+rxu3pyJWpHEgwxF2bdd4NJnJSuWl9Jv+TxsRloEiV/BoeUttS0s
	pBdRSIoIIVlEgPiL1aLaaY7tSjTFyvUglvQMuroLFOT2rvoXuIG4bgWh1OJirTbZwPel8DOSS9/
	hTHawvj9ShvOa+qfWFV3gaJcQtA1HMX5f1pEW23bvGc1uoJXcxD8HnIfCRmtjWibB93BJExXleo
	iqJT5/79BOh7zLDxsbTLVEGZ3Ry/bf8nRiqIs8WUNmllRTYwg0v+SPoz4Sl9bvy35ygztDKqsZY
	/nKbpFbsg65ktUooyqkQ6WkMaybolxKKM/nl1S0hdMMbUxwEDo8QUOqAfH75JGq7JqeBfcfG2J5
	1BZiXKI70Mgwr0e3iKHDAMFYIV2vwo9+AP5jcocXX8lEAKHzFBDTf32Om7hRIb4MFChGSCw+3BC
	FfRZV/D0YdwAIinStfrghNWIPqoTcsD52ADypeDHZZOiu6SZxb0nUjaoxqFoqsXRzMx9oAE7PeK
	XkhSG5rF5+1LAZX4GMK+bsFxoJ+1591wlfNtZgAd9w==
X-Received: by 2002:a05:7301:418a:b0:381:3b6:6c3d with SMTP id 5a478bee46e88-38571417ca8mr44317113eec.35.1795916950430;
        Sat, 28 Nov 2026 17:49:10 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:49:10 -0800 (PST)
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
Subject: [PATCH linux-next 33/33] dt-bindings: clock: mt8516: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:45 +0900
Message-ID: <20261129014745.3375923-34-akkun11.open@gmail.com>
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
- CLK_IFR_NR_CLK
- CLK_AUD_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8516-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/mt8516-clk.h b/include/dt-bindings/clock/mt8516-clk.h
index 816447b98edd..4f8a35cf987e 100644
--- a/include/dt-bindings/clock/mt8516-clk.h
+++ b/include/dt-bindings/clock/mt8516-clk.h
@@ -25,7 +25,6 @@
 #define CLK_IFR_I2C0_SEL		2
 #define CLK_IFR_I2C1_SEL		3
 #define CLK_IFR_I2C2_SEL		4
-#define CLK_IFR_NR_CLK			5
 
 /* TOPCKGEN */
 
@@ -223,6 +222,5 @@
 #define CLK_AUD_DAC			10
 #define CLK_AUD_DAC_PREDIS		11
 #define CLK_AUD_TML			12
-#define CLK_AUD_NR_CLK			13
 
 #endif /* _DT_BINDINGS_CLK_MT8516_H */
-- 
2.56.0

