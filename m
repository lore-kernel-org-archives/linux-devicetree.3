Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201781;
	b=zqiz0Tt12SlyfzWItUjadajKfa44YF8SLIF42ptjYdEj5iPAZIJhAmH2F/oHjpLR+JxM
	 AfbqFrEkaofuXSZ2Sjwl5KHdhES52LExd7IfmZ9ICPUPsk+rU3qsku0Fbmw8QxU1j1HT4
	 LUcCdKHMK02IL4KOF+UFZ67oorT1fdVB0mXeHauhHbXwANIV6g0ab2oqQxGBkZKn982Xz
	 FXnxFHVzLihNwDthEMzPFDgwHVUne1wO2gnjUetH7cr6xWNbuMFs85NGq0hZiULp3iClE
	 qz2JyppIygfZpTCSqu/OQ+434O9A1Q/vzJl42PTcVqv+qo3wgMM0BqLE6NEIKHO/F2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201781;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R/+QSnDlC5V4a7hVOcUxSUteoc/wgDwflgQszGI+SDE=;
	b=mnNPDSBMZki+qCdwjbzJKW8i3FE5mwetzJ5A6BD7hQOoaZTv5u6llVM1w45upxj3w7cB
	 4tI9FbLXu/+eN+Pzlkr0kLlR0z+WIcdSN3u+fzkrQ23OgO3XBR+4Ph5piYUcAWRgL/aeC
	 4kqntWA/BX8drv/OulYkVOua3eGqy4lepJfkR6SQnzcIpoflCM6PBxRTFpIPJRUcPk+gM
	 JQQoTDVZ6JWvdiwCBsVC7ARRUbFnnIhXKutW1Ib+DE2slmX8y2xnxXfXc4jFKeW51RLFs
	 XHRbsobd5XcdYzajKiFhQZsVbwpZOiE3+zygbo3mxfZHNocI14GnI3ITBAZQymO9jBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fbUgvysR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RxXQzyIC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F25B606A33B
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 08:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F25B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fbUgvysR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RxXQzyIC
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p5kC2201533
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 08:56:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=R/+QSnDlC5V4a7hVOcUxSU
	teoc/wgDwflgQszGI+SDE=; b=fbUgvysR636WfAOjnlMHT0V9v1/rt7RLiUBtwz
	/xK68ssFyCI3utuupjVLbT0XOl0p5rAsuz2/1JgLjX7Qji1/Xtp9oK30N1s4oB1s
	zZJZZnYFARoGdp9xhH+Tf0jUH9Cz61tqJTEIP129tESsmBFs/bC0abtGSD69/KNO
	54LaLpLwIyLe9wnJlGhBZBzRaaGYiwi7RzwmsZ8218xFJFZG3Vj4tm+EYuvSqQcC
	Uf87zqGRHl6HhO+A0TlhvE1BTLoNE7V6R7rEbDvjIRvY237W83EZYw5miJyaivJJ
	x3nyJzQftCSLbTFbmgWrOHPl+eIrAbG1fSscw40g0ZOQWXxg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3hxun-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:56:19 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so11972197eec.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 00:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201778; x=1796806578; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R/+QSnDlC5V4a7hVOcUxSUteoc/wgDwflgQszGI+SDE=;
        b=RxXQzyICUJMf9ItPdt/S8foAzbBvP1BnHnTuzHHmdEBKIvcL4sC5mreLa8oOW7qjXT
         0X47g8qZB3XW2bss/m91XrwBvuQ9vX8WXMAAOeM1KYWUNRiaGjOZpxILG6eFJehcuEmC
         3hlXqw26EBDISRWewrzti54C4W2UjeI32GivklU2W+YoVpVRTKJ4V6y4xwLaNhzNiN/Y
         dp6Gqa8ljBGo5QL5YRFQ/CeWzmhLyvzQ1xAM7qSxZuz/DRVdI0EMDks0xNvGIEMJAUvb
         6pQhUupDY9m5hB7C7/q1pdX6qz2GN7gbWv7DsvFv306cBL9I3cEd+numMceWhhrtUiDp
         qA6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201778; x=1796806578;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=R/+QSnDlC5V4a7hVOcUxSUteoc/wgDwflgQszGI+SDE=;
        b=YL2efo1PuujZU6+0oYV9JyCNEUzXXt8VGPk1W7ic38SuhmGA61qTJnViwfr2zFtlMh
         PLX5n5KsJfLHLfFcWzx1s8maxAomeqgWXna8mp22ynkRwICmY0WuzHAhmFjLAVVlP1+7
         5mlgsCT/88i2eHh6gkZexlwNLynH8yxlc0I/d9FwWCSW6RrdnCR5sSuewiK9/H4tAFeL
         i3GX/OB2wMHjnbZnU/wKnegJY/jodoMAUGAgfd0X8F+mDnC334CgEi1SsCocxAH3ZbnA
         PQkuzqESXKNtt/lOupG97Rv3QXrIrn+JCU/XvJGeM9gMTwLF0ncXua3tfufh/4aT/WLl
         ugHA==
