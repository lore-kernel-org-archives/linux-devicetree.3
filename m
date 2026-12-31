Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710766;
	b=Y48NXhzR2ekkkR/7Z/tL9Wvdnv0jE7yUD12nOcdRn0Sl9lcw49mDl0L46+165uCi+ReC
	 ZJ/It6J4Dew5YSyLHLogHLfnMP0Ppwk6rBnZ3OULhNDZDBfGkqByQCK4cvHyNaJCQp6Wt
	 36YAnZxZREZ8S81CePt6EUOEM0gfe8Zoo0jDQrgT02kvobrSYDjaC+0vlk6J6h+sg8bYu
	 RA6fm851MOfXWUZjIyVPuQxFI9LsHlX/00L3ysrbgfPwpzQ0hy3kt9jbc8tjSAtz1zMpS
	 eKGnt3F9xKr4dSlGblin9J8Jt33i9gy3mYE/eRPJgUEa1uN8IOH78nxkFCxhGLgHjWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p6bhuv0JYW2VR5BYxqsATEPncpN3l4L1rdq73rIgUds=;
	b=dlJvjlXaW3QcZpu2o8YDpOVi3YtknYljK8fi8UJFa/RmXOUP21WyTTXaKobKGXW0piTG
	 73fdl4DSNcX9sYUJsIASfmWILTEAL80K03fZJOzVeqSMO8+qVlB2VhNreFk7C8l2XsI+5
	 pC5IjzV/ACaaBAI6fhemaXgXdC256rr26jJBjh52uDWwA20s53IcgEm04LehMyqbDslJp
	 nqP6HiEfeZOI52MZgFSKf5VVjgmG5s63ZqODXge30hpLNqUl7DQbRSgI2IwMM5e/fLsr6
	 P4DaHQvHsCkcjncoBI965l24rVW1hO+0L7HbxWDB7Acpmg90m+J4bcrT7WSez35O7eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XNU1G1M5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JrLrNBKO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172C8606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XNU1G1M5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JrLrNBKO
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9WNrf1588173
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p6bhuv0JYW2VR5BYxqsATEPncpN3l4L1rdq73rIgUds=; b=XNU1G1M5SH+EoPxV
	iXaI3BhsEPfuQeWVSGwG4+Ct/K7EnRbam0vHoTyqfkQZmMuhHS/XCaq0AkGCZ1oC
	ODF6Qawy8HBzS54xgyhHwX5ApbMKi+IIu3BxPJgWnbIm8bcT74bMQ/2/8r5vKxDM
	4vARxXJMXc/T5zoKGaKzYnLFHymVFzm3q8p3NKZ4Wpuavo9EatXxADYR2hIhEiHy
	+g5k8pxXDSKpzo4duqIFzX7dlDHs9IAutIAJe4YMJalxG12PMZ/UsChbzfPDBk9g
	3+Jy11FXymIZ/ZRNBMwf/SVVv67nCiAW+djZrzIneimZ/sKnTJ5uynioxJYu6VCP
	voHG8g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m3agj2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:44 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7a4f1caddso42343315ad.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 01:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798710763; x=1799315563; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6bhuv0JYW2VR5BYxqsATEPncpN3l4L1rdq73rIgUds=;
        b=JrLrNBKOCROXyUbKdOHENil7eV27Cfn4LrSapeml9FcOt7A9bOxhxWrWQRNfezcUj+
         l9EYIIAFiElHqgEI/8K71Lt9kklMYTFr4unzUNkkbQmjSK5qhBuI+HKtEizx3JantNCg
         CUWddSl7PdrkmYYC5blBJivQIJrbHTGFQP1D06toQYtH3BoOx8UyJlscT/+BWggAOorE
         /TSuimZ9XyaSP0hz0KUZ087Mpra+ofXMUw5KKQxURaogmo4xjKjk7+e2VL+sfBxBCNOo
         CYwvcUHgrE8Alkic4v4hDfYFFR7Aslyb3SWPdStRAQujSl7qMmAEYQYtF7Lry2qhBZUC
         qabg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710763; x=1799315563;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p6bhuv0JYW2VR5BYxqsATEPncpN3l4L1rdq73rIgUds=;
        b=SJR3V7xN64dfc5A7t1tHmwvevShm2+dUKmn1IrxyGzoAGzADd+LpbtTzcRe19XyIXD
         HrYp15OYg4l0sX6tyoqqJ5PGcymUNZDpb8IvUpdbfIfQHh7BHjJo/xJfhoBMikt7aiy0
         +RwccjP2l2sx1WN0v9cRAiL/v1JQMPTx3D94+cK4QtPB7U5klSLM970ONjyQZBsOUSdw
         Ncvq8YZafqBzFhPvIyHFcYYKaIwH4UuapUE6uCIuYWqVtOxKY/Eqs4ouBBwRwCqr4exQ
         TNyF8EQ7cjedW78oALZWIZj7+YM6pUl2a+A0k+t98+2qZ+knMa84gOR8SJv5br5zkQOZ
         dABg==
