Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376107;
	b=inQo4beALAW9kA8f1ev6FpXU9C7q/fskc4ArsIdNrQ4JYqIoVy4jqcBDy7cLX5qiSKEr
	 MUTG/AyFd7ji8N+aB8zSonafQpuUQEY//f54IiFjc1NlK5NP38Qw62liizHLvcsmwqZ9W
	 L4EKorF+bdoI3aZD6w/l6m59WfBtb3dltpOCwyQn89O0J6qvyakqhF+97n2LXi4+sCazm
	 yydNzozaxnZyAL+pXEabfY3UrnNPEMh/V3VTl/woyRZ3B51DuIRYGtkQDwtxlgSB8m2y6
	 8jP8GqwcHYuh6NX2nDJGvaFK+900ZZgHx/s6/lGBCd/BPlWd7u47zPS5xLcVhz3jfHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TIqCT5nWqeexRztNe9dE6MvoV5CAfnY1MufZIPOZPAg=;
	b=gbsy4PcDv5n4MTjzBuzuLwsrqxnWK2iIX01Dme/sb0ieeBuxfKP+mwyZZqCZBRkukU4x
	 kEYdsqiQMPOlX2SzaOteubpTg+UIb9SRLlWRmsBCQ0YHq/YsVnmj0wGXTkvb40QBZlFmz
	 tR4UTHP9gqA4iIwdbykG5/gWkJb6BFszkh97pwZNmzuHsb6YG2JzIMv7xq3QJvZbKhLVb
	 7yKrYcpwvn1rS/eVeOEh/7w8rs0W0DhHk8vN+aq5eG9eutzmWYM3cIGcym3wSW2G1tf2H
	 YSioEPhOf4eFsdgIVnNnOoqmK78gS1hQ5BAHpLxqvVs5Yx8N+/HX4VRVSKCX1o7+OCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ft4gMD1e;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF5A606A321
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 12:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF5A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ft4gMD1e
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38abd922fc3so6998941eec.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 04:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376106; x=1798980906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIqCT5nWqeexRztNe9dE6MvoV5CAfnY1MufZIPOZPAg=;
        b=Ft4gMD1eyNFObHIz/kItafwFTxkv7Tu6GPJ/YNe3UZGDlXXC1RZOqPzEWdQqVFo75U
         Adxd8BW0dFawck08vvt0mZ9QWNBgKVh09Pg83v2BeJiD8ylOcuu8UNGDO4mBgWLcCXxR
         6fcMI0OmoHYMJ+wcM4bXc1NT/t/gh906p5hx55LQUrrkhp96S+I813l519jklndMip46
         k4D7/W3LeMbv18qNNjXidt8LEOtmw3UpU4XmvMoQKyyQ7oUNjDnQbzC1TeOC46bmSnDw
         VdG1tfmeGCs/SFKGbnNLR7yFi7tEk/TbARIcFcMOqPMjhtGQp6Dv1tRTWLrqrqrai1hQ
         b2jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376106; x=1798980906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIqCT5nWqeexRztNe9dE6MvoV5CAfnY1MufZIPOZPAg=;
        b=u4p43pgmlkXoVA4NeTHGOIKBqzuNepm52fPUga/mInNMb3lFltzeNqnzYnyAALjuFt
         TRfR41ZcXVLTBR6vKiNTAe+1TXyFTQv86gl9lVy+nW1hit0ZZH7mBI0Xm1Xq72n0vQ9R
         CRQ7hWiGGBfT/a5n87yRAa1PlVhD50jeZhx9xuna4H1Tjy6raIp7NpdcfMgvVB4dTP4u
         O5yrCex0xTjL1rH/mt6Y83o56b6uSVdm+b9HeFySTp1oqJ2ChZHx2paC/sbbfcekRNfW
         miHVXpEZaqfs1uiYi1sUmEV/eAU/x62JG/WJE7KUAUhJBbUy2rJ+yBHawOd2B5CdkcrC
         h0Jg==
X-Forwarded-Encrypted: i=1; AL+hErFR+opgDsddS+TO0ssHWI6/AFQgNiAq+bv42zKpkWs9Am6iECnysn7llzY4DyJ7rlG/9NoNYnMbdbOg@vger.kernel.org
X-Gm-Message-State: AB4q+uHDT2GxRDnIULTMvbALpGjcvm3DE64ND71AG4kIeDoERE65lwpx
	/J5ZR1FLLxpo1gB8WUSBjTsCXioL8/h5sfdQrGLeZqJtacq+Wt/Rd2+k
