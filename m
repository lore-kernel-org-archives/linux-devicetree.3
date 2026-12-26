Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798260934;
	b=K7gI5oBYQR4QAA0djyv6G4XgmOxnhag/wM0qV84MtNgEvjgeBfI7dA+0GPHKmEL7ngIv
	 ypsxssVkiCtIvj4vwDeoMdiItwurAk08aLgVT6iL/bFaBtzdogVSSh/5ygjySKZROtQZR
	 wS/dPLeYoRVMJ9cHaB2s8jZ+5umu0aimlQZiF9lZOG16bNAs8yRTM9luz7lZjKt5/NMAT
	 MBTfRYjy2x+wmhbDN1Xl3CYGemrutoji+8V12o5V3hzZG2A+MOYoJWQIzribaP+aFLoZp
	 /loLq2kScA2OVAPeH2pmwii4vOpXHtQCI9ws4Hti03IAzt/M/9baFupg+y+WyLK4YrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260934;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cGodelc2QhSoXKaEQeRQbozd9dxbuGAEviYJKNd6y4o=;
	b=xcmzO4lOBH/9K1a5jDm8+PvLIBuju8wmG0mCDVfHNdZ5TEDYsSB9Ywd68l7OgcI+Mdqo
	 JG/Qu3RITH8J01yu6TKYaEESKaR6Mkeh4/1OLihdRZEc1tPYjNdrWHA1wvouvzPmH8QaC
	 TcHrSNiwVsbHQn8ne28uhVLkI4Y8ZzKhj28uL/se9AS/foI/i3j2IHIKCOINNU5nf+dye
	 5aVBJIJ3qWP3l8Drk8gQ8kKwghYVVniTOWKIHboHutfAlAKl1uSJevfqNOT13FsYmj4B+
	 Uos1rm5XJfpRv7rk2FUBmqUKE7s+iOrycNv4cjmijre+eabg0LHtbrJvNMnbULTzNuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xsm188Eq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43C3606A324
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 04:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xsm188Eq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798260933;
	b=vUx0lx+Fcec5g6opzVVovaKoDlmCx8WKll3XZ7Sqb4XLJyMARLTnHCzWP9i3c38wIpbk
	 Q6erzn6z1RcK5ClSdP5vZnCoDQYPYMQfIR14yzU6Ven+BMXHojPeNLHv5UqKO+sv4awha
	 AR1UJ6I4/Cf3Hxohj7GzjWd9HS9qzCecNlfYz2NqGrsPvs8sC0YFdAGfczbkbHd9s/EkC
	 P3Ov3NFHqKch3WGC5nxK2kUm5Vg4rzYC7ErarOzGK4t8LOKw7/JARgkzyy/KjtHKED3Qq
	 CFnNYTJLpb9zuGFxUtCgPHEGqosNpJRRYdj0kEp6rAUYm5V0//L/3m/JmL4+X9IcuQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798260933;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cGodelc2QhSoXKaEQeRQbozd9dxbuGAEviYJKNd6y4o=;
	b=T6mfJBXlGZj+DGl6zsjAaq1Gg+ti/ix5CTrXDeQzMrCydmKkMdY4QNKUBvp5eQDDvYr1
	 qyXJVbs89+kqxKijkebhOGhtjEa5Cr4WbGiKfazMg/S7Edg77U9v8RwmfnMZyWjn2iz2P
	 eID6b4bFmNBDtPoqw8k0Kl/0IX7bQ/FHekCycJ3CBQ1K+PvYIh8M8XniE3AiTd2rFwh5Z
	 ydBQ5M1599v2hHYHj4p4r4KauwUrD4K1abVoVwxw4MY7CzyZiUbEfrFUU3t5smQDMa9sZ
	 AUKiCwR3Xk4egRwiGyBOFqSLgGTMbzMNKbBT5a/Y2PftqY/AhWu2C7zzUBCuJstsV9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 194061F000DA;
	Sat, 26 Dec 2026 04:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260933;
	bh=cGodelc2QhSoXKaEQeRQbozd9dxbuGAEviYJKNd6y4o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Xsm188EqgbjKBaOkyPTaORnR5IFqIa4IpZwlM+8sXGA72mM7LAfbHWC53H1dgnX2T
	 JoEuMTLmqG+PdyTzPDaeEYupx6A3Oy49Fmy9QVknO8rkHj252N2TEU7Vrp4UdwrRLM
	 P8cWJJ+tvJDaVEGEmn0ljXp3NQs/dtNG1Nr/KI7sPz9JMzvUmlyzumh+ht+FecCvEh
	 9I4+WPlr7yUgHAQri5Yrz/K515OEsUSFjLqq7YZO0BN5ZAtdKth250GBvkFjJadef4
	 QMs1LeA8DlOFUw/5lIU1GOLkuQuOayspFCA8oLg7gx7yYJUFypR999rk+po9kwQ0Hm
	 gzP47z8bz+vEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 96B2D57B3B;
	Sat, 26 Dec 2026 04:55:32 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Sat, 26 Dec 2026 12:55:29 +0800
Subject: [PATCH v3 2/5] arm64: dts: rockchip: Add lid switch to Cool Pi CM5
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
Message-Id: <20261226-b4-coolpi-genbook-dts-v3-2-b3988bb49215@vip.qq.com>
References: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
In-Reply-To: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798260929; l=1908;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=EOYyTt3RyqPns7gt3bQT5rGRJ83BxI0uweP+IMt9TVE=;
 b=/gjvTlmJc305aq8G9mgYQAlrgS4Tvqo2Y7jsri559ALGZJITfCkXat04OJdfjCWAc2XvL3A9q
 yL3OMS7zX8nCslBaQ6jdyqfdncOD1QiBKMBfTFg1iX0lCn97YQwSIg0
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


