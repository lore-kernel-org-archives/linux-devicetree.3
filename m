Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108828;
	b=i4Se1fN/XOvYe4fjQDSTsSiqZDth7fHF3DqbBqk8rdKK2pxOukxQwwKNwiINIdAUPQeA
	 A8yiSLrezbxUqPPSpHoXzibLGQ7iuaH1M6kKRp0PCCfMZWKbExCHrv0naClg6qPsTRyqs
	 xX78fBZ2B11Zo9627FO5Goqq7Enk26BXUmazgPlvU4wZbdWIpC7mK7yJknOWsg2HkolGf
	 /7EYZc313NvHxDW3jPtjeuNE1c0lFiIVT6rE7Gj8twmYXmzFbfPALQIMYoT7WYCgj/7Lu
	 /wD5MF+mOTCCsJbgJOY3OxNbQ+nE9dNenWXXGWzj3oZQM1HcbPuCNFtN0nE4hw4lRAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s7gJpzxUSUZBez/2sCVD1S7g7Y8/GvaMpZxMfwohJGQ=;
	b=dDvoUZrzkPTKx4zJnsFA/mLgfqmePK+iF2gvuHY057Wn2Efv6KPj5ROa/1OhwDY5bu7H
	 8WDOJYlSBDrWI7pS4jafj5v6Lt8rRAToQCKB9eLwtoJxEtIccwOmHAKt/KyygcM9qKl90
	 fbZpM8Ts1LQ1i+PgX4ph+3t7xS3hqI7JVNxqEB5XGwjUOuE1VG/vC4TOB8Xo3Bn5/11Vw
	 hQEmbWrHM5VIGPoMf+c4sBCYlKRm2sJu9KkEmpXz9IWdl7ztAk4Ep1yvrEXnCscxrwrNJ
	 z4SINjwF17bbYmcq+kn+kI2R5QByCahrVWY8ciqTQ6M0VUmH8P41zoGgGSZefuzuubw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NiiTHn1n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RlAn8iCs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD7E606A333
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 07:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD7E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NiiTHn1n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RlAn8iCs
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LAkR024670
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 07:07:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=s7gJpzxUSUZBez/2sCVD1S
	7g7Y8/GvaMpZxMfwohJGQ=; b=NiiTHn1nvgjj+ijhN56K3vSf+GRLreFSOvAeML
	cvm0rk0i3UNew1al3ehP08XzzwIF/8FHJlimdxxzfUFVicS4eoU9/wEqiAtApUGY
	hylANlTz+xcx1XA1AZZ2+tY/+yG+9gHLPdah68EujBmhxy+r2VTjf6tIUKSUH71B
	Z5Lo1Ry0z12KtRTymu5nku1+JlWXfNjjdG+neKrRoUYXgOt/OLJN10d+RyP4Nsyc
	59DBVXcFT6jsYFyFMv3hH3DBKR7lyqZc7joKYtrrUPz+Evu4bbuH13TFCpjiRgeK
	0ky12QBxoWiia1Cjr0sz5+Rmv+0U5newNAhyEOI2eLNeyNNQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgt7a4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:07:07 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so70532735ad.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 23:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108826; x=1796713626; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=s7gJpzxUSUZBez/2sCVD1S7g7Y8/GvaMpZxMfwohJGQ=;
        b=RlAn8iCsOnrU+phTYRU+/r/rlw/5dr/oAufQDTZiTahZI/NSvFK7Xliy+S5H0w23/P
         ijSWY42AL3a76UTY5vFU3ORw3lM2a0/btl+gW2B+uyRPFD3O9s/A6hbI0QUYTmQmV2Ql
         Q9gEKEmUL1i5igEZltGUVe6nNv4O+/lGKZzYIOiohHxXE98ULYnUHVGA7lZJCimD8/9n
         cQuD7OlItQl3ZtIezcrtsYjdrAH6EydfkpDGjj+VjYeTto5Uv4S2b4TdGSWXcrnWqW22
         UH6z8kwh/BMxaESLB3Au0cKu4Lj+7JBPQOTfNhPe7v2RcyVuHbnqd/hIXFMPwty9OJl0
         cpwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108826; x=1796713626;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=s7gJpzxUSUZBez/2sCVD1S7g7Y8/GvaMpZxMfwohJGQ=;
        b=uYuUZWNcTcyuYaXuiGcgDqq3+ROj6Eq21ogKw/86UvCJjtGr6Gr7S0up92I7j1CYWL
         N0aQwrKSVn3tmY2UjEsoT86mtPSed9/qhLkJHV+OOEkmmIZncdtaP+NXUdRfg4yehear
         dziNRF7TySuUYv51xsUb/MjPb4TIp3RTE9gcspiKkKRe8l/QrBddzwEKtUF11zoPOL6U
         YQtELtDnXGDeedgzKfXwpG2Sj+qnePCf+yKAHRTq1rdWFM9+NkMh2IEkSxrGYxCczOrE
         WubfMwJALsw9UYYUeLb8ignlJbnwghHnYIPDfTx9PG7ywYdhfkZ+PuWmAe+C3QsGyGQJ
         N1nw==
