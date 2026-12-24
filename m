Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095808;
	b=t8hx55KXzwZxGrhon9qNZNjOIb1vpb8hEOceija23bRLJnKknxMxPrvAir78iR4p84qh
	 EODqPK04KQ579x3dtB4t6QmpOKO8P55HrEbkE+APqR7hl849JiynFjKkYc8lhn7PtJkOR
	 PtouPd9UnFfsV0KYR4EGgGwCVRlLO9Tyj4P5i2yZSD3UyE+5MXewrNv8cuLn4gaSF/BEX
	 MpFpo0dkqv0wtB27azVO12n93IMpUIDMsnZX3CbQZAYa+ap2w6n3JNbiAtmbqhyvNzmsr
	 rOXtSSDpQzinvFCCcx7V6fRmjrMMaElRRfrXNSu6ZrxxS67c1+2rf1OFpPn23r6uy3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=seZAJP9p+YnCq0FrbgSVwoe4uLjmCLDaBYKK1Ugia4E=;
	b=eVaipao9cYDPqZfIrZ0Or7yFdTF3SnBWXbYHTjvF8di9dM40BxVmSuvYifvbzJXCRAkw
	 Ger29G139+30DeKedoGExuMMgR0ml+JW022UMF2rK+T9lS3f7h3X/GUe03tzSZcFQbRrn
	 BtAC+DavDqStXU0/tXKi0ZBPwB7yt8+TzVPj+5I+pscmgcdKR6qIAexZhRf1nRCA+1Ykv
	 g5hG6cwI9yUfgPuDnxrImx6Nc3anZMakB5XFE5gbgVZ21E3tMR1LyNQX2mQhtV1r8zTaO
	 o1SC5T7HsTkmPv5onEHnDngi2sBY+yRBCLKS5LdAZu9W5/2EWz+K70TTZI0YtuPqjIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TYMui063;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asSSReQi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B97A606A32A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B97A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TYMui063;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asSSReQi
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5Sb2J742477
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:03:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	seZAJP9p+YnCq0FrbgSVwoe4uLjmCLDaBYKK1Ugia4E=; b=TYMui063CHnEw97i
	QeTx0astfOlBSLuUY9DTqFE3dkBXwAtgyOxNy9Wr1MXVIBLebRr8Ghl3m/R6uUax
	Sp7aY8aFHYcs4UhNt5QzkEgu4sBigKlYlI+mO05+5+GtGk6GGQcGjP78i/4vv+DE
	YmT5BZPgsYz0wAbnkzBPnJDSV99OB9Wv3K33T7CR+2igFxvXSdtu0nOwu0tkrphR
	ewF5KdjJ5faYnG9D68FwErYwC5pkDkoR6pFqWys48CFQnzV+dBfhgYY7kj5CgrdN
	X83tldmFQtXrgzt2+uKj7/tojs1yKKfbC8MU+LA/2sspU7Mw2AdIJGfUqODWMrYw
	dJgArw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnjjxv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:03:26 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2560f4971so1402539b3a.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 23:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095806; x=1798700606; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=seZAJP9p+YnCq0FrbgSVwoe4uLjmCLDaBYKK1Ugia4E=;
        b=asSSReQi4yWoxIX9IC7hmuLy2AZZVxDufDmlKHYRW+aXvh6kQF1hPTGv8L1jwDGTL5
         WdZE69mpBQwTpFzrxWsBYkLhWMMtqvzShYC4RFQMnv+9AYzURgyT7LedtQu57VjnCbqF
         molMfUVCNTFBT6nxfPFA8vQLpu7RCzRbw7t47l3R06Ri/lphNtIiCxnxxVuF7FcrEy3Q
         h8IhLpU7Fniqqr4gKyf+fsjA8VwvGZv8AKhezDXoPsX18z+bpftrW/C1XmI8HauHr7mX
         E0kE+KTzNLDwdnbw9ZkwEdjq4HO6zYjoor5sLIfvXDuiVoWwvul21SAI+jE+OURU83Zm
         Gtdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095806; x=1798700606;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=seZAJP9p+YnCq0FrbgSVwoe4uLjmCLDaBYKK1Ugia4E=;
        b=gz64u5O4Y727e5qvWwS45AqDk1UEbdcd9agXqrEHTb1b3/aZjmXX7T6cGVExmT6mBH
         0ndpKmtF2unOJwkKm723F9qFfzv8pGegha3stYXuKre14UneKmfj1uToVS6qcrdn+hX9
         WoY/gifKq/BT2lUBp1VkYgnWXFxmGa5smSUp1M9O1Uf+g6oPSvJv8VQ0U/sPHUX1AXq9
         bf9PVIGfRfRN2EFcCI/ZiWsk43fgLh8j0sWLW1EHMRIObiC2l8T4NyiIu7+4VSnAakgZ
         aw4l3DVMMFP7BQXjgmTxbqoVXdu1BDp+uTyykB7wUVT7Cnw9wnWiclirmAJwGg1aPFE7
         77xQ==
X-Forwarded-Encrypted: i=1; AL+hErHORijVpknvfrs9iHnthDs6u4pkOfbWBrGsEYcrxO1CNlKtRyOpy8HjGgLWoU9epSxJtcodC+Yx+oPc@vger.kernel.org
X-Gm-Message-State: AB4q+uHZL/ZtNrjYIMZmIMGV0iBlv2k0IQMlJG8Hy3uR8k3G5uPl2UA4
	78PBC3SDG4MKYE+GEJVZ4NHDeK1r2yRFkCa5qp3NIKcaK7YogAhZx1M65Pvs4x/LMfXjuH4lAIw
	GwyllPDC2+hj8rePClEIMy8pL/XQWv3hRLfTheMheOq6psfzDeXf3BLfeWUJpBj2Z
