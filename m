Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105785;
	b=GBzIxIRVJtw+NaC29x97SiSyi2mdqRJZRQzdnvkUKCS9F1K/a1nCGWNIDn5Z9fuP+KK7
	 hkqU29fNcsiay2jt9gCJY/EeoduLFS+iiJfu7nAHvY4i+MrPPDUULD5WSGyzvmtjcFj6O
	 /ZTdKN8i+d9UKvGAht/F6XB89yD+y9MONtM8dM1ziTG8dIlvUHbDG/WRCYDDcwr2xOJQs
	 q5KLETPC1dTAsB2+PdE17dGH333cSvzOdTcl0lCnS6t0wWTTUKZW9KuOBuAbQtAF8xJjE
	 QK18ch7O4EY+7/C/Ut1FBLEYRaBZVOkVsaxS4Y4/X+5fuuaXdpczjfsSBoEM2huJwdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/7egN/nvspPSeMQNCsVIlQmu2MYiyW4qUVz0k4NOUcw=;
	b=3r/PrMDabSHjUv5CmDqOQ35Z7nrVdIk+ldyhWqkfLIn3VZUjZlMZpE5ihk6Wp48P0Oux
	 x2EiXsuFEBjFKFwvz/kx/uEBUX1Jf4y8dOJ+mEutRiCb/oqw/p2FPLGVENKz+GRQDfueN
	 lZNC4aqBpYVIkHp18wsi0MbCp+G4V78t9aev7ckvG5zOOWADMIkHHnWihnyOzej4fNY1H
	 QNNJrLtWhJdbFYR2KHiZ0X7OKy7T5x8zwoFNGIJYRD85OtoGMo/NbgAzd1sHTqZitZBKh
	 gVAMucGCArNrgFMSb2DWV0J5nylXgff7pGeGU9OqClHqWAQecPKnuHRdaiRLfLHHozA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QITMuuXO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eOJz9HMX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D83D606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 06:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D83D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QITMuuXO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eOJz9HMX
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Kw3B644482
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 06:16:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/7egN/nvspPSeMQNCsVIlQmu2MYiyW4qUVz0k4NOUcw=; b=QITMuuXOEnxb68SV
	uiedaq7Myedtdd9G+PQEX/E++sCkwuYndJntRHE4U6ZFaUwB6JD0TWYy33lnql/x
	2TStwm6oY3+7d7TMOMrJag/QMSBaqS+ytitprxgFIEPhkrHfU0LYzh7jhueTyVib
	UjKoSwtpC5TB/GcqU/giWXpC2WAuFYxuC1valcoKnd1zAWoxn9FKFPTkOGgWiHdc
	XAKDO7QNxdXX/K0nQSL8mYx+3vWem2pPdcXd/WE5SUyvsIBs/OGdQmhrnh91zx/l
	D1tMMIepXX6CKkAdcWQ7yc5Wo6gxl7DnxHC/6CHXFzW851hzOa4Wrw7GebMVSPpr
	px5F/Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98udbx96-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:16:24 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so10109533a91.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796105784; x=1796710584; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7egN/nvspPSeMQNCsVIlQmu2MYiyW4qUVz0k4NOUcw=;
        b=eOJz9HMXl5MCZLaTuWwTiudq/A64v54YgjHYCz41KJMEmABHsc5YnVSG5Bqzf10TDC
         JzIFWAuk2x8MiVqZ9DWny79lTxUleJcsUAnDeTheaG2KwHW2cCOSB5kqMW4+RW2VVKIJ
         GqtwEAKys2jEu7ApLvKgX8HClO0B0lbEXzznjG1z7+Me1Y4hAv6eQjo5jLZDz95YWEuG
         8YECbp1cxQCMe1NpgyndQqwKI7anMAr6JbVWPFZTPQdllniouMmaYw21n8WOyVm0HfqA
         yhofTZTcSWr+u0bA6ycExIrcRGMM2ESVaEL+Dg1YgxgyPpe1cwXF0bO3K32NRENEnNni
         Q4Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105784; x=1796710584;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7egN/nvspPSeMQNCsVIlQmu2MYiyW4qUVz0k4NOUcw=;
        b=PNuFexjVqvF4BhO6+LglGZfGSJOMLy8UPamjJeW7HPAd+NMsAMHEmFBC1J3jsqUOtA
         cNyhLxbLnnbAdq24BGt5nm0FcFpHu4r6Pa14gfiXemaqymqBBQzXboROVUZE4IoZS8bA
         3wSMdsP3onTLhhPgcaUXx5W9lkxhWnmOGLQkqaNnCQ7d//y6wbBX9jXtb77ZR2cUTExV
         k2c16G9uyacuxNkwMJ16yxlHnEPdLu+I+r9NYgoDRJu6jFmJESDKeUmNNPfSY5ULUDGS
         v0KXmXauvryjNLHVK2vcQ8VrGjjOuv/zxQtY9Te/bde4BQoeYnUT04TyAzmiAFSm2q+B
         t/gw==
