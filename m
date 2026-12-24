Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798129181;
	b=tt8acQcxhf+xV/KTAlPW7XWQpmm/qx8sHlONUPJQQzC5rCPEVdhDlxsizAZfMT3arL4a
	 0PoymSgClwruD43yHbrlphyYPEplatZcDv3PuC4w5vD9WE9i8U+wWs0W6lIK663OiV7RI
	 l6fF5U+KFLd080G70vZxpHFQGCGQ8dSZf0QWLIk4q2x7h4hEbau8OSe/DPMDKNz9IAHUb
	 QGUlAO03Cy3jK9W+8eE1eoCe4gPrSWo4hghf15xd2+aMdlzTD1/DC5VbPWgwyoLNrLGUU
	 9wiRw3O/88v+wDnM5Q8iLz2rFHJFJxxPW/d0Sa4c3VXf4q86Ogozp0b8BwqUvsLp/Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129181;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cGodelc2QhSoXKaEQeRQbozd9dxbuGAEviYJKNd6y4o=;
	b=DPd2wu0nUtLoFOzLmBA7oy/h7H4LIHB6yVr0asykpmdt325IQBFNZLW15ggZy4mUM9gs
	 mFxyuWczUHigPgYMihGZQRzOiqcYqi5bIFs9/Kxb6Rko9e08W81hUSAqX0bKfGWAOQdoq
	 UJizd9gvMhyU1mKnqS+7EIhFQRsg1EznbzpwGoq97RRttvasrJqNJkKcV0vkdg/U7nwl8
	 e9Am8l4LNfFS32Ky773ouz5eQWuaYF5eOZqrTyVBWoa8030JYQSNvKaXXMC5HUBIWGUNy
	 m6xZoZO/Lw+tWVTL0+fXLB978YgTWclmYENt6iq+fg/xvMan1kvtQAeGZIcJGnb2qAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkzpwPpB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6AF606A322
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 16:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkzpwPpB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798129181;
	b=o6YD56LcpN8XtWPpxr/sgIHkfCWpMDxguZAx231AuaQq95DNzTpfPcz2GzFjQTycLWli
	 pcUxF/GOWLvVoI7OtagcVXyxm+kZ+Nmfb0PZbv5IsgN6F2uzGDOu4dyjR6s30aLmTDwMk
	 JuMG/y09vHuTmEeR70bPuIjcPuiyKKbN9vre8a7Px3QdiPoOXQ0W5N3ARDEnOmoUPNInT
	 kXQhM0NLe608OcBDd/KZj4vg0o7IbTx4sYFnm4jEp1J1q9oLF8Hss2zxH/WhiP+Xuucf/
	 FAxIQvfVrkOKAV8GzwuRkYSwgzvDWr7TfwaEayCqRrblZR1I/uG52nRPTUHefyHtN2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798129181;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cGodelc2QhSoXKaEQeRQbozd9dxbuGAEviYJKNd6y4o=;
	b=H6n+dtAMVDcvpw6Vx8ZWSrK6AuG0ysmfzcOpm5lKJrsO4OVSVE9n4TM588KUuAHU3xSo
	 I8/jgtBFvZtr2WVW2JuMIX8JBp2Wm2JHzNsXJDfdngH4a+TY00GCYZrwLPGF9nTmFeVnv
	 kgeFRr5MixxKSRJ+rUKOdXKU0stxQU3fBZ8OCoGGVy4llv5QCWxI4J1ijqFaKdhmM0RO5
	 09gf3vnauFzQ+kfJPchuelgAa0YTvDDHyTfEX4HAcqPDsZU5wkMcin6BGuxr6o/wPFxuo
	 Cx6M6pajdGx4Fh7PMPP7FLbt7d6s3n1YLqJAct/hMJ38IN8/ueF0jbhmD19zBVkpbkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 23D9A1F000DB;
	Thu, 24 Dec 2026 16:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129181;
	bh=cGodelc2QhSoXKaEQeRQbozd9dxbuGAEviYJKNd6y4o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FkzpwPpBH4lbPdf55f6P7q4cBsmCvIQRCHs3JiTsy3r6qSRU/IfUxudi6Y1QaOzXS
	 gf4gP5IXcQVsi3MR10rZ8HQS7xvWokx9Sf+f08sokVJkie/G2GB3hVeIdxn5bgcpvs
	 rnMvWJErus6QRQVD2JD6DMa1jZArxSS3EUF26jhf9QMPSDX0tZn2BpHdV3qoHY/RzX
	 zVdVVQpdolApVZMQBQZ1pha6e+SJ5QMq1p5h31IZ9sy1K0lEbinQmqzPCe+zYn8I9d
	 URYsslXpSgGjXZ76aF8DpNjw33n4907N4QZemjkeCZuUudl6IIohW2CuvwXKL6Bhqi
	 6eZpeC/66LiCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB24C57605;
	Thu, 24 Dec 2026 16:19:40 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Fri, 25 Dec 2026 00:19:39 +0800
