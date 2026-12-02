Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226184;
	b=Sh1FA58OQdwvwdvMkh3LgpWd3TgK/X7jcvx9A2Pj1g0dvP3tMabTnPtiF+d3iCY/R9Eh
	 SM5NcNe/92bDvCDV3fT91mH8BgJAV1GD0J1l90BRQHvLtNah10fC0o2wo5m1Ccn5Ytbns
	 n4yTR+e9pYBZtay3/LFFjPIUznAL85yAbnkRiVRsyUVdzka8otpG356OyKwjYrV04iBEm
	 v3ptJcj6CEzAtZOx/N9dQpErQa7P5Md4xyAI3BaVsECs7ld/iMFU0LbrWeYlYSlJl3YRz
	 wTAojQrEaYLhADncqHSwA0rdzLTR/EO63BEYZjGccwNXKLIchb8mZTidIeoyOQxhyRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226184;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=V8+emnqN0hT+WBVWBCuoQBidqktWNKXNdk9O4NpfWeY=;
	b=iWXvgkZ9ia2Xtjwytx4ldpgpt1Vcp6i8EOCw3qnl9RBw49pX2qA4pxmK5FQowch3CbY6
	 HbcjCS28uEKG/fyyur1/LhBB2SPiPGZT+PJqEjDkgEoo9COP6aQzKpDo35XmBVaxRgRIt
	 +ZZITUK8Sn+SmNPwCV7Z1/hYFC/HYQCdu1ONHf1tRyLCJh8Xof1mMttmkJe0ZqUPy8FzM
	 6LzmsNzp7ky8lcNpW6oUxY0RPfV1s1qyCqPUD0JI6HoBEuw8QppVedroG4laz6CB/9H1J
	 O+GOlL74CE1qlV9CZuAfEIuZdwZGNHwkZZPQd7DuIeiiJXgl/ZUlsWUQufSHUhmixYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=matheusmbar.com;
	spf=pass smtp.mailfrom=matheusmbar.com;
	dkim=pass header.d=matheusmbar.com header.i=@matheusmbar.com header.a=rsa-sha256 header.s=fm3 header.b=ONs68GGF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=U4AO12Sp;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE606606A333
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE606606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=matheusmbar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=matheusmbar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=matheusmbar.com header.i=@matheusmbar.com header.a=rsa-sha256 header.s=fm3 header.b=ONs68GGF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=U4AO12Sp
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 2A68CEC00AE
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:43:01 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 10:43:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=matheusmbar.com;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1796226181; x=1796312581; bh=V8+emnqN0hT+WBVWBCuoQBidqktWNKXN
	dk9O4NpfWeY=; b=ONs68GGFEW8JToRl8ICdUulNnKDrqg7BNuqP9EeEOd+jXwt5
	CYK7QsvKwOyUhqYmO4lV1mz6xmgTQlAuokadechggQFgspig1ZKIhz1RfmGVKpyw
	B0kXMHxaN5jy+A5lkvSZt8VJ/mIDjjfo/iI0nP1SshSUqB0UGsG4yRQKTH+kBlyo
	HilZ9JDEAmpTelEajQosnLAKkPrKuy4RxXHfFGhjiY83+z1qvC9T3tGqygFyq7uz
	4awmnp924aHtdHls2k4NVGorGgvan/QpU59KPFsaPsYkReA5M6UiG7P+a+LxBdKH
	OQ3BhM/HUGACUx0/7WH7zxxELxrQHD/pKNJr0A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796226181; x=
	1796312581; bh=V8+emnqN0hT+WBVWBCuoQBidqktWNKXNdk9O4NpfWeY=; b=U
	4AO12Sp7etUR4SKPUAhwmA0mjpT4zPlsId8Q2he+wk71hfFczvfW9dDA38yOa7ec
	fH7W4MIppx1JgIPkf/FGO7YLF3Ix2MXimo0xUJA9DWzzfGnNgn+5hFnV+JP4CxV5
	GkdvUvCoQdqYv7dchSYR4Tx+lmD1y8KhzEblKENRm6K4OtiV29GznD0IxMBu1Hi9
	mUo75V8N7zPhBTeuGRoQEiI2/r0FscWb7omW6U7UEbAYkbxoadBO5tdsKlHdVp54
	HgxvpivVJII05cZRMeFqQ+mngdGZnW3toaHq/pxWN1gvdiLrwIiqOfygFyfM4uR7
	gSE1zklqM2S0SjBvqrRNQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=matheusmbar.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796226181; d=matheusmbar.com;
	mf=PGNvZGVAbWF0aGV1c21iYXIuY29tPg==;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:gHzuN3pmwtCzbFjuBc8WMRp2qImENZYi2Q4pkFP+IPHKEWU
	AjFXliAPu8rH2bunzNzg83ndfmhdhFVY/A+jRDC10IRT/SJhyU9nHPREEyWuwZFc
	qnj4bKub6d9piPSYaKYChyGYe2MnxHfQeP8BgzQHb6/UpRhxRKoCXQS1Ga5S/RAC
	OW+qP3hZMJKnM4eqcr/28jNoigU8vnfMDbOVN/zsKudZVxac5ShwvXSsEAB+vCFi
	UmZr32yOXXyT1CpqKWVwbrJrYTnuo1uFAlLq+DqtPVCTno7CcMy6XCndneCaVazv
	KsGAangNE5h1njX2lxMc/WoYlbZQudLZ+B4YJ+Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:niSo+aMMrblukYISofqBAwA3MO8PLrtWSwX3VIOn9Gg=:1sBej5odV0oiEPC164/hTzfa65s1zEuc1arJhxRSUcw=;
