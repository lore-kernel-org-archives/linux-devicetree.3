Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975655;
	b=vLCBIRY1uDktEhkIiSxTbsUTW8ZVgksvnm+omgzPlH165LwO75TgyuQExv0ABJH1stud
	 pWqqLN/9cCHZidft1OhJP26JLKXSFCCm0QEzdSa5BixFmI+XKHgZhz7iObBOWBsPGh/mp
	 NcilqpS+xlJ7xDCvOzBPPx8cqbe4QMWbCSx1/MTWOGti/Hefz4bkSDrp17Rf5FbiRQF51
	 RHlsG4H+dt55ic4H9nlB2622AzGP9aHUhJGYndnja2frtUyIRpcpaj4128ksqi9weEpvp
	 P26H4yI5ip3jOxlO1TN104PSA5DoWBGi6U1xeZVEBWKSlC3NIobQ0BMqgApazDBTs1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=BRZzI4ImQZ08uvFvfi+fIxgnk7DCergugdtSWkJulpU=;
	b=CHm7RJBZXAgWeLdCU48SJCmI0wmGvMa/redGbr0nUZwG7MfGTXGq+3YkGW+yfeHtfabg
	 56jyyRLG5d9r2qQO67bB6PRgb2XyiIUtZpFt8YSqsymRNSz88Y+gjohGow8PhnSgzzApH
	 bn3dbaKql9nsC+Tvtb265QTm384nS3wpKRPX1TPiKdOf+ieC7XPalVB7BMUxljBG9USI+
	 fq7ql7kBfT0DyDWsQPaARNUMeUmfJUNdSjIphxj8gTYYZq38rYChYIwc5Q9nbJEsFuxkb
	 lJQWGY8/0J72KLiM6XvX99+UVJghRfjS3x3OdR20xaHRR8glQbLNGmRIK7587+ttK7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bIVilS6T;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B11606A680
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5B11606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bIVilS6T
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2e1bbb7dso1014035e9.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 23:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975652; x=1797580452; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BRZzI4ImQZ08uvFvfi+fIxgnk7DCergugdtSWkJulpU=;
        b=bIVilS6ThXjzi6giMysK1SM1lqMwV7Zm7QLKaFVNZe7LJkDA/f0AwLh1r6JXQBZ06B
         0wpt9Dg7GhthokB6xFwOboxRvG6MvX8zBpnWPrpcZc8/g8Vh92cbB//4tyAmXTBeWfzm
         gB6QYYigCV5rMfIhZgG1JK/Nye3MnFETGrxp0n6WFgzttK4jtu8e1M9hPYspBdE0l78i
         9KeEbf7FYVi0/kwM821VWSAXgd2nUTXRgwwtN/9q4jba+npur+MD11STKA40bayu0EeF
         lJJrqqGYQbIdK6u0gU/UoeVC3Ng0Aan/hvWIA+CI34tGgiHX5/NyanwcIQlcxHrnkNNw
         jUtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975652; x=1797580452;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BRZzI4ImQZ08uvFvfi+fIxgnk7DCergugdtSWkJulpU=;
        b=qy4CPzzyUz/mvlS+6ym9XfUZUC+YHbBz+x+cFwIzLnP4Tj4m4LpHkntg9wlE8OpvxA
         2gNl20smVdN8fFMtufPyHW6lBxxGDYMBCY12rTtnBPt4t+RIwKgQKgZ+OTx3R3/Trc0V
         4lGqHT8bVV/5Rm+FNH8XtVKVq1I2CzwsCKYPAFxiy3fysZ4cJhNcZpujfVsnwTW4GWFg
         ZIUMtnR+NRJhC9MlsCicRK+rf6aJJUmYoPHRarMtptZGdb6th4KbTHuf4KvkIO09zVdc
         D3/R2/QiZWZaLqRjLSb36RVAyZMjjVMgJxf7cKjj2rHkhKPwGPuaiWozQMWOpspQ3/2p
         CJ/w==
X-Forwarded-Encrypted: i=1; AL+hErFP4B0AAXjhdagkwEQGseZe3xUA21iItb4iO/aStGWtGuEj1xmFebcxKBLBJ3Eo3p8hCLtnzjPeuFHB@vger.kernel.org
X-Gm-Message-State: APuU4Z+fVAOPuxwMCVcEYn2X8JsS5xKIsS/38lgFcY6lA+yl7bMIrFdq
	fULcMqJLe+2PkRs/Kx4rBJHffj7I9TSYZDh0zRWu0Gju+PjopnU1o4BfAKjPVcA0p7Q=