X-Forwarded-Encrypted: i=1; AL+hErENwBNVH3oTGEqzuBVS0fSEt9oYTAHIXvnvJN/3vFJSBVUwl7VH+F1ybQvPJLIlZAiI1gieysAeB7kI@vger.kernel.org
X-Gm-Message-State: APuU4Z9MiUhoL0PfbHmVHzqk2UBjPWOyDpA0Zk50A25MAU42OSClA9xD
	ESDXjbPkxNpl5wYA+iLCMfYlPeF3pND1CDPvmNowRr6ujaWi9YAm1yVy4uV8i1TjSmkWG3Wcbqk
	O6/3fNqdU/RENDKzrTHtEGOfu3pwCplCcQTOPkEBUHMWLB6bCoMaL2sjIuzwWNqaV
X-Gm-Gg: AZFdTZc1q/uNVsGXGM6o83DVfnCEy8WAdjxX5nU74PsEnTjmPYPULh+pQE5bfSNQBTi
	TVQfKrUBIVVZgHmhCeTFwNecnKOGQpzwdhlphMZbchIq+GVPv6b2zU8yx2RnCsGSbgi6uT6EdHk
	WlcexTqJuuOskzjcQkfc+y5TqA+6FwL4QL34NHFPyCxY41FMLqV/SYxA1aqf1D8lvWUN9SJFE5o
	+GBSfNtm5MaFflBYWZzxyBhaoV3LgK34RjCGuDg8OkfkqV87vu78lPjAgn7bH41WAABNniHi2Zj
	PktGqCo59ddCnQho7QxpHl0efrd2uQG75BPL0LWXzJiOjWSxxhOj9ZKMNq4snzWB4sU3mDyz6vv
	gMyIRJgSVlgqt3nIJ8SoTS/XLsJI18nNsTehi9fegUXYBccebkSKD5wZb+MYs46HAIzovckPkUh
	lA3x/lfngxCg81bOAm69k=
X-Received: by 2002:a05:7300:d941:b0:385:4b9:18e9 with SMTP id 5a478bee46e88-3856f94f874mr41815899eec.18.1796201777981;
        Wed, 02 Dec 2026 00:56:17 -0800 (PST)
X-Received: by 2002:a05:7300:d941:b0:385:4b9:18e9 with SMTP id 5a478bee46e88-3856f94f874mr41815883eec.18.1796201777301;
        Wed, 02 Dec 2026 00:56:17 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38730405b61sm4605919eec.24.2026.12.02.00.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:56:16 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 00:56:07 -0800
Subject: [PATCH v3] arm64: dts: qcom: glymur-qcb: Add PCIe3a support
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
Message-Id: <20261202-glymur_qcb_pcie3a_1202-v3-1-df47f4fee7d2@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACbdD2sC/yXMQQqDMBCF4avIrBswE3HhVUoJyTjqiLU20VIR7
 27U5ffg/RtEDsIRqmyDwD+J8hkTzCMD6tzYspI6GTDHUmOuVTus7yXYL3k7kbBxNs2oiGsssCi
 1Nw7SeQrcyP8KP1+34+J7pvmswb4fBjN+JHoAAAA=
X-Change-ID: 20261201-glymur_qcb_pcie3a_1202-ced242461b3a
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796201776; l=4259;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=s1AWVyIN9Qc66ErgcgiorqjBA+8PWrpM4AhY0vID3ug=;
 b=06jWotY+WvXwiomJ6h/3peJIODfVwM0u/JuTH+wy/lAkymeGzwpMbDyo7esXdivcnxGt3IA2q
 5nc1RzqDzh5D6UN+Ux7he+amsCL/iLgi0BOjhMCtG4j3DPlv0jzO0jR
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fdd33 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=D8DCdwBsA8ZJtYRxZYgA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 089hgrR7vltCDRmX-xQatdl_V0VErOJB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX5Sl7SilfGYEO
 2fai2igcxqLN6lrC4P/EHiNl0oaWdGXA9YwqhLTjSo2n/I4K95SgD9SzVmDf47FIFX6tTgUA0gY
 LtZz/GPyQmC/w3y883Ej+Zb7GN7NG60=
