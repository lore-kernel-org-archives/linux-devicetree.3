Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879664;
	b=2fYi7N6zkjlMO/8ybkMMj1HH05f/oQ7kOKWpDGnZb4dXjCpmdymrDcly0KiB/9+8LaqO
	 PLraakk+LJ9O5lJVSGlic1Drc97EhdxNkW+va1nCLt/Soy+SuzZYaUjFP5rSwED12+SSo
	 qiQsjRsEVA8WDty5U4ZVl9RTIkIVdOiBcZQo6OB8d415My1WCGAVef4oSvIJFV5oKp+L1
	 mMXj0Z7lyybBK079IqCPTAL8KfpRKi8l8Ciq03PYsCaIzAuAyhBKh97tCGsRFhbfT3YcJ
	 sEE3gN12V30ep+Lq5ktHrHpIKIifpBOHKNBFGt8KOgftdKcg5bxenDBllGekdZkGk0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=G1jKbn/kCTrOFsiVr+vtbCIo1o45TvGLN+VRg+zDaEw=;
	b=rxHBE+OKRWC6p5KacERAqYlMyIJLBNqTxj9tOogYnniA/kFjnnWkywplI3i/sq4nz+pB
	 2C+GJjeYF/xYajrRrNuK6Kays6fdKBVjVhVGpW+gS8MbGUfN5FGVkOHMaPek1jS9QvC+W
	 O2beLSW7VxKY5EtqCZRf/e1ArjYJ3nJ+LwOuox58RwFUjcOPSHD+eUrGgNS5sxwC4HETF
	 GSVaDkNJ0L4wK2m1oOd4jlwWnXxMqTcTekV7LrycxvE49xUwpM+K9FIAhWFXhWPifkcLN
	 Y/ZHH90uai9GYuUqHt/uL+sTW1oCTD6JzobNRMC0cW5jYj/27j6VgXe+V/XZmAVxBNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7ELnhn+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1TiUIb8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC17606A330
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC17606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7ELnhn+;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1TiUIb8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9NfASa2749071
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:14:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=G1jKbn/kCTrOFsiVr+vtbC
	Io1o45TvGLN+VRg+zDaEw=; b=c7ELnhn+C7JOotEyV49Ztg5GLG1kX1L6lv4sdp
	OZPHboIdWsugwnVchHlCYDQZdnrq/GFkx4cWJ4NOxCYb/n11R/5EBv+44axvNADP
	za646en+uum7ktrqbOEqvAhcoS8mXJCWIxZT+DvSVNOzX60YBMKctU/1thC6vr0F
	oC8TeX3tkF/Co+FzAHagq4gzopoJJAuXsr6vWQ2ouho/R++qugPJQQ8nlwOycny6
	Qjt7mZHAPa4zNrmJt9IxwPUBN+b+i/eV1doaMmIqRW4ucI8mjtHFAiooiVQ5HaJj
	Ly7MRTcaTpOS468TYR3vYXJ5IIPmB+1/7GQ80zNx2DHwDtWg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bakh7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:14:22 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4be864bd5so322554a91.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 21:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796879662; x=1797484462; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G1jKbn/kCTrOFsiVr+vtbCIo1o45TvGLN+VRg+zDaEw=;
        b=j1TiUIb80t0PPZc6krdECT8rV2bekbbEftwwu0ETrwuxhtjIYVn8FV5gKmz+BIkT4H
         3mBPj3DzNf6aOIMnNGskI4EsUB+1bj0rjjZgrVfgCg1cIcPZYhBWQhvcOEslylhwHoyb
         /uwii3ltZ4Q2V5761nnU/yCfdfL85iCEU9r7E2Jlx/FON6LQ2K7YAW088SKQ2vPKta4r
         FbU2E3BgNOkS0fqCG5nOE5ojjVj+xKS1prL8pXt2rJvH+lB+Mzw+WO9z8db27BUv4I6h
         ACoDBxPx0LNgwC/j+kT/XytXJgrKc2xfIpo0H74X7LZMjlBzEUIVotGYrX27KQ/V5x1+
         KJgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796879662; x=1797484462;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=G1jKbn/kCTrOFsiVr+vtbCIo1o45TvGLN+VRg+zDaEw=;
        b=ENrBAKdBKccH7jZu8a6XLZ4BjqfyHWrTOx5ULNTUsPOsy5lse+Qq9tZV+aHf8kqugK
         xxfV8ZoScI4V44zEDS0SRboFFqfIv21dCA/32TGOFJERKA88xzNg2NWO60UVKhBCT5EX
         sUAmofplciOMcf7+lEEMc4aG51BbMqX95WNJBCKh3lIYjdbZ9eK3O2rZ/p362RTde2YT
         5ZsIWsy7GQfWO1BTh+BpAgEQ/3cayuCMXOZwCKn5XqgJLp0JDdThxlDc9+AxdQ2BxiXt
         hL8D1i9Y5+gjo8oon5OvCXwyxlPVOcz1Nly4z5QWmw2mboUNPmBDXdh0pdOfmWu29JlV
         f7ww==
