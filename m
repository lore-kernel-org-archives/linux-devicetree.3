Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156286;
	b=de7BL5KfV2xIkzClmGnW9aJzim0eIoCJskdnaR/bwNEpV7B1s6Nr5Az8SvvfGTrX/KEv
	 bvQn8h0AqaV6/sASckrPP3ec6XGM+nsugngeL1ENqigW2mjx6imkcGPP+ilV9d6xeU1+1
	 g0FQZQ4hpTDc/cn5avKMdzjZqY5N9yetLgKRYuCezJ8EkfzbageNNTDK4VzQk42A2E1vd
	 3X7iSz3WxEfHIXaRzv+Ckmk3wI3GaDSGxS3SzgfrSF5KcVgg47YUgzwkx3AVuzN/iE/rh
	 PEj9cmRAjp7Pu1pikg6SxyIS1M4aUPZua1ZHB44Tmvl5xP3wNGSmmc2er8ZoLaAolqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156286;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YsRtQP+gXT+3SXvEQN11gh8z5rDJX+E4ocFeG4wumrQ=;
	b=mo3y4TR1RPpQMst5Th+2E7nSDrTUS8HPnjwtTX/sq0l2FleHH6z68IqaqpjFSvsdu5Rz
	 XhVDE3EYm6vIxQNlCFQsEpkNa+hw/+CRNUSI89K+QVUExTqFDbiZ08n2NxrYxBrvRE34I
	 xWrMHlOuHHmyI4vmzCHKMpjTKC9lRE6+E1Kri69gBg1pr/APXz7ysdbzZj/l6GpYp+zgw
	 XeWfue5boWCFWCiEyibTzZI4FBaze8aCZQBOJeLnVQeUU1hsmIFZeonkXtGyDN6XRNnPC
	 cg+WAhf/d70ZJImQ/7grIVifGSLsb0nTWL7nQLwglpOA/clKvE1QGaOXvpjJdYjY2Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B10608690C
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B10608690C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so23400175e9.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:04:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156284; x=1797761084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YsRtQP+gXT+3SXvEQN11gh8z5rDJX+E4ocFeG4wumrQ=;
        b=Qlz7vTyUS6TsBQzZiau7IoPtQuoCdy4RekZNkj/Uc31bAEIUuXOG42c1xvGiNNptB5
         bZe/M009ke604fZf9RY9T4a7vD7mcOJ457OhYEdkll9tLo9tP084vfEQBcnPE+T7x3o0
         /S8/ksyZgjq9L81cCmcWs1Qb3JeHyIBn81tthL0I8dIkx05h5KmuxUEuh1AWOG7XAd+U
         EfnpHehLjtfR/CizTCuVFbTfakM39BBPkDXGqFYiD6XaqawqDs1yeGumSc/wpEkE4s7d
         7X51YjuapftVXflk9Xbzj66ZwzO4ydLrayQHFgW3FJeptrmpCexFgyNBzg58NCezG1+g
         EFsg==
X-Forwarded-Encrypted: i=1; AL+hErEg/k+m24LzncoB8seZzSEFNE0aViW5XONFs9V0D+2flQBrplmZUDmvJEqSpobNWfdNTNguFwyIaMk3@vger.kernel.org
X-Gm-Message-State: APuU4Z/pWU8b4ZNlW1jTVaUV6n72+E87Hb8kGpRpMtQHUNlQOoaqmX3s
	icuoi74+KO3ovsXs9QUg6yTXgm2V33fSsBwZnm1Y8BLHvMJFBL7VIc8l
X-Gm-Gg: AZFdTZc0MiQgB2WtgejE7A7ROMtTPsOI8YGBgDTwhHYPh6Bhse7EJS+bObOSQAdN3LM
	h4zXT26adX8sHt+P/szF5LBwjOfdhDIzeadGfGEJyBUYmtKTjz1U93zpg00O/eoY7xhqHTtIx3E
	pTe8JOEbH6EBB7pO27fsAcrBSpmjwVXy75eMXpWMYvW1yjXsmt89wi5UgT2rH8lw1pGDV6+uBbN
	7sc3QoJlFbv1ECmzbhorpWld0iBh8kAiA4EeY9q011RA8i7cSQMJo1P15J3xbhso/Fn6D3eQsq0
	AwTEFeTsYroxoSq3a7d53HiZJu9Uwo0QSpHPg6xnolp8KvHc9mr8AqALTMnrPmSioMFiSLR3+M6
	QQiq8XuwmAaODgExnf41KKvhnDU3L3uJLLd4IA4eXSZfN5AQkAVPmilG39ZdEnTCygAn8nDGY+V
	nPjFFTBAPIvQTu7BBx4TQNa7hrDk1vVJshmvJ2m0aM7ID+QEUriWoFlR/EsIpacD11kIRSUb2Os
	GqZyQw3/ABjbfUtLNwUrzcdY4SAkKEXku+TqsoJvMGOI7aErXZX1MHCmCdYGTC16QKFCAtM7Z9b
	bKGfhqMPoWM49eO59ffiQlhEfq5QnuURiqomLjbr84QxzQK4ImNGHlbDTAfsbpeKsLVNgcSIlWD
	WFOkA/U1ydO71wx1+mL+FSF5xtw==
