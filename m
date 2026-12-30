Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613547;
	b=af0CCep/lC/ywYkty+9KvO1lswbCP5kGjLCh4/NLN2DQEbkJoxTpE6NjlFntFLKVwhWP
	 RdZoEqZx/PppqYTdoYJ3kPkuzNJ84LrSt0fnrdxzO1q/bQW25YXeyWdyY9NJoI4lMEMjJ
	 I8cHYADs5KUgkR85gbywkp+h5BdV4BoGb/5hMhXmt1SioedRs9ode5o0qcSZUih/CVQqR
	 DfLsWlbG6j+5myFFmQByEuqiPusMEn9+x0EDXEe1ouZF9cfm8zkiXCsQzjXe/mdvV6hQn
	 mj9obh4BGuYJQ0ixsY4TGHp9ST4Ayy7rv1fCR/h9jg1I1iZTH3XZWFK4ZJecfJu0+yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/HRFOZKW3UhFv6MXr/0qrj84NIHp76MSCbMKR/WXapk=;
	b=eLaxbf4t8xLiQUxkhf6D3/abO0r6L+F/CrfsEoyICClWaArNXjxMtGyjN2/GeYS6pW29
	 +JF7pmhSENYv5sWCy5bBBCjYngq7bicfa75QUbmt+gae3b5rK/tkUD43X3sVyJl4WhT0X
	 PYzRind6L6yZtIlU+qMkVR5dXr3jtjZaDLrhcUZgykuqZY+ToxwoGQIdJZ1PubgCAmKwO
	 APkGN04CI3cRiiSHfuMnbfj9ag4MXXAqYPKGlyfbwiEfbvTtafefl8FKtxyVdnxGlValp
	 4XrMcirMWa3gJ0yiURoZL13woCSp/TwMh2x0Fk7GN9IKIggBjfFjpkPRR7KA5lO335w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPpmpsFC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LGJMvZ2a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A30606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A30606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPpmpsFC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LGJMvZ2a
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a7Fw1201291
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/HRFOZKW3UhFv6MXr/0qrj84NIHp76MSCbMKR/WXapk=; b=lPpmpsFCY0mgkuBn
	ZtnpTKdz8oJADGK4MykngHrBaXtI9kJEXmg+G3AUqH86CjPY98EgreVqZBWs3oBA
	dkG/p01DkQJYaqv8prNCDtC2l1Q6HBmiIGFfuJjfYMt1Vs28TtYS82VXIqcwv2Nx
	vPQalwSMWshubpt+dL/vhFRljCmjxSjS/pjUAf2HnUf3W7xG/LUOys73nS8RI0OC
	viXHhOoXwU0NUX3kwxTyxUf0GI5gqshYhhDc5oNEjE+aiboe7V6CW+z8pHgC9fBY
	qn1cJROGYmwk8m7RWiDjAcqOAKLBCPQpd/6pEKrmX/6rLFSVsUZ1QcvOlp+mZhxN
	NUQm+A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn89ry3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:52:26 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso4350718a91.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798613546; x=1799218346; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/HRFOZKW3UhFv6MXr/0qrj84NIHp76MSCbMKR/WXapk=;
        b=LGJMvZ2a43Vnj+w/ZMMISHn8mAtRslp9kdIzVFWJvEWPsPtTj0sJTOoeCqx1cx/6+K
         kTA9SoJQEWp56dpF0wXOS1mblvdkfEgxNt+eg4YnmaXP4dZGTCiz8JMTq7KiZJzM+Q88
         lobqdhsYupfSmT/X16VJDLzvXYAfqdrV88Zy7QabZAxm/X7DLhPeDOMiZ/To/C2XAiDd
         kWFq9p1AXbhRMGgH2eejOwLD6L+BE9yKV5VOCIASzY4+yH9LR2ogn1fEEl1B01F7pRBC
         ZBfS+d5zUhrSjm3EI0kfet4dZ1XCr5qUmOCqybnjJCiS2FTpWv34RCpPCnaqYl3YcX3/
         Au4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613546; x=1799218346;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/HRFOZKW3UhFv6MXr/0qrj84NIHp76MSCbMKR/WXapk=;
        b=1yA5vbXG14xOH1zUE0gHbHse2GxCVdLAqeVzla9Lb9RGk7FZFD2XkrHg4R/rlaG+vu
         tFQ7EtnnoRM2yXxOT2Qeck2I80myBy2eVyoQys0co16MKUWkBKjOAMI48brLM+it1Uqh
         22fSEsnKiLaKVxHZQipJPcOtRLH/WH+2mldmYYXHvEcMxAI6z1lwgliIC5xj3yGXH9ES
         /v0ukbw9FTnFopKynuGx2VFR7oWCoFz8q/fmkBV62swQMxLO48tYb5geUSHgv31IAeL/
         RL8Da8lUBbKIxGT5nkWtXw9hVgxvQtumAKC++Y6Upm8A5hcz2NqmkOfkpiJuvzWrwe9j
         evaA==