X-Proofpoint-ORIG-GUID: 089hgrR7vltCDRmX-xQatdl_V0VErOJB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX+ePHQBD/gq6E
 cDrGgSpOp8NjCTUcCyzyGGr5twbpNrALN+2XGR/W3xFXIbDS1t/skw1ygOTKyDWqd3f+htfZWbq
 rm5JLnT3Z7jeasM4q1iBdKQ10ErUUL5uhAM20SeKipqQtBrE8xQUZShkold0MC5XURwXrOhaOZy
 243oUsUSG9i2jBy28XfN2qUVEydXI7Oh1PCaU64v7ydPWN08w0Vfz3cRWt7E0XkUgI96dyU+o71
 c0DPw+kUBPc/uwEhDl/DOQaeLIRBgrqcdN3DTulM0zdR2QgyTfVW4t2zh1TG9swbKV91tWhdYWs
 OqIqV1kSVtKya2UF7FSFxlRkpV/9GUidkd4Y3Lf06/BwJ7+hsk2pDHa+AUlJfENurL8TXvoCl9A
 7ABT4x4PpgblWX5OdMSckTfS9pioKLAhoqYky467mw2zf7UFk9Bqj4rXRv+Dq+0Oo7ekVvaj+b9
 /yldUklgTYUx/EKRp6w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020035

Add support for the PCIe3a x8 slot on the Glymur QCB board, wiring up its
regulators, pinctrl states, and PHY/port power supplies.

Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
Changes in v3:
- Rebase on latest linux-next master branch
- Link to v2: https://lore.kernel.org/all/20261110-glymur_qcb_pcie3a_1110-v2-1-5f00e79613c4@oss.qualcomm.com/

Changes in v2:
- Rebase on patch series [PATCH 0/4] arm64: dts: qcom: Add support for Mahua QCB
- Drop output-enable and output-high from pcie_x8_12v, pm_aux_3p3_en and pm_main_3p3_en.
- Link to v1: https://lore.kernel.org/all/20261105-pcie3a_x8_1105-v1-1-d09aa0601186@oss.qualcomm.com/
---
 arch/arm64/boot/dts/qcom/glymur-qcb.dts  | 45 +++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/glymur-qcb.dtsi | 63 ++++++++++++++++++++++++++++++++
 2 files changed, 108 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-qcb.dts b/arch/arm64/boot/dts/qcom/glymur-qcb.dts
index 3242f8ffbba5..42ef34c2bbbf 100644
--- a/arch/arm64/boot/dts/qcom/glymur-qcb.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-qcb.dts
@@ -13,6 +13,51 @@ / {
 	compatible = "qcom,glymur-qcb", "qcom,glymur";
 };
 
+&pcie3a {
+	pinctrl-0 = <&pcie3a_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&pcie3_phy {
+	status = "okay";
+};
+
+&pcie3a_port0 {
+	vpcie12v-supply = <&vreg_pcie_12v>;
+	vpcie3v3-supply = <&vreg_pcie_3v3>;
+	vpcie3v3aux-supply = <&vreg_pcie_3v3_aux>;
+
+	reset-gpios = <&tlmm 143 GPIO_ACTIVE_LOW>;
+	wake-gpios = <&tlmm 145 GPIO_ACTIVE_LOW>;
+};
+
+&tlmm {
+	pcie3a_default: pcie3a-default-state {
+		clkreq-n-pins {
+			pins = "gpio144";
+			function = "pcie3a_clk";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		perst-n-pins {
+			pins = "gpio143";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wake-n-pins {
+			pins = "gpio145";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+};
+
 &ufs_mem_hc {
 	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi b/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
index 7173ab5bbeba..af9530bf374c 100644
--- a/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
@@ -64,6 +64,48 @@ vreg_nvme: regulator-nvme {
 		regulator-boot-on;
 	};
 
+	vreg_pcie_12v: regulator-pcie-12v {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_PCIE_12V";
+		regulator-min-microvolt = <12000000>;
+		regulator-max-microvolt = <12000000>;
+
+		gpio = <&tlmm 26 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&pcie_x8_12v>;
+		pinctrl-names = "default";
+	};
+
+	vreg_pcie_3v3: regulator-pcie-3v3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_PCIE_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		gpio = <&tlmm 135 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&pm_main_3p3_en>;
+		pinctrl-names = "default";
+	};
+
+	vreg_pcie_3v3_aux: regulator-pcie-3v3-aux {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_PCIE_3P3_AUX";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		gpio = <&tlmm 136 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&pm_aux_3p3_en>;
+		pinctrl-names = "default";
+	};
+
 	vreg_wcn_0p95: regulator-wcn-0p95 {
 		compatible = "regulator-fixed";
 
@@ -434,6 +476,27 @@ wake-n-pins {
 		};
 	};
 
+	pcie_x8_12v: pcie-12v-default-state {
+		pins = "gpio26";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
+	pm_aux_3p3_en: pcie-aux-3p3-default-state {
+		pins = "gpio136";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
+	pm_main_3p3_en: pcie-main-3p3-default-state {
+		pins = "gpio135";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
 	wcn_wlan_bt_en: wcn-wlan-bt-en-state {
 		pins = "gpio116", "gpio117";
 		function = "gpio";

---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261201-glymur_qcb_pcie3a_1202-ced242461b3a

Best regards,
--  
Qiang Yu <qiang.yu@oss.qualcomm.com>

