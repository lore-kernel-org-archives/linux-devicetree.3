Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798129182;
	b=b6Olx3Hwe18dNReqZDIvm5KxdKFT7toacfsDgZxbYiC2e3bbGcXLImX31AyIUZKngUtw
	 HUxdmVa1mQTybeFrg1LqWyEdmxzTjk1fV+hCHmgSvz+v/cM6zezdd2RrlKycCfp0ceO8O
	 zVHBM7S+36QB/v7p0KE+u/IpXMO/hstPS/2NRtr1UZCD4wpIYtJkl0Mv3XY/2TYHwn242
	 odEU7kL04dUnR5i0kMI4F6j98v5QQhxsmwXDGmkrv7JWI1VW2M6SfnCBg7d43+CnpBZi+
	 V1Jz3EPcb4C67TyugaiadzQwVctt6vH2l6roGb6TE9rvHM2pDPydf6Q+K1OnjL67e5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129182;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ztIMG411KyOQp9/cpBD1R8xE5G44M7q2URApGYaG3xc=;
	b=L3MtnEDdZn+LOZlhilcEEImD41RCQk+qCKbPkXJ8RstiMVJU6ff0jZjIEYp8PHGxxe1m
	 3iU3VWCAE9wkhMCFR5qQ0fBn3yS4fuBpJPbYPEyN9YpSvduNDC62KU+bCTtMZIco/Us0L
	 pM72jVwNp0pjnnwSLILikzCIwTEp99Apk4IqhB04u59k6tv2/ClL/ca4JQVk8Y4LLnJM9
	 LvfvT2cETvMRU7RkJO9DxHfN2cvUf2GPKL6PCxXcevLd87c56Ul6CRWcWbsYycCG//iTc
	 uK9fz9KLxLgCTWhAp38OqG5UqKwsRKA8trweg0THT0M9bVyDxk6TzLwa7dOiCb+vvSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fc/FB+T+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313BD606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 16:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fc/FB+T+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798129182;
	b=fwInpW4n8C4+WxsTFrzbGq4rhGUWFrP3j1GpugJCrDoG4QovGniMDq1gw1kcGm8+KM8+
	 80p6ZVd9azj5qRMS7M4FgtXLVpBAe4Ah4b3aCHxxei2z56qSi5qFOq3L5+0j5kebw1HRl
	 VRw6l4j5Bu9Zcdk8z5zGkOKz+873kgXRjAy8iCFYdsHlAxmHQ6w+7hOKsRh8wvaf7OMQw
	 D/53301hbPopdN8ggLgCoLMLg8Ik2SOIbkkLtIDkfhRrskYyARgsqw3w1Shf1YmcV0+hs
	 9sZWkLdMbdLqHAhpPtsdHcJmHSMRpHoQe/L+odUXT20u6eW1ANalfemxDbRt5vOfIiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798129182;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ztIMG411KyOQp9/cpBD1R8xE5G44M7q2URApGYaG3xc=;
	b=pTrkIrgUBujfZ+0vurCqVEx1+MeqNNXY+0llWy1FBUkrArTr/VWNEJbFp3ux8dfL0efa
	 POqEf3Iv1YxJ/yClVSq/6Ba7k08s4BiCXE6DisjC/VsaDI9kycBqS5b3e3JOtEMdap4w/
	 NmTAqWLJhTVb8L5pFhBp4cVuYfpHxyTuu+KfyLrYgUuVbh7xQ48BZVknlePfeNRFwdI7T
	 E4axcabDEHTYSjsczqn0xoYBVGnT1kfCsaHtohOJPYTEbtyQ27vFvGxlfDq1mSnbFkbPt
	 td54zmwFHFgv3ottYoR7gUTkd7Orjim06vGh2TYPYoIX9g5WLZum7Rdjt0Dg4vYjPBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 64B3C1F000DC;
	Thu, 24 Dec 2026 16:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129182;
	bh=ztIMG411KyOQp9/cpBD1R8xE5G44M7q2URApGYaG3xc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fc/FB+T+apCG5shAoxGRKYuO0Tj7X3YfMF81bxZF+LQeiS6D5CBwbmJDLA8w/8rbh
	 MXgxUjJKswqe5HdE/cmq1vwiv2IUtPtgKac9i29gWjlLk3B36P4FMxQkxsi7/gO0Jc
	 +STaSAh02VsHCxtSC3aLhVSMz8JCFQCg7Cmw+03mEYgAyad2mCEZVavTYP9jZczaK2
	 DwAD3cEBdtC/lCicxqUHx1mY8y0qGhwN+5NWDlOdtVOhlJ0tn6cooSmI5NGwjo55Vy
	 8+68XkOn6nHBmvcrXKzO8O+qoi5RAVc/TBrIOM5h7Zkz6TrMpvp/kzZFx5d4xuz41d
	 yXy9Iy3V1R03g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBB305760D;
	Thu, 24 Dec 2026 16:19:40 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Fri, 25 Dec 2026 00:19:40 +0800
