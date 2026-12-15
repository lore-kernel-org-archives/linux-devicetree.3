Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336555;
	b=0mF7chYw/631wDAdFJY0XMEPm4nu/KpvjFgUSE//jg7DRgKlELrK7TO206xKFmk6hDTv
	 B219mAOxN2oLtICr5SDZQGKx5U0y4PkEv3oMbcLcvNbYyvm12lIhAsvphVKrM9cEkGUIk
	 1aXIgRn8mj1PkQNxjGtD509srAe7mi5g2r+UxcYfGcqWGn7o7O3gqjFasckQ1kMPKLPeP
	 BK6SWAWtQJNift1kL/Zu0u6wyANIQYnr2V9UG1k3HDoskdFtKWjcHntY6Rq+TLT0+ms4x
	 TaRxk7o8/WyVRtEYh8aYh65nQbi3NIK24pn4PgZppdjnZDj+hofoM5v8cD4TfPIuRvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UONVhkmsci5hqw3cGuto7GJIxkF/MUaPz58C0ux9JVw=;
	b=HN+AvCZiImJ9Vdb/XRzfrwZB0eC/hqt3lPgRcJWrCW2XidvPowbEDMOOKNXAfD760t0t
	 OC76uCotnk5mdHljg3iXeHS7AWL4pkYrZqWrGUfgeKqX09QSM9gawsjXj9sJQPf32/xKM
	 eHU5okbr0Drqb6xVfg30Hkw5CT9QAuD8/HcceD/a2RGzbZwyH22YMNMe7Y5918cUANELl
	 IZCaPRVIpY3hFqzIDZvL8O/WN6kri8CylyZ9q6AjRijYkwqzODdaBmk9VyfXOS2AVloOj
	 BsPu7prfmncP0oBfIGwYYsu4siT6M8s/rnauvY4xylG1jA5MZPOXorvkx5LycnvqtNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkep6eW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3XhUxIS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599EA606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 599EA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkep6eW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3XhUxIS
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAVLAV4029511
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UONVhkmsci5hqw3cGuto7GJIxkF/MUaPz58C0ux9JVw=; b=LZkep6eW5ETFXgIJ
	oJT/jZcqo2FAtdEqg6HWDpYHtmFFXguyL7rMyX+3zmwqDfjQftHAlUO5ZDAu8enG
	hcnlYFAtJdKO1Esaj6rlF/Pd+ooYQhc8lwABVV/77b5AjaAuhJkF8JElLrCLcG+w
	4+L1bvMtnJd3yyOdu/O0ahaFtokAeDovvGBhf00Ejve+wtX7fiTi/3HnS7GV2sDT
	gzurImHbfE3s0qwlYqmCKA7El/4unIA6/3MHhCUu5he99mE9Bu9s/kpMYWKFHR2e
	oKjTnzNkevtnJGQ2r4QUfUPeQ4ozmicuFOIR2HqRBjcTlPdc7AuHRL5BZyZnP7j0
	dRgo8A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09qhy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:13 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso702516a91.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336553; x=1797941353; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UONVhkmsci5hqw3cGuto7GJIxkF/MUaPz58C0ux9JVw=;
        b=R3XhUxIStap1T6nf4GlTnS5b/tfsvBhBdemFcJcQin+KnnuqC2wJzen7+T0yBb9gZC
         h7VkKYKflQzliRHG5PDCJ/MvzdACg4a8x/WZd+86NenAQeaEOqW3lyT5tr3OjKmPrdAN
         LAy/Z3f0vXgfRqUepwyR1JJeprIvz8mt4ZZLtvLwRfVSVI9UA5T8oukw0Bns7/gjUku+
         NobniZzC17D5PFb1yys1JHTUrtmWE1sCT6gPrd/DgvVNeJsDJzaQWVdjaz+T92hRaV0z
         FQNBt9tdL9sXlqnAYq+drj8x1ZCfua8eZmvgZ07BofHUOjhcG7wdiCQh8WnV52JtCHRC
         MK9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336553; x=1797941353;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UONVhkmsci5hqw3cGuto7GJIxkF/MUaPz58C0ux9JVw=;
        b=Dmq5UZQUke3E9lyF6gporz8glLmuc37FPDjdFZULn6KlwmQMSU39LgDQRajcExQ1c+
         I9AMuPsrlB4So9XRKS/iSxnkYuKFmgaMlhURKrR7gjrt51tN8+VkfnvbaYb+p559F7XB
         RirhkDOF2bkbfqm2zb+y+A8ip1HtJ+hXC2LDxORuRjNaaq5ESKuOsXFBW0tCEMBWMPRs
         GwWd6xolrnVHVzlvWK06xKUxw4gDR2G/jp7TFWH1/q9XADyjAKEmn+4OytGxwNvgWBtW
         4vGH0fvdPovnKqSO9NR41GMAcY4P3k5Zt75Nemmzf0gXmxsAdyiKw83EhGBvLHSAU3Nr
         O6bw==
