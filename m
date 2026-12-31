Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750339;
	b=lTiLKTigVdootXfwFpuI3utM8im2pa/5EfTY2MFZENaVFa480J5HVaenq4+68kMStfrQ
	 zZTpWDKwA0vK3wBfAJl1+Fq40jeBz8+uBcS4tY2kfB88UlC3c76hhfGGg6A5QIAk6koN0
	 q4ZhXRIoBJaSd7Rqp7h87NuFuQ8GNVQHXufCSxbfTYlDX/MxJ7PiWdlsZ/VyNKsU/cy3a
	 1y1EcPiNfyamTvM1xUiuSpa0/lCJNWm2AvrJgJfZrg7j3OgqtoymNgArNI4MbGrx5NRA2
	 enMktglg/m3gCfE3wNoAYjJCbeP6UlAEEb+fIv5zVylh6pi98id3Wyg6qMR24E8LI5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Q9auhw2UdMDlUNoHt6zkIyEKB19DE7dqZF41j5AbTW8=;
	b=pQbq4W12U9/PoK7MxUm9qyYVdnNmoCahwIwL6J0O8M0x53ZOzfrsZgkmoCFfokp5ytvR
	 zDpczoDEhZ9V8sJW1wChM8xidLPe0dXq6Z0FjBlQrIL/EpIUyXBNGtfzy44Y92p2zHjhF
	 acgEPJZNuH4jwkjZsGs8sG5K9lHwvGHxLFKktNHFVdhSeWtqbZ/f5EgZ8uqD+TQs5Xau4
	 3anrS9BWMHmxApfPP5dQSB80hinhwfYIgkzOdoXLv0DOVC1RMCLuTATJmwT5u2zltT5tk
	 XGlBGkhSu3kqauxUJ0Bk1cRMc6TyCZLuoKKQcl7FMqaiD5vB8UAh7PGC0lFx7X180sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=pgPNaThV;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214FE606A691
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 20:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 214FE606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=pgPNaThV
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1540b4945so3154966f8f.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798750337; x=1799355137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9auhw2UdMDlUNoHt6zkIyEKB19DE7dqZF41j5AbTW8=;
        b=pgPNaThV8A5Z+McRf0J4dfSU12waxDx0H156iyqLawSAzEUDcFsUnCxlX4vexbQibP
         +BHA071dfEtaXoi7Ipm6RytZX8iPaRrTyeerXHMU7MeUnUOjDKpFL8Aa+nRwF063itxw
         IFib0FnoZMshytKXlrgTnxcLLieaeSZm8MbOwwYvODILELEGkka2jCn9hMyy6AeVCkWj
         eNqvllxnbKs/WTPxLwWFzxeMWJ/JyMRcQO8aNH3QoKvwd9mhL4erGPJhE4P54RRfXScm
         tQHnmOdWx1b+DMesKnCcZsOCZcOHAZWHK4g5GkW0BAGIDQ9PrBfVMVqd1dfWjzz/hQD8
         70+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750337; x=1799355137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9auhw2UdMDlUNoHt6zkIyEKB19DE7dqZF41j5AbTW8=;
        b=w4m2ilDX5nODgYT7kDYnJWiU2pyJK/JnIf04oXTEzdk0o3MbSl+t04PYABIv4TSxPP
         Js+l4QkUxvYeNBvL96jG4saOYsyS/E6zHBJHiU0WZ5szKn+rEzYWKqWBWS1HFKZCNqzY
         w6XZ8voh6gYKrLiQfzs3rQdUMm9kQX4BNtvFWFXzOnCvtA8kgZzBLBjOAcLw6BbSI3wM
         uywBYMVUSXbAqWevqnd4Nq8qavwXeXJ6SEo71wPaSV9zeIpY+8ZTLreQtXzl0CHqQGb/
         cACNMQ+fTrfr7PuG2fGf+c5zsx561huqHvQGnb2JnVGsq9HDIh51j8GhX74mMuHOGwlq
         aROw==
