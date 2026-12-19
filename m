Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655153;
	b=ZYDUm0oI/jt+VocjCCbuMPGXC04vFADdy6vS+TM73MrzId5G3Cmscj0d20raQBZe7UBI
	 c8kJFW99MwLrsvf9mM/4x2d8WyuHnwLRNG8vd+Tb2YM5YtQYSod5B6hCEtG6RjXUmJu05
	 JgtewbPdlWEtqVSur1siqrdXYp82yYJo6nngPllOrM6qoKX9zWZ+gxU1Otn81/RGevatm
	 QHfJg+U1UbadB6LS8kmnt/Oo941egg92a1U8vR1XIt3Twsoys7VfjPcotY1Ycg9JpGZj7
	 rMqZ3giFyG255fZcCylGdQ8loVzo5Xmm6+s9R60+HZ+DrlvIj7LNGLF192CxEUTz2mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YPBZpLgp2V2K3tTLCLfxP5ztyVAZXuHMJoPNNis1VM0=;
	b=Wbtr5puI/BZxgxAUJxUnNYljm4dTRLqRMC4qxMIejW79tEWX58h8lINmeO6cIWowpmZi
	 /NRTT3U6qclGU3AKw6wYxXXp9AnR1oh1zMCZ3Ppb3zY8IjyGDXCIHwEGB4QVn2+jMU2al
	 PKhOBnY8etBupidler8H5eyDSfFr4rj8kNVvXwkaAkPmRRcJzCqD5desbXNqCSnHlun0b
	 ZCQDIsZA4I5qPqj3goBt1At2LC8DArxKC7+bKGwyZCWzkaQsqFXt2mOPMG6SogH86OlqV
	 xeJ3no1X5iSYJ5lvtp+EdjKZTqeQ4jj9TD4fHmgS4YBnh2M/Dk0yhYOsNQdlQNZ3paQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Stf0cRW/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eM7CH+0l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BD3606A337
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3BD3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Stf0cRW/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eM7CH+0l
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2l0lf2496038
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YPBZpLgp2V2K3tTLCLfxP5ztyVAZXuHMJoPNNis1VM0=; b=Stf0cRW/UDOpplW3
	/GPuZlBj+xl0IoAejkV/slCBxBxygYPEdSJdrLyY7N8fmd07hjjog+X3zAZBszpl
	N+osaUeE2Rpt1DmqwQO9jA8GtT1LZ4cDbg0xlEg8QRpE55HjVss0hD9PYTs3623f
	DWGoBODUhWg4nsfRQPhG8zikj5VlMX3SfhDGRgax7UirH5oZdQHpGo48Li86rNY9
	AAUV8BCepJmh8L/Q9J5k80RDz1SHyGKRBXs4UDaXO2avdJvC2WnX2NFGtwL5m7sY
	rFswB5KDaBTVzqPeG8KmgzFDCXzrw+0/Btzjwspn3YnAwqCakpVf27R9vJi2kF4d
	VxGHpw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r1ban-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so7596823eec.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655151; x=1798259951; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPBZpLgp2V2K3tTLCLfxP5ztyVAZXuHMJoPNNis1VM0=;
        b=eM7CH+0l/7+dske8VqrX+ZCD3KxS5cixyNGfpFC01qXfVe2eLhhCfoG3y00sVR7jHS
         Kzjk3YPj7G6yoIjV4zBGUXi9gge+P3PHAtB0ur5p6eCrPVEnQpUxWalQl+Ual6sru4y/
         L0wMvFIjWS6yAIOc9lee2tHJUIAE8GtcL8StANmk7DTPe4zqEwKpeq+WPo2ZGC7iaqjs
         sRL/niI8SjvmWgpsoNc+tZ45NH3N9sIB+g4E8GkI7EBX4lMJbUnu1UaigSsyKNErhMm7
         nWYvACK+k3Sz2QkuILNfar1gpYvSFGmMHKzGuPAvjKjfwdQFmsd6GGr8xx7AkdmhECF3
         q0ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655151; x=1798259951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YPBZpLgp2V2K3tTLCLfxP5ztyVAZXuHMJoPNNis1VM0=;
        b=gUyfTTjAQI+DjzXDSddQ3dfgVEct4lYEYHuvwJEeXXF564MeNZqdlQ2Eqmj/vOngcW
         xG69X3wXrapjcFyX76+jXz/l9XvplY01fOdG8h+Mzyfi3cWoR02iIFeXJ/T4CyPZwmky
         UPUMyBI+uvgRFsnSfbAfujZbiV3K3OX0vBtVh4WgaBwGVFcVsJj1ISClT6UBDWFcZXoJ
         n19Xlqcix67hiZYLVaUPI5nnunHhGgnz63gzTxbCxWt4bLLtF9jqBHNFHYo/3YtMvbv0
         3ULvp6EUiyyR1fgVn7fSu45Es0v7wG50s4qFrtPHNR/S9VM7wU8SpCkb/quoth6OM+w4
         WwVg==