X-Forwarded-Encrypted: i=1; AL+hErEnPzyBiDE1piZE1veWIIP/NztOqnzJoA/ROcxroziNe/GPYXAF05WqFodvZcYSK2TW7CywMqwDvAkV@vger.kernel.org
X-Gm-Message-State: AB4q+uETz+jigZ4qI6goNHtMHAY6kgfxLS4vsxXworVJkOR8+sgpUmUB
	UqIfHGE+VtceP1CEMTazeRwpvOJcP4LHJN5+iJahFKTpBA5oyF0g8W2J2Y/6/5QuMzj7DCGuDBI
	K6wrtszLTl912GwLN8r1/jtdoKh7ISDghfurJoZXLLzhBZGwhRJ94YvO+GW0ND7Pk
X-Gm-Gg: AZFdTZeEKDybuwM4QRbGtVQNCI4Z3945nZ9zZzQjKeF0yeC95PYDlzbhe++ee6NqIDG
	RTYnpiPQ35KZ7lOatzX25iVqBU0fwiQ0xbW+MWlY3VHnn74NAYo4iAZlDJYgi2ycG6CKSBtApPG
	oALpHwp13hu97z0pLJM8vr+GKf28mf7xKYGDY3re4Ex/q5Y+J5iGeUW/imwHwPPIJ+Zv0hq4lOU
	nFavoTuaK6UOLtsy9S5H7PfGXYDwN+VRgwTxLlNzpS1Yy29lE0/QWwhhU5VD/RtEAYwdsrOf0FY
	MKCzoVJL8OGROlSd+FXCGWPWfBDsJA4Re8J12yUb25FWVcjfq4RFtonrHiMgj/rkkdBYwIW/gxR
	zyFNVaF2F+OUr+Up8jcXpb1U5ck6ljk9NfOpdZ0oD0FT/1CULU0zl4u4WgGpIXRtci9BEjRzyQ2
	YF+Eo=
X-Received: by 2002:a17:902:f651:b0:2f5:3bfb:320 with SMTP id d9443c01a7336-2f772339366mr220228695ad.41.1798710763010;
        Thu, 31 Dec 2026 01:52:43 -0800 (PST)
X-Received: by 2002:a17:902:f651:b0:2f5:3bfb:320 with SMTP id d9443c01a7336-2f772339366mr220228545ad.41.1798710762492;
        Thu, 31 Dec 2026 01:52:42 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm239143735ad.72.2026.12.31.01.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:52:42 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:22:00 +0530
Subject: [PATCH 7/7] arm64: dts: qcom: maili: Add ADC support for Maili MTP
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
Message-Id: <20261231-gen4_adc_dt-v1-7-0e0a9903e8cd@oss.qualcomm.com>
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
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710727; l=9334;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=zTI6ocwzt22/AcvvOHcAzC7hvQWVSEyGSYt6LQWtUnM=;
 b=OL1l25QV+DTIu7CnK+EkvQvc0w1Yrv4MQ1j1i78msQ8k5nq4volWfG3mFESakgn2c+jI1Z/Sg
 iJq+yJgeVLMD7l2CqscRJOo5Yp4CGE1UqZLAKgEacFELpTOHwDd52xb
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b3625ec cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=JU3X2b-jPNRZk3YufKYA:9 a=fjEHtnW3dOWfTGwW:21
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX12I2vLu3wx6q
 F7OHodL/p+cYAY+6vVMp60MFQEmM0m83ltyw0z2In7fFLmeZz72dlfB4arpirWEo79ov1qOB1gp
 zZoIy+yHBwgkokFk49+8vekmKkmncPc=
