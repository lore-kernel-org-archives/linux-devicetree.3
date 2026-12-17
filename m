Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504796;
	b=tFlM9yDWHysk/rGbW7Au6wDbxyH24Pe5hNHyirpP2Y2jMU68VQXJTSqJDoXJZREJlhOF
	 uthgfs8LRvJC75C+XlQ7pqw+ovjR+IyPThgkddm/OGE7G/syqz03DssYIIDhFSoQDWMTN
	 FFEtLZ7r5VIruF+68RzzaQHVqOU+nEIQBf2KiU4X4cusOSushtRNaMwKUDx2gzC2ggqox
	 BJgDmvpMdHQYzLpGth+VDsN8r4XbsSipIYol1G8xx5wldTmH5oMKv/xsF51xcgYL0wbjg
	 SgNYS9IbZF4QGEAdgQ+XSau+6PEosZx0PRugUrQqpsnnWYb/uSetUQVMDd1ZDCdT+ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=iLdkdnleVecpYtM2thCUeZLceYlXS+NH+CoNFtXEGf0=;
	b=uM4X8YRZVW/VM3UQeIzha0LToTXrLHeOtp753T9LVnny31xlSryFdIbQD/+W9bjCT66u
	 kSspItCTNjYuphYjNYqkSKyOeEUydZxX+PNaHzqwP9G0Rd4QAFqtpLCSBc6cAv/fHqfWV
	 M5+14+v+Fw4iTlMPGwmYt7hdlPNoo4hHl6uB3Zi1apfeCPs0QbY4QpmAY4i3L5SFjUcZO
	 2zJguPl5acWWJdJxB/oaAYB80avo0cSMkR7nUpX8uxeYYMQBLXL1rgen5vx8UDKokm3+p
	 EoBOHZfQs3vYU+FSFlaT6YvOwA1MtKae/keVBLm7kAgFVGy7vas+sj/DWuIGdJ5u0tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=V8KKChqM;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16046606A332
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16046606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=V8KKChqM
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso41622f8f.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797504794; x=1798109594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iLdkdnleVecpYtM2thCUeZLceYlXS+NH+CoNFtXEGf0=;
        b=V8KKChqManCvTOPc+dytiCNSfHFQ3k2EKoiprGDp6XAcpCYyCjfZ+TTIpgtmCjQLRx
         RQLYOh7z6B3+mw++1SFxUH+aAD5SCF/5gdPIqrhP10vvMmqjTbu6La/leYHBxulIfp5z
         Rn6cbowAyw78npltwEr9DuiflTFF68EQLYacQDGQ4e3vLR5sCUcCuX+s28ktFCONAX1H
         bKvomWK9BqRCbsnk8jP4IfAWW57Sr6w26qxAgK5dv5iLbsDyWciyrkgCBKV+LH4J1b3U
         WmPU8xI9KWZBXG/6TqZLWmtZVkCAovPWFNkwTJZwkwRyARzfjcIR4J9u8E8tUvd+O8Xv
         2O/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504794; x=1798109594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLdkdnleVecpYtM2thCUeZLceYlXS+NH+CoNFtXEGf0=;
        b=pv5ptOCKak74tOYsQTZjEPvOR5YRUrKaNJapslWbLB+I5jf0vbSsIcLSzIw9/kG+Nz
         W1/mDZSjQvi+kMpow0AT4rdtxzmv+rBtLgMYo0uSonLF83uI13u5Gi95AKEzwVUSkI+e
         V52/1lZ7w54eg68/P3whPacYyLNU3VKwFHqkEm74Fyjnf5qkmf2owvmKmpiOPdFv37/b
         vPbGr0I+icJYRSfqS4mkId1hW+b1rpnf6WhHFydwIZ/yqIRhijVOL2MtotfcfkqulBSJ
         D1CxRwqixa+GY2rn+zqzaIkhHbMz2JS/JZ3hcQ8x3ALnaZ9HiSkvIh26BGhXZ/G/1tb8
         SSaA==
