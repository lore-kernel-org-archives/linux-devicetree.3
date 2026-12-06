Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796547287;
	b=yso2H6X5/+0pLXB0YUSGXj2WmYbnX90N/OU3ff1q5pKlTner1L+2nfdCz11MLy62CBFJ
	 Qfgp/YvpTdCXxmLRJZkogPht87yUVgbXvT/eTXtFGxd/GY92EgmoDk1ujGhw/gHxWZG/z
	 rtlpYLPvijXgDSCM4DOHzW/ro0L8ncITQbYsyS1OWjxrgBgyYpfoeD+EYSI/aU6OtAMD5
	 4RL/pA6Xn+c6U18vlNCQrojC7JUkkY6Z08qKHw3n0eSioIaXdKCnTdaZdaHOvZwc70Bg0
	 rhEtb0kR+HDMdlEVTzLjA8pungpIl34ZzDaMnJUoMfAQOVQctjNfNG+cDvall+ZRtIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796547287;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=TwNpkhhWqHgLdzqpofk3H7JKmTkAxevtX3luIeemlPA=;
	b=LDgUbbLr6v8C5DrQDMAt0z8FR7sAlpxcL1yaM00tuV0nntZEiAY6ohhyIO4xWc/Zv7jk
	 RyAsxT6wA0zGIavNm741/qPZ7vWmCiBXQ4fbqYHJZekRl/yTe9wccrWatw2uaTa93qMrM
	 aHbbACPJPa7m94OFHzICpItqeb2vl+NRaQcSfGOC06yLaDi6th0/nF0XOF5g6PCnDBtWI
	 LLJ6HSYwfOWpnnnJdJkT1SEsCE34CC0nhk2iaSwnXft+TytmQ+iuRSDSpSCkggYesvlUv
	 GPyZ90mHgZ+Gd+ocj9VMLmf/3otERWwnDY4R+R9lKD7N0re4TyhjvpVf2E/7yptuPdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U2uIKrRk;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36B6606A689
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 08:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D36B6606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U2uIKrRk
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 523CD4E418DD;
	Sun,  6 Dec 2026 08:54:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1546C604C0;
	Sun,  6 Dec 2026 08:54:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9FFF911EA180E;
	Sun, 06 Dec 2026 09:54:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796547282; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=TwNpkhhWqHgLdzqpofk3H7JKmTkAxevtX3luIeemlPA=;
	b=U2uIKrRknjV+ShI0K65Rs4BS4ghdxUoM9XusDYMd90USB/B91O0Iiv/cgrSIz+O98Iir8T
	9SIDUdCaxYtVrPywR3IJgHUbtBa3dHn6/LUWPpLwwJ5ZIwiQ8wsks/Zm08JQd8lx40Zr19
	fYvEEL18kDtMyMI6P51BPL0/Cjg+spmkQkU22rTMEAbdn4vNy8CgwBxWcQEmoB0QnIGT5I
	qA2vRTfZvNpcIRyuAhNbQ5emSg3gW8Zsbn6doSUc9fk08zATi3lnFMVTpeiOOIlEMP/ekX
	lrBWSdApupcV2n/331Mw2OJVYbujlMGiBC1jkRFLB8jU8p7Wy6ek/mhCcuqlZQ==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Christophe Roullier <christophe.roullier@foss.st.com>,
	Marek Vasut <marex@denx.de>,
	Andrew Lunn <andrew@lunn.ch>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	=?UTF-8?q?K=C3=B6ry=20Maincent?= <kory.maincent@bootlin.com>,
	thomas.petazzoni@bootlin.com,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: st: fix ethernet2 PHY reset deassert delay on stm32mp257f-ev1
Date: Sun,  6 Dec 2026 09:54:33 +0100
Message-ID: <20261206085434.77855-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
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
X-Last-TLS-Session-Version: TLSv1.3

The 2 network interfaces on the stm32mp257f EV1 devkit have the same
characteristics. It's the same kind of MAC, and the same Realtek
RTL8211F PHY is used.

However ethernet1's PHY has a reset deassert delay of 80ms, whereas the
one on ethernet2 has only 300 microseconds, which is way too short.
The PHY needs more time to come out of reset.

This causes some bad register values to be read at PHY bringup,
especially the PHY capabilities appear corrupted.

ethernet2's PHY reports 1000BaseX support, and no EEE available, whereas
it can do EEE but can't do fiber.

Bump the deassert delay to 80ms, like on ethernet1.

The value comes purely from the ethernet1 configuration, not from
datasheets. Looking at other DT files for boards with a similar PHY,
it's always in the order of 50 to 100ms, so this sounds about right and
is enough to get reliable readings from the PHY after reset.

This has been found while trying to test EEE on stm32mp2 while
implementing kselftests for this feature.

Fixes: e0fc47d897fb ("arm64: dts: st: enable Ethernet2 on stm32mp257f-ev1 board")
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 arch/arm64/boot/dts/st/stm32mp257f-ev1.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts b/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
index 782b4bb843ee..ddcda503cbb3 100644
--- a/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
+++ b/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
@@ -224,7 +224,7 @@ phy0_eth2: ethernet-phy@1 {
 			compatible = "ethernet-phy-id001c.c916";
 			reg = <1>;
 			reset-assert-us = <10000>;
-			reset-deassert-us = <300>;
+			reset-deassert-us = <80000>;
 			reset-gpios = <&gpiog 6 GPIO_ACTIVE_LOW>;
 		};
 	};
-- 
2.56.1