X-Forwarded-Encrypted: i=1; AL+hErGK9JDWl1lYItTk5FEYH0RXlWBwCv47/n0uU67T1rRyRwf/f9NebIDLUe99hwh88QuKK1pdeGXBNvB7@vger.kernel.org
X-Gm-Message-State: APuU4Z/f177lk3bp8m1DULaqAj+y3Rxusl+vDdZekLG7jdg6BdLPDj9W
	Y/GI8Ex9yxWqgMOR7cVI3lGEToH3ppPn++jgO21YqbkD4mUKsmx3O0ZGHJX7F2O51ySCvwwhGxZ
	4lNZ+nmPdFyL2cVCjOvn1yZv4ndas7yQ++1MEwRDufQH7Ro75pAM7rgik+3+NYI85
X-Gm-Gg: AZFdTZd+9maceYZSiglnpqwYl8EqzZ9S52dQaVvCg+D6ihvb4wnO/QgRcGZyqfz2Zdi
	TAwAVSAGBb1NFqviNBACgOGcfGrWG12wjnVp07wSKWcNMDIo+LZURjBTtK1y5xqQvhvmgK7Wi3c
	7RXXDYOLxgM1l0YoEgNt6B8YOHgM8rgUXXPHuiiZAl9LB3IxFjlOKWkc2T0ki2dH40ALeGqu7UU
	k8bmlRqtU5zc7h/yv+diaMcSgB07npkMPnUaVW9mlnSDObWkJq6BsSpyJ9uK0jDPKVHE7/MOBOi
	qDeBdPje29THoKjw61edTjRhMN2oT4JRcj+WIztLTZ4Ur7/UOyt58TfW8Gbfj9s346rEKhWQIrv
	AMxtgwvdBFDoXnpdU+EDIDhg+iVslIbjJMIb/bddvbrWoGDzuO723rkr2qrb7fgLhZ53bV81YWD
	/s86LRTi+W0KWLGoY8At+ObuWj+cgvICXdb1dNtK8JCQ==
X-Received: by 2002:a17:90b:2f8c:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b41c92a519mr35505253a91.29.1796105783862;
        Mon, 30 Nov 2026 22:16:23 -0800 (PST)
X-Received: by 2002:a17:90b:2f8c:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b41c92a519mr35505232a91.29.1796105783413;
        Mon, 30 Nov 2026 22:16:23 -0800 (PST)
Received: from yijiyang-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm56886662a91.2.2026.11.30.22.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:16:23 -0800 (PST)
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 14:04:49 +0800
Subject: [PATCH v3 1/2] arm64: dts: qcom: maili-mtp: Add WCN7850 WLAN
 support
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
Message-Id: <20261201-wlan-bt-v3-1-c09de113daa1@oss.qualcomm.com>
References: <20261201-wlan-bt-v3-0-c09de113daa1@oss.qualcomm.com>
In-Reply-To: <20261201-wlan-bt-v3-0-c09de113daa1@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Yijie Yang <yijie.yang@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796105776; l=3126;
 i=yijie.yang@oss.qualcomm.com; s=20240408; h=from:subject:message-id;
 bh=ZXtrlAxA0p6f6++bB14aYXREqvNipqGbQ4uU4TDgPQQ=;
 b=6KBUsAfebnDQsM3KOOCKWEE90lLEOY7nQPvx5JGsZIzGpCehpso3EISXKeD6QyUCSjlHgMkV4
 INb4c76NYaqBOv5s2doE2Q6uUXgmrJFx+0cW+FpABdhUt4TGrnSE3V/
X-Developer-Key: i=yijie.yang@oss.qualcomm.com; a=ed25519;
 pk=XvMv0rxjrXLYFdBXoFjTdOdAwDT5SPbQ5uAKGESDihk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNCBTYWx0ZWRfX+Ya/DVMiptEU
 imrkzbDn8XqmmVfjAiQGXgsAt+hPV/F9BVP31po0rNgL2Q00M3JFd4d5DM+NiBIQAU/Ub4Yur0g
 e161he8XoK3eFVclx2IAo2IE1bCH5uI=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0e6638 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=31mcCYRPdp89SWAyUZoA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNCBTYWx0ZWRfX+J/Q0BVP7K0Z
 R9Fv/GwuZiEJVaI0WHXhxbg3hucB9ol+15rDfqDcAd9KjaXlNIEtm8dK/tL1jJidrs/AAEubYBS
 K/p9mpLLo6POdVa43hzSX9uMJj6OHYCVv3d4fdYzH4rOtg61d3Tz/UxJXdDCVUkf6C5tFWwOZiT
 wvZfYuaI3PmLN5pF63aJ7c+87nIIeebftdY4B+nB+mEbonw52XPrR//qfgELxkQwNSc2tGd7Vng
 ciBvFcsYPpa0TUb+d7LzS+yMMx/9aRDZFXKAALywBtZMbq6AFQv7o5izmikAWarp0bQsfKuHIno
 rF156Jz022nsyyb11Tb1+a92E7WGmbTFrjfaqU4WLc5K/HdkX0Ge93EeXHtBkMLN9OPMgJsch2E
 g/ayXHUImlM7RtMs434Mcg+P4373XcBBWn97ImvlZl3nqUCsmRDv28NLKL3tgNPIiQHW9lyZeOC
 5ePIgRg2cTAmXmQKgSQ==
