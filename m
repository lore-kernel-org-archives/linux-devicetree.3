Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242585;
	b=nLk0uj+Z7Gq6Yjvgcve1WACG5OEm1WYa3QqQPjC7/435uemQRdbMYOEX+g9Xh6a04Ouo
	 vXgw5s0sa7zTUnbkxLrUHd4QYzDb6GfnqncaijlkgahJvXVOfgPUc3pB/3ENt1SSZDev+
	 0ncHN9zDN4MzWqIrfxZ/vEe8PEZffRCVJMaC73bfpikAsqHYF1YLBwURaBObPWmIxRS/s
	 5ck0xtDvMP5Ui0GXalM92NAgOAsd3Ei2tr+opVrjdTN9Hpr9gpZk0WjlT70+EDDJXfqsQ
	 d/kdop8d/FFMuYU3bMbtt+Ilw8x79AT544VNNJ+uXcddRvuaPpvCZIRy6xv4jS0oyJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5QGZcFpZgf8ttlAmgJ4zukB4qZXyiXpWWujR8ZV6lIA=;
	b=H79yAbfd8fVbTDw0T6SS+X5UTob/co6EgxSVxMqET4Tm5DfQHZZBUv52jJB18J/LhktA
	 HGqZLNmGbTPSfsMFvDuxFY6HKvMI1eEH68zODSo14+Ksnkuhkm7By/6/ADzsRwZE+IG92
	 r9yt4EXwnP8Tg6gkk77maCLaO/GQ0M8FZuKc31qWL3SGXVjzwefWD25rWn6pqPTlEAO7/
	 RgH1vVaWeAIWOs/96us8pS8qMykD1UMRnJvvGYrBOZVEfEdM9aE1CQ+paPWnYBE0Nl6n8
	 c/I+5RijWdTN7SpO+5TNFiKQi7SEvUjwwQEKy0joebDWw3BMCYAv/H1jp2oyeahnFbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RC5KEUZe;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C53606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C53606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RC5KEUZe
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3874cf36e63so4879183eec.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242584; x=1797847384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5QGZcFpZgf8ttlAmgJ4zukB4qZXyiXpWWujR8ZV6lIA=;
        b=RC5KEUZeb5s76UQgBbti5x5wr8Qkgzx0SJyvgqQthYvupJKc3OxO+kRWwpcWIRqArU
         W+yS1EpfbIrmGK0N24gyREJJhdGqzyUxjz3Yz64OHgNete6SyZIjhYR23tyJR7mD1qWC
         42VOh1EhpTJTUuZrHFIhuW+UGgXR1HPgWMDKZsbxCbph6GB/d/8xlMC2qBeJapWOdgM7
         /a5IhfrNQm/67bW+WIGqgOELsjV9WBB2GH7n4szpJOizcKNQi7zWXxKzubjaJIW7Mhk5
         RUmL5fI5bhOKzEws0YHO7cAmy6d59thEsk+cfwVPschHn1oRakv6vOaVmUdSk9r1kSCJ
         bbQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242584; x=1797847384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5QGZcFpZgf8ttlAmgJ4zukB4qZXyiXpWWujR8ZV6lIA=;
        b=EBPrkcxFwqlWeirDmem4qKC4q51VivTSg1JRzoYbB2PBCY8jha5h6QYn//wrbgjS32
         2/MbTjLWPfaW2uafA7kP3ffoGlQSMpikziJHc2wuTZqBzJyXeUSwpFZ2UVqwQh/WPB0Z
         3h8S2GWIjyAkCIZl74AVJ2VxwSJ1DuECUJEiiUeDH/dA3qIA3OD0QAPp9r/RjXlAs7aJ
         EDCAz0A4DMJG+ewFD7hHe8oRb93wZZBzYWdAi4/K9QgEEmkT3jCuGISc4XtJJzdf+WGG
         Y0dkQl6tUbC5s4gwMVo1vxRBASKtuFFTpWwsz7iov96ENlijIFNuIwhkmEhDODFXVoUQ
         x6KA==
X-Forwarded-Encrypted: i=1; AL+hErFIw3dp+EMvIuGirtXTguzjpRBpvj0rTniMpr3IQ4INVS5CqOraPjmK1fWEi2paHIq1MvnL8EureyZc@vger.kernel.org
X-Gm-Message-State: AB4q+uEEPz3umwN7jlqS6U/0P+2X1HYVjgIb38c6/i710TPEn25SywmS
	cXkWljzum+NmhaVjysXhZT9LOqLWTyTSUmmkhpyDTO1DHhkZPMCTeGNG