X-Forwarded-Encrypted: i=1; AL+hErEZ3tUjg7z8Mbwn0DtHdiyFsXyjR6wiWtGNNlNJH41hrJ2DVRkwsJdAxIIUr+Aaf7ni62kZaJSdpqRe@vger.kernel.org
X-Gm-Message-State: AB4q+uGwbPSrVeGQDDmrtKrkk0AU6GCOhYix9Sm6ZUTZI5qL6ja9j+kf
	PwAlQSXmF+zo2xeHxCopiy4diAyYUHWZH9NAfWYl0zizlwns2a0hKBM/TNuOS08Rno/VkOAuFgF
	08VWduMByR+PNegpWadqDYOYhyL9CKbbhVB4UNHYQuRuJTDpu3nsQJyQHj9bjHeCJ
X-Gm-Gg: AZFdTZfQDjT7ErOhrUKrheuQPVsE6QOUaqor65QN6pA4PJtWSdWSXN93yOvgCtKvmrg
	+jmbHt6kZKmbqEyu0SKhv31mwOWaGy2IU8LED9uYx2fASxunD+JA2JLtrzwveyMq+wEsSHuG5zb
	EpbdVdzkCV+aRKwkrHK8mUu552ZYv0855+WYRWTngRQ3aMjl8MLkozkEeygoyHCBnpnLE5DQ0qH
	+RQBK8GG7KSq0XEPXXJemFPKLX66iMBRRyQwnoFiIFkzbL/5WNJ0zHdfMnrE+GdGFjl9cAsplmu
	ZrDrx3F/yFBe+xqyLe0HnkK1x1B8T9olPDS/lYjxN1OC383epBC55pISm38+nx8mACInBACqTHJ
	EBxN5kgpeSuvuOF7qSR32UsPoeQcR4CxJV+sB6OaPx1UwUUsw6j49JyxOlq+a59L04k4dkJaPI5
	3sHW8=
X-Received: by 2002:a17:90b:2604:b0:3b3:a74d:f848 with SMTP id 98e67ed59e1d1-3b931af362fmr1697526a91.15.1797336552799;
        Tue, 15 Dec 2026 04:09:12 -0800 (PST)
X-Received: by 2002:a17:90b:2604:b0:3b3:a74d:f848 with SMTP id 98e67ed59e1d1-3b931af362fmr1697493a91.15.1797336552288;
        Tue, 15 Dec 2026 04:09:12 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:11 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:49 +0530
Subject: [PATCH 2/9] arm64: dts: qcom: hawi: Add CCI definitions for Hawi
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
Message-Id: <20261215-hawi-maili-camss-dts-v1-2-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=5693;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=FxBS6Ot3gcBcYGyHl7KSq901RmJl5wuv0715XadS3hA=;
 b=dAl73M8I46H2WVMpHwY0hv47vN3oH94wQzQg7ZPZzh4XAjZ8Y9D1WLfy0KxGIMotgwhvxybTK
 /qSGxXDpnVgB/uAT0On0raDFRZW0u/Z8w16KXzJhND1ZOmt7aRbqrLT
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXzNJ31UgM7Quw
 OK+hKrNHMnUR+71/HapDzN0i0CgRU7mlBYuYDIXZrzZ5Ul/UABydqwI6SaU/6p7iTbOODtJPFo5
 MkVMaKJZ8xMBS8jJ1Fw5G9KPs6b7ss6LVJS+Yh3BduhX7m+KMZn3TxovKlTwuMc0l9stStHY5cj
 LMXAyuTtWq+e6AT6ktsi6AXRCdGRn62xsyMo7h9jPNn1vu3MJWH+hQSPPLpfI4gnywbcGMiaXnP
 rsA2wzLz+JdnpmRxAv5lhkHZ8tid0TV4Io8xyAHRzpN0AxD+OjVT8EuiUZhGeTdSMO1Pq3Qc309
 kspnlDzMH49y1inkD6j6mwN3ixzIT0/ls7dtYlkRdeb+aNq8d8t3roGq+WdVrhONpCZgcsCJZO8
 cmKYptIZ2b37tSmhaTt51vVKxIaRKsAzaxppHG/HwbC9rSDrNijEEw+I7L2mFtsLEVz2NrTCUU9
 s+/ihwr/GawtwIr1pKg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b212de9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=_x33Re5nU87VE3pbHPcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX8MiedvnomCoD
 ngPm9oq+uG8aLZk/q7iBWE3SybX7FNYNuL0KMw6StpvFTffAxNhm0Hqjy5vkjRjeHRMpWPBZxFN
 jUx68Dkk36dQCtuOFGdTKpsphbdfhtk=