X-Received: by 2002:a05:600c:3b83:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bc368bb60amr58684475e9.34.1797156283927;
        Sun, 13 Dec 2026 02:04:43 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:43 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 17/22] arm64: dts: amlogic: t7: add the VPU and HDMI TX
Date: Sun, 13 Dec 2026 10:04:16 +0000
Message-ID: <20261213100421.907799-18-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

Describe the T7 display: the VPU and HDMI TX node with its registers,
clocks, power domains, vsync and hot plug interrupts, and DDC and HPD
pins; the HDMI TX PHY; and the system and power controllers. The
display reaches the VPU secure bit through the system controller, and
the power domain driver switches the HDMI TX memories through the
power controller.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 141 ++++++++++++++++++++
 1 file changed, 141 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index bdc519a49aa2..43c4a2f5ab94 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -210,6 +210,7 @@ sm: secure-monitor {
 		pwrc: power-controller {
 			compatible = "amlogic,t7-pwrc";
 			#power-domain-cells = <1>;
+			amlogic,pwrctrl = <&pwrctrl>;
 		};
 	};
 
@@ -337,6 +338,17 @@ gpio: bank@4000 {
 					gpio-ranges = <&periphs_pinctrl 0 0 157>;
 				};
 
+				hdmitx_ddc_pins: hdmitx-ddc {
+					mux {
+						groups = "hdmitx_sda_w13",
+							 "hdmitx_sck_w14",
+							 "hdmitx_hpd_in";
+						function = "hdmitx";
+						bias-disable;
+						drive-strength-microamp = <4000>;
+					};
+				};
+
 				emmc_ctrl_pins: emmc-ctrl {
 					mux-0 {
 						groups = "emmc_cmd";
@@ -687,6 +699,12 @@ hdmi: clock-controller@81c0 {
 				#clock-cells = <1>;
 			};
 
+			hdmi_tx_phy: phy@8200 {
+				compatible = "amlogic,t7-hdmi-tx-phy";
+				reg = <0x0 0x8200 0x0 0x18>;
+				#phy-cells = <0>;
+			};
+
 			mclk: clock-controller@8300 {
 				compatible = "amlogic,t7-mclk-pll";
 				reg = <0x0 0x8300 0x0 0x18>;
@@ -697,6 +715,16 @@ mclk: clock-controller@8300 {
 				#clock-cells = <1>;
 			};
 
+			pwrctrl: system-controller@c000 {
+				compatible = "amlogic,t7-pwrctrl", "syscon";
+				reg = <0x0 0xc000 0x0 0x100>;
+			};
+
+			sysctrl: system-controller@10000 {
+				compatible = "amlogic,t7-sysctrl", "syscon";
+				reg = <0x0 0x10000 0x0 0x220>;
+			};
+
 			sec_ao: ao-secure@10220 {
 				compatible = "amlogic,t7-ao-secure",
 					     "amlogic,meson-gx-ao-secure",
@@ -894,6 +922,119 @@ hevc_tsensor: temperature-sensor@9a000 {
 				amlogic,secure-monitor = <&sm 5>;
 			};
 		};
+
+		vpu_hdmi: display@ff000000 {
+			compatible = "amlogic,t7-vpu-hdmi";
+			reg = <0x0 0xff000000 0x0 0x40000>,
+			      <0x0 0xfe300000 0x0 0x100>,
+			      <0x0 0xfe380000 0x0 0x1000>;
+			reg-names = "vpu", "hdmitx_top", "hdmitx_cor";
+			interrupts = <GIC_SPI 197 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 204 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "vsync", "hpd";
+			clocks = <&clkc_periphs CLKID_SYS_VPU_INTR>,
+				 <&clkc_periphs CLKID_SYS_HDMITX_APB>,
+				 <&hdmi CLKID_HDMI_PLL>,
+				 <&clkc_periphs CLKID_VPU>,
+				 <&clkc_periphs CLKID_VAPB>,
+				 <&clkc_periphs CLKID_HDMITX_SYS>,
+				 <&clkc_periphs CLKID_HDMITX_PRIF>,
+				 <&clkc_periphs CLKID_HDMITX_200M>,
+				 <&clkc_periphs CLKID_HDMITX_AUD>,
+				 <&clkc_periphs CLKID_VCLK>,
+				 <&clkc_periphs CLKID_CTS_ENCP>,
+				 <&clkc_periphs CLKID_CTS_ENCL>,
+				 <&clkc_periphs CLKID_HDMITX_PIXEL>,
+				 <&clkc_periphs CLKID_HDMITX_FE>,
+				 <&clkc_periphs CLKID_HDMITX_PNX>;
+			clock-names = "vpu_intr", "hdmitx_apb", "hdmi_pll", "vpu",
+				      "vapb", "hdmitx_sys", "hdmitx_prif",
+				      "hdmitx_200m", "hdmitx_aud", "vclk",
+				      "cts_encp", "cts_encl", "hdmi_tx",
+				      "hdmi_tx_fe", "hdmi_tx_pnx";
+			assigned-clocks = <&clkc_periphs CLKID_VPU_0_SEL>,
+					  <&clkc_periphs CLKID_VPU_0>,
+					  <&clkc_periphs CLKID_VPU>,
+					  <&clkc_periphs CLKID_VAPB_0_SEL>,
+					  <&clkc_periphs CLKID_VAPB_0>,
+					  <&clkc_periphs CLKID_VAPB>,
+					  <&clkc_periphs CLKID_HDMITX_SYS_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_SYS>,
+					  <&clkc_periphs CLKID_HDMITX_PRIF_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_PRIF>,
+					  <&clkc_periphs CLKID_HDMITX_200M_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_200M>,
+					  <&clkc_periphs CLKID_HDMITX_AUD_SEL>,
+					  <&clkc_periphs CLKID_HDMI_VID_PLL_SEL>,
+					  <&clkc_periphs CLKID_VID_PLL_SEL>,
+					  <&clkc_periphs CLKID_VCLK_SEL>,
+					  <&clkc_periphs CLKID_CTS_ENCP_SEL>,
+					  <&clkc_periphs CLKID_HDMI_TX_SEL>,
+					  <&clkc_periphs CLKID_HDMI_TX_FE_SEL>,
+					  <&clkc_periphs CLKID_CTS_ENCL_SEL>,
+					  <&clkc_periphs CLKID_HDMI_TX_PNX_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_PIXEL_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_FE_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_PNX_SEL>;
+			assigned-clock-parents = <&scmi_clk CLKID_FCLK_DIV3>,
+						 <0>,
+						 <&clkc_periphs CLKID_VPU_0>,
+						 <&scmi_clk CLKID_FCLK_DIV4>,
+						 <0>,
+						 <&clkc_periphs CLKID_VAPB_0>,
+						 <&scmi_clk CLKID_FCLK_DIV5>,
+						 <0>,
+						 <&scmi_clk CLKID_FCLK_DIV5>,
+						 <0>,
+						 <&scmi_clk CLKID_FCLK_DIV5>,
+						 <0>,
+						 <&scmi_clk CLKID_FCLK_DIV3>,
+						 <&clkc_periphs CLKID_HDMI_VID_PLL_DIV>,
+						 <&clkc_periphs CLKID_HDMI_VID_PLL>,
+						 <&clkc_periphs CLKID_VID_PLL_SEL>,
+						 <&clkc_periphs CLKID_VCLK_DIV2>,
+						 <&clkc_periphs CLKID_VCLK_DIV1>,
+						 <&clkc_periphs CLKID_VCLK_DIV2>,
+						 <&clkc_periphs CLKID_VCLK_DIV1>,
+						 <&clkc_periphs CLKID_VCLK_DIV1>,
+						 <&clkc_periphs CLKID_HDMI_TX>,
+						 <&clkc_periphs CLKID_HDMI_TX_FE>,
+						 <&clkc_periphs CLKID_HDMI_TX_PNX>;
+			assigned-clock-rates = <0>,
+					       <666666667>,
+					       <0>,
+					       <0>,
+					       <250000000>,
+					       <0>,
+					       <0>,
+					       <200000000>,
+					       <0>,
+					       <200000000>,
+					       <0>,
+					       <200000000>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>;
+			power-domains = <&pwrc PWRC_T7_VPU_HDMI_ID>,
+					<&pwrc PWRC_T7_VI_CLK1_ID>,
+					<&pwrc PWRC_T7_VI_CLK2_ID>;
+			power-domain-names = "vpu", "vi_clk1", "vi_clk2";
+			phys = <&hdmi_tx_phy>;
+			amlogic,secure-monitor = <&sm>;
+			amlogic,sysctrl = <&sysctrl>;
+			pinctrl-0 = <&hdmitx_ddc_pins>;
+			pinctrl-names = "default";
+			status = "disabled";
+		};
 	};
 
 	thermal-zones {
-- 
2.56.1