X-Gm-Gg: AZFdTZfsvZRdsnKBAzNZiVFsTkiG+Y6C22y4Tx+1lFqJeiarBbeJlHYB9+hDd7vxTJQ
	WgeqN7thUwpMyLP9FpcXa4y6dSzQm+57JrqQjn7R4bwrJZsMpaE8Gh5bDcajFDl/aRYqIiniDMU
	hRnKBmv4fLHJjXh5LdO9z2O29XRj7Ot+odBjD4QJbWSOQctJS15g2ErtEGkOk3cj+x3+PYXGSbP
	CG5A2yQif4k/brPpNyM9pN/qj7r0S8G1DenwYVz3aIBZSOvXauKgTvFS1W7BWWlVfV6WpbYWSHJ
	CSeciC+6O8W5D7hE3rLwXguzVT1bCpO4L9NeCQzguLJYu1fTTgUIophABWMEojnt/fk1lpzLJ3t
	beQnmU0zfg0H3y+2DAftD5/MP9fRM11Jt0X3VFUzr7qr3RnRXPBsMFxFr+Th+mDo/oEDMTO2BF/
	/83hAC6vH7oIqa7JY+ZrvJdg2UwVjkV3D7cEVdJCmFHWv3skOKnArbQ/6F5HcE/bUIZ8xWZeMJr
	MZ/b9ubHWb+x557/IHMDfI3zviciereH9t1gu7LB5YTw5oJEsoiRg2lSn3IQY0P930To45Fu7Fi
	TFemzJ/tTKCNxCL52iuAKKZ/X8OL/79agJJlLm427nSBYG69Zr33FCgwyL04ni3vwLpFw1sJcer
	9zPfHsHcqvnPAzAi++D8Q5goeis5bUb31ffiZdRM1tu4Cu0K+ggbgBZnZbbpmtmqBdzE3QeJeiW
	8kfqKr28+e/Tc=
X-Received: by 2002:a05:693c:23c9:b0:38d:74:dba3 with SMTP id 5a478bee46e88-38d0074dde9mr24889099eec.14.1798376105870;
        Sun, 27 Dec 2026 04:55:05 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:55:05 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] arm64: dts: qcom: Add HP OmniBook 5 16
Date: Sun, 27 Dec 2026 18:24:32 +0530
Message-ID: <20261227125433.396-5-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227125433.396-1-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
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

Add HP OmniBook 5 Laptop 16-bf1xxx, a laptop with the Snapdragon
X2 Elite X2E84100 (Mahua) SoC.

Supported:
- keyboard, touchpad and touchscreen (I2C HID) and the lid switch
- the eDP OLED panel with DP AUX backlight
- the Adreno GPU
- the ADSP and CDSP, battery, AC and USB-C charging over PMIC GLink
- both USB-C ports, the USB-A port and the camera
- NVMe and Wi-Fi on PCIe
- the speakers and the two microphones

DisplayPort over USB-C is described, but needs the Glymur DP PHY series
at runtime. This device tree builds without it.

The lid switch has no wakeup-event-action, unlike on other laptops: with
it, this one woke itself from s2idle after one or two seconds with the
lid open. HP's ACPI tables also declare both edges.

The board values come from the laptop's ACPI tables and Windows drivers.
LDO2_F is set to the 0.936 V that the ACPI power tables vote for all of
its consumers.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts   | 609 ++++++++++++++++++
 2 files changed, 610 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615..f63ca565101 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -87,6 +87,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk-ifp-mezzanine.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= lemans-sa8255p-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= lemans-vicharak-axon-pro.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= mahua-crd.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= mahua-hp-omnibook-5-bf1xxx.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= mahua-qcb.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= maili-mtp.dtb