X-Proofpoint-ORIG-GUID: N7v8u5z8N2fvqnK4EkaRpo8Qz_vZ6ewy
X-Proofpoint-GUID: N7v8u5z8N2fvqnK4EkaRpo8Qz_vZ6ewy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Qualcomm Hawi SoC has three Camera Control Interface (CCI). Each
controller contains two I2C hosts.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 194 +++++++++++++++++++++++++++++++++++++
 1 file changed, 194 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 7f7b9dd513ba7ee13650a0e1683aa30679a2a5c2..e5ab183316a5c037236a29d0a8cd6f40b9ee978a 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -4051,6 +4051,116 @@ camss_csiphy5_in_port: port@5 {
 			};
 		};
 
+		cci0: cci@941b000 {
+			compatible = "qcom,hawi-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0941b000 0x0 0x1000>;
+
+			interrupts = <GIC_ESPI 490 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_0_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci0_0_default>, <&cci0_1_default>;
+			pinctrl-1 = <&cci0_0_sleep>, <&cci0_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci0_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci0_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci1: cci@941c000 {
+			compatible = "qcom,hawi-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0941c000 0x0 0x1000>;
+
+			interrupts = <GIC_ESPI 491 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_1_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci1_0_default>, <&cci1_1_default>;
+			pinctrl-1 = <&cci1_0_sleep>, <&cci1_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci1_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci1_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci2: cci@941d000 {
+			compatible = "qcom,hawi-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0941d000 0x0 0x1000>;
+
+			interrupts = <GIC_ESPI 492 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_2_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci2_0_default>, <&cci2_1_default>;
+			pinctrl-1 = <&cci2_0_sleep>, <&cci2_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci2_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci2_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		csiphy0: phy@9523000 {
 			compatible = "qcom,hawi-csi2-phy";
 			reg = <0x0 0x09523000 0x0 0x2000>;
@@ -5306,6 +5416,90 @@ qup_uart0_default: qup-uart0-default-state {
 				bias-pull-up;
 			};
 
+			cci0_0_default: cci0-0-default-state {
+				pins = "gpio109", "gpio110";
+				function = "cci_i2c0";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci0_0_sleep: cci0-0-sleep-state {
+				pins = "gpio109", "gpio110";
+				function = "cci_i2c0";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
+
+			cci0_1_default: cci0-1-default-state {
+				pins = "gpio111", "gpio112";
+				function = "cci_i2c1";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci0_1_sleep: cci0-1-sleep-state {
+				pins = "gpio111", "gpio112";
+				function = "cci_i2c1";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
+
+			cci1_0_default: cci1-0-default-state {
+				pins = "gpio113", "gpio114";
+				function = "cci_i2c2";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci1_0_sleep: cci1-0-sleep-state {
+				pins = "gpio113", "gpio114";
+				function = "cci_i2c2";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
+
+			cci1_1_default: cci1-1-default-state {
+				pins = "gpio107", "gpio160";
+				function = "cci_i2c3";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci1_1_sleep: cci1-1-sleep-state {
+				pins = "gpio107", "gpio160";
+				function = "cci_i2c3";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
+
+			cci2_0_default: cci2-0-default-state {
+				pins = "gpio108", "gpio149";
+				function = "cci_i2c4";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci2_0_sleep: cci2-0-sleep-state {
+				pins = "gpio108", "gpio149";
+				function = "cci_i2c4";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
+
+			cci2_1_default: cci2-1-default-state {
+				pins = "gpio115", "gpio116";
+				function = "cci_i2c5";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci2_1_sleep: cci2-1-sleep-state {
+				pins = "gpio115", "gpio116";
+				function = "cci_i2c5";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
+
 			qup_i2c22_data_clk: qup-i2c22-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio121", "gpio84";

-- 
2.34.1