X-ME-Sender: <xms:hDwQa3Dro3wrjFJRBPWG3Z6jRFefuF7rn6TJnmJkSW1bpsmi164Cbg>
    <xme:hDwQa5axdnmHuL7kSlBQ61N6nnIz77XmHvXcwOFQEpWBV4vaoRaSIPzoZlCXY2MLa
    -5jbxUUzgz1-yFUUXPqAefgR1hIzZ101MybifviG6jyExjXxB04T_4>
X-ME-Received: <xmr:hDwQa_l7KfV5f210HSPmM5j5w6ouHJBiDIG2asGbpxwy2yIjqoabUhQpwrIWMts>
X-ME-Proxy-Cause: dmFkZTE2NmWmSwNF1Klf5caeJy5dfRsAFk6wPkn4gO/4y+v5Ub/W7lTzPVT++shUdrtS2I
    Tqv3zxjzdKlW/ztdDTnvhqI1jbrVEttpiGn5jigV0cUJhC2v6iZ77iGlERgCgnaqzbLeHL
    9CRwBYv1wRirs7pnyJLOHcr3Xw35rBdykN/nwntvl8SHq9TNeSNjZFJV47El0+VqcWFnEi
    uI/AqrScW0KbANQxhVo3k6OJLwKvU0c2vu9+UfiP4P3p3yXGJvIUczouNmeZVvfQGzBI2F
    ky7DcCvzrFAtxGR2mjHXKxI0E/rYw8JkjvFoeO0KNuuC9UiVESmNZlqmFnGzFvngf9WtYX
    eqdRAq8+Cake/vDhXqRuJnX8eJfUt5c0wi/xFgJe6HPZ4MWKoH67EznrWIUXrpOmi/R9fA
    66Pky4T5gB3KNX2dQLrL+xyTUDPDnwBpiD2as9SJpPZYUtCFY3/t16rbPPxpxvjHhvFgzp
    X8cbNQpOIR2dA/YWAxmIzkVfpBX65PiplppNBF1qud3xzRNsbe9bJnsCx+3rgP38e0DLBa
    ZlGunFgOIuBE6faeCEyaTddWuwDhThoJ6KgPbPfi04k92dlFlU6LyNdmmqKbEUpPvm285f
    y1srdIBfZFnZj3cvyW4ue7RiwX8qpbJpiT7pNbtKHXB80UcrtXsLY3vgM6DA
X-ME-Proxy: <xmx:hDwQa-rpyJxzac74KEpL6yovp--hv8Dg-o-JoqnFu1J6Kp5ww5jrwA>
    <xmx:hTwQaxAOvZv-nSpdWP1cwTCK7G72PkZnEV-Byc1qPgPOwVO9EhomPw>
    <xmx:hTwQaxGajzOL38UUWQXfXgQp3ZoRRC9mfRNAQFWYnttDsAvHdKDqDg>
    <xmx:hTwQa711xgTk6ucLBp9VJJcpdBTNcPYD9orhPWU5HpdFueZ_6qfuKw>
    <xmx:hTwQa-9Mie8fvweKno6RG_hFfTlaIhasBI5stTSSbbedTIwI59n5UzKG>
Feedback-ID: i91de4862:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 10:42:54 -0500 (EST)
From: Matheus Barbosa <code@matheusmbar.com>
Date: Wed, 02 Dec 2026 12:42:19 -0300
Subject: [PATCH 2/4] arm64: dts: ti: k3-am69-aquila: Add GPIO pingroups for
 the Lotus Carrier Board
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
Message-Id: <20261202-am69-aquila-v1-2-b0cc598db8e1@toradex.com>
References: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
In-Reply-To: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Matheus Barbosa <matheus.barbosa@toradex.com>, 
 Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226155; l=3128;
 i=matheus.barbosa@toradex.com; s=20261126; h=from:subject:message-id;
 bh=l3jqsBuuz2FfelMud/7g54z8AOuYe2YTIUjeMr3PsTU=;
 b=SSAGQKboa2v3ukX5X0LqKi2ACh9MTVE4OdDvX6ZE9HDH2agR4uUo6dQuecdg1GVnhr2VEKsBH
 yXlGlWmXUe7CmWtL5FP4ukQkGl+jgBtSeDoj/dmuxKUfy3WPEj0h0OU
X-Developer-Key: i=matheus.barbosa@toradex.com; a=ed25519;
 pk=nbRbrhyVEeV4PdOEJwdbmmXZlxYfdmLcWcWWHCJsIbQ=

