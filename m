Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655160;
	b=5d5zJ90HaBrqN6AdUDAnmqiR/9zZlDCi2eBGQVmZim0OAxJNfs/3eA1Nl+6TVcJ7fn7l
	 5pkyjU7jtClUwvWIBgAVNwSvov4kxzxLTUPq1LAucZTsPS4EqCsyIWGE5gOYYEqf/bJoR
	 8j2Qa/aCu6dvBMQW2kuL9bYziMGfX6ka7+hPfcCqSjgkNzZrHNFYSyTI1CHKJpUVCdQc3
	 UDQwUI24bswZUwD9ZIpR3dktgfsJE6MuEF8diqveRrALtgh0RQqCR77GsIFwsbI6RVtHG
	 zkg7WEk2AkP1E/C5ARYkygFqK5KXzwpPNBplhgj0JmuyOzZpIo6JIaCmEZmSJcBWYfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uxoCFaoeGRt4I30/6qeDrY0crzJYt9Ecc4jD365tFEA=;
	b=HRmK/4XsziK9WJykGa0xjmGX2i94xq+h6aR++qQ9OXhIagQPUko6Rdx/5EDRp5v3mXta
	 PIkfyj6W17pEJQxqmL8uwRxrThGbhn+WyoTCgHXQpmz3NeW8G4keSpLolLrkHN83LxrP6
	 GUR2gbNu3me+tGubuQ+K/dPcRk6HJTHaQN3VhkBcf6dw77Ay6mqbSTUWkLQjkkZo/QIE5
	 eN+kFmxQ7Xtg78a8UlT4+tRfwtjh50hyjjsn10YIsnsE1lthGjxRSNvDc6+fSvPdBrIdv
	 CD3GJle4oTq7m3opAUddP747un224sxeSm1SJWqrSeMBRXVR3yVmwXBI24ZUhrDUTWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQBIGVBW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iL9SQuqh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C7A606A33A
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C7A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQBIGVBW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iL9SQuqh
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3jfa63228370
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uxoCFaoeGRt4I30/6qeDrY0crzJYt9Ecc4jD365tFEA=; b=QQBIGVBWVyLJivCD
	u+/kYRMq2y3zZD3QnIKQkb7IPjsPgHIXWq98B5OFYVbAXRQQgB0oEKzmTRAoTN5E
	M0cMAdll0vECU0cXMsw0ktpcDmI9cE/2aULKnXkD8KT/v1AtLsyd/fY82m9BFLII
	DfTBeDHaYRLnQ+qc19nI49DN88CJSOgEgPgoCzLbPbyMdknZIqN9zcS3eWdn6AjO
	gqvS7nhyg9YXFlbcUd0QMLc4JG+HGObLi+nkUp6GgGK9Vldw+xJXYCdVA8QzMSdq
	252iKi0Bd9JIt+w3yVghaNnEWkOYDdhklxKaa9kUOeviO8BFueLGqd0cSNafNi8V
	GLNfrg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8g345-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:19 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so3130449eec.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655158; x=1798259958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uxoCFaoeGRt4I30/6qeDrY0crzJYt9Ecc4jD365tFEA=;
        b=iL9SQuqh3UR7e8KsayIJUathFmX+CsP9Gp500xVwetwT7TrYeIS/XY+L5M0TGTNAZc
         mxiqpKxZ9FoNS78K0XGWmlp0Qp+nEssyvIe0vwRDqFgNzZ4eBHEXdGEzscV49UQGsu7J
         PZgntz4UajVxZTqVu28yu/GcnQVakPo8yEpXrtue3YrvLKz+mCsrMrPbRmQh10KOwnZo
         ltUcLEL7DMMidi1Z/sIMYGQU2nmlGCsFlbW32B1IQS04gj2CGTXaZndL3k1J82VxMHvX
         70ajvnfePRVS1km3eiVWyudatGIMT7+J2k3SCUDzTqKIb7TYFd5hP13Gh01ORcoXrlR1
         oZZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655158; x=1798259958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uxoCFaoeGRt4I30/6qeDrY0crzJYt9Ecc4jD365tFEA=;
        b=G8DwsUHrx1AjEpqOZAZX1ssSr7jB5Fb2Ql68gYhQv02LOwZtCNiv2LJSns4SCZ9xs1
         TNKaPWHFEhQ65zkZ34pkq6znv0s9wW1/Mzi/mQ+smVKIyHMZldtR/1djx6zS/ezhyO6N
         +JdQmEJ5phAkN9ZrVZbITOtgLXlokiXiOkQX1U4xvsR+Q8HtS7roiJFjpXz2ylS3AN1u
         xdRYaX+pxpEFvt3z7o02P10S0aLXGasaSlUAP6h68pHJqHz+f/dH4+owzLCVMAecSyzQ
         LZjLnfhesRUa4y60vAaRRY3zLaapmg8j8qWUIty/NCtSVKpOfK3G2dDBXCFYkshToC9K
         C/Vw==
X-Forwarded-Encrypted: i=1; AL+hErGUCKToTh41rh/LVfAepTOBxjAfc3MlhItVy4i8UTJkrqd4GkbRyIbMrIkeJdKQzlON33zBVFtvYWPw@vger.kernel.org
X-Gm-Message-State: AB4q+uFn0U8Odr24VzIBbicRJEVBgjLJBy/xvv7PXmVlv8y2XjB2pd/3
	VZuQvfRqtfPCWZU+QBq14oK5AzWGi3Iu/C/7eDGuxlV46ERuSjidtGKPHrC+CyBOLmb/DuG37yT
	68ia4ACXRS7WZ5LW915VcIXo+n+0JheUU2aNUAxdPUJdlcmAxswVJC1/IEFG3wqCQ