X-Gm-Gg: AZFdTZeAC3fS4p6ZAjSlZtxc1/pBWb8Gcnm2q0ou+NLgXKzaDBBlEHE0hiAlr5tY/RZ
	UtX1JmFSsKQh4F7dbAk2vbZUkSY94nGpmISOGLnHkrLAp7E8adlDKQonkG5NJys2mWLlLactQof
	cG+KojhZvXP5J36rY7kEQguY4Kb+7TSAgf2L1AmUIoUgh3rqUTCO4DSbvLuj9Jm4QL/HcxihdNd
	kmAj6W0Q+24+GRwgYL53Ji+c/egijv0bs8l8XUn7tcfLKzAGkgUiH/jVXy99ryVjr60WJj2miHq
	gvf+Nj5w3QkL1DdH3Oi6hE6OkijE/Db91ohs4FMbxKZwovDBi1zWbewJY8mfqTBmuMGcKk8NJGI
	Vi0PtQBQd5FfV+g5ILxr+4j13rW04y20PFHb7zfS56KFfQQZJocXU+ss6ERAIWIg5xT7gOo378H
	4B4ryw9o0wFo1iW6htUGM=
X-Received: by 2002:a17:902:ccc2:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f77239dd97mr66841595ad.60.1798095806027;
        Wed, 23 Dec 2026 23:03:26 -0800 (PST)
X-Received: by 2002:a17:902:ccc2:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f77239dd97mr66841415ad.60.1798095805468;
        Wed, 23 Dec 2026 23:03:25 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5963a6ff9sm105701325ad.23.2026.12.23.23.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:03:25 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 12:33:05 +0530
Subject: [PATCH v2 2/2] arm64: dts: qcom: maili: Add DCP support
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
Message-Id: <20261224-b4-jshekhar-maili-dcp-enable-v2-2-f984855a485d@oss.qualcomm.com>
References: <20261224-b4-jshekhar-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com>
In-Reply-To: <20261224-b4-jshekhar-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798095794; l=5997;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=UkwCLlnN8Oy4PF80JG5Fg2VgNiD88rI8BiC+LetnM90=;
 b=gYlaPjzmUhTCh3OnOgC3RSEQMxINJlzW7/P3dOh7nLYrHZEf4+WLt57H1TMP5NgwEpJXFcdYM
 vh2G5weLrdsD5Hr5fmYzTYUwjOv72x5CCsF6mDKLLpT9r5maFeRdbNB
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: Wi4x3c9Ztdbtw56mspuSMEpBfkdtu76z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX8fXRlxYFPua+
 PC7DuvndZrwA0n+S6C2gqi3g/4k+NqpbMi8K1CZBeUDd7Gy/cMonhpiWLQzq4wqmJSujTpXAg/4
 klG3u+ATk1W+tC7WkGQE7NNM0WzhFeEHmfYDJ03w4MvhECJx2b8cwGNcz38FDJiCDMqTOHWkndv
 T4OJa629WF1Rom63jInsQLJflRbWAklpHa8jIn3QllFUpOjJkVWyasmX4acQi7CztGFTI+3N8qY
 JoFAKG9h5zN7uIRPYaeFvN2WMvcH93680NxszfErGCeZDHc+cxzLz80VWoZjnASyXR5EocKqr5N
 l7lOb9DaD736Yyu9Kl9MJfq7ku9k3+BeamtarMqTB+gUyLUj4Sgf86UdmjKBZfCMGWqhP0ldv2v
 qU5cyvMVln6zIGLLOGu1F3ZGWxbwMdxmDC9Rcw3stwyiWAKaI5eAYrJ+ppCWWnJ4BT9Yp+p7ju4
 hXhLS2wtWvB7dpdflqQ==
X-Proofpoint-ORIG-GUID: Wi4x3c9Ztdbtw56mspuSMEpBfkdtu76z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX+ZoefcENPnKb
 RCsrsM1Ihb23Y2WBUErRxOITA3Rt+dQYJooqwTM6JMF9kHh+04jaF63AG75EXvBNT33OXoolBTk
 7dp7eNphmQQeLok7UfygImfXAGQdGRE=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cc3be cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=cp69EZODLtjo7xmYzNYA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240027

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
 arch/arm64/boot/dts/qcom/maili.dtsi    |  56 ++++++++++++++
 2 files changed, 186 insertions(+)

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
index 081cf052c77a..bbceb90d208a 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -6939,4 +6939,60 @@ timer {
 			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
 			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
 	};
+
+	dcp: dcp-power {
+		compatible = "qcom,dcp-power";
+		#power-domain-cells = <0>;
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		mboxes = <&ipcc IPCC_MPROC_DCP 5>;
+		mbox-names = "dcp-power-tx";
+		interrupts-extended = <&ipcc IPCC_MPROC_DCP 5 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "dcp-power-rx";
+
+		dcp_virtio: virtio@9be8000 {
+			compatible = "virtio,mmio";
+			reg = <0x0 0x09be8000 0x0 0x1000>;
+			interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&dcp>;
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