From: Matheus Barbosa <matheus.barbosa@toradex.com>

The PWM_4_DP and I2S_1_* signal pins, except for I2S_1_BCLK, are used as
GPIOs for SFP+ low-speed signals on boards which contain an SFP+ cage.

The I2S_1_BCLK pin (AQUILA_B20) is used as an Isolated Digital IO readback
on the Lotus Carrier Board.

Add pingroups muxing those pins to their GPIO functions.

Co-developed-by: Leonardo Costa <leonardo.costa@toradex.com>
Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>
---
 arch/arm64/boot/dts/ti/k3-am69-aquila.dtsi | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/arch/arm64/boot/dts/ti/k3-am69-aquila.dtsi b/arch/arm64/boot/dts/ti/k3-am69-aquila.dtsi
index caedff90365d..c2410fa3d23e 100644
--- a/arch/arm64/boot/dts/ti/k3-am69-aquila.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am69-aquila.dtsi
@@ -278,6 +278,13 @@ J784S4_IOPAD(0x034, PIN_INPUT, 7) /* (AJ34) PMIC_WAKE0n.GPIO0_13 */ /* AQUILA B4
 		>;
 	};
 
+	/* Aquila PWM_4_DP as GPIO */
+	pinctrl_pwm4_dp_gpio: main-gpio0-16-default-pins {
+		pinctrl-single,pins = <
+			J784S4_IOPAD(0x040, PIN_INPUT, 7) /* (AF37) MCASP0_AXR0.GPIO0_16 */ /* AQUILA B58 */
+		>;
+	};
+
 	/* Aquila GPIO_02 */
 	pinctrl_gpio_02: main-gpio0-17-default-pins {
 		pinctrl-single,pins = <
@@ -299,6 +306,20 @@ J784S4_IOPAD(0x054, PIN_INPUT, 7) /* (AD37) MCASP2_ACLKX.GPIO0_21 */ /* AQUILA B
 		>;
 	};
 
+	/* Aquila I2S_1_D_OUT as GPIO */
+	pinctrl_i2s1_d_out_gpio: main-gpio0-26-default-pins {
+		pinctrl-single,pins = <
+			J784S4_IOPAD(0x068, PIN_INPUT, 7) /* (AE38) MCAN0_RX.GPIO0_26 */ /* AQUILA B22 */
+		>;
+	};
+
+	/* Aquila I2S_1_SYNC as GPIO */
+	pinctrl_i2s1_sync_gpio: main-gpio0-27-default-pins {
+		pinctrl-single,pins = <
+			J784S4_IOPAD(0x06c, PIN_INPUT, 7) /* (AJ37) MCAN1_TX.GPIO0_27 */ /* AQUILA B21 */
+		>;
+	};
+
 	/* Aquila USB_1_INT# */
 	pinctrl_usb1_int: main-gpio0-28-default-pins {
 		pinctrl-single,pins = <
@@ -313,6 +334,13 @@ J784S4_IOPAD(0x074, PIN_INPUT, 7) /* (AC33) MCAN2_TX.GPIO0_29 */ /* AQUILA D25 *
 		>;
 	};
 
+	/* Aquila I2S_1_MCLK as GPIO */
+	pinctrl_i2s1_mclk_gpio: main-gpio0-30-default-pins {
+		pinctrl-single,pins = <
+			J784S4_IOPAD(0x078, PIN_INPUT, 7) /* (AH37) MCAN2_RX.GPIO0_30 */ /* AQUILA B24 */
+		>;
+	};
+
 	/* Aquila GPIO_18_DSI_1 */
 	pinctrl_gpio_18_dsi_1: main-gpio0-31-default-pins {
 		pinctrl-single,pins = <
@@ -369,6 +397,20 @@ J784S4_IOPAD(0x0c0, PIN_INPUT, 7) /* (AD38) MCASP1_AXR0.GPIO0_48 */ /* AQUILA B1
 		>;
 	};
 
+	/* Aquila I2S_1_D_IN as GPIO */
+	pinctrl_i2s1_d_in_gpio: main-gpio0-49-default-pins {
+		pinctrl-single,pins = <
+			J784S4_IOPAD(0x0c4, PIN_INPUT, 7) /* (AD36) ECAP0_IN_APWM_OUT.GPIO0_49 */ /* AQUILA B23 */
+		>;
+	};
+
+	/* Aquila I2S_1_BCLK as GPIO */
+	pinctrl_i2s1_bclk_gpio: main-gpio0-50-default-pins {
+		pinctrl-single,pins = <
+			J784S4_IOPAD(0x0c8, PIN_INPUT, 7) /* (AJ32) EXT_REFCLK1.GPIO0_50 */ /* AQUILA B20 */
+		>;
+	};
+
 	/* Aquila SD_1_PWR_EN */
 	pinctrl_sd1_pwr_en: main-gpio0-52-default-pins {
 		pinctrl-single,pins = <

-- 
2.53.0