X-Gm-Gg: AZFdTZfOZI/JWfshMe+eScaVdz1N38OL+onbryijnRVx53jHzMJxF3cbSDrz4/oWZiP
	5evbttNcHX1nbHW5WmWBxDSdX2N2m5vuxeLloJ1TUMzQ60gV5DPJhvBwfgbXngIRfk/ZHeapWnu
	IZqvRbyomlB/mf3goAgOGbnkhh1XnpJZTHZ2mylAWinBVI7PD1D+duH6TkAe4UqDzzaPZmUvPYO
	fINKRbbie67w8ndnJXcSIR0Yn1p4SY5656ursjn0vn9rNAVVVkHomNr86IbskJKY9xU64EAm1PZ
	/aO+3bJ/EeGGgkOAmQ4UOPtYQEju3RZEcFWr1nY8FEqb0jzqf48P7ldiRn2TjvOWnZFzwY66//W
	OvIWygQTcAJQJPEBE3U4BSduhoV7BQT+6yArcxcXDUi1YqzyL/lBMm/Qd+X2zQYDKK1BDbNmOsL
	TAn+4YbUIclD4hyZlT5NixugVG4cEzcpa2AtHdlsBb97yyc8LzzUBToiC9jfLlwZZ/9a6w/3z7R
	8hYySvBNg673ckF
X-Received: by 2002:a05:7301:1f06:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a9a38f3d9mr1041572eec.22.1797655155033;
        Fri, 18 Dec 2026 20:39:15 -0800 (PST)
X-Received: by 2002:a05:7301:1f06:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a9a38f3d9mr1041504eec.22.1797655154433;
        Fri, 18 Dec 2026 20:39:14 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.39.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:39:14 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:21 +0530
Subject: [PATCH v10 11/12] arm64: dts: qcom: ipq5210: Add SPI node
 definitions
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
Message-Id: <20261219-08-dts-v10-11-bb55f6058f9b@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: VQWLPBxsqxOqD7YIj12Ug64xLra2UbgG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX/DGSh5dS5rUl
 XuiFR7rRms7ki3Mtsj1B2vT73MO6exj7mT2cpddkmh251GppN0oBHND+5RjJ2aBMy4+k9wkBW9i
 vSoHZYAiotEDQAPyfzql819PuXo+v7U=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b260a77 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ll64UZJxbc1SGzsXvscA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: VQWLPBxsqxOqD7YIj12Ug64xLra2UbgG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX4d5ehnwb2fRv
 2BIiz8ZTNyCBiMYYwhOLMzzRouY/hAukcj1NybEPq4XhAQjGii3TzXuoJ0y6MRRHFtNOcVcd+At
 9KLeiA3NpqVr4+ujN0NZNMgYPiGEH7dFiI4BNo7l76/Q4k4IVBlO1HPvFgAet7qWp3FkRZZmt63
 hi6SaeUtYh2EIm9q0ZcGGwbTq68yG9Qxds7KX9f8aNycFwX2v/bBF7rUHbxkOB6LH1VMxJn8Ul3
 jZjbuQo+ogSmR8C34y2jAfuIlxajVUzZFk2wbdR1hAr7ZuOWQ793JdZ0xNTB2hYZMKwOJPmzmJx
 BVrm9KiAJFAPKZQKxgnYluXg02RH2WUICtT6V9qXYukE6KWmHU2J1W6MRjufpur0zO4jM89QWnZ
 THSwKQq3c81Fyiw0yuvGryMGY/bo03TgQL/QiUN8oKkf0i5yXhSy8EpEDYm3XK7a6ChnV31OLIh
 sA/D+hFazYcyHVtSOmg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Add SPI node definition for the QUP SPI blocks present in IPQ5210.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 34baf6549090..f42a1487ab39 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -173,6 +173,14 @@ opp-32000000 {
 		};
 	};
 
+	spi_opp_table_50mhz: opp-table-spi50mhz {
+		compatible = "operating-points-v2";
+
+		opp-50000000 {
+			opp-hz = /bits/ 64 <50000000>;
+		};
+	};
+
 	pmu {
 		compatible = "arm,cortex-a53-pmu";
 		interrupts = <GIC_PPI 7 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
@@ -464,6 +472,19 @@ qupv3: geniqup@1ac0000 {
 			#address-cells = <2>;
 			#size-cells = <2>;
 
+			spi0: spi@1a80000 {
+				compatible = "qcom,geni-spi";
+				reg = <0x0 0x01a80000 0x0 0x4000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+				clocks = <&gcc GCC_QUPV3_WRAP_SE0_CLK>;
+				clock-names = "se";
+				interrupts = <GIC_SPI 138 IRQ_TYPE_LEVEL_HIGH>;
+				operating-points-v2 = <&spi_opp_table_50mhz>;
+
+				status = "disabled";
+			};
+
 			uart1: serial@1a84000 {
 				compatible = "qcom,geni-debug-uart";
 				reg = <0x0 0x01a84000 0x0 0x4000>;
@@ -504,6 +525,19 @@ i2c1: i2c@1a8c000 {
 				status = "disabled";
 			};
 
+			spi1: spi@1a90000 {
+				compatible = "qcom,geni-spi";
+				reg = <0x0 0x01a90000 0x0 0x4000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+				clocks = <&gcc GCC_QUPV3_WRAP_SE4_CLK>;
+				clock-names = "se";
+				interrupts = <GIC_SPI 142 IRQ_TYPE_LEVEL_HIGH>;
+				operating-points-v2 = <&spi_opp_table_50mhz>;
+
+				status = "disabled";
+			};
+
 			i2c2: i2c@1a94000 {
 				compatible = "qcom,geni-i2c";
 				reg = <0x0 0x01a94000 0x0 0x4000>;

-- 
2.34.1