diff --git a/arch/arm64/boot/dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts b/arch/arm64/boot/dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts
new file mode 100644
index 00000000000..cd178bdd918
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts
@@ -0,0 +1,609 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Rahul Pon <theflyingrahul@gmail.com>
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
+
+#include "mahua.dtsi"
+
+/ {
+	model = "HP OmniBook 5 Laptop 16-bf1xxx";
+	compatible = "hp,omnibook-5-16-bf1xxx", "qcom,mahua";
+
+	chassis-type = "laptop";
+
+	aliases {
+		i2c0 = &i2c0;
+		i2c4 = &i2c4;
+		i2c8 = &i2c8;
+	};
+
+	clocks {
+		sleep_clk: sleep-clk {
+			compatible = "fixed-clock";
+			clock-frequency = <32000>;
+			#clock-cells = <0>;
+		};
+
+		xo_board: xo-board {
+			compatible = "fixed-clock";
+			clock-frequency = <38400000>;
+			#clock-cells = <0>;
+		};
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+
+		pinctrl-0 = <&hall_int_n_default>;
+		pinctrl-names = "default";
+
+		switch-lid {
+			label = "lid";
+			gpios = <&tlmm 92 GPIO_ACTIVE_LOW>;
+			linux,input-type = <EV_SW>;
+			linux,code = <SW_LID>;
+			wakeup-source;
+		};
+	};
+
+	pmic-glink {
+		compatible = "qcom,glymur-pmic-glink",
+			     "qcom,pmic-glink";
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		/* Left side, next to the hinge */
+		connector@0 {
+			compatible = "usb-c-connector";
+			reg = <0>;
+			power-role = "dual";
+			data-role = "dual";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					pmic_glink_hs_in: endpoint {
+						remote-endpoint = <&usb_0_dwc3_hs>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					pmic_glink_ss_in: endpoint {
+						remote-endpoint = <&usb_0_qmpphy_out>;
+					};
+				};
+			};
+		};
+
+		/* Left side, away from the hinge */
+		connector@1 {
+			compatible = "usb-c-connector";
+			reg = <1>;
+			power-role = "dual";
+			data-role = "dual";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					pmic_glink_hs_in1: endpoint {
+						remote-endpoint = <&usb_1_dwc3_hs>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					pmic_glink_ss_in1: endpoint {
+						remote-endpoint = <&usb_1_qmpphy_out>;
+					};
+				};
+			};
+		};
+	};
+
+	vreg_edp: regulator-edp {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_EDP_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		gpio = <&tlmm 70 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&edp_pwr_en>;
+		pinctrl-names = "default";
+
+		regulator-boot-on;
+	};
+
+	sound: sound {
+		compatible = "qcom,glymur-sndcard";
+		model = "MAHUA-HP-OmniBook-5-16-bf1xxx";
+		audio-routing = "SpkrLeft IN", "WSA WSA_SPK1 OUT",
+				"SpkrRight IN", "WSA WSA_SPK2 OUT",
+				"VA DMIC0", "vdd-micb",
+				"VA DMIC1", "vdd-micb";
+
+		wsa-dai-link {
+			link-name = "WSA Playback";
+
+			cpu {
+				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
+			};
+
+			codec {
+				sound-dai = <&spkr_left>, <&spkr_right>,
+					    <&swr0 0>, <&lpass_wsamacro 0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		va-dai-link {
+			link-name = "VA Capture";
+
+			cpu {
+				sound-dai = <&q6apmbedai VA_CODEC_DMA_TX_0>;
+			};
+
+			codec {
+				sound-dai = <&lpass_vamacro 0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+	};
+};
+
+&{/firmware/scmi} {
+	/* The CPUCP firmware does not raise the completion interrupt */
+	arm,no-completion-irq;
+};
+
+&i2c0 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	keyboard@3a {
+		compatible = "hid-over-i2c";
+		reg = <0x3a>;
+
+		hid-descr-addr = <0x1>;
+		interrupts-extended = <&tlmm 67 IRQ_TYPE_LEVEL_LOW>;
+
+		pinctrl-0 = <&kybd_default>;
+		pinctrl-names = "default";
+
+		wakeup-source;
+	};
+};
+
+&i2c4 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	touchpad@15 {
+		compatible = "hid-over-i2c";
+		reg = <0x15>;
+
+		hid-descr-addr = <0x1>;
+		interrupts-extended = <&tlmm 3 IRQ_TYPE_LEVEL_LOW>;
+
+		pinctrl-0 = <&tpad_default>;
+		pinctrl-names = "default";
+
+		wakeup-source;
+	};
+};
+
+&i2c8 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	touchscreen@10 {
+		compatible = "hid-over-i2c";
+		reg = <0x10>;
+
+		hid-descr-addr = <0x1>;
+		interrupts-extended = <&tlmm 51 IRQ_TYPE_LEVEL_LOW>;
+
+		pinctrl-0 = <&ts_default>;
+		pinctrl-names = "default";
+	};
+};
+
+&lpass_vamacro {
+	pinctrl-0 = <&dmic01_default>;
+	pinctrl-names = "default";
+	qcom,dmic-sample-rate = <4800000>;
+};
+
+&mdss {
+	status = "okay";
+};
+
+&mdss_dp0 {
+	status = "okay";
+};
+
+&mdss_dp0_out {
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+};
+
+&mdss_dp1 {
+	status = "okay";
+};
+
+&mdss_dp1_out {
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+};
+
+&mdss_dp3 {
+	/delete-property/ #sound-dai-cells;
+
+	pinctrl-0 = <&edp0_hpd_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	aux-bus {
+		panel {
+			compatible = "samsung,atna60kj02", "samsung,atna33xc20";
+			enable-gpios = <&tlmm 18 GPIO_ACTIVE_HIGH>;
+			power-supply = <&vreg_edp>;
+
+			pinctrl-0 = <&edp_bl_en>;
+			pinctrl-names = "default";
+
+			port {
+				edp_panel_in: endpoint {
+					remote-endpoint = <&mdss_dp3_out>;
+				};
+			};
+		};
+	};
+};
+
+&mdss_dp3_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+
+	remote-endpoint = <&edp_panel_in>;
+};
+
+&mdss_dp3_phy {
+	status = "okay";
+};
+
+/* Wi-Fi */
+&pcie4 {
+	pinctrl-0 = <&pcie4_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&pcie4_phy {
+	status = "okay";
+};
+
+&pcie4_port0 {
+	reset-gpios = <&tlmm 146 GPIO_ACTIVE_LOW>;
+	wake-gpios = <&tlmm 148 GPIO_ACTIVE_LOW>;
+};
+
+/* NVMe */
+&pcie5 {
+	pinctrl-0 = <&pcie5_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&pcie5_phy {
+	status = "okay";
+};
+
+&pcie5_port0 {
+	reset-gpios = <&tlmm 152 GPIO_ACTIVE_LOW>;
+	wake-gpios = <&tlmm 154 GPIO_ACTIVE_LOW>;
+};
+
+&pmk8850_rtc {
+	qcom,no-alarm;
+};
+
+/* HP drives the touchscreen bus at 4 mA (PEP, \_SB.I2C9) */
+&qup_i2c8_data_clk {
+	drive-strength = <4>;
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/glymur/hp/omnibook-5-16-bf1xxx/qcadsp8480.mbn",
+			"qcom/glymur/hp/omnibook-5-16-bf1xxx/adsp_dtbs.elf";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/glymur/hp/omnibook-5-16-bf1xxx/qccdsp8480.mbn",
+			"qcom/glymur/hp/omnibook-5-16-bf1xxx/cdsp_dtbs.elf";
+
+	status = "okay";
+};
+
+&swr0 {
+	status = "okay";
+
+	/* WSA8845 */
+	spkr_left: speaker@0,0 {
+		compatible = "sdw20217020400";
+		reg = <0 0>;
+		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
+		#sound-dai-cells = <0>;
+		sound-name-prefix = "SpkrLeft";
+		vdd-1p8-supply = <&vreg_l15b0>;
+		vdd-io-supply = <&vreg_l18b0>;
+		qcom,port-mapping = <1 2 3 7 12 14>;
+	};
+
+	/* WSA8845 */
+	spkr_right: speaker@0,1 {
+		compatible = "sdw20217020400";
+		reg = <0 1>;
+		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
+		#sound-dai-cells = <0>;
+		sound-name-prefix = "SpkrRight";
+		vdd-1p8-supply = <&vreg_l15b0>;
+		vdd-io-supply = <&vreg_l18b0>;
+		qcom,port-mapping = <4 5 6 7 13 15>;
+	};
+};
+
+&tlmm {
+	gpio-reserved-ranges = <4 4>,	/* EC, secure I3C */
+			       <10 2>,	/* OOB UART */
+			       <27 1>,	/* TZ trigger on the ThinkPad T14s */
+			       <44 4>,	/* TPM, security SPI */
+			       <65 1>,	/* EC reset */
+			       <90 2>,	/* TPM on the Zenbooks */
+			       <139 1>;	/* TZ trigger on the ThinkPad T14s */
+
+	tpad_default: tpad-default-state {
+		pins = "gpio3";
+		function = "gpio";
+		bias-pull-up;
+	};
+
+	edp_bl_en: edp-bl-en-state {
+		pins = "gpio18";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
+	ts_default: ts-default-state {
+		pins = "gpio51";
+		function = "gpio";
+		bias-pull-up;
+	};
+
+	kybd_default: kybd-default-state {
+		pins = "gpio67";
+		function = "gpio";
+		bias-pull-up;
+	};
+
+	edp_pwr_en: edp-pwr-en-state {
+		pins = "gpio70";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
+	hall_int_n_default: hall-int-n-state {
+		pins = "gpio92";
+		function = "gpio";
+		bias-disable;
+	};
+
+	edp0_hpd_default: edp0-hpd-default-state {
+		pins = "gpio119";
+		function = "edp0_hot";
+		bias-disable;
+	};
+
+	pcie4_default: pcie4-default-state {
+		clkreq-n-pins {
+			pins = "gpio147";
+			function = "pcie4_clk_req_n";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		perst-n-pins {
+			pins = "gpio146";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wake-n-pins {
+			pins = "gpio148";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+
+	pcie5_default: pcie5-default-state {
+		clkreq-n-pins {
+			pins = "gpio153";
+			function = "pcie5_clk_req_n";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		perst-n-pins {
+			pins = "gpio152";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wake-n-pins {
+			pins = "gpio154";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+};
+
+&uart21 {
+	status = "disabled";
+};
+
+&usb_0 {
+	status = "okay";
+};
+
+&usb_0_dwc3_hs {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
+&usb_0_hsphy {
+	phys = <&smb2370_j_e2_eusb2_repeater>;
+
+	status = "okay";
+};
+
+&usb_0_qmpphy {
+	status = "okay";
+};
+
+&usb_0_qmpphy_out {
+	remote-endpoint = <&pmic_glink_ss_in>;
+};
+
+&usb_1 {
+	status = "okay";
+};
+
+&usb_1_dwc3_hs {
+	remote-endpoint = <&pmic_glink_hs_in1>;
+};
+
+&usb_1_hsphy {
+	phys = <&smb2370_k_e2_eusb2_repeater>;
+
+	status = "okay";
+};
+
+&usb_1_qmpphy {
+	status = "okay";
+};
+
+&usb_1_qmpphy_out {
+	remote-endpoint = <&pmic_glink_ss_in1>;
+};
+
+/* USB-A, right side */
+&usb_2 {
+	dr_mode = "host";
+	/delete-property/ usb-role-switch;
+
+	status = "okay";
+};
+
+&usb_2_hsphy {
+	status = "okay";
+};
+
+&usb_2_qmpphy {
+	status = "okay";
+};
+
+/* Camera */
+&usb_hs {
+	dr_mode = "host";
+	/delete-property/ usb-role-switch;
+
+	status = "okay";
+};
+
+&usb_hs_phy {
+	status = "okay";
+};
+
+/*
+ * PMIC rails. glymur-cob.dtsi (through mahua.dtsi) declares them and gives
+ * each only the consumers Linux describes, so a rail goes off when those
+ * idle. HP's ACPI power tables vote these for devices whose nodes do not
+ * claim them: the display (LDO1_C, LDO4_C, LDO2_F_E0, LDO3_F), NVMe
+ * (LDO3_F) and the USB-A port, whose repeater is not described (LDO7_B).
+ * They stay on while the laptop runs, as HP's firmware keeps them, and
+ * LDO2_F runs at the 0.936 V HP votes, not the common grid's 0.944 V.
+ */
+&vreg_l1c1 {
+	regulator-always-on;
+};
+
+&vreg_l1f1 {
+	regulator-always-on;
+};
+
+&vreg_l2f0 {
+	regulator-min-microvolt = <936000>;
+	regulator-max-microvolt = <936000>;
+	regulator-always-on;
+};
+
+&vreg_l2f1 {
+	regulator-always-on;
+};
+
+&vreg_l3f0 {
+	regulator-always-on;
+};
+
+&vreg_l4c1 {
+	regulator-always-on;
+};
+
+&vreg_l4f1 {
+	regulator-always-on;
+};
+
+&vreg_l4h0 {
+	regulator-always-on;
+};
+
+&vreg_l7b0 {
+	regulator-always-on;
+};
-- 
2.53.0

