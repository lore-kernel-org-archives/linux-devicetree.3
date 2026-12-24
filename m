Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117486;
	b=ckIxkkVJLPe+xt4XoMCLTt/Sn27kVtUUlHASGJfvqoYTDs4Jpg3vxfAiMnMFHSc4cUT6
	 YX5dwNqKCa4D387hit90zoRTdFEg3wJNv2IUGkco0TP85GOImbW1AHnijK2gD/iyeD7PW
	 mLx7K5JzPeXkBJ99BX7TNXc9aQsf2v4P1MCHYheAuKK25bLfUZHa1w9awKcvodEBENQia
	 rvB68lBoHON3eq8g++RpxxHvrSB235OPpFkK1J/8JolngQczXdsMByp669TfS0iQu7RXX
	 fU7/la0O1j/k5iJ3Xu8DWMv7ZpWM/H8p7cpJDxKOCDd32GhMFIgDPnMS8suFvRtfPXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=42whbtP+WgI6elFzD2zOZiaDty3vxwMe+M7IddXo/g8=;
	b=RmeNe/imn1Xr149/NROfj15CD81E0EZQ0ffiBbABhxoIMyOfzgQzGWbJkxdS3sG4bV2r
	 FgnKhUWvEXD0USFdKMUqR5eYanQljOz6RmoYY5ny3JHApPpIl9ujV8hg7rhcRT0ZVANHa
	 ftcnxHkabmsJum12umEa0iilAzUzOkqP2+k7rlQgIo512DYZcB3v9kHGadS0AsF0eIRBX
	 Jv0IOsIi50nBianqJj5FiwZy+Pt1DfsmZZ4fi7kjd5rzF6IS7pTFv/3nMlPnhIzC7kbU9
	 uY4KPFLsTw0Ksk4CoqLyk6AeVq5bo9YHX0rEEvTzXMybAWcTRv5YIsLqZYa3hpTkPGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=FuT51i7x;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9086F606A320
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9086F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=FuT51i7x
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so22083125e9.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117484; x=1798722284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42whbtP+WgI6elFzD2zOZiaDty3vxwMe+M7IddXo/g8=;
        b=FuT51i7xRhtonMO9gDKJ/5ljBizfuj50bS4PMfe9Jl+DYanyqFiTUKJkzMBwIJQG+c
         G19+bM/jC6U0a1AgpbxCjuSXepzk8c4qDYeUiF6fiA786Vv6ZrJQO32gIQzW+tNEkr87
         i3aG02SluUdQisEMmm5TF2TgO1mS2GkJvxr3dphCH8q07fMQSjVdta7cnvF/cgSWjdzE
         HBOCK/EuxbXzEULwPHu4WSCoLypcYVYErvwf5IYA6tBh/47jplFKU7Nx7R84Q/tIPKrS
         nlOI1aho1hP13oCpT4q8/64ejiazL+M+RqyyxO+lU9VRLaPR3ERLQYQtj7EFhEAkUnCQ
         8lJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117484; x=1798722284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=42whbtP+WgI6elFzD2zOZiaDty3vxwMe+M7IddXo/g8=;
        b=BMYJcSf6SOn0gfaFtJUPVZVRhwOhowMRlWROlOswI1nQEKv5y4De5zSzzPY3pTTYAE
         H+D2/CFJqAgBkMtQqG3wIFJBXDFD+TZy+gG6eJqEu6nCgtwK37ZKcyjaWVxdlPZdr23y
         21oS+xPa6j+27a//m3paPGrRfI9fobo3i1a1F/OSaa4BxoNBpph2ts6RhfCDSklM+rxk
         6Bz9MdtKKZ8x9qJoZKY4kfcS90CdmXDbEEBqvz+gUyeANEzahr8H7+7htJL/4vswbBrT
         D2Ue/6auSGRI5k50Z+JVSFWcSnI+4CVW9ltWqyRgc/FMUQ+30L16tG1+1gqAK9b3C7Bm
         w1eA==
X-Forwarded-Encrypted: i=1; AL+hErGFa7uuRASWEdr4ju+HhClgiDFSbsgpGsFzDQTk2R0YzcnGnE8Gr+1OytmEE5aiXrKK0ADWDwyNN0GF@vger.kernel.org
X-Gm-Message-State: AB4q+uGWi4/XwYlDAX6N6n00XLQdOGPhcuTiZ1MyMraEcTMFMDKazprh
	py06wVl4kI3n+hfkldb9ihNK0RsZ1cJpIhUmpNYbGIN9UPVtWCtOMW/i/979bsdgM44=
X-Gm-Gg: AZFdTZefOsYbuwKXcxEYOAK5qgtnTnK1qy+4X0XOjS2a9TDWPotOVVqGqqCJJZHzZW6
	87XcmsXjd8RnGXKwInXsausQA4grInJItRbSPo5hZkSf+wu0Gm/XpPtuyaf1wHnIOtbOpIiUZ3m
	vjy+GnCIX16jhSMauecq+wurSfifxYgHAtscEQLeYPF4bBlNZiG0JtOWBL/q1LJQayWrGi7K2rh
	LuhTADQ8rRRm8Scl3ZayKx9iLp4puwxRX3BizG7he0C1Db+M74qrONwbMx39CSV8sRaXON0bylX
	7tyVnPhdjcasquAen2uj/xtmGEELaXAFDycUrimJIkJgfcjSPcB5x3eKxlFnDMy+/cQ2A7/Hhm8
	mty5UC0rUozSVKCtICqjUifO6GGs7VA5K5a+fdV1pAVqP+m1PWBzikeOcqI0c80ke59WitwfwiE
	7uzqVrXMXJhxk9Y9qDehuPv5qteQcAzlxhBrs9E6L/XF4imL8Xbzy6288MpnpONmcOQ5H1Wb2Fl
	5lgBiSrrvxPVMJXVCfbfbMuHJfFS5YQRviRfm1vYQHjMMBlAbL6r9D7w5e9xBisL5iZGx35EpYw
	99uhrOI2TlQAPKAtoaNoXseDU5TFqK616MgfP1XcjJKNcJsdBZJ0QgE/z/nbBPKjGckJ5wZhUx/
	d0yiNzo5LcLmyUa2T6pQ5h0wDfjA=
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr156888485e9.10.1798117483800;
        Thu, 24 Dec 2026 05:04:43 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:43 -0800 (PST)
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
Subject: [PATCH 5/6] arm64: dts: renesas: r9a07g054l2-smarc: Document CAN transceiver standby control
Date: Thu, 24 Dec 2026 15:04:21 +0200
Message-ID: <20261224130422.481754-6-claudiu.beznea@kernel.org>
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
standby state control of the CAN transceivers on the RZ/V2L SMARC EVK. The
control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
set to the OFF position, which routes the transceiver standby pin to the
SoC GPIO.

No functional change intended. The defines are added only for documentation
purposes.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts b/arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts
index 43c456ffa63c..cfeedb42abde 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts
@@ -33,6 +33,20 @@
  */
 #define PMOD0_GPT	0
 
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
 #include "r9a07g054l2.dtsi"
 #include "rzg2l-smarc-som.dtsi"
 #include "rzg2l-smarc-pinfunction.dtsi"
-- 
2.43.0