Subject: [PATCH v2 3/5] arm64: dts: rockchip: Add speaker amp and HP detect
 on Cool Pi CM5 GenBook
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
Message-Id: <20261225-b4-coolpi-genbook-dts-v2-3-ecb1fac4b5aa@vip.qq.com>
References: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
In-Reply-To: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798129179; l=3392;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=eTrJhCdK4MLIrreSQGuYgnpC5PuOseXl9aFqLw8JTNo=;
 b=F027NrWObT3IC4H+KnY7xcb5oTmDMDd51mF7CyMNt/n1itjnMxJT5QlxktIiwZtxAbE2vSjFM
 9LeW0hxjR06DTpzRYgFd2sVIOByUqPKtEmSZDa8Hg9TuiiIJDMZJan2
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Reply-To: Pnut@vip.qq.com
Content-Transfer-Encoding: 7bit

From: Ruiqi Liu <Pnut@vip.qq.com>

Replace the inherited generic audio-graph-card node ("rk3588-es8316")
on Cool Pi CM5 GenBook with a dedicated simple-audio-card node named
"coolpi-genbook" to describe its GPIO-controlled stereo speaker
amplifier (GPIO1_PA6, active-high), 3.5 mm headphone jack detection
(GPIO1_PB5, active-high with pull-up), and separate internal (MIC1)
and headset (MIC2) microphone inputs without breaking the shared
rk3588-es8316 ALSA UCM2 profile used by other RK3588 boards.

VCC-supply is intentionally omitted on speaker-amplifier because no
carrier-board schematic is available to verify the exact physical power
rail feeding the amplifier.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 .../dts/rockchip/rk3588-coolpi-cm5-genbook.dts     | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
index 66e641d99..dfb53b360 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
@@ -16,6 +16,8 @@ / {
 	model = "CoolPi CM5 GenBook";
 	compatible = "coolpi,pi-cm5-genbook", "coolpi,pi-cm5", "rockchip,rk3588";
 
+	/delete-node/ analog-sound;
+
 	backlight: backlight {
 		compatible = "pwm-backlight";
 		enable-gpios = <&gpio4 RK_PA3 GPIO_ACTIVE_HIGH>;
@@ -38,6 +40,40 @@ charger: dc-charger {
 		gpios = <&gpio1 RK_PC0 GPIO_ACTIVE_LOW>;
 	};
 
+	es8316-sound {
+		compatible = "simple-audio-card";
+		pinctrl-names = "default";
+		pinctrl-0 = <&hp_det>;
+		simple-audio-card,name = "coolpi-genbook";
+		simple-audio-card,aux-devs = <&speaker_amp>;
+		simple-audio-card,format = "i2s";
+		simple-audio-card,hp-det-gpios = <&gpio1 RK_PB5 GPIO_ACTIVE_HIGH>;
+		simple-audio-card,mclk-fs = <256>;
+		simple-audio-card,pin-switches = "Speaker";
+		simple-audio-card,widgets =
+			"Microphone", "Mic Jack",
+			"Microphone", "Internal Mic",
+			"Headphone", "Headphones",
+			"Speaker", "Speaker";
+		simple-audio-card,routing =
+			"MIC1", "Internal Mic",
+			"MIC2", "Mic Jack",
+			"Headphones", "HPOL",
+			"Headphones", "HPOR",
+			"Speaker Amplifier INL", "HPOL",
+			"Speaker Amplifier INR", "HPOR",
+			"Speaker", "Speaker Amplifier OUTL",
+			"Speaker", "Speaker Amplifier OUTR";
+
+		simple-audio-card,cpu {
+			sound-dai = <&i2s0_8ch>;
+		};
+
+		simple-audio-card,codec {
+			sound-dai = <&es8316>;
+		};
+	};
+
 	gpio-keys {
 		compatible = "gpio-keys";
 		pinctrl-names = "default";
@@ -164,6 +200,14 @@ vcc5v0_usb_host0: vcc5v0_usb30_host: regulator-vcc5v0-usb-host {
 		pinctrl-0 = <&usb_host_pwren>;
 		vin-supply = <&vcc5v0_usb>;
 	};
+
+	speaker_amp: speaker-amplifier {
+		compatible = "simple-audio-amplifier";
+		enable-gpios = <&gpio1 RK_PA6 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&spk_amp_en>;
+		sound-name-prefix = "Speaker Amplifier";
+	};
 };
 
 &edp1 {
@@ -298,6 +342,16 @@ &pcie3x4 {
 };
 
 &pinctrl {
+	es8316 {
+		hp_det: hp-det {
+			rockchip,pins = <1 RK_PB5 RK_FUNC_GPIO &pcfg_pull_up>;
+		};
+
+		spk_amp_en: spk-amp-en {
+			rockchip,pins = <1 RK_PA6 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+
 	hdmi {
 		hdmi0_tx_on_h: hdmi0-tx-on-h {
 			rockchip,pins = <4 RK_PB0 RK_FUNC_GPIO &pcfg_pull_none>;

-- 
Git-157)