X-Forwarded-Encrypted: i=1; AL+hErHb+WHHhPd/nXxdYa0QMfoCj6wwxUoiOkbv4beOo4nleRBpVQiqE+ZBuyDkZJcuAb83+JaV4x40WUOq@vger.kernel.org
X-Gm-Message-State: APuU4Z+xdmG+bNxheiAbqaP5LyOVHD+xASkSPfG8tMCRw5CLn5ztSeX/
	VPHSBQjnxoWl3zEjU+XbKZtTg6jGmj1MPdiJlvaiN0PLylfadSJVctosOopFzMNTsglxVE8nmE8
	FlTvPryWpPwwVTAG3e/VP6k2aKb+PGYV1alJGnUf/JSaB9fFou8jYpXcy/5UpHEl2
X-Gm-Gg: AZFdTZejMhL7da8Qe/5zztaLlVoeL1FZ8kQourJueIOi2d0sv6UlRAnbatSgJ3uMrC1
	dVwqghJ0UiEJArdEpSiqh1V/1cXHVZanV0+pRN2Gm7sfcsYL/LhKuWiJ6YPPyFewqfIuURQSejQ
	k1WC5p3W1E2UpZDkcI6zfoWiXdAVPUx31qXSGEaYdALd7d/4yBgDKFhkyXmjtEWzMy9q4o98XFt
	3VRR7ETHuMmRU9MVGRZbiuDc18tzwCLtt3nX3x8Q7TJu97S/zP9VPm6thKPjf5FWXrL4iv+YFTH
	iyVD96eqLIjFAk/Y86iSjZKqjzP3d5WZ47y/c1G0uavtc8+1thlJHLP9RpSLNDRA4D0HfbwKr0O
	NORwrcxTHnEM2C7hDXOmddgoiZySXnvgfgNQxKzxG9AwfFZqZL1TJns8kZNdRYuj6v353tGh9WK
	ZKQ/EOuRf10w==
X-Received: by 2002:a17:903:11d1:b0:2f1:3a0d:b4b with SMTP id d9443c01a7336-2f13a0d0d59mr85844555ad.24.1796108826324;
        Mon, 30 Nov 2026 23:07:06 -0800 (PST)
X-Received: by 2002:a17:903:11d1:b0:2f1:3a0d:b4b with SMTP id d9443c01a7336-2f13a0d0d59mr85844235ad.24.1796108825829;
        Mon, 30 Nov 2026 23:07:05 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm182590705ad.1.2026.11.30.23.07.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:07:05 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 12:36:55 +0530
Subject: [PATCH] arm64: dts: qcom: eliza: Add QUP1 I2C6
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
Message-Id: <20261201-eliza-i2c6-support-v1-1-ea40dedc3e65@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAA5yDmsC/yXMQQqDMBBA0avIrB0wqSToVcRFGqc6IhoyWori3
 Y12+Rb/HyAUmQTq7IBIXxZe5gSVZ+AHN/eE3CWDLrRRulBIE+8OWXuDsoWwxBU76ypbWnp5YyG
 FIdKHf8+0af+W7T2SX+8TnOcFMf1zuXYAAAA=