X-Forwarded-Encrypted: i=1; AL+hErElAXvARkmaP11tRlYqgXnF6av6HsJx9hAVCh36tc8h+YgUFGcTM1N/dQpB/OXEBR4qAhMbwBUhzHq1@vger.kernel.org
X-Gm-Message-State: AB4q+uHzsCCDyxdyvV9Dz19+cSOIF87o5ngYKZiD5dp18g63I9pTzMTF
	qmyJO8UOGrHf2OcWTBJ62E/n/HpGR8no2SOEFT16+XwicW5fF4GkXeV0JfoY1aERLkDFYBF/Ox2
	7Pwx/Dv/4WxUV3ElyqlqNv9wfUQGV0OHFTO678LNOuiXE7FzxPWM/E+pQqzbERApQ
X-Gm-Gg: AZFdTZcghuepfw2QUymmIrOpnPw4V2GfsSKGi6nalofVbZNsrH4JX0eOXWtJxmKsUNt
	r+XB2GguDXJC/Dvsjkl0wPGYo21OFhbVwF4SZFpebdV/HywdxiEWa1rw3NWTiRBcOXoc0tzNLR+
	44GDoQZtmx7yuwgyOXUDjsf86S/8lFfssLheOfbcR6cyXYvRCAQFcocVZAv9JNTxhcQ7Da8Yma1
	SN7Vv48XSo9eeWrytG2N3AAOhJv2uzHtK8IH0Im9sKU93X1kI1Z3aPjH5Dl2s2OJK8mv3amaKPA
	021pwXpkGTypB5YjqAyplmFbu57Kt7gq354J9GGhOUBwdfjwU5s6xBvKkqnxybUZFPPDk3/tFt/
	zC+VUOyf0JQXCGgzG/bdVMsEDFHwqcb01f5I/9V5NRRabVSbH48j3Sqe80KgIYf7/xYkwz9ZMCa
	RT6ITwkIJvqgGur3d6+dQ5
X-Received: by 2002:a17:90b:5405:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b87f5fc590mr5611430a91.1.1796879662016;
        Wed, 09 Dec 2026 21:14:22 -0800 (PST)
X-Received: by 2002:a17:90b:5405:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b87f5fc590mr5611405a91.1.1796879661560;
        Wed, 09 Dec 2026 21:14:21 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0543f16sm1486851a91.9.2026.12.09.21.14.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:14:21 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 21:14:00 -0800
Subject: [PATCH v2] arm64: dts: qcom: glymur-crd: Switch WiFi/BT to
 pcie-m2-e-connector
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
Message-Id: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIABc1GmsC/22NQQ6CMBREr0L+2pL+ikJceQ9DSFsK1ECr/UAkh
 LtbcOtmkpfMvFmBTLCG4JasEMxsyXoXQZwS0J10rWG2jgyCiysKXrC2XyrtiKp6ZOeGa5VJlee
 oIC5ewTT2c9ge5Y9pUk+jx12xNzpLow/LcTfj3vtvnpEh05jJi5ANlwXePVH6nmSv/TCkMaDct
 u0LJCLiVr8AAAA=
