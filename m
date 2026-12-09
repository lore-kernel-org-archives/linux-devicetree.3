Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824539;
	b=m+QXqHEepSM2EXvb6Hwnd02oB5VMobhBR4O+T37sgwEJ6kefY29qUZJbBYy3oJjg1qQC
	 RQuhA25Lj4rX0GR34FDaHp/kJPtEWH5/e/1BpfveRFcWy4bBmA0wm2/p6iqINMErEOLLT
	 9xxO/qEQm+Ox5F9E9wAeJVpZ7/+wz4Sxakp0rmrAQ0P+e0DM5P7so/nrRWKFoiYr3IOGv
	 CkHIwHxI82ol1Jim97XeI/JkEcs8rrHT2Z5Wf1R5QtCfzqxUgzG0xZvgRgRRNZYHRIkPs
	 KuQj49I+Rfuco2+saN5IIWcdAK80TJjeHysHMepXju4iPNl5r7jqetW9S4bibtwfBNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824539;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Jiw4t/ux5tdRqhcUBEnjagvS48uNFt0bFydXQ15mwps=;
	b=cA/7IIDBLT83LAts6O+QeVKUh9Ruom8nD/ngArEVuZEyhnnW+zK0yNccPTeEW1PA8wTw
	 dqvS66YO9U2+OowycS+5R8OvZGDBQoG5G+5E998S/ZwDdUOTnJ+wl7ml6jzQ5XEy9LZ59
	 GmdIDO57zCkKIo3raY6o8Fk2i1p9K1jkeZePgqEhYnGOYB9KYdr72drSzpk3hXilkYAd+
	 +eZNMPxjvGjUWjaQHshINqgLl+CxM8+vVxYbYv7rt/7c2wzUvQ8gCeAfpZX77aqU/tAuA
	 2PA0WuRYiadS89JiTXrN2yPKVi7QExs7XyYSZp/n8HZaBoqgRlqBaiWS/3fX44sk8ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TpU3lIXU;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B80606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 13:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B80606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TpU3lIXU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0C7601A19E0;
	Wed,  9 Dec 2026 13:55:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D53EB601DE;
	Wed,  9 Dec 2026 13:55:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4F0B311ED185E;
	Wed, 09 Dec 2026 14:55:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824532; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Jiw4t/ux5tdRqhcUBEnjagvS48uNFt0bFydXQ15mwps=;
	b=TpU3lIXUaSqPWFvMiordLM5svleJ7M38+EBrxXBU1VcmnsUx7mg7Ab1UlmQSq4erzEoO4j
	IR/Cer0bL8c8K91uIyMMlKCZ6QkxnAbaei5w7810quxEI+GK9TZfViOalqGQcWdvrNSngX
	eJZYkhYtBV7n82OAu1yq/eOukZg7P23F/TQqLuT4t4r9UxsBAdeJAoJ6LKGWtA60AUjaEK
	AJCbmWZ0vIX+vOW97fLHJDJYz63WRr1BeA4Jlf2drU5yRI7AvrMgMb0zTrlK9Lx1xdlEGZ
	5AcanON7EUl7eac/Q9iPberPjguphAuzubq1qq3jIknJyz/MBvJ1HumgUiGB3A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 09 Dec 2026 14:55:10 +0100
Subject: [PATCH v3 2/5] arm64: dts: nuvoton: Add QSPI0 node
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
Message-Id: <20261209-perso-ma35d1-upstream-dts-v3-2-ea3af72cf809@bootlin.com>
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
In-Reply-To: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org, 
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

Describe the quad-SPI controller available on Nuvoton MA35D1. Bindings
for it have already been contributed.

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
index 7228ad4735b5..9eec44128d28 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
@@ -431,5 +431,16 @@ mdio1: mdio {
 				#size-cells = <0>;
 			};
 		};
+
+		qspi0: spi@40680000 {
+			compatible = "nuvoton,ma35d1-qspi";
+			reg = <0x0 0x40680000 0x0 0x100>;
+			interrupts = <GIC_SPI 57 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk QSPI0_GATE>;
+			resets = <&sys MA35D1_RESET_QSPI0>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
 	};
 };

-- 
2.56.0

