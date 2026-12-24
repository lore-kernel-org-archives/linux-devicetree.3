Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117480;
	b=UWRgfK7QU71UzdY89+ITDHEO6maqTo6LPrG3rEWbwuQCdLWXf+03fkWKV/kEzk6BdC0k
	 K6CAN0vNXhzOs0dB6wPd+hRwSkZawgNKcv6hdElKnMcIVbCy/IUzjMXo2Zx5gCchehlze
	 UdrbipFamD4sxxHXc9CRpMB8/Y+q2wjorN0Tkz9wQHhok0yNr1pIZ9gk+5nq6c04pXCdi
	 kemRCRQKvw9n3YRT4CcWGYPoqoczv5ocaBvDi1L4+U+X6ciDHJVqQGELZSg6Gp2/rAB2e
	 3N+L2/lLLGx47ORISeSQyvpq3d1l99i7eEh6NOze0vOXORd7mE+SA/QdHZsKMe0XrIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=weFrjEVWRkwoy7QmMCfeV/KXI3cuxGRoNuciPncx0N4=;
	b=Ars3ahSH/8dw0dgEMDPNXaX0wPUEcSfglebG9kJ8qzfx2+7wjemaXr6Ln/RGBR4J1Vyn
	 3tR+OWmED+BvuUTUvKHfbhWhb7NsJD5D7c99MoIm305JLcPWJ/Po/CzjnQ2j3mr3LfACS
	 +Bw76Qcn9xi1ocA4qt+xlIkYnXEnensM8I1riOAO32KuhcLXYbH5Q0R+yOIpMT4+LpNu5
	 vL5B2E9mfCrCQ0HkSe+jlpR5D1B9wfggbiLW2+EikuRebRq04rJekhO6e3b+4XxhYfRQc
	 v5SOyJ7ALxv/hULnYRuwH31jjynzxjt7QC9DVzfGzzDkvZMN5PTAChV6THHnt0Kmu+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=NtthLOg0;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7411C606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7411C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=NtthLOg0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso20179175e9.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117479; x=1798722279; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=weFrjEVWRkwoy7QmMCfeV/KXI3cuxGRoNuciPncx0N4=;
        b=NtthLOg0yOlvfgVISS2lB6uESCWFZsT3Vv0zwThliIRLgRFzBNk268x0yj1oj7q23c
         h8Gu2Jil52w4EDSTmGj/vIzNZK1ogIthXKnjLCW+4j7PavJwGi3Zmpf+vh40rvYRR5Xi
         /onnRFuxIJJQI2UT6PNImGmO14Wr2tkMFVzg7YC0+m7/jh/mUsB/Rl8s2qqiTf+nKNFk
         8x0knAASr4SBspiacpPYZWuVTjzpVLyZ1m5FTgdZGCHCSs3CasWyl7kaGVt1DILChpYx
         BwFFPY6PZl4/UPesxR6tD1D/jnOr4EVqa4Dv3LZt9F4rpnza48OusJYJjxNbwT0dPI7Y
         dyvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117479; x=1798722279;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=weFrjEVWRkwoy7QmMCfeV/KXI3cuxGRoNuciPncx0N4=;
        b=DoBHgLa7cUHrNVQzlNWXzmEc5EHy8RiSiofo5QnC9w1LXVIvmRs9hlaofFIdsdlCz7
         cRYXRZqPXfiLjRCAOMIXzSbwNYyp2/F5IcwZ15R4au7LgUL8UsaN8u9/J0Dywf6xskAz
         /dcXzXIu5CXyukjdE6qt8Q06O4p1PYbSs4SzU6xsK9gTVB+gLLpIueEwycttRsePZfiY
         NZQVQFhvee27UBs304ZIxQdyVFglRegoHiuzlMp1cQxY6+3aBbCH3waQkl/i6ytq1Lm/
         d8yQY7QV0c/viNUbwwEn9wxP1C58UPy23xKnG34yZtdsIJDAHxN6ByJprx4fVmLjUv35
         cHyQ==