X-Change-ID: 20261208-gly_cnss_dt-3f0cb4ab771b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMCBTYWx0ZWRfX0V9Bwj2OSf+P
 JZFhtObQiS6UEby4XnIGZHI+tgp3jA8do7nyB2zX8bEL9SjnpEuHjX0IJi2kNlthK9dMGTNti85
 yNJyfVE5/zYLN51HtL6X/Ug31ax5tco=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a352e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=I4SQ8x_Oon4sgmzqcqkA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: XlWUyKWma7RA06csA-K6-EFkgDS8V5ws
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMCBTYWx0ZWRfX9CNsoHZn2RnL
 HWlhtqCuJpvlj5MTrYzxV+bCB5MoygOyEPvdpf6sy/lj2/vE0RlRLQ3c1qd855QKTIp7eyMe8ua
 Pl8U2i+CYI0NM+YflKnPokvwv6bY+lbE6AyhVVxPVZPxwCQd1U74WC7MBCIX5KbZyhk2MtTIXaP
 Yz/tJGS/W7T4hhNp/CTfn2KRaXwFRqOymUnLcXTXeR3aWRXW4Gr66fM+yaWVxz9NyHEwoBJpTXb
 jQiM3LtVxbOysRAXZpE+UOqGY2acCZkiSbws63ekLrUMCoZIK7vAqwfAIFn8s8jiSFHZjssQph0
 XtTA1Ml/6wF5+p38VyFpCdhAgtxy30WCAJf9d7RUhh+b1Pn5PoO+CPCrALYJF7nElbZlRq2/PyC
 3SuPh9E61oh4G3lH7L/6lZN8bd4/avSubvvYJVlf9IF9sJkrWzyAi7K6DZ6HN+9RQA47qCxCFpX
 IZ0N/kJ7uPSWzplLIew==
X-Proofpoint-ORIG-GUID: XlWUyKWma7RA06csA-K6-EFkgDS8V5ws
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100020