X-Gm-Gg: AZFdTZfYuhrCtQDZix52W/15cnslGqlhld5BjEeU32Mvj0S+gAsSblarWkx+ocEEWnG
	LQl+t5TkeE8HgY9ClQaWNgO66CFDpMX/OjwrsfdZjD2htIEmlRpd6CrfH+HldNUDc4drZzt/rIE
	djp+IjMzC8tWHvfMguRNj7OIqZ0Dhr3XxI50lpniNz4vnRtCtPMuvg8dWGDIJscUsxpbSpZ80/V
	3Xqg5wFxYPxv/Tp4xir+GlVRfXmLFw3HVhsrN1YOPzC75UyLkRlJy6obsxZNGWuPAzip/zKXuPG
	hBrxeC8ly8Cy+Q8zYI2uag0Fjz3BQMroP7lB+nnFW5WtXbiES9qLUuz2k4Nz1E28y+yqGz0WqEP
	/37mvkKX84hq1qV1xJZYHF1TtvLFRDrLshVgCxPrW9khINL06ijPTodqmyr3Jlcq9kDBcz8Sp1h
	QkfdrjQT56p5oNQy4pWGHDD0sB/tEmAIvRI0EHaWCIxkKhJFai8FSmKDC38JYUshWP0hPHrFKhp
	wXhWOCJNgxznoZOVNbMXHMTxmEIgdINCF7Vk0V/RgiS30jtOjdAQY/hGNDalQwqiAbXr9MMvMbR
	qTv9f09Weh0G/jAzGLg6RofkQl6HeM1aV3NKSfS5/EiBwmbX1s3DB3ir0Ycz3g9O2+bE8uYeXPo
	hxCRUwPtFBwHRRV3L3d7YWFUr2WIfdtY=
X-Received: by 2002:a05:600c:c168:b0:4bc:231e:bfa3 with SMTP id 5b1f17b1804b1-4bc27a1b873mr31300165e9.21.1796975652640;
        Thu, 10 Dec 2026 23:54:12 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:12 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH v3 0/4] Describe the Amlogic S7 clock controllers
Date: Fri, 11 Dec 2026 08:54:02 +0100
Message-Id: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/22Py07DMBBFfyXyGiO/a2fV/0As/BhTQ9MU24moq
 vw7TlqBBF1e6c45d66oQE5QUN9dUYY5lTSeWuBPHfIHe3oDnELLiBGmKGEaT+dSM9gBlx32xw8
 cKo7SMSmUBAMetcNzhpi+NujL6y2Xyb2Dryvp3sjwOTVbvdV+ZX13V6l/Kh4dqMi5kiz0M1tBz
 hbAfhyGVPtOmOC0DUyTnSXGW8mlZwqs9dSJEIFyp4MzEa2jDqnUMV+2x2e6bdjElPFHP84UE2x
 kFCqoXdBO7J29HJPL8Nz0G7Et+qEwSh5SWKNQp7QgQRoiwx/KsizfiyAarpIBAAA=
X-Change-ID: 20261028-upstream-s7-clk-dt-f5b25465e9ec
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

The S7 clocks come from the firmware, over SCMI, and from the PLL and
peripherals clock controllers. Add the SCMI node and the two clock
controllers to the S7 device tree.

This series depends on the S7 clock controllers series [1], which adds
the bindings and clock IDs used here. Jerome applied it to clk-amlogic.

[1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/

---
Changes in v3:
- Add a patch pointing the UART B pclk to CLKID_SYS_UART_B, its bus
  clock gate, instead of the crystal, so that the gate has a user once
  the peripherals clock controller is described.
- Link to v2: https://patch.msgid.link/20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com

Changes in v2:
- Prefix all the SCMI clock IDs with CLKID_SCMI_, so that they can't
  clash with the clock controller IDs of the same name (e.g. PWM_G to
  PWM_J are peripherals clock IDs on other Amlogic SoCs). The values
  don't change, and neither does the DTB.
- Link to v1: https://patch.msgid.link/20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com

---
Carlo Caione (4):
      arm64: dts: amlogic: s7: add the SCMI firmware node
      arm64: dts: amlogic: s7: add the PLL clock controller
      arm64: dts: amlogic: s7: add the peripherals clock controller
      arm64: dts: amlogic: s7: use the real UART B pclk

 arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 ++++++++
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 83 ++++++++++++++++++++++-
 2 files changed, 109 insertions(+), 1 deletion(-)
---
base-commit: 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f
change-id: 20261028-upstream-s7-clk-dt-f5b25465e9ec
prerequisite-change-id: 20261026-upstream-s7-clk-3fbe6f33652d:v2
prerequisite-patch-id: 9ce04eba818962dbb245b10f1709937eb8054600
prerequisite-patch-id: a02fe1ec065748194293c458aae0bd6f6e7f152d
prerequisite-patch-id: c04475f82637c268ace81e969b67c159a1b0ff4a
prerequisite-patch-id: 8b60ed5e40d0bda09cc368292cdd7cffc621fd8d
prerequisite-patch-id: 7e4acbe8258ab4bf7b5bfcaa0c7b764b011d8105
prerequisite-patch-id: b9efe5d77d21ce83acca108e1050c5ae1dfe9701

Best regards,
--  
Carlo Caione <ccaione@baylibre.com>