X-Gm-Gg: AZFdTZfGlTKF7DO4Nhr9GAqZxiC7xikEYCQpyS6uJbSyM3iWELhv+ffhq2rnUYU5elV
	FILnAowGg3DkhnLU+oEnyilCqnUR53iAb6C77wq8863Npr9FVV8No7cjAIFMKprhIm3kldXRA90
	EWKDlsDupPep7oxPSkJp1XzWEcgw5ZTUk5bGH5TeI1TfQIfOejalt4Dx5vKv7JcgI5bN9AcGrF/
	I5Vta/LQ3Ozo8N13uNnC2J11642/LR2DFM9rWPJ4OhKJmjFvkfSpJyaPZokLYXaDoZt8Ec+9Bif
	eUj8XDcT4vWTZRbXfCRjQaQfXPRUsDK3ANrB8V1yDZLHLfcSd4XPm/vfirpr9smh3EFiV3OEmGU
	y/OUkvSx+rP50drbhV52XbnZqHEoAN9aTlBN4oEkhFWSPHEzUrGzTcylYdUxP6U5Ty58o3+zRQl
	pyj5RiqKIVG6By4n1k2yxWCFQD6GhI1b9Q+DttuBA1Lq5g/V4uBj7Wd6styS6aMbHKX/2JdRYce
	sc0aI3NQzOKZ5wkg3t4Ynu27a2ngzh+pfxgz2IakFT4IuDJHvxvGRnAHQR4tGUBxwonQlkTAH0D
	kPv9mDIGJZgzKr3bj1UkbZrdJb/MalYOx/oeDicTA6Tad1w9eF81k/nXdH9R3iUI0QhL/z2I8cH
	aZ5Ae7ub/dRop8Qlh1p45XaLv7VE=
X-Received: by 2002:a05:7300:7b81:b0:386:a193:7eeb with SMTP id 5a478bee46e88-389fc97a3c3mr6065995eec.30.1797242584352;
        Mon, 14 Dec 2026 02:03:04 -0800 (PST)
Received: from localhost.localdomain (SODfx-101p7-110.ppp11.odn.ad.jp. [210.237.238.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm26871997eec.0.2026.12.14.02.03.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:03:03 -0800 (PST)
From: ShiTou Hong <redstone.dcity@gmail.com>
X-Google-Original-From: ShiTou Hong <dc_redstone@outlook.com>
To: andersson@kernel.org,
	konradybcio@kernel.org,
	conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	ShiTou Hong <dc_redstone@outlook.com>,
	KancyJoe <kancy2333@outlook.com>
Subject: [PATCH RESEND v3 3/6] arm64: dts: qcom: sm8250-hdk: Add FSA4480 USB-C protocol chip
Date: Mon, 14 Dec 2026 18:02:22 +0800
Message-ID: <20261214100225.2115624-4-dc_redstone@outlook.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214100225.2115624-1-dc_redstone@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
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

The sm8250-hdk has a USB-C port supporting OTG and DP altmode.
This is implemented with the FSA4480 chip,
which hasn't been added in the dts file.

Change the USB controller mode to OTG.
Enable the i2c controller for the chip and the dp controller.
Configure the PM8150b type-c module and vbus regulator.

Co-developed-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
---
 arch/arm64/boot/dts/qcom/sm8250-hdk.dts | 142 +++++++++++++++++++++---
 1 file changed, 127 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
index 9dd380fbe..1efa9d53e 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
@@ -6,6 +6,7 @@
 /dts-v1/;
 
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
+#include <dt-bindings/usb/pd.h>
 #include "sm8250.dtsi"
 #include "pm8150.dtsi"
 #include "pm8150b.dtsi"
@@ -445,10 +446,42 @@ lt9611_out: endpoint {
 	};
 };
 
+&i2c15 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	fsa4480@43 {
+		compatible = "fcs,fsa4480";
+		reg = <0x43>;
+
+		interrupts-extended = <&tlmm 63 IRQ_TYPE_LEVEL_LOW>;
+
+		vcc-supply = <&vreg_bob>;
+		mode-switch;
+		orientation-switch;
+
+		port {
+			fsa4480_sbu_mux: endpoint {
+				remote-endpoint = <&pm8150b_typec_sbu_out>;
+			};
+		};
+	};
+};
+
 &mdss {
 	status = "okay";
 };
 