X-Proofpoint-GUID: sjgaWY5811GHvSDAUZHyX6m_sUjyAI2w
X-Proofpoint-ORIG-GUID: sjgaWY5811GHvSDAUZHyX6m_sUjyAI2w
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010024

Enable WCN785x Wi-Fi on Maili MTP board.

Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 87 ++++++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
index 5409d0a7ec2e..7d60d7c61f52 100644
--- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
@@ -142,6 +142,63 @@ sdcard_vdd_3p0: sdcard-vdd-3p0 {
 
 		vin-supply = <&vreg_bob1>;
 	};
+
+	wcn7850-pmu {
+		compatible = "qcom,wcn7850-pmu";
+
+		pinctrl-0 = <&wlan_en>, <&sw_ctrl_default>;
+		pinctrl-names = "default";
+
+		wlan-enable-gpios = <&pmh0104_c_e0_gpios 7 GPIO_ACTIVE_HIGH>;
+
+		vdd-supply = <&vreg_s1j_0p8>;
+		vddio-supply = <&vreg_l2d_1p8>;
+		vddio1p2-supply = <&vreg_l4g_1p2>;
+		vddaon-supply = <&vreg_s9d_1p0>;
+		vdddig-supply = <&vreg_s3c_1p2>;
+		vddrfa1p2-supply = <&vreg_s9d_1p0>;
+		vddrfa1p8-supply = <&vreg_s7g_1p2>;
+
+		clocks = <&rpmhcc RPMH_RF_CLK1>;
+
+		regulators {
+			vreg_pmu_rfa_cmn: ldo0 {
+				regulator-name = "vreg_pmu_rfa_cmn";
+			};
+
+			vreg_pmu_aon_0p59: ldo1 {
+				regulator-name = "vreg_pmu_aon_0p59";
+			};
+
+			vreg_pmu_wlcx_0p8: ldo2 {
+				regulator-name = "vreg_pmu_wlcx_0p8";
+			};
+
+			vreg_pmu_wlmx_0p85: ldo3 {
+				regulator-name = "vreg_pmu_wlmx_0p85";
+			};
+
+			vreg_pmu_rfa_0p8: ldo5 {
+				regulator-name = "vreg_pmu_rfa_0p8";
+			};
+
+			vreg_pmu_rfa_1p2: ldo6 {
+				regulator-name = "vreg_pmu_rfa_1p2";
+			};
+
+			vreg_pmu_rfa_1p8: ldo7 {
+				regulator-name = "vreg_pmu_rfa_1p8";
+			};
+
+			vreg_pmu_pcie_0p9: ldo8 {
+				regulator-name = "vreg_pmu_pcie_0p9";
+			};
+
+			vreg_pmu_pcie_1p8: ldo9 {
+				regulator-name = "vreg_pmu_pcie_1p8";
+			};
+		};
+	};
 };
 
 &apps_rsc {
@@ -757,6 +814,21 @@ &pcie0_phy {
 &pcie_port0 {
 	wake-gpios = <&tlmm 104 GPIO_ACTIVE_LOW>;
 	reset-gpios = <&tlmm 102 GPIO_ACTIVE_LOW>;
+
+	wifi@0 {
+		compatible = "pci17cb,1107";
+		reg = <0x10000 0x0 0x0 0x0 0x0>;
+
+		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
+		vddaon-supply = <&vreg_pmu_aon_0p59>;
+		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
+		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
+		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
+		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
+		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
+		vddpcie0p9-supply = <&vreg_pmu_pcie_0p9>;
+		vddpcie1p8-supply = <&vreg_pmu_pcie_1p8>;
+	};
 };
 
 &pcie1 {
@@ -808,6 +880,15 @@ sd_card_eldo_en: sd-card-eldo-en-state {
 		output-low;
 		power-source = <0>;
 	};
+
+	wlan_en: wlan-en-state {
+		pins = "gpio7";
+		function = "normal";
+		input-disable;
+		output-enable;
+		bias-disable;
+		power-source = <1>;
+	};
 };
 
 &pmh0110_i_e0_gpios {
@@ -906,6 +987,12 @@ &tlmm {
 			       <119 2>,	/* SoCCP */
 			       <144 2>,	/* CXM UART */
 			       <211 1>; /* NFC Secure IO */
+
+	sw_ctrl_default: sw-ctrl-default-state {
+		pins = "gpio18";
+		function = "gpio";
+		bias-pull-down;
+	};
 };
 
 &uart7 {

-- 
2.34.1