X-Forwarded-Encrypted: i=1; AL+hErE2kC9Ngz6f0l3r2GlzvvqG8JrjAg8pThhO6Fof1Dzm0jh6yWuHVfW+185QrAcfTilvUc4zq+be+VdY@vger.kernel.org
X-Gm-Message-State: AB4q+uH3V1XvUNzJEShNoi431Gf3Z9+XV8ok+3txSJoGDxxK3tKCaNYH
	Ko9empn4Vblqbqp+D0GTgZxSEG8Y1T5God8w5bw2GZ+BdlN6jJ8QuhKsXF2hfsY6mCAA9sqNUCj
	n+5I0JEMkSRewhozSEy+hLdmD/dUd8tj+yp5edRiQJ8Cd8+UwWyMfLRXDhPShMfWton5PGGWk
X-Gm-Gg: AZFdTZcSwNELP4QbeXkwhuTLmtAHsZLi7pK25YrtOX+P/jEaGiBkOYIjVXFj8QNkgS3
	jFtTYaQakuvkAvAoLlINs+fY6RpFB8t7PTOMXnYtefADNdweY8r8aGcXhF8ijdCZSQUyo0sPl2E
	etryTKarl5cVkjvs97nr4g15c/ZeOZFmwG4OgZo7CoykMMXzBS6SqyiknDMfGmCkRH54rF8Mvfb
	DLfQPBgYQP4DxNFLJo3tOHpH9lzF4MoI66uR9ko5iOLWJq6SQlFqAHltkCZZ076smZDoysU/ALl
	R3E7wA+4mHuJk4YAd+0cRe3Eupd88sfkQX8oFLntFKmm6aQg+IKlhjSR5Wt8Nt7CCSepNfClKYn
	gcIPLAinFMZTxuXNHGLMbEYHG0pcH+bPYXLNnvBrB0/pYX3IRH2RLbZ4bjO6ZFz4yi8p3fux459
	DrDYAmIMFiMeeUa2jOzQ==
X-Received: by 2002:a17:90b:3c02:b0:3b9:736f:d6ed with SMTP id 98e67ed59e1d1-3bbbaed25acmr16615940a91.2.1798613546072;
        Tue, 29 Dec 2026 22:52:26 -0800 (PST)
X-Received: by 2002:a17:90b:3c02:b0:3b9:736f:d6ed with SMTP id 98e67ed59e1d1-3bbbaed25acmr16615924a91.2.1798613545542;
        Tue, 29 Dec 2026 22:52:25 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm51135838a91.14.2026.12.29.22.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:52:25 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 12:22:12 +0530
Subject: [PATCH v3 2/2] arm64: dts: qcom: maili: Add DCP support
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
Message-Id: <20261230-b4-jshekhar-maili-dcp-enable-v3-2-eef0f904c981@oss.qualcomm.com>
References: <20261230-b4-jshekhar-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com>
In-Reply-To: <20261230-b4-jshekhar-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798613534; l=5911;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=75YKihCDEY3eplRllwwQeMOyjMy3adBBa9uo+yiY/iY=;
 b=/GUGyWiO/rax2kMmSn8DFQWCHaJvlt9AI7abJHcGNF0HAJuJbt9cXKGyez8+lhLOghvGS2ewC
 +Lbx098IYXADHkek4y9zJTfMLrGYNwVbDVYw76pD42lrXN7i6UyShKz
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfX4d5YFu7ecPG8
 lb+wWraufRB/8O8sUOh3JGDxhG3wsJuZaWWycMe4x0NKmvFzy6U0fMZnBX5gWxeun1o4bbAR3O5
 XAz+pFDq7499/kvzWusNLYgCSXEV87//yh8jstinT5xqJgZpccpn+37jdJg02aWKR/BjEaGNHIr
 pxpzaHMiMfS6MeKLustOq49KWvAleT+SBV7v6r0B1PADKGdfVLwMw1vbJV+btCF2sT85bvjiwRR
 Z7XXlpSYvaLZCxmS2bEHffr5glAzq1XDv9bA8avHUjtgGzbW0g7EwlQ54VrOKJeYcQFMLpm0H+C
 T+fT3I49L6vOkYNWN1V5c+bjjclnMFCbFRSf8ftRnf1dASaAXrVYKXyLQMxZqxs+PqoV+Mi/yQG
 kEfkqdKQzughsZoTzR+OkS+CpbwShJ7t5+ynOcFYt2b+VvnKJXf8jLLmlUxpTzl9NrqHI2DfQ+t
 waFNCL2teZfqrawfoCQ==
X-Proofpoint-ORIG-GUID: n8k2d52oywXS4BvaPGGm3dfxAvIgrzfo
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b34aa2a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=cp69EZODLtjo7xmYzNYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: n8k2d52oywXS4BvaPGGm3dfxAvIgrzfo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfX6z/vAQwJEkjM
 PFY7A78di2PYAonjz9xeg4RTAEHVj/C1MYOO22BoLc3YtS2iKkhasygW4/3MQAkZUCPMJBbIXUP
 Y2a4LgQ+sAp134CF5aYuEoI1MQLEj2c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300027

