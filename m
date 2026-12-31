Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710743;
	b=guUfHReKDiLoGCzpP/b4PskgUXuEWCJBCpwHqAhrB9o7w1yQx5F+inP5f8m6OqMY4Plk
	 OoYLNnhI6SEelb5yX66Hca9TxyKbErudrbPnGNqkgHK9pAkzqFFIhCIH/QPTxx5lC1V/v
	 ezElPBartS1FvyAfWiQ/ABJVKpbwlsg+NdgrSOtIFRPcmbUvmFN5MTxjjw0nZzN7Ryc0A
	 91N5hEHuBehpgOPrIYSKa7a1vww+wzcX1K2c0ofNIDIGIMHOUD+BtQ7uADNwScLQ+fDqQ
	 +2EE+SrvX0yg7BphH+bBmeL/89fw3e+Hej7mhQIURHzoWR6feh1sBr/EZSWCJESWPyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=M/q4R/g7w/GVO7d6nh+tNTj1Tn2uxTtt8FM391OUJcM=;
	b=cWnQQOSsysBEieJaGV1xiyfO0ZJaDdeCRd6BOJvRFcM4NHW8CmBw0w5RNWKJ1M76jTUe
	 g4d6bcnLdfUmVqQIxSqoJB7aLBSy51+uqezHCnIMB1w/7nd5SnEG9Dv9GwZM5eVoVSnmL
	 vp/menxNNFhGBwuPTM+VOZEm8P2P+JQnPUACZf0TP5M1Ku5Yy847t8HX6gXHyW4mPcm5l
	 r/W0qPgXtrhxkopSlF4SUvd6oIsUp1R3VSYxh3t9o/VMrO+8fPC/2T5giJQJjXKab0tsB
	 I8a4Wd7eDogult/ZaAA+fzZ3UFNSP71TzkF/4tsd4sIIW3vTPlt4XrcBqGZRcyNWxJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TaQaXei3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0vCnadG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068DA606A697
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 068DA606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TaQaXei3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0vCnadG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VFjF777061
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M/q4R/g7w/GVO7d6nh+tNTj1Tn2uxTtt8FM391OUJcM=; b=TaQaXei3VVo6sUUI
	qVS75xZKPXBbOWrKVLG6FIXlnTMDFseskCx7T92Y+js7841Xlja47GR94uaLIApA
	6/ppVrnq/Zq1pVxWC3226pl8L0y9ZPyQCCvKRsA1qpCo27n20Q7r+Qfvn5iiS6BO
	3kZjrxBVJtYdlquG2dJnfUMrMvk3UfqqDfNho/1LGQDREveSTARGFWxzveiJ2C6A
	wYMeKmseweGPYV0uBq2qXVLuTjhG7Yw00t1ocEQ6VFtg/ez7xpnFy3w1z88gbLXe
	qGGiv+W5ZCcSdPPaaKk8F/InvKr2o1TVTDzHAt3yoKHJd47FTDTYR5bGJ62WKyrE
	LhKZ0A==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa44dkk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:21 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so5885147a12.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 01:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798710741; x=1799315541; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M/q4R/g7w/GVO7d6nh+tNTj1Tn2uxTtt8FM391OUJcM=;
        b=i0vCnadGs6CQ4TLchrwsaT6/dBAGWrAQXg4Bu2QznWbAAfQpWyUBlF9i1pBbyAkKfn
         QuUPEl/lWuRmZAgs086cNRImgD4uwIhq9BfUpJEWMFY0O0Bl7gniUkoukb88eKenf9f+
         XBXWuUlNpJhz0SHQw7dLW5LhySKgiyCzz/WjRCl4zQGgR8283YhhuuPoEDJr+5KjV7v/
         llF3i4kBHWQQfi4cYuJqjgE0BlIJW2MPoF4coc2HEF+C0RuWe5zHYilmiqbg4pHjnnfD
         IY3N5PPMJtlEFDSFDPTI3zBPUIftVP9RFjONS9IWNBGVqEga7Sv6N5XqqNYlI+Q/gVGQ
         lh6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710741; x=1799315541;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/q4R/g7w/GVO7d6nh+tNTj1Tn2uxTtt8FM391OUJcM=;
        b=D4NUNmPvY8wPErzx49Vd2/4epJP8EgufMUBbmVVUSOSN3rHbaAXK12JoFOz/HZr3e1
         GorXEgBpCQpbIW0FoX0iQqqI8f5MI4CnezeDaY6fZZOva9biv7wUQCW5FArAEEb1VPtl
         +JAfI5McFKGrh+mtslSdCI/ahq1ph7+BRMl+R/dkQM5Pr+OLouG7PUmsIHbtLDfVBwLt
         LFRzJKgwbJXhURGtIPWmk8Dd0cCJuNspnE1f7n6UoCDdWvUHWY6sKS2pcZTZh0fAcGdZ
         vR7TkWDzup3oCt/a/rPiThEy40O3CVr6xb9Vm3mXKf5XAVfHJE5+gTlkUAwQvh2mf8vr
         zvFg==
