Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315855;
	b=24pnO8vTlELU6rcLWsTFTQVp7aWaZB+XOkNSj8xb8E6EssGJYyPjR5YPDyxonyc29Fma
	 phTWNLORoGjf7Tj5OFhkea05QPiNAo/bUdze9cQ2AJfAEA5zaOhaRa0VMmSPZ6p6Ks+wD
	 ixCqAq1AlFfwQe2tI3VltHB318P2DvEAkqldUME7CNXHZcbZ+A+pThaNhkj/bsRBLfkdg
	 g5R1eYwCyusBLwHp+O0UY0Fbm8UD3UFejTONHKwyKKe/R/tt0UG575j4+RAEZJB8VNEMr
	 0w64Ik69PONU3t+4Myi9au+A3/Fakm2vs2Ui7syxevXEPENL5vsC2N1jFNqEnFJpvCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=;
	b=hRlPrTW/ThvByuZKz3UUfnejr5/fF8xPv9dSj4vSiHl1XNzMWS3Gwo8z5rULUn9LkCnD
	 BG7zCQdkB03Cnjk2RLhYhI0a8/E93RfNVhp0uVBA7hxNi/xunmq7Be/aGAXhSWdVA6HJV
	 BuHy1Aok7wfCvr/8tOux29/jcRu0tvQ1loDCZV16aIkBK56EZRCZ1TFH5aVENOy5JZjn5
	 FGktTXkrQej059a95gGGlJzWFc32/zuGm2GbhGVWRkHboHnvFhx/Z/iLjkSWT0SJ7V3nT
	 kgAOo6hUa6QAWuAWtffvz9ce4VOUVjmu401Zlpq9XJjUSGrGOafYd+w1hYJso/O+Eug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvxsHKCd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UtjkrYux;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7BE606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B7BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvxsHKCd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UtjkrYux
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GKnn2763127
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:24:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=; b=HvxsHKCdvxlayz8H
	Q5vbCTjAocWxri8w3XX1uK0Hp/Yry5+r3OwVjXccfWsfhBb+JOUMhAyrCJeVGyaW
	dEj6wV3dIrp3AScqGe6aqNEGX4ESTVJl+3CavEtuTTE7F6ROV3vRzR+E8t117s8n
	Og2Grdx+NiI4Dq+f3GS2UoguhZ8PYs0GvjPtasC5d8IXPXbeC+nOV6Fjm2dK+wRj
	t8+YlLBq7sGHbLIkmilpAxJ1/ll1N9GupFI9REa0Cvw6UETZwlGiMhhEshScPhU7
	kFQI3xf3/hB6NtOq/gtC3Dmr+z11A0SiP3FwazQa2mEnSENgTMzRp2W4rK84mpOa
	nXYz5A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5s9pf3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:24:13 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so415767a91.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 22:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797315853; x=1797920653; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=;
        b=UtjkrYuxAMcqWwzdDmf14eeTGxrKSd/KlhvDbkI6ScUypInY59CXUKIMBWhbtBDErB
         mB7TsViv0rUS4DbUCndBEjJy3O95XSgGoaVhEbH46k4RH8hFCOM9V+2MuZvkWuKKinop
         NsdNYqLuiJkztLJely1OLqHjEUObTJqCl6qKEW2qcS9abZd58GtFqcabbnP0OUZDclJo
         h8Mwk3Blqx/GSFNtA8a6UvQhIezBBa2X8KV23bqCTAq3ntqU3YbD423N0gg0YlEFW2Zt
         y/zO8Uzd9C4XtKYBm3JHcOVij0irgtnxy3zXM6+w7HVKaNNysPrnKYmrihH8sbFZ/Kbp
         VcxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315853; x=1797920653;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=;
        b=aJh8U/fz2S1tMbkhYYAjkBuYVadhA5SsjMj9wt7c0HaZ9wZeFoPT3dP4e25P41DUTG
         qnflnN9bYQPE6S604YPRYyoq9xOYAUJVabVEtEr2XUtOQe6aBTWK9ZICTk+6ULTvjPWl
         fnOrhjSG9DtdEdcQ2T2EtJFNdqEfhBPZ6zizM+sV/sHthLeO/IhUqUgI2Y9x0kDuLQ7i
         4XqvaBPOgJcta8C1SYlVT0Q3ET7+RwI4fXLU6eqhWkZCj5KnjSixwZGvEHI3vz3qxBX4
         v2GAzqgmhlPGjE2x65iLvg/RKRN58JAG2cK7bQw4PwmcsUo5IBHKWSZ4QiEVyR+Jf5WM
         4eVg==
X-Forwarded-Encrypted: i=1; AL+hErG6JbKsb19tzvplyloWwLLQCzIlS5R+RCxyFBqruuO9TT+ME2miN2EzcD9BUdUTEbEdAoy+E6e0iooH@vger.kernel.org
X-Gm-Message-State: AB4q+uFPW3mCgOV5fpwq6tDt9VCOv3O+UIQsg5pfHx4BNuEarpffQdRM
	WMpT/YUpoFHA/6tEIi96RJfyIA3odzoDnuo45kVXTBM6+KvigP33EKbvhjAWAgOpo+6/UKMDspS
	vqfUrlSD2XzaUtXJorpOWVtRKULfeh2pjMMoPgaG14jBw6gJq6G7h1UsDr2LPcNyK