+&mdss_dp {
+	status = "okay";
+};
+
+&mdss_dp_out {
+	data-lanes = <0 1>;
+	remote-endpoint = <&usb_1_qmpphy_dp_in>;
+};
+
 &mdss_dsi0 {
 	vdda-supply = <&vreg_l9a_1p2>;
 
@@ -466,6 +499,68 @@ &mdss_dsi0_phy {
 	status = "okay";
 };
 
+&pm8150b_typec {
+	status = "okay";
+
+	vdd-pdphy-supply = <&vreg_l2a_3p1>;
+
+	connector {
+		compatible = "usb-c-connector";
+
+		power-role = "source";
+		data-role = "dual";
+		self-powered;
+
+		vbus-supply = <&pm8150b_vbus>;
+
+		source-pdos = <PDO_FIXED(5000, 3000,PDO_FIXED_DUAL_ROLE |
+					 PDO_FIXED_USB_COMM |
+					 PDO_FIXED_DATA_SWAP)>;
+
+		altmodes {
+			displayport {
+				svid = /bits/ 16 <0xff01>;
+				vdo = <0x00001c46>;
+			};
+		};
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				pm8150b_hs_in: endpoint {
+					remote-endpoint = <&usb_1_dwc3_hs_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				pm8150b_typec_mux_in: endpoint {
+					remote-endpoint = <&usb_1_qmpphy_out>;
+				};
+			};
+
+			port@2 {
+				reg = <2>;
+
+				pm8150b_typec_sbu_out: endpoint {
+					remote-endpoint = <&fsa4480_sbu_mux>;
+				};
+			};
+		};
+	};
+};
+
+&pm8150b_vbus {
+	regulator-min-microamp = <500000>;
+	regulator-max-microamp = <3000000>;
+	status = "okay";
+};
+
 &pon {
 	mode-bootloader = <0x2>;
 	mode-recovery = <0x1>;
@@ -489,6 +584,10 @@ &qupv3_id_1 {
 	status = "okay";
 };
 
+&qupv3_id_2 {
+	status = "okay";
+};
+
 &sdhc_2 {
 	cd-gpios = <&tlmm 77 GPIO_ACTIVE_LOW>;
 
@@ -567,14 +666,20 @@ &ufs_mem_phy {
 	vdda-pll-supply = <&vreg_l9a_1p2>;
 };
 
-&usb_1_hsphy {
+&usb_1 {
 	status = "okay";
-	vdda-pll-supply = <&vreg_l5a_0p88>;
-	vdda33-supply = <&vreg_l2a_3p1>;
-	vdda18-supply = <&vreg_l12a_1p8>;
 };
 
-&usb_2_hsphy {
+&usb_1_dwc3 {
+	dr_mode = "otg";
+	usb-role-switch;
+};
+
+&usb_1_dwc3_hs_out {
+	remote-endpoint = <&pm8150b_hs_in>;
+};
+
+&usb_1_hsphy {
 	status = "okay";
 	vdda-pll-supply = <&vreg_l5a_0p88>;
 	vdda33-supply = <&vreg_l2a_3p1>;
@@ -587,28 +692,35 @@ &usb_1_qmpphy {
 	vdda-pll-supply = <&vreg_l9a_1p2>;
 };
 
-&usb_2_qmpphy {
-	status = "okay";
-	vdda-phy-supply = <&vreg_l18a_0p92>;
-	vdda-pll-supply = <&vreg_l9a_1p2>;
+&usb_1_qmpphy_dp_in {
+	remote-endpoint = <&mdss_dp_out>;
 };
 
-&usb_1 {
-	status = "okay";
+&usb_1_qmpphy_out {
+	remote-endpoint = <&pm8150b_typec_mux_in>;
 };
 
 &usb_2 {
 	status = "okay";
 };
 
-&usb_1_dwc3 {
-	dr_mode = "peripheral";
-};
-
 &usb_2_dwc3 {
 	dr_mode = "host";
 };
 
+&usb_2_hsphy {
+	status = "okay";
+	vdda-pll-supply = <&vreg_l5a_0p88>;
+	vdda33-supply = <&vreg_l2a_3p1>;
+	vdda18-supply = <&vreg_l12a_1p8>;
+};
+
+&usb_2_qmpphy {
+	status = "okay";
+	vdda-phy-supply = <&vreg_l18a_0p92>;
+	vdda-pll-supply = <&vreg_l9a_1p2>;
+};
+
 &venus {
 	status = "okay";
 };
-- 
2.47.3