X-Change-ID: 20261201-eliza-i2c6-support-d7a9747e3c67
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108822; l=2402;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=58GPdiCoeZk0+AfHdRrlMdGXmnkx+XpeBCXL1FP49M4=;
 b=pQLw7qNaFTl80EK8+VDPWvAkgCBvcqe2p213KSTsZJE0r4bR/9lnaFjzDladZT9f45+iavG6Q
 cDZlv360Se7C2SmEQRMAE4TmGNFVSGQ5JfUv5I3zPaPnlMXUWpYClmu
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfXyXsAdO6PSmq4
 XcEU9PlQexBj3czFtjd/CGRsj7mHn8TzdBd3AhhNIAaDwNkWI9JxPLBw/lJkWQfy6kP+9tl4D95
 9xzD71N1feF6gLjE8BMUWCw54AQKjCqIL6huYWiZ53S6pgGg8e0SgfMY/yJPaUie3CweO5Dilvd
 OCiZOXXixFavzLgYAr8Wv8JQDtjILgfXP3sjMR7XjGFpoihokUeoP93PmCm8v+fpPWP+GxyErZX
 vwqtvdlbLZeDnVqaj1GoKKzjiVwcYx8YaLWAP3p9qAQQ2e6Q5QnaBPuX4Vud4u1X4LjHrus17jv
 gcvVjG8Z1VPQ76HSH5QN1BU4NPHGMDcuBG40UtGWYvjOAccDCxaM27HfMiteivWGBkuMgYCkKQv
 6WAQIQMghrIaeKguPuY49ClRL83ZUc++mh6NmcW3aPHg2EOuutPqv88Kkp72Nb15TQaDw0qoKI+
 7sHxst49eQDSqgDAemQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfX29Un9GxLZonN
 USMLl2GbLMowLKZUqr0k90gWwTsE2xkf6IP2s+2zEzdz/KZRzaMO6qxvQpgb7QLCcmE6BOpqtC6
 Xy4bpTb5Xlb8A+S//yn1FV5YKsCPLb8=
X-Proofpoint-GUID: O8OjxNWr0FYKqEc3tYFABbT1oI9xYOPU
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e721b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=5ed8wnz-qkJGaEdhAHQA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: O8OjxNWr0FYKqEc3tYFABbT1oI9xYOPU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010028

Add the QUP1 serial engine 6 I2C controller and its pin configuration.

Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 47 +++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..cdd91a74c4a2 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -1633,6 +1633,39 @@ &clk_virt SLAVE_QUP_CORE_1 QCOM_ICC_TAG_ALWAYS>,
 				status = "disabled";
 			};
 
+			i2c6: i2c@a98000 {
+				compatible = "qcom,geni-i2c";
+				reg = <0x0 0x00a98000 0x0 0x4000>;
+
+				interrupts = <GIC_SPI 363 IRQ_TYPE_LEVEL_HIGH>;
+
+				clocks = <&gcc GCC_QUPV3_WRAP1_S6_CLK>;
+				clock-names = "se";
+
+				interconnects = <&clk_virt MASTER_QUP_CORE_1 QCOM_ICC_TAG_ALWAYS
+						 &clk_virt SLAVE_QUP_CORE_1 QCOM_ICC_TAG_ALWAYS>,
+						<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+						 &config_noc SLAVE_QUP_1 QCOM_ICC_TAG_ACTIVE_ONLY>,
+						<&aggre1_noc MASTER_QUP_1 QCOM_ICC_TAG_ALWAYS
+						 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+				interconnect-names = "qup-core",
+						     "qup-config",
+						     "qup-memory";
+
+				dmas = <&gpi_dma1 0 6 QCOM_GPI_I2C>,
+				       <&gpi_dma1 1 6 QCOM_GPI_I2C>;
+				dma-names = "tx",
+					    "rx";
+
+				pinctrl-0 = <&qup_i2c6_data>, <&qup_i2c6_clk>;
+				pinctrl-names = "default";
+
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				status = "disabled";
+			};
+
 			uart6: serial@a98000 {
 				compatible = "qcom,geni-uart";
 				reg = <0x0 0x00a98000 0x0 0x4000>;
@@ -3835,6 +3868,20 @@ qup_uart5_cts_rts: qup-uart5-cts-rts-state {
 				bias-pull-down;
 			};
 
+			qup_i2c6_data: qup-i2c6-data-state {
+				pins = "gpio40";
+				function = "qup1_se6";
+				drive-strength = <2>;
+				bias-pull-up;
+			};
+
+			qup_i2c6_clk: qup-i2c6-clk-state {
+				pins = "gpio42";
+				function = "qup1_se6_l1_mira";
+				drive-strength = <2>;
+				bias-pull-up;
+			};
+
 			qup_uart6_default: qup-uart6-default-state {
 				/* TX, RX */
 				pins = "gpio42", "gpio40";

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-eliza-i2c6-support-d7a9747e3c67

Best regards,
--  
Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