Maili display hardware is owned by DCP firmware, so the platform device
tree must describe the Qualcomm transport wrapper, firmware display
subsystem, power-notify channel, IOMMU contexts, and display graph used by
the MSM DRM driver.

Describe the Qualcomm DCP transport and its VirtIO-MMIO child, the IPCC
power-notify channel, IOMMU assignments, firmware-visible IOVA range, and
DSI display endpoints on Maili. Add the Novatek NT37802 panel, panel
regulator, and display pinctrl states on the Maili MTP platform.

Assisted-by: LLM
Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 130 +++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/maili.dtsi    |  54 ++++++++++++++
 2 files changed, 184 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
index a5d6f4107290..be890f28a63a 100644
--- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
@@ -34,6 +34,19 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	display_panel_vdd: regulator-display-panel-vdd {
+		compatible = "regulator-fixed";
+		regulator-name = "display-panel-vdd";
+		regulator-min-microvolt = <1100000>;
+		regulator-max-microvolt = <1100000>;
+		startup-delay-us = <233>;
+		gpio = <&pmd8028_e1_gpios 2 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+		pinctrl-0 = <&sde_disp0_vdd_active>;
+		pinctrl-names = "default";
+	};
+
 	clocks {
 		bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
 			compatible = "fixed-factor-clock";
@@ -1077,3 +1090,120 @@ &usb_hsphy {
 
 	status = "okay";
 };
+
+&dcp_dsi0 {
+	panel@0 {
+		compatible = "novatek,nt37802";
+		reg = <0>;
+
+		pinctrl-0 = <&sde_dsi_active &sde_te_active &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-1 = <&sde_dsi_suspend &sde_te_suspend &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-names = "default", "sleep";
+
+		vddio-supply = <&vreg_l12b_1p8>;
+		vdd-supply = <&vreg_l11b_1p2>;
+		vci-supply = <&vreg_l13b_3p0>;
+		exvdd-supply = <&display_panel_vdd>;
+
+		reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+
+		port {
+			panel_dcp_in: endpoint {
+				remote-endpoint = <&dcp_intf1_out>;
+			};
+		};
+	};
+};
+
+&dcp_intf1_out {
+	remote-endpoint = <&panel_dcp_in>;
+};
+
+&pmd8028_e1_gpios {
+	sde_disp0_vdd_active: sde-disp0-vdd-active-state {
+		pins = "gpio2";
+		function = "normal";
+		input-disable;
+		output-enable;
+		bias-disable;
+		power-source = <2>;
+		qcom,drive-strength = <2>;
+	};
+};
+
+&pmh0110_d_e0_gpios {
+	sde_mdp_vsync_p_1p2_active: sde-mdp-vsync-p-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_mdp_vsync_p_1p8_active: sde-mdp-vsync-p-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&pmh0110_f_e0_gpios {
+	sde_disp0_rst_1p2_active: sde-disp0-rst-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_disp0_rst_1p8_active: sde-disp0-rst-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&tlmm {
+	sde_te_active: sde-te-active-state {
+		pins = "gpio86";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	sde_te_suspend: sde-te-suspend-state {
+		pins = "gpio86";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	sde_esync0_suspend: sde-esync0-suspend-state {
+		pins = "gpio88";
+		function = "mdp_esync0";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	sde_dsi_active: sde-dsi-active-state {
+		pins = "gpio210", "gpio209";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	sde_dsi_suspend: sde-dsi-suspend-state {
+		pins = "gpio210", "gpio209";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qcom/maili.dtsi
index 081cf052c77a..238634efc913 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -6939,4 +6939,58 @@ timer {
 			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
 			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
 	};
+
+	dcp-power {
+		compatible = "qcom,dcp-power";
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		mboxes = <&ipcc IPCC_MPROC_DCP 5>;
+		interrupt-parent = <&ipcc>;
+		interrupts = <IPCC_MPROC_DCP 5 IRQ_TYPE_EDGE_RISING>;
+
+		dcp_virtio: virtio@9be8000 {
+			compatible = "virtio,mmio";
+			reg = <0x0 0x09be8000 0x0 0x1000>;
+			interrupt-parent = <&intc>;
+			interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
+			iommus = <&apps_smmu 0x15a3 0x0>;
+			iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
+			dma-coherent;
+
+			display-subsystem {
+				compatible = "virtio,device34";
+
+				iommus = <&apps_smmu 0x400 0x2>;
+
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@1 {
+						reg = <1>;
+
+						dcp_intf1_out: endpoint {
+						};
+					};
+				};
+
+				interface@1 {
+					reg = <1>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					dcp_dsi0: dsi@0 {
+						reg = <0>;
+						#address-cells = <1>;
+						#size-cells = <0>;
+					};
+				};
+			};
+		};
+	};
 };

-- 
2.43.0

