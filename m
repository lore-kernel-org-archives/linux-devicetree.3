Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828044;
	b=irCS5l3moBHHKZAEtDWp++2pY1ZaXc0nvjRFc8hKZPtGHltrYkGx038Vmp6ppgQkm33o
	 NmAMluz3aAUc4wQSYYb+3Id8QfLN7HyyJ8srcCEj0uWkcfn6wdFJESA+XFir6PbeT7Pwa
	 L6cT6lWTzdyGcJyHabaabiDRZraR8DQbh/r7qiKyiQ3YoVvdEVOF20PiqXKMa511ltxng
	 O8q03G6T/as5Ux6PMry2hqolamo8vPOKOSt91jzetOTC90AsBoRmraltLHfFODFgOMond
	 rmQv7ha9tVjFv/FM+vF5ZN6eMPk9WtV9DCm+4Cjtcg32B35c3AXmUfKuUH4YDTVQHzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828044;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=v0Pzsdgj7dKTXhl6R6iRsH7KlD4p9cnZtJBRC8zSevQ=;
	b=1OHFKOu8WuEs2Yp3NBvrJajkRh8lRDQpgOBio0C4oVf8alF8bWbg8Y6UROmVVr3QN2mI
	 oyWvY5vF4aRj2Z8DI9iJUz8yBGIzMHCeXJ5im/3s96iNrHfiF+ffbeodovNe2/Cmo7U77
	 bR7xWM+cKebVLzBgHext2rgbeacmspvJdLTX6iJSmIzKpyYlz/qMQR+5cq6/O07F3f1+j
	 cehh3gJkg0Osazpfd/2p68BriGB7a7iKUU2LvA12NPCiNAJ6ktUMEShnmEXJikS4Ofqak
	 H7/wnjPrhYl0P9S7ElPC9B94U5uwdwjahePgiyWDFDdCzgQyw5SVhEffbEJqx9q9Vqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=none smtp.mailfrom=master.debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.master header.b=kR3ISTu8;
	arc=none smtp.remote-ip=82.195.75.110
Received: from master.debian.org (master.debian.org [82.195.75.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2450606A697
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 18:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2450606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=master.debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.master header.b=kR3ISTu8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.master; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	In-Reply-To:References; bh=v0Pzsdgj7dKTXhl6R6iRsH7KlD4p9cnZtJBRC8zSevQ=; b=kR
	3ISTu8RvOjVlO5j7dYYu6DRs+PlH1HOqqQi/DQIHhWAnzLXFG7rxQCH9CWbmaNSRHeb3CCeZ9ejdy
	ze3vR/r4cTZzinvl4zbo0tnjP3n8sLWsLULC+9+EhsNj4MkqwAJiMG8R69M805DaxVAkJK6ID1uYO
	spWqX5d/qkuZcLnzrFJsoKlOv0yK91tjhYajAyLYwuf8yZYFsDsjCY15RC1A8C0NmqfVuf2kTZtQI
	2g2/Z6gYffJb+Bd33tz0ZQQNbAg3es5gMqRciGBzZBq6e9l2+MNl7wYMN6jkmeK5SuSPfYdmP8um+
	tkST1Clo3O3mZ0d5rK8g8KQPYW19UlCA==;
Received: from ukleinek by master.debian.org with local (Exim 4.96)
	(envelope-from <ukleinek@master.debian.org>)
	id 1xjhLG-000BkH-1z;
	Fri, 01 Jan 2027 18:27:06 +0000
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@debian.org>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Peter Robinson <pbrobinson@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm64: dts: broadcom: bcm2712-rpi-5: Add LEDs
Date: Fri,  1 Jan 2027 19:26:54 +0100
Message-ID: <20270101182655.2855295-2-ukleinek@debian.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=1479; i=ukleinek@debian.org; h=from:subject; bh=2s1BUKwEGfqkJx0972yUHYTwW8+1ntAidPR7f+7GXPY=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrN+/vP/eVAwYdN+CSAm17biCeZ3+5xmGCM6Y+3 OuTmVDYEUyJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCazfv7wAKCRCPgPtYfRL+ Tke9B/9wfVfcuvj1FXt6BgY7Ib207StBY9ezQcEV0Pg90UHnIlfM47DKTbh1QaEH89ihY/8LiSA ev0vrH7GzLhyCzrwgoDIncOFIurffcJYJNYRftB2G0KNtwA63y1EWO+rxFUpe4xfAoheoVp2Gh9 nL9Wje8GQPNDzERHPL4zNiHNdoFau2Y0ReAz8+atC0+TejNUSlFDSEvXW4E+48oCmUJM2nLRVDM rzwKZSqDa9HlnkPmYdhmHFSEztFN2SzFvdew67Iujad10FFAtHes6+2s3RfMRbocF1R+AmP3AUI HAAJO1mx13oGehZ/M60a17WQq5qncnQO6vkBPHj/47XZyLKu
X-Developer-Key: i=ukleinek@debian.org; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The rpi5 boards has two LEDs controlled by GPIO, labelled PWR and STAT
respectively. Create a gpio-leds device for them.

Signed-off-by: Uwe Kleine-König <ukleinek@debian.org>
---
Hello,

I'm a bit irritated because the vendor tree[1] claims that the GPIO for
the STAT LED (called ACT there for legacy reasons) uses GPIO_ACTIVE_LOW,
too. But I need GPIO_ACTIVE_HIGH to have it work as expected. The vendor
dtb has some override that I might not understand completely?!

Best regards
Uwe

[1] https://github.com/raspberrypi/linux/blob/664804e82bca22c2e318d8b626e5d2b235e73466/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts#L23
 .../boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi   | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
index d81498fd57db..6bd3da1a11b8 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
@@ -71,6 +71,21 @@ power: power {
 		};
 	};
 
+	leds {
+		compatible = "gpio-leds";
+
+		led-pwr {
+			label = "PWR";
+			gpios =  <&rp1_gpio 44 GPIO_ACTIVE_LOW>;
+		};
+
+		led-stat {
+			label = "STAT";
+			gpios = <&gio_aon 9 GPIO_ACTIVE_HIGH>;
+			linux,default-trigger = "mmc0";
+		};
+	};
+
 	sd_io_1v8_reg: sd-io-1v8-reg {
 		compatible = "regulator-gpio";
 		regulator-name = "vdd-sd-io";
-- 
2.53.0

