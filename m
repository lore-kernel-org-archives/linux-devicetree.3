Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046875;
	b=VZG3YSp5uX3Rmuh9lTV9322CzCWG1OI4tonXOUZKRqruYzMAWJ8fqVfIqAFMKa5yOSMp
	 g+HGV0E9Mr6IB7hz7bbWKHpUh19KqzHqTYL/KFIxQ6Fcqfh8HUPUQ0dBwubL4e7TUJEnS
	 4j9f+YYfD61KJvbOngXbMWI3DDqBygsqRUsG2vJA7VsjjWQ/aIFjkAk+l6tGc6LI1fM8+
	 ZhmdsG7XMx41sQr1ip4DFth45ewffCTobYSHpF0kQ0kNbu1MffvphrP+2NmRhT9hGz0qI
	 R9I6VPa7Q2TsnTxomP/jRcDFGf1WcZiPxjsJQQ7iB77JSSxJf0H5LV1BfFGiZ4t6DWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046875;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kt64imybIaEUX2CFenFpEZx/KONQADDMmCc25xDle34=;
	b=VSE0pebY/N6FzbIhVQBGA94xBYmnmeuZxkBQQinDmAyWHP2gXYAE4MeaaDzSXhQwGnV6
	 7bgd8WU5kfFpQ3Vzbk5FMmQNG2DLSdty70TtDRhJwuhwc7w9wNWGH+JQihNpipy0tyZ3G
	 Sv6HK8LvooCTEvkWqE39w9f4rjAwv0I0xPx+fldZxmqMGLIV2Z7vWuBtHorPEKvFK8fTR
	 CS+u4pWfP1rHQ7o6U9c2HDrZYX1xKu07R3kKkAZ2ENudm9h7aCkXv8JJelT3mt4o737SQ
	 FrflDUwumCI8ozaYFYK1hOO53cS2NP+E42PDn7T1vO8gVfrIgY1TA1Lc2f5G8JTNWTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=cuzCNRUB;
	arc=none smtp.remote-ip=203.205.221.239
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com [203.205.221.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD162606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 17:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD162606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=cuzCNRUB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798046872;
	bh=Kt64imybIaEUX2CFenFpEZx/KONQADDMmCc25xDle34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cuzCNRUBaGtDH2EReHbv0XLI8vJh/MxC+9VRCs0DThoyqdJzJYxLH/uI3tWQp6PBJ
	 fzuzZNe8qLODcf8ut1oOA0xHJRt08xke2W5caA8rSiidFE+nqBCzYkdpuBpI+0wjfg
	 G6HHtpAKWGlYfHAz8rN2c9zuVqb+8Ga55W2ypIhw=
Received: from localhost ([122.4.67.128])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 6F2198C8; Thu, 24 Dec 2026 01:27:50 +0800
X-QQ-mid: xmsmtpt1798046870tdabe2kvx
Message-ID: <tencent_9F78DECAE539EB5ACCEA08433809F6A67305@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5cZbx4wIQXu8D1l+P8SsxdD/h+oe1YzOTa+0rD14BvfloGJIWBp
	 bYIArMhiAECQzMYGkIWkH8hIHIHMlvY2fwJETHIp6Tyui+lbCpLO5QiuUSAz07XI2qOb1qEXuuUb
	 DFvFRsIuCNUGpgH4c2Ngtd/mDlNL49J2CLYVFqgnM+DVQZwCCwAHkWyzXBkgV76HRSUNBs11rrA1
	 82YcQwoKU0Ugk7DfrpQuVndBvL6apxzFALGWb2WpGyJAbLceHTROjo98BwXRWJSgp1iI41tH4RKV
	 6bq/dNMgwsNzbJPHNEagE9nb3pfjAkhqAq5YsIoWeLmbiuCwlp9Xu+A/JXviV/tSTSNJ3eZYNN0Q
	 SXk/tCWGgreNyPfTK2eoHvTdlJSNH4lePylH/1xpx/98rDyfjoC8EZhulAqpYpCQZTy4FMsnjftg
	 gTxE4rAFQTU04pncLE4kBrcankVN06Ch2eDJjABQzKyu1CorkBfVmmi09+8co9ic3ZzamWI29ans
	 vSD4R5ywgUVvVoKXaXmbNPh+TBbA4ZEOsAjgLeUpfmUwTHQ70Gy6SYVSkreOdCiQC3fGzugkvuMG
	 TGQjdXsDaZXRpylTIMItqfGawIZnhIe3cMtPAf+17/aoTrwFdEwjiC+PePQ9BoYPnsTc85QnL/zs
	 4kwAlGy5CtvisaJcDzvwLz1tClZMLRX7lHlFgxIGTYKtX1ZkiVZsgjPzG5Xa3zlfIGyT7C5Rf7MN
	 w3KWoHDkzRw/ynALpmixm1bzjH1dIq1qzttyvPlT02mtLpCXMmrIg0vmcjaL4JOBIDDqiLheAgiv
	 GcWzyxr7CwdrauVYV7nICica3ruzdgnn12Ry8gZO6/+QDZxHGNAhRlDZXXpfLKAQQiUOHeXuxmP3
	 BbMFsBsLgU6FCipFYSUchM5/pm8DeCfsrbSyi4vPXnMYUXsGuw0hwKv0lHMyI8oEfbofc2U0ZJsF
	 r8G3iLVbV/c035QWVCg27pqVciN8/OjQf9+WUNs8/sxg4DVpWvY9Wn2CoxUFxv7oZf5BFL6CyEUf
	 udO85z9nFwI2u4WYKwb/9BdKAR6Oaj5Gpi4Jb4b4C3/dghkqZrvLVt7L7V2lCqz8umBeL1wib3NS
	 xT6rer4i5cyqN3jyM=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
Sender: pnut@vip.qq.com
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>,
	Ruiqi Liu <Pnut@vip.qq.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 3/5] arm64: dts: rockchip: Add speaker amp and HP detect on Cool Pi CM5 GenBook