X-Forwarded-Encrypted: i=1; AL+hErEQbW3mOG3ulQOjqqHZ3U0x6fYB0mwdjPi+cFGDbmPRzBCf/FbBBI+BrBL5YBX3c3ZAlamTXRCa0lVf@vger.kernel.org
X-Gm-Message-State: AB4q+uGal0aEMb2h0baWhB3isA6ycIrVGfsHhYgbtU0ur4qhB0kv4E1r
	ElkYLjuls2tBbEqCmgDHHYyhe66AU2qepStQXbh3vicUZyTsXdmnPLCTj4NKwmg3/ZU9eE3XHS2
	h5auTiOLGWXMky5M63IPGCI6ovpUkRxKjs0SkwqKTrMwH6cX17phrOEE1yMsaQacG
X-Gm-Gg: AZFdTZdSOrfoHvMLjdXRMTSsMNjgA6/vx5ddLeVKFCrjX4uTqAhwTfPRoeU755sw7/C
	a2IO2A8omStTyrXrlzc6LMGGonaJ4kndv5r2qyr85UEGNJavVIk2b93PF559CWdZADmSvDhqOvy
	DHnqAshtFE5O+WKztCwHnJolCdn6yC81HmubEM+anIPRqnbEINOBIt0hamm5Vnj5KqEAlRPlAOC
	ppqlL4gY608EYTpNctaTE+XKtIyyZKxvErlgPSV+VZ46wbcl5WwAykAF3E1NKNIY9NKhnzdMKb7
	p5Fu2bSV4xD2NxyM1eYeSbEgPpu8vYMrWal0wUBzR/jKc+0njivdIg2Pwc36c7/MZC38NWMzpYX
	OYJZsvY/7PJyFBQT4Z53xEbiyByRP7uLVHn1gmrk1V+6yKTXh50mejFV8uL+UF27OXh0nVyLopd
	WEVj9xK9h9oik99TAyi2P9ATh+R48Wstqt6mNfw86/d/IsqzilsoaMFVLgTMj4dcdG+rU+tdBaR
	CyIEDyAUt1qRioE
X-Received: by 2002:a05:693c:2d97:b0:378:314:4042 with SMTP id 5a478bee46e88-38a9cf768cbmr620166eec.14.1797655151179;
        Fri, 18 Dec 2026 20:39:11 -0800 (PST)
X-Received: by 2002:a05:693c:2d97:b0:378:314:4042 with SMTP id 5a478bee46e88-38a9cf768cbmr620105eec.14.1797655150648;
        Fri, 18 Dec 2026 20:39:10 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.39.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:39:10 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:20 +0530
Subject: [PATCH v10 10/12] arm64: dts: qcom: ipq5210: Add I2C nodes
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
Message-Id: <20261219-08-dts-v10-10-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX2ygj/ag80z6x
 JtmXyumVT19SV+PC9gPPQWXAmYqUViJ2YA9ec1NEuCZrHK9wJujMKH+bb51ydlrutcJgLSUrqU/
 lw8l1i7EKd9HrtEycyUj7EwioWAIBKE=
X-Proofpoint-GUID: QFsZF2OZ2TR6sUhlRpHZB75Mq0H47OKB
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b260a6f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=GVWKzDYot3hTMZ8E5o4A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfXyQYdU5e/tS1/
 u8eNugFFfVGU+MXixCEtmNUMj6ZFE5x+7yD/WpVewBTw7ZhTizJNG/+C4f+MTx5V/2olvOXo2ln
 UqcgjTkUzoMNuVAv3zucJ5l6u13CTg5RZRg4j6SV+94SxdbnvJUNrIVqTjSsxvtumqWt8PxX+kF
 b6+ZF8cfYjxhT9f/XGtATF1qw5nT0MudOYsDPQ1j0furJDsO05r1KqN34Wlhx+P8OmebGG4/cr6
 ftlKQXYjSatdA8x7NyOHYbSgncg8DZO8gvnNKtEZrlfE2GAsKhCaK/MR7Y3K/+lxmmwcRGEwqdg
 32bo301RdhMGgPBqg55RfBfqxzH2yoXoM3TU1L37YBwUM3DVlznWb8dooWpcP9G14N7lScwESKP
 TEC457hb9ZT05ZKviolXFOEF0/lcKK2Jete6v8jRK/j6eR+ljMUt7rJcRIkV7deOV1jWJErx0PU
 TS39P1Lb1+eE2LbEIcQ==
