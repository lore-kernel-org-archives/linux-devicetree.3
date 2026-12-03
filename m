Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796288047;
	b=FSUYXlJE/cL3amSbUd6Dq0LeQ8cPTsZ9Y/w9i44LYWrktZ0L0fYnSuLMITX1rOvYTns7
	 aoV4xoECH15+P8x7+x2YA1iE1c+20Ygdg10VNQRt0RDmmIM5l+wBA2sA8MMrAsh9WM3dD
	 RUKjioSRt6ly5jo2zLKofL6UDwJls5a2JPatvWdk/Pzv0TbZ7fDGadZnpXPY6aKh1Z2SJ
	 4Mi3fgDSPEBDvixqcg0ihLeCzdrR1XSJc1EOmlkOW7CzXqeoQHYwYDtcRgxGXxxqQ76vi
	 KA6YRtGJAhHIbECBWZzp7xbpIY2RcE+dbKVHECkEu4a9XoeAG3se0F5ydUIzPQKYKNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288047;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7qU1EZpFQ981LxQ/YDTEnBIzKBz/qTbd1uvs62HkSqY=;
	b=euJ5DEd5xu1lB7YqmSMFpVB5fOJs+G34PWMC/xk7oCGBVKU3qjoYMvjRVspZP3U5IXM4
	 ZefVPb8u0FeDgzTXC5iFrenxS3lKIpfQb4iGorYnQe0C3gcsY6surQ4QYMCImjGLjMUKv
	 TwygzViSTIZt3wqxsnIQmstHO7Z6S54aOFpASPez8DUdKwqHCDnrpT1gTqUZf6EVoMgaw
	 znmefaUUNg4fOVAiCcY3zyTkSzr+mZhYgZm/k/3iJqfWjk03UtEgxCqVchF5tthTdcuCY
	 h4w6+hZD9YV0kWQUTHw7gZoy1c2cajZrv2ZORoonF7iMNXMJlfK7uqPSFtalgHwnTHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqujlVkQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17331606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqujlVkQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796288046;
	b=veKL8BuGXi3Rs7DNUdLjmrmieEtT6Q5kVtAj25VZElTRvV/WP4v+yQ9tgXTIKWNuEyZF
	 KaRZzp5z67KxTWEII5YGX5MldaLJkiGMDSKXWmb2ueCS/qK2rkf8PEGLwXGd9KyYyqMjn
	 83hQWYyJbKWfs6Mb3FZvpD9NOo0GcoJnqZVbJc3D5fEHPw4ZcQf6BjUzI6rd/ZNZjYaIo
	 qM4T3+HaUdPb95wYml7lgf/VGB6y/PFRllGeW3JuBZgI3nAKjz3S64EZBY6QQV3MHIBAQ
	 XuG7uQ7OOS26PoIqpx1AQ73HG+hwdF5Nl/jkrmolWwJcc43bjuJXtdKaUMXn44kFErg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796288046;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7qU1EZpFQ981LxQ/YDTEnBIzKBz/qTbd1uvs62HkSqY=;
	b=qpWjBmeM8B6UBQJ4L5tz2kywiU58kEQQklPGtjMvH47JwhMYQ5uchci2duzdvNy/Fnh3
	 xS6Q4w2xbaWP7Z6aRF0moZwohL/cQ5Q0/ZPk5xP3C8NCEGUZhQUYHwe4IvBitE5j5p4v0
	 pUMIP6Jqo/ErGpTgw/QEvxjDy4ggn2MV/cGn36giXP2b4UXs8Zs4B0cIA41M5bh3jM056
	 mGkFf/NFsukzE11ERN9XVNk3mz41l2UmiyzxRafvWj6Go5Z5jWZOzMQQJvVlaNBa3SqrL
	 xEB3q9gIaUTwJPxGuUjQAtOSefaX6dLgdJ5Vef+hSvJZEj2+hmPzbw76fHbt4bDWuHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2391F1F000C1;
	Thu,  3 Dec 2026 08:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796288046;
	bh=7qU1EZpFQ981LxQ/YDTEnBIzKBz/qTbd1uvs62HkSqY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TqujlVkQYdMZCLorInFVrhZA9CLzic8ZccYE4jvrgJVIkuhneMGd33QuM7bumv/ju
	 egDO7eTFGUgxiXD3ppar6lnFxTfCzIyocqLIYnLc22azqKKFxSRae8OhSR8ii/lcyo
	 4abCfbUDQxLvl9iQdxs6k/RWSa3l3Z/X2D+q5aWIV7H26Q5EKH/NF/9yVtXKElujd3
	 1LggL60ByeKrs47iNB66eNzL2ucsyAv/bp6k3fehOnXE3mfmeB2Zyj233pFKqgBFUF
	 BFUgmw1uI0+rDvsn27qJ0Egd2jPPLkPj/jvJ+JFZiWvZJAt1kaNmc2aQcot8xy34co
	 eHhdrfdDnzmJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 777D04F882;
	Thu,  3 Dec 2026 08:54:05 +0000 (UTC)