X-Forwarded-Encrypted: i=1; AL+hErE4woUk/2miOuJjZ0LfVsnOaQJb4v7mhV3UXlMNys6CwzTDQ26z1W9fZtzgjx1jr3op+yK4lO0T5M36@vger.kernel.org
X-Gm-Message-State: AB4q+uGW2zL2j0Tdrsc6q9Hn9DaMBpBMZOID7M7g84sV3WZL8pxbu4+n
	GilmNNRYeKGCjcX+JjSXwO5P83foh7aFs6XVYOTAG+04uYlV8xGDnCb2DxRY+L0FOTw=
X-Gm-Gg: AZFdTZcaKeZIUVpYoinMkTKX4WXmLcbJ9GM/HvodGeZNNAfun0tOZVGYG8XQBbhhU1A
	XEA1Kb3d1esr90eLRR78m0Vl4qPfRXTYfgEng+rr1P0ftQjp6qXxM+GqRklwnuoAYihNXl6laeQ
	sSW9EhrUYQ3cqR7BH+rJ2IhEaaQedxzzuOWqZeuOTi8MQ0/AF+2u14Owqml4lyedYMXzMGhiSZH
	GjYi1m55r0eFEQkDBL2WbZoBSYmL0Fmt1991199wlvvAVr2R1xdwC1+5tpQv14UjjZix4at2jmR
	LsywvHDrD5yZFYuEFswnL5NwTqYvSpnVoXKf0nl/7EqCBL8O2PPMIbTGHogXEdBdHkdWZUmqihS
	BggbDObkO7z4phhMC+w97xdzMWboIoqcICI6BIhzIWDZWvVTzspvviLXM95ZILZD0M9iAT3D/Mj
	/1nu2t8fnxMgRzxGLIt8u4rDfMqt4ztmAoGRTq4Vfnfaq0wKXryPTbgsFQerMVvy4pQJLRBbocV
	BguQioA4J8J+hdiSxPCaheihlTcJL3q4mCScshQ8xEs6YiZ/9getUTHYOPBCPiYX+mJOXRJEN61
	HVa8H2uj0FirubNfX1byX/XLY41sMQVrrCKaW5upNCGfV0J757+81XBM3zHRt0MI7+LK
X-Received: by 2002:a05:6000:2c0a:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4ec1e238423mr2354407f8f.31.1797504794440;
        Thu, 17 Dec 2026 02:53:14 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm14343606f8f.44.2026.12.17.02.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:14 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Thu, 17 Dec 2026 11:53:05 +0100
Subject: [PATCH 1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend register
 range to 1KB
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
In-Reply-To: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1038; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=fUOxrEju68ZW5VzAyVZ5ApB+7GsiXErJ+OdAJC5VeWY=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNnK+yV8p71yttJbOmPm3N4Sy/KNNULtxuZRWts/u8vcW
 b5masemjlIWBjEuBlkxRRaW6fd+F5SqPTROOFkAM4eVCWQIAxenAEzkkjMjw+qvr3UzWWfIv/FY
 t129rK2EXVq+wY97JYeZ7sXWxICkNwz/1F5uDdm374Sj0prcNz3Ljjax9ggeSmJoevPkiK7ZzOP
 6XAA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range. Update the example
accordingly.

Fixes: 7894dc80c49c ("ASoC: dt-bindings: add amlogic,gxbb-audin")
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
index 4df4796623ed..e0045f6566a2 100644
--- a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
+++ b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
@@ -60,7 +60,7 @@ examples:
 
     audio-controller@a000 {
       compatible = "amlogic,gxbb-audin";
-      reg = <0xa000 0x148>;
+      reg = <0xa000 0x400>;
       resets = <&reset RESET_AUDIN>;
       interrupts = <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
       sound-name-prefix = "AUDIN";

-- 
2.47.3