X-Proofpoint-ORIG-GUID: QFsZF2OZ2TR6sUhlRpHZB75Mq0H47OKB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Add the QUPv3 I2C controller nodes for IPQ5210 and enable I2C0 with
the required pin configuration on RDP504.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 .../arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi | 14 +++++
 arch/arm64/boot/dts/qcom/ipq5210.dtsi              | 59 ++++++++++++++++++++++
 2 files changed, 73 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
index 3d2bf6eda158..9d6e36e84e4b 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
@@ -65,6 +65,20 @@ vreg_misc_3p3: regulator-usb-3p3 {
 	};
 };
 
+&i2c0 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+};
+
+&i2c1 {
+	clock-frequency = <400000>;
+};
+
+&i2c2 {
+	clock-frequency = <400000>;
+};
+
 &pcie0 {
 	pinctrl-0 = <&pcie0_default_state>;
 	pinctrl-names = "default";
diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 5fb63d543d7a..34baf6549090 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -165,6 +165,14 @@ opp-1416000000 {
 		};
 	};
 
+	i2c_opp_table_32mhz: opp-table-qup32mhz {
+		compatible = "operating-points-v2";
+
+		opp-32000000 {
+			opp-hz = /bits/ 64 <32000000>;
+		};
+	};
+
 	pmu {
 		compatible = "arm,cortex-a53-pmu";
 		interrupts = <GIC_PPI 7 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
@@ -397,6 +405,13 @@ tlmm: pinctrl@1000000 {
 			interrupt-controller;
 			#interrupt-cells = <2>;
 
+			qup_i2c0_default: qup-i2c0-default-state {
+				pins = "gpio20", "gpio21";
+				function = "qup_se2";
+				drive-strength = <6>;
+				bias-pull-up;
+			};
+
 			pwm_default_state: pwm-default-state {
 				pins = "gpio11";
 				function = "pwm0";
@@ -458,6 +473,50 @@ uart1: serial@1a84000 {
 
 				status = "disabled";
 			};
+
+			i2c0: i2c@1a88000 {
+				compatible = "qcom,geni-i2c";
+				reg = <0x0 0x01a88000 0x0 0x4000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+				clocks = <&gcc GCC_QUPV3_WRAP_SE2_CLK>;
+				clock-names = "se";
+				clock-frequency = <400000>;
+				interrupts = <GIC_SPI 140 IRQ_TYPE_LEVEL_HIGH>;
+				operating-points-v2 = <&i2c_opp_table_32mhz>;
+				pinctrl-0 = <&qup_i2c0_default>;
+				pinctrl-names = "default";
+
+				status = "disabled";
+			};
+
+			i2c1: i2c@1a8c000 {
+				compatible = "qcom,geni-i2c";
+				reg = <0x0 0x01a8c000 0x0 0x4000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+				clocks = <&gcc GCC_QUPV3_WRAP_SE3_CLK>;
+				clock-names = "se";
+				clock-frequency = <400000>;
+				interrupts = <GIC_SPI 141 IRQ_TYPE_LEVEL_HIGH>;
+				operating-points-v2 = <&i2c_opp_table_32mhz>;
+
+				status = "disabled";
+			};
+
+			i2c2: i2c@1a94000 {
+				compatible = "qcom,geni-i2c";
+				reg = <0x0 0x01a94000 0x0 0x4000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+				clocks = <&gcc GCC_QUPV3_WRAP_SE5_CLK>;
+				clock-names = "se";
+				clock-frequency = <400000>;
+				interrupts = <GIC_SPI 143 IRQ_TYPE_LEVEL_HIGH>;
+				operating-points-v2 = <&i2c_opp_table_32mhz>;
+
+				status = "disabled";
+			};
 		};
 
 		sdhc: mmc@7804000 {

-- 
2.34.1