X-Proofpoint-ORIG-GUID: CXa0i_ijQRI7Ln3_r_01aEDXK6qnfIa0
X-Proofpoint-GUID: CXa0i_ijQRI7Ln3_r_01aEDXK6qnfIa0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfXx9LsTKO1t/v6
 wrWHjyuqanG8OcrYLQ/0QmaqsNFg2pilkPURAPj3RVZgGv5c3fh90xnfAY+vQO6qXRCBbMPwYoU
 Z9DLDsl4cpFExPopxarCf1to/H67PzoQeR86YEFnmOYtPBZRCdeMEXhK089SGdeiSaFfqPXkiRC
 B2F809yDO8+XwJOlw+hTq2eQSYArx5wZbdm3+ijEkp3QxnJv8ti/+8sAWW5WuaD5K74Kk+TkJT8
 NA8OjRiMm0OEiDhnD15iUD04uXGINETy8vg7nMxJjK/clKw9ZNVvh1Wvg3iwXZc9+5Z6o5Ur0QS
 Xt3Eu5nOeu6wHbBQVspaRujY/wjOXBG5xYAFV7ceAfENOiaA5G253tZbD4H59fp8WgyS3bO7JSz
 7jujMHdtBTTIaWxoR2U8G11XUDOgOgbw5PqyWwlY9TnNBDy87q//svcCUdKCalNZsziov6P6bvN
 0UCYdSgGTnRvla3uquw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310039

Add ADC channel nodes under the PMK8850 ADC node for the other
PMICs on the Maili MTP board with ADC peripherals. This includes
voltage reference, die temperature, VPH power, and thermistor
channels per PMIC.

Add thermal zones corresponding to the various thermistor channels
to enable temperature monitoring.

Also add io-channels and io-channel-names properties to the
temp_alarm nodes so that they can get temperature readings from the
newly added ADC die_temp channels.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 380 +++++++++++++++++++++++++++++++++
 1 file changed, 380 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
index a5d6f4107290..8540e2166eab 100644
--- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
@@ -20,6 +20,7 @@
 #include "pmih0108-kaanapali.dtsi"	/* SPMI1: SID-7 */
 #include "pmk8850.dtsi"			/* SPMI0: SID-0 */
 #include "pmr735d-kaanapali.dtsi"	/* SPMI1: SID-A */
+#include "qcom-adc5-gen4.h"
 
 / {
 	model = "Qualcomm Technologies, Inc. Maili MTP";
@@ -204,6 +205,153 @@ vreg_pmu_pcie_1p8: ldo9 {
 			};
 		};
 	};