Subject: [PATCH v2 2/5] arm64: dts: rockchip: Add lid switch to Cool Pi CM5
 GenBook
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
Message-Id: <20261225-b4-coolpi-genbook-dts-v2-2-ecb1fac4b5aa@vip.qq.com>
References: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
In-Reply-To: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798129179; l=1908;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=EOYyTt3RyqPns7gt3bQT5rGRJ83BxI0uweP+IMt9TVE=;
 b=erG7SdKeKq+uC0GIUAK2tu0POtu8r/rwsJvAcDuGaInG5w8dOjwPQg2QIMGjKVwLmKT3eoXo2
 qphgxTW7muTBvvVYen0bGlli0Fa30lX/pzvU8beC0h1twmJq3Ex2d/4
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Reply-To: Pnut@vip.qq.com
Content-Transfer-Encoding: 7bit

From: Ruiqi Liu <Pnut@vip.qq.com>

Describe the Hall-effect lid switch on the Cool Pi CM5 GenBook carrier
board using gpio-keys.  The sensor is wired to GPIO0_PB0 (active-low)
with internal pull-up, 20 ms debounce, EV_SW / SW_LID reporting, and
wakeup-source with wakeup-event-action = <EV_ACT_DEASSERTED> (matching
rk3399-pinebook-pro.dts and rk3566-pinenote.dtsi so opening the lid
wakes the laptop while closing it does not).

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 .../dts/rockchip/rk3588-coolpi-cm5-genbook.dts     | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
index 37d7b82ad..66e641d99 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
@@ -6,6 +6,8 @@
 
 /dts-v1/;
 
+#include <dt-bindings/input/gpio-keys.h>
+#include <dt-bindings/input/input.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/soc/rockchip,vop2.h>
 #include "rk3588-coolpi-cm5.dtsi"
@@ -36,6 +38,22 @@ charger: dc-charger {
 		gpios = <&gpio1 RK_PC0 GPIO_ACTIVE_LOW>;
 	};
 
+	gpio-keys {
+		compatible = "gpio-keys";
+		pinctrl-names = "default";
+		pinctrl-0 = <&lid_pin>;
+
+		switch-lid {
+			debounce-interval = <20>;
+			gpios = <&gpio0 RK_PB0 GPIO_ACTIVE_LOW>;
+			label = "Lid";
+			linux,code = <SW_LID>;
+			linux,input-type = <EV_SW>;
+			wakeup-event-action = <EV_ACT_DEASSERTED>;
+			wakeup-source;
+		};
+	};
+
 	hdmi-con {
 		compatible = "hdmi-connector";
 		type = "a";
@@ -296,6 +314,12 @@ bl_en: bl-en {
 		};
 	};
 
+	lid {
+		lid_pin: lid-pin {
+			rockchip,pins = <0 RK_PB0 RK_FUNC_GPIO &pcfg_pull_up>;
+		};
+	};
+
 	usb {
 		usb_pwren: usb-pwren {
 			rockchip,pins = <1 RK_PD5 RK_FUNC_GPIO &pcfg_pull_up>;

-- 
Git-157)