X-Forwarded-Encrypted: i=1; AL+hErHslsqeuTihbI9RDuM3qy04dmy9fjU5yHBSeQDTF8dlLS9K8wZCjo4RngepR1mgpthOAUoVOOXRYHnL@vger.kernel.org
X-Gm-Message-State: AB4q+uHDrE7yniZKHh1AYswPTughwMjKlSV0KoLKetXNsucuF91bI3f+
	xLGvaB8zBrtRf7qIK/9tdZDvWKnwbfglJlV9rvKKrg9X7NCx0BugM+kuCZzovSDaKHZ8uh2QktT
	zrU3/Mb2ONHIWJ3VxS54+92HEubHf9ufWAqPcAlVF9Aga+ehCdJNWIeQFbKJQvM5a
X-Gm-Gg: AZFdTZdkRgsMhKpqVQ/R9noDMdKuNqC1PYpJWUgXnXwJCf74oLqkGkYptvcy+kDoFY3
	mIh/ROFGpcP+7i2t/mLI8W+1YdQNt5oPZWtaW9QvhY3wLI0gcpnAR406q/Tu4ofqRwFOwIY0SuO
	GegC69oXgfQ5CdSnL/SPHd3cZJCO7I9BwKfPpN06+SO5T+vffD8yTNKKLroEyfyxHTAVAvGGvZH
	aZwpY7JprjfBT5i07dorb3MjBRme6o/tj46zof0UeZCQ92Q+98Frg8T5lSxWgSCCSwpmQlR15iu
	ETP8iQYumW/fKc78xxsktrQ29MenHcsAA3VFYMNKSUXWMyFJ38DN3ol6x1mcZRncGqGaF/Ypyrx
	XO0wcGA4rVMat765jNZqndtmun4dL/E3H2tJaB0mpIaJ3lz1RnKeN/RYWiyrIv9YgXaQOcB/483
	IaGYM=
X-Received: by 2002:a17:902:cec8:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f771d481d2mr232590775ad.8.1798710740886;
        Thu, 31 Dec 2026 01:52:20 -0800 (PST)
X-Received: by 2002:a17:902:cec8:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f771d481d2mr232590515ad.8.1798710740362;
        Thu, 31 Dec 2026 01:52:20 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm239143735ad.72.2026.12.31.01.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:52:20 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:21:55 +0530