X-Forwarded-Encrypted: i=1; AL+hErGD0+9i12xm6FOPQntnkdhgi+pxfVgLlsdDuQX3nmBRqpKyo6fy2fFJjDWi16oOfr5P+qirRNjr70Yf@vger.kernel.org
X-Gm-Message-State: AB4q+uEYwX/tbBAq4fN9bfHWnRWRjzyNSDLt/02ocsuybTDdiIY3RrWI
	IbIVcAOyRKQve4SDjvYrvewU4rDGve/nKR0DE9m9T2tG9e1ep0Km5zT89XY90AbrDa0=
X-Gm-Gg: AZFdTZda3/JnZfp4G6mi1e7vs97D0CScrWEQvabH+lvfMMv57Xv3Sdwpe4U64GZQG61
	MJJpShWAynDFKmWhaRwLJunqafgadj+iH3G6n8uV0fbFDFdpnAkqOVgUsbZTmZkETUSEAAQznZ9
	xGmy7oURb7pUiSDoGa4vwEwWE6kna9TKvLKmIO0IKu8TLZ+lYKBTjHYpyPlmDjCtW02lsmBsDJI
	0PBuD7hJS7qaWH0IuvIITE+gzt2RuBWiUooBQ/mmHXA4s8o6DMovCOVFSCz0nl5wid8ws7pJdn8
	HxgcOtWDdbSvkh5VsKKWVLob8H1v80LbrCwWnE+hsGTMqbTojbFLjv8p8Ue/06SLSoElrA/vvnJ
	BR5Vdf9ysC1Ax29XVjFnLSHBSvd4ZiPHtHOkcEaVfXz75iLtUmrM2O2Mj6ZNUTreyYG+f3LUsjL
	tXr+ENsEsHKUOoKlgUKlMCTxKI7SaE2n5RNRm+XvFcQuAcmLYwTrfdKvzy7lW/01TdRByecn1U3
	zp/sHUsByH5wr8Zn5ae/u1v0CwAPyNGpcjkGuQa3itNm1UNNbHENBqRkCFLIv7C9Z3k3DO3vGVu
	+PeZcbnlDdBMrO9lt/idwKW9v433dmWfa50vVSUDUEt8C35XnJdSSJ63ZDTSQxyk14NleQYg+j3
	iWE7fd581GNP/Nd49Mkw7dHWX+/o=
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bdcf8b222bmr174801425e9.24.1798117478984;
        Thu, 24 Dec 2026 05:04:38 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:38 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: geert+renesas@glider.be,
	magnus.damm@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr
Cc: claudiu.beznea@tuxon.dev,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 2/6] arm64: dts: renesas: r9a07g043u11-smarc: Document CAN transceiver standby control
Date: Thu, 24 Dec 2026 15:04:18 +0200
Message-ID: <20261224130422.481754-3-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224130422.481754-1-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Add GPIO8_CAN0_STB and GPIO9_CAN1_STB defines to document how to enable
standby state control of the CAN transceivers on the RZ/G2UL SMARC EVK. The
control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
set to the OFF position, which routes the transceiver standby pin to the
SoC GPIO.

No functional change intended. The defines are added only for documentation
purposes.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts b/arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts
index 8e0107df2d46..8213c05176d9 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts
@@ -17,6 +17,20 @@
 #define SW_SW0_DEV_SEL	1
 #define SW_ET0_EN_N	1
 
+/*
+ * To enable CAN transceiver standby state control for CAN channel 0:
+ *  - Set DIP-Switch SW7 to OFF position
+ *  - Set GPIO8_CAN0_STB to 0
+ */
+#define GPIO8_CAN0_STB	0
+
+/*
+ * To enable CAN transceiver standby state control for CAN channel 1:
+ *  - Set DIP-Switch SW8 to OFF position
+ *  - Set GPIO9_CAN1_STB to 0
+ */
+#define GPIO9_CAN1_STB	0
+
 /*
  * To enable MTU3a PWM on PMOD0,
  *  - Set DIP-Switch SW1-3 to On position.
-- 
2.43.0