+
+	thermal-zones {
+
+		xo-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX1_THM_100K_PU(0, 0)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		xoagg-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX2_GPIO_100K_PU(0, 0)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		skin-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX1_THM_100K_PU(0, 1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		cam-flash-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX2_THM_100K_PU(0, 1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		wlan-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX3_THM_100K_PU(0, 1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		pa-1-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX4_THM_100K_PU(0, 1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		pa-2-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX6_THM_100K_PU(0, 1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		usb-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX4_THM_100K_PU(1, 7)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+	};
 };
 
 &apps_rsc {
@@ -876,6 +1024,14 @@ led-1 {
 	};
 };
 
+&pmh0101_gpios {
+	pa_therm2_default: pa-therm2-default-state {
+		pins = "gpio3";
+		function = PMIC_GPIO_FUNC_NORMAL;
+		bias-high-impedance;
+	};
+};
+
 &pmh0104_c_e0_gpios {
 	sd_card_eldo_en: sd-card-eldo-en-state {
 		pins = "gpio5";
@@ -915,6 +1071,36 @@ volume_up_n: volume-up-n-state {
 	};
 };
 
+&pmh0101_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 1)>;
+	io-channel-names = "thermal";
+};
+
+&pmh0110_d_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 3)>;
+	io-channel-names = "thermal";
+};
+
+&pmh0110_f_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 5)>;
+	io-channel-names = "thermal";
+};
+
+&pmh0110_g_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 6)>;
+	io-channel-names = "thermal";
+};
+
+&pmh0110_i_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 8)>;
+	io-channel-names = "thermal";
+};
+
+&pmih0108_e1_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(1, 7)>;
+	io-channel-names = "thermal";
+};
+
 &pmh0101_pwm {
 	status = "okay";
 
@@ -947,6 +1133,200 @@ &pmih0108_e1_eusb2_repeater {
 	vdd3-supply = <&vreg_l5b_3p1>;
 };
 
+&pmk8850_gpios {
+	xoagg_therm_default: xoagg-therm-default-state {
+		pins = "gpio7";
+		function = PMIC_GPIO_FUNC_NORMAL;
+		bias-high-impedance;
+	};
+};
+
+&pmk8850_vadc {
+	pinctrl-0 = <&pa_therm2_default>, <&xoagg_therm_default>;
+	pinctrl-names = "default";
+
+	channel@4b {
+		reg = <ADC5_GEN4_AMUX2_GPIO_100K_PU(0, 0)>;
+		label = "pmk8850_xoagg_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+
+	channel@100 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 1)>;
+		label = "pmh0101_offset_ref";
+	};
+
+	channel@101 {
+		reg = <ADC5_GEN4_1P25VREF(0, 1)>;
+		label = "pmh0101_vref_1p25";
+	};
+
+	channel@103 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 1)>;
+		label = "pmh0101_die_temp";
+	};
+
+	channel@18e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 1)>;
+		label = "pmh0101_vph_pwr";
+	};
+
+	channel@300 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 3)>;
+		label = "pmh0110_3_offset_ref";
+	};
+
+	channel@301 {
+		reg = <ADC5_GEN4_1P25VREF(0, 3)>;
+		label = "pmh0110_3_vref_1p25";
+	};
+
+	channel@303 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 3)>;
+		label = "pmh0110_3_die_temp";
+	};
+
+	channel@38e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 3)>;
+		label = "pmh0110_3_vph_pwr";
+	};
+
+	channel@500 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 5)>;
+		label = "pmh0110_5_offset_ref";
+	};
+
+	channel@501 {
+		reg = <ADC5_GEN4_1P25VREF(0, 5)>;
+		label = "pmh0110_5_vref_1p25";
+	};
+
+	channel@503 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 5)>;
+		label = "pmh0110_5_die_temp";
+	};
+
+	channel@58e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 5)>;
+		label = "pmh0110_5_vph_pwr";
+	};
+
+	channel@600 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 6)>;
+		label = "pmh0110_6_offset_ref";
+	};
+
+	channel@601 {
+		reg = <ADC5_GEN4_1P25VREF(0, 6)>;
+		label = "pmh0110_6_vref_1p25";
+	};
+
+	channel@603 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 6)>;
+		label = "pmh0110_6_die_temp";
+	};
+
+	channel@68e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 6)>;
+		label = "pmh0110_6_vph_pwr";
+	};
+
+	channel@800 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 8)>;
+		label = "pmh0110_8_offset_ref";
+	};
+
+	channel@801 {
+		reg = <ADC5_GEN4_1P25VREF(0, 8)>;
+		label = "pmh0110_8_vref_1p25";
+	};
+
+	channel@803 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 8)>;
+		label = "pmh0110_8_die_temp";
+	};
+
+	channel@88e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 8)>;
+		label = "pmh0110_8_vph_pwr";
+	};
+
+	channel@2700 {
+		reg = <ADC5_GEN4_OFFSET_REF(1, 7)>;
+		label = "pmih0108_e1_offset_ref";
+	};
+
+	channel@2701 {
+		reg = <ADC5_GEN4_1P25VREF(1, 7)>;
+		label = "pmih0108_e1_vref_1p25";
+	};
+
+	channel@2703 {
+		reg = <ADC5_GEN4_DIE_TEMP(1, 7)>;
+		label = "pmih0108_e1_die_temp";
+	};
+
+	channel@278e {
+		reg = <ADC5_GEN4_VPH_PWR(1, 7)>;
+		label = "pmih0108_e1_vph_pwr";
+	};
+
+	channel@278f {
+		reg = <ADC5_GEN4_VBAT_SNS_QBG(1, 7)>;
+		label = "pmih0108_e1_vbat_sns_qbg";
+	};
+
+	channel@144 {
+		reg = <ADC5_GEN4_AMUX1_THM_100K_PU(0, 1)>;
+		label = "pmh0101_skin_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+
+	channel@145 {
+		reg = <ADC5_GEN4_AMUX2_THM_100K_PU(0, 1)>;
+		label = "pmh0101_cam_flash_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+
+	channel@146 {
+		reg = <ADC5_GEN4_AMUX3_THM_100K_PU(0, 1)>;
+		label = "pmh0101_wlan_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+
+	channel@147 {
+		reg = <ADC5_GEN4_AMUX4_THM_100K_PU(0, 1)>;
+		label = "pmh0101_pa_1_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+
+	channel@149 {
+		reg = <ADC5_GEN4_AMUX6_THM_100K_PU(0, 1)>;
+		label = "pmh0101_pa_2_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+
+	channel@2747 {
+		reg = <ADC5_GEN4_AMUX4_THM_100K_PU(1, 7)>;
+		label = "pmih0108_usb_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+};
+
 &pon_resin {
 	linux,code = <KEY_VOLUMEDOWN>;
 

-- 
2.43.0