Glymur CRD and all its derived variants attach WiFi/BT via an M.2 Key E
slot. Switch from the fixed "qcom,wcn7850-pmu" to the dedicated
"pcie-m2-e-connector" to support more types of WiFi/BT cards.

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
Dependencies, all in linux-next, address Sashiko's concern about BT
power-on:
- commit 7fea07497112 ("Bluetooth: hci_qca: Add M.2 Bluetooth device
  support using pwrseq")
- commit a39ac4651e3b ("power: sequencing: pcie-m2: Match WCN6855 and
  WCN7851 UART BT variants by subdevice ID")
---
Changes in v2:
- Fold into glymur-crd.dtsi to drop the extra layer (Sashiko)
- Improve commit title and message
- Link to v1: https://patch.msgid.link/20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 112 +++++++++----------------------
 1 file changed, 33 insertions(+), 79 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index cdc24b273877..5960980a67dc 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -185,26 +185,16 @@ vreg_nvmesec: regulator-nvmesec {
 		enable-active-high;
 
 		pinctrl-0 = <&nvme_sec_reg_en>;
 		pinctrl-names = "default";
 
 		regulator-boot-on;
 	};
 
-	vreg_wcn_0p95: regulator-wcn-0p95 {
-		compatible = "regulator-fixed";
-
-		regulator-name = "VREG_WCN_0P95";
-		regulator-min-microvolt = <950000>;
-		regulator-max-microvolt = <950000>;
-
-		vin-supply = <&vreg_wcn_3p3>;
-	};
-
 	vreg_wcn_3p3: regulator-wcn-3p3 {
 		compatible = "regulator-fixed";
 
 		regulator-name = "VREG_WCN_3P3";
 		regulator-min-microvolt = <3300000>;
 		regulator-max-microvolt = <3300000>;
 
 		gpio = <&tlmm 94 GPIO_ACTIVE_HIGH>;
@@ -342,71 +332,51 @@ codec {
 			};
 
 			platform {
 				sound-dai = <&q6apm>;
 			};
 		};
 	};
 
-	wcn7850-pmu {
-		compatible = "qcom,wcn7850-pmu";
-
-		vdd-supply = <&vreg_wcn_0p95>;
-		vddio-supply = <&vreg_l15b0>;
-		vddaon-supply = <&vreg_l15b0>;
-		vdddig-supply = <&vreg_l15b0>;
-		vddrfa1p2-supply = <&vreg_l15b0>;
-		vddrfa1p8-supply = <&vreg_l15b0>;
+	wifi-bt-connector {
+		compatible = "pcie-m2-e-connector";
+		vpcie3v3-supply = <&vreg_wcn_3p3>;
+		vpcie1v8-supply = <&vreg_l15b0>;
 
-		wlan-enable-gpios = <&tlmm 117 GPIO_ACTIVE_HIGH>;
-		bt-enable-gpios = <&tlmm 116 GPIO_ACTIVE_HIGH>;
+		w-disable1-gpios = <&tlmm 117 GPIO_ACTIVE_LOW>;
+		w-disable2-gpios = <&tlmm 116 GPIO_ACTIVE_LOW>;
 
 		pinctrl-0 = <&wcn_wlan_bt_en>;
 		pinctrl-names = "default";
 
-		regulators {
-			vreg_pmu_rfa_cmn: ldo0 {
-				regulator-name = "vreg_pmu_rfa_cmn";
-			};
-
-			vreg_pmu_aon_0p59: ldo1 {
-				regulator-name = "vreg_pmu_aon_0p59";
-			};
-
-			vreg_pmu_wlcx_0p8: ldo2 {
-				regulator-name = "vreg_pmu_wlcx_0p8";
-			};
-
-			vreg_pmu_wlmx_0p85: ldo3 {
-				regulator-name = "vreg_pmu_wlmx_0p85";
-			};
-
-			vreg_pmu_btcmx_0p85: ldo4 {
-				regulator-name = "vreg_pmu_btcmx_0p85";
-			};
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
 
-			vreg_pmu_rfa_0p8: ldo5 {
-				regulator-name = "vreg_pmu_rfa_0p8";
-			};
-
-			vreg_pmu_rfa_1p2: ldo6 {
-				regulator-name = "vreg_pmu_rfa_1p2";
-			};
+			port@0 {
+				reg = <0>;
+				#address-cells = <1>;
+				#size-cells = <0>;
 
-			vreg_pmu_rfa_1p8: ldo7 {
-				regulator-name = "vreg_pmu_rfa_1p8";
+				m2_e_pcie_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&pcie4_port0_ep>;
+				};
 			};
 
-			vreg_pmu_pcie_0p9: ldo8 {
-				regulator-name = "vreg_pmu_pcie_0p9";
-			};
+			port@3 {
+				reg = <3>;
+				#address-cells = <1>;
+				#size-cells = <0>;
 
-			vreg_pmu_pcie_1p8: ldo9 {
-				regulator-name = "vreg_pmu_pcie_1p8";
+				m2_e_uart_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&uart14_ep>;
+				};
 			};
 		};
 	};
 };
 
 &rpmh_vregs_b_e0 {
 	vreg_bob1_e0: bob1 {
 		regulator-name = "vreg_bob1_e0";
@@ -670,29 +640,20 @@ &pcie4 {
 &pcie4_phy {
 	status = "okay";
 };
 
 &pcie4_port0 {
 	reset-gpios = <&tlmm 146 GPIO_ACTIVE_LOW>;
 	wake-gpios = <&tlmm 148 GPIO_ACTIVE_LOW>;
 
-	wifi@0 {
-		compatible = "pci17cb,1107";
-		reg = <0x10000 0x0 0x0 0x0 0x0>;
-
-		vddaon-supply = <&vreg_pmu_aon_0p59>;
-		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
-		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
-		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
-		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
-		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
-		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
-		vddpcie0p9-supply = <&vreg_pmu_pcie_0p9>;
-		vddpcie1p8-supply = <&vreg_pmu_pcie_1p8>;
+	port {
+		pcie4_port0_ep: endpoint {
+			remote-endpoint = <&m2_e_pcie_ep>;
+		};
 	};
 };
 
 &pcie5 {
 	pinctrl-0 = <&pcie5_default>;
 	pinctrl-names = "default";
 
 	status = "okay";
@@ -1088,27 +1049,20 @@ wwan_reg_en: wwan-reg-en-state {
 		drive-strength = <2>;
 		bias-disable;
 	};
 };
 
 &uart14 {
 	status = "okay";
 
-	bluetooth {
-		compatible = "qcom,wcn7850-bt";
-		max-speed = <3200000>;
-
-		vddaon-supply = <&vreg_pmu_aon_0p59>;
-		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
-		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
-		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
-		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
-		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
-		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
+	port {
+		uart14_ep: endpoint {
+			remote-endpoint = <&m2_e_uart_ep>;
+		};
 	};
 };
 
 &usb_0 {
 	status = "okay";
 };
 
 &usb_0_dwc3_hs {

---
base-commit: c886b17159c11c599eeac9b2cb20c5e752c753bc
change-id: 20261208-gly_cnss_dt-3f0cb4ab771b

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