Subject: [PATCH 2/7] arm64: dts: qcom: pmk8850: Add ADC5 Gen4 peripheral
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
Message-Id: <20261231-gen4_adc_dt-v1-2-0e0a9903e8cd@oss.qualcomm.com>
References: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
In-Reply-To: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710727; l=1939;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=7tft9ma1sRjegy3goZ4vweo6VcQ8IUfXMO+74yPU34s=;
 b=pIgk+IWfemjZde5LnvDvTSLiGr7pZ9ENd7BH4tMLxKQsYAIM+bxllop6q3bTQ43o6yI0nNZK+
 VHtglPGJuZxDSng4U6Kv4f+Be7rBkPr8N9NVGDjnsWNEjuBcKIkCtiO
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfXymuVJwrv9tk0
 vD6aRFjuyN9X/+IlRpDlPtQ10cCeEhCJdK6NCGcAgs1odlG1Yrm85t3/IYzGpro1Is8kK3oSZ/9
 Z9DP1uReXTLYyNg8NYndPWPY4Rs2IWAZVzf2b5PuiCVedXubwRWEJYrFKoj+WuuGN1HAVtGPXu/
 c9ZfMmvZcDC/UY9HQX7lrxeN+gF1UPe717XZ3MUqEU3NfuvxSkDVS7nndDMvEzTNujKdfIX/VsZ
 tOTkZNYgovrlTsK9G93G1wpRW7zHata9BqdeWBi2SssNJlZL8tM6wTPxUUk5YLzpXywhdJsimGj
 FqaP87reCxoqmUxLr0AljsaStf2fmFX4Ld9wlblkQeH8JEWqKLA8s6utH99l6OrdTwJaeTPOJZu
 YueZNSjQtpSzs+yf1xnyuFruI44cIP7DdkpJ0coq9XpfKFy78sz75vSbNpayJ+wd2h4HQX/aZDw
 QDZIgjHkq7PmBqDRxdw==
X-Proofpoint-ORIG-GUID: gFQtcTp-hHn00CmXy7BhS_LHfiXAOl40
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b3625d6 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Xmzn2woAYKT16mU1vCYA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX7L2AdaKw/91C
 kEypuO7ujAk7i9DD+wpT8+mj0pFCGSJxrIq4Tm0PLGws3iWhepthqPZIdKAia9LBij0jIpBInlY
 MFVz2xtuBelRTGcMqrUfYP9nUnifgtQ=
X-Proofpoint-GUID: gFQtcTp-hHn00CmXy7BhS_LHfiXAOl40
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310039

PMK8850 has an ADC5 Gen4 peripheral that acts as the master ADC for
the platform, communicating with ADC peripherals on other PMICs on the
system. Add the ADC peripheral node with four common channel nodes under it.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/pmk8850.dtsi | 36 +++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8850.dtsi b/arch/arm64/boot/dts/qcom/pmk8850.dtsi
index c7ba72fd48bc..8e605c6028fd 100644
--- a/arch/arm64/boot/dts/qcom/pmk8850.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8850.dtsi
@@ -7,6 +7,7 @@
 #include <dt-bindings/input/linux-event-codes.h>
 #include <dt-bindings/interrupt-controller/irq.h>
 #include <dt-bindings/spmi/spmi.h>
+#include "qcom-adc5-gen4.h"
 
 &spmi_bus0 {
 	pmic@0 {
@@ -45,6 +46,41 @@ pmk8850_gpios: gpio@b800 {
 			#interrupt-cells = <2>;
 		};
 
+		pmk8850_vadc: adc@9000 {
+			compatible = "qcom,spmi-adc5-gen4";
+			reg = <0x9000>,
+			      <0x9100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			interrupts = <0x0 0x90 0x1 IRQ_TYPE_EDGE_RISING>,
+				     <0x0 0x91 0x1 IRQ_TYPE_EDGE_RISING>;
+			#thermal-sensor-cells = <1>;
+			#io-channel-cells = <1>;
+
+			channel@0 {
+				reg = <ADC5_GEN4_OFFSET_REF(0, 0)>;
+				label = "pmk8850_offset_ref";
+			};
+
+			channel@1 {
+				reg = <ADC5_GEN4_1P25VREF(0, 0)>;
+				label = "pmk8850_vref_1p25";
+			};
+
+			channel@3 {
+				reg = <ADC5_GEN4_DIE_TEMP(0, 0)>;
+				label = "pmk8850_die_temp";
+			};
+
+			channel@44 {
+				reg = <ADC5_GEN4_AMUX1_THM_100K_PU(0, 0)>;
+				label = "pmk8850_xo_therm";
+				qcom,ratiometric;
+				qcom,hw-settle-time = <200>;
+				qcom,adc-tm;
+			};
+		};
+
 		pmk8850_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>,

-- 
2.43.0