X-Forwarded-Encrypted: i=1; AL+hErHzH1cztjRSszM1iqdiBIQrSzYxoEmsjAHoeyhI/jtmrhN6uuZhvp8ni/35JkpOV3vBrRfZTE3sq0Hx@vger.kernel.org
X-Gm-Message-State: AB4q+uHcv7m/IIOghP9/3nbCseiJeuKQAKxJo3SuyRHHVeflAsu3ykCJ
	CDDoVxrCo+eJxgEPNpfo7DHsdX2qUf9bQij+UlDjIhLma92Lbgomqa0NjAeafP01/oc=
X-Gm-Gg: AZFdTZeF2Elyn5NDsf3ED0SuL/X2V7pGEjXvDH50Lny3LVgzkW279oYXNfoIMe1x7RY
	0BtokMB1bwQqaMUJg+UrgpzFH22gbLn6RRljtWJsZRX9iqkA+zEtCu+W8ENHWpdRO4iholPG3dT
	0QpG3PojinCkPboFAqCTCsFY5WjeGd7Ir1YGhLUmPHtcDVytkGtB6Hn1grfsG2H28Vmw90Z+0aW
	S0u52Yb23nSIm3EJhi4U6FVb5AXWeRZvOAWTTEJ0gkSYoIVeFq0PH+rYrhHzrCFBzC4zGsJFCxB
	puaWNaSAi/uOG1ePzzFjE0wjQjTOksvJdUU1FbPe0dXJpGnLeFsvDL7Ijun4Z/C+3qTF73zgGv4
	ffuEM85h+LznfD+sRzxyfMaqR3a/84Tkij+2odTjgtAdwhuZgRw4F2B3NFM1nXALNY7e90VbTm0
	D7Gioo2HHfcitX3P8koVsMtFmqGS9tD/haDiMVT9WVwCOZXr8T/DllvDlbNaamp+q+tbB7P6hTr
	bKo+7pqklmy54d8YxaxhrJqEWKoiQcI44HkiLyB7iwBt++RV+ZY5GM7L9H2cGHow0nFDJiXGrTQ
	Twg//uJBTxuDO8u+BE1ZdS+2SL57VdT3aQsUAdSHXQ/X+djApWWEepQYid/BBRi74V71iy0kQfx
	42BswEtfmYQI+OW34/kSIcPoholNhlnLVC/mmmg0KyvQ378Ajog76Xdb8aeEdu5VR46DxgAopu0
	Ha7bziUMRaATJFEhSWLSnc1URvtKJftM6I0Avi/DA=
X-Received: by 2002:a05:6000:1883:b0:4ef:f89e:1d2a with SMTP id ffacd0b85a97d-4effb7b5f1fmr46213407f8f.7.1798750337654;
        Thu, 31 Dec 2026 12:52:17 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70883289f8f.6.2026.12.31.12.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:52:17 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
X-Google-Original-From: Robert Marko <robimarko@gmail.com>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	adrian.hunter@intel.com,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v4 4/4] arm64: dts: microchip: ev23x71a: enable eMMC
Date: Thu, 31 Dec 2026 21:51:18 +0100
Message-ID: <20261231205203.1472700-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231205203.1472700-1-robimarko@gmail.com>
References: <20261231205203.1472700-1-robimarko@gmail.com>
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

From: Robert Marko <robert.marko@sartura.hr>

Enable the non-removable eMMC connected to SDMMC0.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
Reviewed-by: Aubin Constans <aubin.constans@microchip.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
---
Changes in v4:
* Remove disable-wp, which does not apply to eMMC.

Changes in v3:
* Add no-sd and no-sdio to skip SD and SDIO probing on the eMMC bus.
* Add Reviewed-by tags from Aubin Constans and Claudiu Beznea.

Changes in v2:
* Remove the unnecessary maximum-frequency property.
* Expand the commit description.

 arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts b/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
index c0ed3013e877b..b15a1f0e84044 100644
--- a/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
+++ b/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
@@ -476,6 +476,17 @@ flash@0 {
 	};
 };
 
+&sdmmc0 {
+	pinctrl-0 = <&emmc_sd_pins>;
+	pinctrl-names = "default";
+	bus-width = <8>;
+	mmc-ddr-1_8v;
+	non-removable;
+	no-sd;
+	no-sdio;
+	status = "okay";
+};
+
 &serdes {
 	status = "okay";
 };
-- 
2.98.0

