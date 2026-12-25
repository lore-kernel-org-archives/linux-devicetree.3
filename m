Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221022;
	b=grGwbrLl4vlPev3hR6p5oQAuGtVZ+NwOJhmTwJl0vPz9ZkrooYJIP73QygVphXLiu6wx
	 vJi2qF1/GVGRxbGslD9GMaW6FnkonkEJl59mif31Mpyj9A1WY10Qi2y/AU58gdJXRCcOY
	 kpE7/CL7cg9mZVc3qhgDw6vMBwU00WclnNIsHJ7mQ3xA+YOxh/4Pgev1c4dFv/xtQ3Xts
	 4/hynesFvBdMwz9mKRqJfac4n4eqH5ZPh609J5ucNhRB+8FVtl+H0t6nAneOAyOykmd6f
	 b3XnHDRtN06SSuDvQKmT3bsXdpx1TgnuxYkieUuGmahwjpKburuL1szmVGG1ZCUXxlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221022;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=s50pEQQ2fAJYfEZWRcyh5RfhsQP2wEBlFIeaUqDXW40=;
	b=II7BVRj9Mxki7V79reNfsVVmJKm+57eQrc1+O+0xh81SdbIhbV14mKxr0qMcZ8vK/tbr
	 sV2FrFQSnQQaBZwZtFvkaZcKu/vHBK39DN+z3ZRE9uLJc1rO3pKQtqsb2AI67O6tBGpwt
	 mz9KTEqb3QkPL6Ywcsc2LHOM07GY172Z3mht6LbbYqKXjGS/7W/weSfkTlAb24BSGnIPc
	 fEW7S1W6mZE5kBuZ42u2V5xsmbklbfLwc/LV9ncaLWHpniTqyMuuN2aNTFzwmre65+ASi
	 bdq7f9VucGIwBRMwjRdE72TFVnzas9S9LyLObOqauirDhT7SX017Z+apKP3M1yiyH4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=PUFgiSH+;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA70606A320
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 17:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA70606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=PUFgiSH+
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jwtYQ0L8PzMlNR;
	Fri, 25 Dec 2026 18:50:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798221018;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=s50pEQQ2fAJYfEZWRcyh5RfhsQP2wEBlFIeaUqDXW40=;
	b=PUFgiSH++95A0zWTcHcGe2cAjfxodoFeKJmIJ2V0qWTj4C29l6F5r8UmedWkJbS3fJoWxY
	2j90C5uRUCAcCE9/0X1X+yXk6TVzgPVk6Z/MAo//FBm6iRiIkSD5Zs0EfIXXmmpZg4ICqx
	KKC4+AZYfY5j9nB9N2+GbUM/BI2YKgilzOBo46ntGntnr0M/Zz176iGOdXUs07hCvE/TPR
	u5eRYy71CIDUcsvefDFUKMW8eIHd8AxCrISvIlFya3xrhabcJQZWkFyIhDVPmks+DSBwJ9
	fbJVeYfAw57UWzX1E7G6A3Y6rgolUzqo6W1R6QNEe1BN2Nps+G8/PCtLt1fp+A==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Sat, 26 Dec 2026 01:49:41 +0800
Subject: [PATCH 2/2] arm64: dts: sophgo: sg2000-milkv-duo-s: Fix pin
 power-source voltages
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
Message-Id: <20261226-b4-sg2000-duos-uart4-v1-2-a3468112b067@mailbox.org>
References: <20261226-b4-sg2000-duos-uart4-v1-0-a3468112b067@mailbox.org>
In-Reply-To: <20261226-b4-sg2000-duos-uart4-v1-0-a3468112b067@mailbox.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Joshua Milas <josh.milas@gmail.com>
Cc: devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 sophgo@lists.linux.dev, Shuwei Wu <shuwei.wu@mailbox.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798220997; l=2189;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=wdLSwKGJQ5z5rEgUdTeSvuiQcHifPWaD/hvCSnB3nlE=;
 b=J127Ji4k4YwS1AkXTm2zdLOVUVqmFsEnzi97Fxi+uNOUokYS1rHONqv3CEvhBmkpddZf1mcjK
 Ieq2gdnjng9ChCoBxKS2FHAstOsQe7rEHQfzzRr1W9KyzG7qWqbrxXi
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-META: p3bkbh9isrqip86s5d8nj8txc5z7ymri
X-MBO-RS-ID: 5a6658ea48d7b4089e3

Fix the power-source values to match the Milk-V Duo S v1.1 schematic,
where VDDIO_EMMC and VDDIO_VIVO are 3.3 V and VDDIO_RTC is 1.8 V.
This avoids a voltage mismatch when probing mmc1.

Fixes: d5e1ea5b05fe ("arm64: dts: sophgo: add initial Milk-V Duo S board support")
Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 arch/arm64/boot/dts/sophgo/sg2000-milkv-duo-s.dts | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/sophgo/sg2000-milkv-duo-s.dts b/arch/arm64/boot/dts/sophgo/sg2000-milkv-duo-s.dts
index 78a257839f6f..99169198b859 100644
--- a/arch/arm64/boot/dts/sophgo/sg2000-milkv-duo-s.dts
+++ b/arch/arm64/boot/dts/sophgo/sg2000-milkv-duo-s.dts
@@ -40,21 +40,21 @@ emmc-rstn-pins {
 			pinmux = <PINMUX(PIN_EMMC_RSTN, 0)>;
 			bias-pull-up;
 			drive-strength-microamp = <10800>;
-			power-source = <1800>;
+			power-source = <3300>;
 		};
 
 		emmc-clk-pins {
 			pinmux = <PINMUX(PIN_EMMC_CLK, 0)>;
 			bias-pull-up;
 			drive-strength-microamp = <10800>;
-			power-source = <1800>;
+			power-source = <3300>;
 		};
 
 		emmc-cmd-pins {
 			pinmux = <PINMUX(PIN_EMMC_CMD, 0)>;
 			bias-pull-up;
 			drive-strength-microamp = <10800>;
-			power-source = <1800>;
+			power-source = <3300>;
 		};
 
 		emmc-data-pins {
@@ -64,7 +64,7 @@ emmc-data-pins {
 				 <PINMUX(PIN_EMMC_DAT3, 0)>;
 			bias-pull-up;
 			drive-strength-microamp = <10800>;
-			power-source = <1800>;
+			power-source = <3300>;
 		};
 	};
 
@@ -74,7 +74,7 @@ i2c4-pins {
 				 <PINMUX(PIN_VIVO_D0, 7)>;
 			bias-pull-up;
 			drive-strength-microamp = <4000>;
-			power-source = <1800>;
+			power-source = <3300>;
 		};
 	};
 
@@ -152,7 +152,7 @@ uart4-data-pins {
 			pinmux = <PINMUX(PIN_UART2_TX, 5)>,
 				 <PINMUX(PIN_UART2_RX, 5)>;
 			drive-strength-microamp = <10800>;
-			power-source = <3300>;
+			power-source = <1800>;
 		};
 
 		uart4-control-pins {
@@ -160,7 +160,7 @@ uart4-control-pins {
 				 <PINMUX(PIN_UART2_RTS, 5)>;
 			bias-pull-up;
 			drive-strength-microamp = <10800>;
-			power-source = <3300>;
+			power-source = <1800>;
 		};
 	};
 };

-- 
2.55.0