Date: Thu, 24 Dec 2026 01:27:45 +0800
X-OQ-MSGID: <20261223172747.41301-3-Pnut@vip.qq.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223172747.41301-1-Pnut@vip.qq.com>
References: <20261223172747.41301-1-Pnut@vip.qq.com>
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

Replace the inherited generic audio-graph-card node ("rk3588-es8316")
on Cool Pi CM5 GenBook with a dedicated simple-audio-card node named
"coolpi-genbook" so the laptop can describe its GPIO-controlled stereo
speaker amplifier (GPIO1_PA6, active-high), 3.5 mm headphone jack
detection (GPIO1_PB5, active-high with pull-up), and separate internal
(MIC1) and headset (MIC2) microphone inputs without breaking the
shared rk3588-es8316 ALSA UCM2 profile used by other RK3588 boards.

VCC-supply is intentionally omitted on speaker-amplifier (falling back
to a dummy regulator) because no carrier-board schematic is available
to verify the exact physical power rail feeding the amplifier.

Testing:
- Static checks: make ARCH=arm64 W=1 CHECK_DTBS=y passes with zero
  new warnings on rk3588-coolpi-cm5-genbook.dtb and
  rk3588-coolpi-cm5-evb.dtb (EVB DTB byte-identical to Patch 1).
- Physical hardware (Cool Pi CM5 GenBook via equivalent DT overlay on
  Armbian 7.3.10-edge-rockchip64, PipeWire 1.6.2 + WirePlumber,
  companion coolpi-genbook ALSA UCM2, 2026-12-23):
  * Sound card probes as card0 simple-card - coolpi-genbook
    (id=coolpigenbook) exposing all 37 ALSA controls including
    Speaker Switch and Headphones Jack.
  * Built-in stereo speakers: clean, pop-free playback; centered
    stereo phase comparison confirmed Playback Polarity 'Normal' is
    louder and in-phase vs 'R Invert'; amp gpio-6 transitions
    out lo -> out hi -> out lo cleanly after 5 s DAPM pmdown_time.
  * 3.5 mm headphone jack: GPIO_ACTIVE_HIGH polarity confirmed
    (gpio-13 in lo -> in hi -> in lo; Headphones Jack off -> on ->
    off); headphone playback clean while speakers stay 100% silent
    (gpio-6 out lo); a 2.5 s forced Speaker Switch=on probe confirmed
    no mechanical speaker disconnect in the 3.5 mm jack.
  * Internal microphone (MIC1 / lin1-rin1): clear 5 s voice capture
    (-19.6 dBFS RMS, -3.8 dBFS voice peak after initial 200 ms ADC
    startup transient).
  * PipeWire auto-switching: unplugged defaults to Speaker + Internal
    Microphone (lin1-rin1); plug/unplug cleanly switches between
    Headphones (Speaker Switch=off, gpio-6 out lo) and Speaker.
- Untested scope:
  * 4-pole TRRS headset microphone capture on MIC2 (lin2-rin2) was
    not physically tested (only a 3-pole TRS headphone was available).
  * 6.18.70-current was tested offline via fdtoverlay only; full
    rebuilt DTB boot (replacing overlay testing) remains follow-up.

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- DTS/DTBO authoring, offline dtbs_check/UCM2 validation, automated
  non-physical HIL, 2026-12-23 live physical audio verification, and
  v5 patch packaging: Antigravity CLI (Gemini Neon / gemini-4-neon).
- OpenAI Codex (gpt-6.3-astra): completed prior v2 UCM isolation
  review and non-physical HIL audit; final v5 cross-vendor audit is
  scheduled prior to upstream submission.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
index 66e641d..dfb53b3 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
@@ -16,6 +16,8 @@
 	model = "CoolPi CM5 GenBook";
 	compatible = "coolpi,pi-cm5-genbook", "coolpi,pi-cm5", "rockchip,rk3588";
 
+	/delete-node/ analog-sound;
+
 	backlight: backlight {
 		compatible = "pwm-backlight";
 		enable-gpios = <&gpio4 RK_PA3 GPIO_ACTIVE_HIGH>;
@@ -38,6 +40,40 @@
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
@@ -164,6 +200,14 @@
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
@@ -298,6 +342,16 @@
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

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.47.0