X-Gm-Gg: AZFdTZdkjQ6KI1AxF7R6aNja6C/hg8wbf31ec/BBAAN4WNjdO9xVCjS9VDUN/fsKAoU
	QS22aUh1beZPdDNAaNupIMFkoAUtyr1S3A0KJBDr1C9TCHFdmorwbN18kVlf3pBQbZECS+wW1/A
	pfz6Bcw9n8Ag8TQB9ghy0o/U2D2UgfbMTfdMadW6G29rDaez0eK1lrPQ+BxWdtuHvU8E1mOD2o5
	+Dg2QNB1il8dx+5aUknXJVXC7envMTeJ4fIKbZQDFB5b0q4bCVKuVlzbVVT4LypJLCanRZRO0nJ
	r+WogF3BanrK6D+RYHfFohcHv1+f6LBvhilpitWJHfc7fMvNmVBajN+6wzEPADfWxyCSGO7icet
	sIURVXTAvYXrbngFuvHsuiit8h4MPRy/wflig5J7rb7qwTwwab2C3jQvl1tUkCJSTiW7rnAmJp4
	fixMU=
X-Received: by 2002:a17:90b:398b:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b8ea05c616mr6428450a91.64.1797315852662;
        Mon, 14 Dec 2026 22:24:12 -0800 (PST)
X-Received: by 2002:a17:90b:398b:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b8ea05c616mr6428436a91.64.1797315852107;
        Mon, 14 Dec 2026 22:24:12 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a29f49sm7765865ad.18.2026.12.14.22.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:24:11 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:53:39 +0530
Subject: [PATCH v5 3/3] arm64: dts: qcom: talos-evk: enable ethernet node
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
Message-Id: <20261215-qcs615_eth-v5-3-9866182bb24d@oss.qualcomm.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315830; l=1655;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=L6nWQBr1Ufk5vGMu1P9STATIu8o4c8kdnClMPZ2jX98=;
 b=P+rN816Mnbz5UwtKNLfOuiRYq/BkBCUx62z8Cksg3zIk1pgQ47vr5U9p8VOma8ztCi4NM3MyU
 FPsoMUGgrsVAth67LuiQKAQcsrFbFDaC0YBUlMGSW5N34OlYh+EEm6D
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfXzOlt6qysdrdh
 yWnvrGdukuxECtktZ0yvoFCLp9apQVYSq5U1b1vDqzfXyi70iX9RR/fmbe7+MEFZzf73WSTJidS
 DBPJkT0tJahaZe/C2giNvkXACV25OOc=
X-Proofpoint-GUID: v7VQpegU5GWBwyJhfGsMVkQ3N_ejJxhC
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20dd0d cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=2pJHI85jRlGR-6_JyjoA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: v7VQpegU5GWBwyJhfGsMVkQ3N_ejJxhC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX6QTx4WbenUSw
 2+1DAJcdbGAJQKHB51BT/gPzYL76SRFg0QXGsqGESlgh/bDmyU618WU5brnYp3z1j+W976LmCiZ
 N3xSyr4vP0Mhe+bmfP4kPTAeizgbDiPwmuyARM13DnemQxcbYLCTfcvYry46m/SUhwNlK/Yxs/u
 4t4oNmTuGZJ5PyDOmgkacMCU2D8VOybtmd9ZJ0OQTGzlKM5BGl8zjgAfZootiocjvZGDw0TPnsX
 W/UR0NdRH6pJHB4uDEXc8u+m9xZQl/yBaH850cSKxjutILP5V+ZRZBwLlt6oB1mUoabPZr87qrl
 kGJiqR0jsV9WeJXti9v2AhzwfWswz3HC3IhbOwdh1lyHsq56bWn+642GAlxs4hclomuLUWUXkx8
 ys1Nqwzs0Y6hRHBAjJJXpxY03GbhxsUGI02RlobqPKmq/3vTaSr5bPuPCD2qzIsxYJTdwKfuawI
 mlbXkVmxQsjYvbqaD6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150025

Enable the Ethernet node on the Talos EVK board.
Configure the RGMII PHY, its reset GPIO, and its interrupt.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos-evk.dts | 43 ++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts/qcom/talos-evk.dts
index 2ec3710a227a..2a9e52028e3e 100644
--- a/arch/arm64/boot/dts/qcom/talos-evk.dts
+++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
@@ -112,6 +112,33 @@ vreg_v5p0_out: regulator-v5p0-out {
 	};
 };
 
+&ethernet {
+	pinctrl-0 = <&ethernet_default>, <&ethernet_phy_intr>,
+		    <&ethernet_phy_reset>;
+	pinctrl-names = "default";
+
+	phy-handle = <&rgmii_phy>;
+	phy-mode = "rgmii-id";
+
+	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		rgmii_phy: ethernet-phy@1 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <0x1>;
+
+			interrupts-extended = <&tlmm 121 IRQ_TYPE_LEVEL_LOW>;
+			reset-gpios = <&tlmm 105 GPIO_ACTIVE_LOW>;
+			reset-assert-us = <11000>;
+			reset-deassert-us = <70000>;
+		};
+	};
+};
+
 &i2c1 {
 	clock-frequency = <400000>;
 	status = "okay";
@@ -193,3 +220,19 @@ &sdhc_2 {
 
 	status = "okay";
 };
+
+&tlmm {
+	ethernet_phy_intr: ethernet-phy-intr-state {
+		pins = "gpio121";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	ethernet_phy_reset: ethernet-phy-reset-state {
+		pins = "gpio105";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+};

-- 
2.34.1