From: Dang Huynh via B4 Relay <devnull+dang.huynh.mainlining.org@kernel.org>
Date: Thu, 03 Dec 2026 08:54:04 +0000
Subject: [PATCH v2] arm64: dts: rockchip: Add CD GPIO to Orange Pi
 5/5B/5Pro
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
Message-Id: <20261203-orange-pi-5-sdcard-v2-1-f72b4310cbc5@mainlining.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NwQ6CQAxEf8X0bA1dENST/2E4LEuBGt0lXSQaw
 r8LePf4JjPzJoiswhEuuwmUR4kS/AJmvwPXWd8ySr0wmMTkRIYw6Jb2gkeMtbNa4/nkqsamjgw
 XsAx75Ube2+mt/HF8VXd2w/q0NjqJQ9DPZh1p7f0VjISEnKXEhcvyyibXpxX/EC++PQRtoZzn+
 QuiGbXuywAAAA==
X-Change-ID: 20261121-orange-pi-5-sdcard-98cbfa3c12e7
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Dang Huynh <dang.huynh@mainlining.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288044; l=1890;
 i=dang.huynh@mainlining.org; s=20250917; h=from:subject:message-id;
 bh=+/no/WyG5ReNw2vXr7t7fL1dgShbFIKsDspSXk05jfE=;
 b=la0KNp4ZHMN1MBIcofsQ9V0tcrGuvLXCoyzSShuxpORT7FWuZo0nORve9cSIkDoLX0SXJn6BE
 8TiGb3gOIxdDm/w7ON+6sgq9cLx9454Z9evmvGwKtZORI5NMp1zRBh6
X-Developer-Key: i=dang.huynh@mainlining.org; a=ed25519;
 pk=RyzH4CL4YU/ItXYUurA51EVBidfx4lIy8/E4EKRJCUk=
X-Endpoint-Received: by B4 Relay for dang.huynh@mainlining.org/20250917
 with auth_id=526
X-Original-From: Dang Huynh <dang.huynh@mainlining.org>
Reply-To: dang.huynh@mainlining.org
Content-Transfer-Encoding: 7bit

From: Dang Huynh <dang.huynh@mainlining.org>

CD GPIO is currently not defined in Orange Pi 5, this breaks
SD card hotplugging.

The SDMMC_DET_L pin is connected to GPIO0_A4 on both OPi 5[0],
OPi 5B[1] and OPi 5 Pro[2].

[0]: https://drive.google.com/file/d/1Wsp-Q7IyG0Ky_W-z1n5oXcFG4oqIbtOb/view?usp=sharing
[1]: https://drive.google.com/file/d/19iPdpAXhA1vFkVOgG5Sz7L6cV8BB6004/view?usp=sharing
[2]: https://drive.google.com/file/d/1qs1DratHuh7C6J6MEtQIwUsiSrg8qgTi/view?usp=sharing

Signed-off-by: Dang Huynh <dang.huynh@mainlining.org>
---
Changes in v2:
- Configure pinmux for CD GPIO
- Link to v1: https://patch.msgid.link/20261121-orange-pi-5-sdcard-v1-1-e431e7c46ba0@mainlining.org
---
 arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5.dtsi b/arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5.dtsi
index 2db6ee95e504..73e41ec63c54 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5.dtsi
@@ -226,6 +226,12 @@ hym8563_int: hym8563-int {
 		};
 	};
 
+	sdmmc {
+		sdmmc_det_gpio: sdmmc-det-gpio {
+			rockchip,pins = <0 RK_PA4 RK_FUNC_GPIO &pcfg_pull_up>;
+		};
+	};
+
 	sound {
 		hp_detect: hp-detect {
 			rockchip,pins = <1 RK_PD5 RK_FUNC_GPIO &pcfg_pull_none>;
@@ -282,10 +288,13 @@ &sdhci {
 &sdmmc {
 	bus-width = <4>;
 	cap-sd-highspeed;
+	cd-gpios = <&gpio0 RK_PA4 GPIO_ACTIVE_LOW>;
 	disable-wp;
 	max-frequency = <150000000>;
 	no-mmc;
 	no-sdio;
+	pinctrl-names = "default";
+	pinctrl-0 = <&sdmmc_bus4 &sdmmc_clk &sdmmc_cmd &sdmmc_det_gpio>;
 	sd-uhs-sdr104;
 	vqmmc-supply = <&vccio_sd_s0>;
 	status = "okay";

---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20261121-orange-pi-5-sdcard-98cbfa3c12e7

Best regards,
--  
Dang Huynh <dang.huynh@mainlining.org>


