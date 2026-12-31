Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710761;
	b=Gh4wzPTBsQG4m4AJemQ9Tz9NqmzGI/nTbWo+nSpcZZPRYi06FT8C7maQwKSHEjiBeGdP
	 cGdPmRKnA0LfxHymGnr4Of1An43h0c9P4PV2YoHJlL2zmgeMfanfKcR/CuIhc6fjF+Tgv
	 OjxIEKWJe1konAbUfzRQotEDJz7P7Of/JQJ5lJ+BxIsA6AWDO2C4ZJMC7ouETbQWkI7eZ
	 /74VftcNIfzULIbWcimgF3NcnJBLYcsSWK+tQ63ZRiYA7KEbAFo4YnHCt1OBJFf7qiPY3
	 ypzh9iNjiNbRkLW5x8m6M5yIX6OTIGq6st3iELyi6ZEtviwjvENqma8M1rVh9F1/jEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fTq9WGgf47GW0PVhrNGyQlmgT/Vzpz+frQ/1cDe5OSA=;
	b=ol1W+UOi8L9OabEAZx1r5+qt9cHp/KYMEyazeMqdQ9ndm9ZS3UJNIrMw3m6EIpSxC4oR
	 GEXl+WT73isaMGpEL9TqtTHp6e5nBEKhzW70k2S+tu7PL9v+/zgNgVsC0qD9LfWUHOMwx
	 yKLqXuasI3IH2nehg4GUa3qLVl4wNBEcBXgTi1A86SbMr3BuQDF0dSfvJz/2bK9Udc/kS
	 ohn1ryRQMJW6J4Ytano3k17czzrDNNpOQIH0jmiK97nmndlCJUM35PmDFze3vPoP2shWe
	 omThcbSUbwea356aSEc7pgVQ9zrAeHd9j73WSkTcwps6N18aaWXiF7MdehUY2328bJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jwsXDk4H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VGXC/oZC";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EDD606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19EDD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jwsXDk4H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VGXC/oZC
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VVEY1357980
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fTq9WGgf47GW0PVhrNGyQlmgT/Vzpz+frQ/1cDe5OSA=; b=jwsXDk4HYudr5rpQ
	o/3iNasJaPM11ed+YKojAZGjcFOITmhdfwr+O85EzPJZWwmdwfhrPloctuLmwYL+
	aAluRYqHBLiCfpknlENp1S0IMKemC7U5X2LCoMrGTRgwAOTaAan3AKVEAb2rr+PB
	OcACpESGCKxJUN9my2eACE5l34xqlwDlgmjgfD4teqG6UilyDkRfbaOJaE8Njtac
	20aJqEcDyer8tDnt7mT2FVezu3OtGYw5Go9u5/2FfV3JNRK13ubEyyiYKNDpcQ8K
	p+5jS1b0GlUTjUfh7y1y0q31GgoBMOF91XzhFGejLH7BzwExPe8EDFeTzVB2Jbx6
	qF22dw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5kjbf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:39 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f229e13935so7848235b3a.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 01:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798710759; x=1799315559; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fTq9WGgf47GW0PVhrNGyQlmgT/Vzpz+frQ/1cDe5OSA=;
        b=VGXC/oZCYvNkZSfJOFoFzXNfcM3XxQABKolgc75sygLKgZSZe9iIHRF6BhUEPunvV8
         voUhnjdFqp1soMT+ZZKJU5bC/fdequO0S5bxKHYugQMxiCOy0vf84D5FhXtHwQNTnI1f
         yPDMu77R3NHIOGmYduHwoUZ/wlNI5w0c8YjEKfFoeWdbSmtSgjs4a59yc7c8fcJRqhwF
         8R9DGNWLZ7S6PoyCpcmI9d6TRR4anAaUXERRmITqv17RuTr2ENTlOK1Mopc5yqX1b+ju
         +2mZtjzBnCe5HDW1hRGSlv26BkvyYYqxYSNyOiuYKaX48rGJcs2ETwnLmPOYyRHU24FF
         y3Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710759; x=1799315559;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fTq9WGgf47GW0PVhrNGyQlmgT/Vzpz+frQ/1cDe5OSA=;
        b=P9yyB4yZg0Y8NZRKRDDz0IyeRoF6fKXtXiOirXamwC2nBzmhC+Phk2J4k8f90dQgp7
         uuuLzUkUPClTOgJ4G9HMh17I/ryG8TFZaoGd0pnFI4+1m0o7M/vdMyqwsJnax/EPGZGj
         coRFnDJlhuCMcEqckEtenAOFlHWpG/wAGSN8+Q1oT0mwsNgwXsZpg7zL0sp9L/Mm8X+k
         JZGR8XwCt7x31R78e8QmN+3sGrQ3YZH/1iTEJModC22WL3HWjooflWlrAl+SiLXXM/em
         ZFWvtMM4Vi0z/ED4TV1j1JqNdwfSiovBIxeF2GeoqL+4pJblQSXN99UvTI5a0e1G+HUf
         FeAg==
X-Forwarded-Encrypted: i=1; AL+hErFYsWDCzdzs8kPEtKjYlsj0lZikcdo6scBEHq1eJpkW20pV6MZQeuEd2RCcJQKmCDnGGUVWTQtIqBhV@vger.kernel.org
X-Gm-Message-State: AB4q+uGrMr+4mXZHht8SzaVy5HhCRQ7GZ1KaYuijxVfmIjB6tSOKNzaQ
	AjIZ0eZP5X5i2G4nr67AU+AKCEPE9gnoS3wRmR3adPJWa2i276E/Mvusje5Cfa3i1pOlpNrAtQU
	j6fs7NxjoNTWV96KqsjO/d1GrPvQuvgxLxLrHwHFi5MI6tvaJmbwYaSnugVjOtJ9f
X-Gm-Gg: AZFdTZdvH04JvbwYe9TbvPfdWPLts0sC9hVVnic7vyRIUf9Claqqq8oG2B1LDC31G97
	PWaoAG0MLqAU0A1cd6wBFbDHJUAYRD4DDTNBFClAHkkYGwGnUr62wmWMiQJCv+7DPPpfrmfNtKg
	ejyckwTg5CIaAFnFa9+FAxyVRnBPRXv4Td2ObzMTbpjFM1EnUZJSjoWvAOABNNs550iXIR/WIce
	o6IDSwy0eJHodmkFGG4nRqJITpPrkeBpIwPjSSDK3YLKJm0Nq3lBwlnMy7AShT2YNa2hQqEsz6a
	IW9Sk2pR54vW7npj7xGPm0EMl1xihQ2b7cSVvodm/8CLMuJiqotilRrwO7BtorBg6mxLRXvJ0C4
	zxtE6l4nUqBvSJ5CeMmhDeKZriZdjTQ9zdGrHAGPU218VWk7ZVEPauagLo9FVT1mumyNrP+HYvE
	PyTik=
X-Received: by 2002:a17:903:98d:b0:2f7:1a51:56cf with SMTP id d9443c01a7336-2f7722ffedemr244847485ad.18.1798710758676;
        Thu, 31 Dec 2026 01:52:38 -0800 (PST)
X-Received: by 2002:a17:903:98d:b0:2f7:1a51:56cf with SMTP id d9443c01a7336-2f7722ffedemr244847345ad.18.1798710758166;
        Thu, 31 Dec 2026 01:52:38 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm239143735ad.72.2026.12.31.01.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:52:37 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:21:59 +0530
Subject: [PATCH 6/7] arm64: dts: qcom: hawi: Add ADC support for Hawi MTP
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
Message-Id: <20261231-gen4_adc_dt-v1-6-0e0a9903e8cd@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710727; l=10583;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=UCvijf2032ZWyWF3mpbnqxufdc4QZ7IFB7R6g2EwDl0=;
 b=0YmBzR/YMKedM5E0e0cN4yqIrdv+sXPEvRlvOlo1WvyS6DSp/+d2bH7C+Z2+nrLmEVRfbqx14
 /c64UrteQXsC4vKjPgJbqoevticrMJchgoXoJ8SwN2fuRNm8exOvw4o
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: nhO2sX7vmQFecnRyUMw_QSJRAXYs-mUf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX9/IVStO2ys6F
 qvzp+6VJiaXB696pxQk+EuCxj65iJXhxKWru5EvtxX3sEoqYrYtA/0Ig+LKgLG9v/WTsZ7j83Ql
 7nvMkZxjdr3YdkDxUTo6tfQQEjEAhAI=
X-Proofpoint-ORIG-GUID: nhO2sX7vmQFecnRyUMw_QSJRAXYs-mUf
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b3625e7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=_8QvAzxYWTrY_6KWUcoA:9 a=_D-Ok1JIo-s6azaB:21
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX3B5SzhUckY7S
 Zn+iOLFwqmMaxGGUL3jH5Mhmzj+rl60TkQZ1bYMIP4G5gAxpEgGVivJr/SIAT1BbT3aEqqb55J8
 4bGadMpphaJGszyoSweDPmGS7C/yJJETtg/cQ892XV1Q6y9qnKrjEA/GcFvkm7yIFvOwwPovy0Z
 Y3xjd8dms6+oSbrOnpugPSZIzCtelrhIc3fWLK4YCm0XZIMrpbxh0xuh8TY8pApHws2MnuUAJCr
 rWOCKjVB/L8QE1OAc5m5/JuQ0aAvVwUtywEnLrZ3JPQvgRrgZMdxWi25x0TZyF2hhofeoSAG2TC
 n91w2Xuodvd2kkxg8qbpjycEH9cAyNhrFs917/+0wECR+ivpjbSXKBkYDGotuk5wzcMe6nK70jP
 oGHXp7kDKt985DvCuBehi/ZI1MFE0Q8FeljbPCerzu5vlkQbcxvSK7TboebKQIijKQO9l5yPKQR
 rHXT/l8EFnyER30Mx7g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310039

Add ADC channel nodes under the PMK8850 ADC node for the other
PMICs on the Hawi MTP board with ADC peripherals. This includes
voltage reference, die temperature, VPH power, and thermistor
channels per PMIC.

Add thermal zones corresponding to the various thermistor channels
to enable temperature monitoring.

Also add io-channels and io-channel-names properties to the
temp_alarm nodes so that they can get temperature readings from the
newly added ADC die_temp channels.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 438 ++++++++++++++++++++++++++++++++++
 1 file changed, 438 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2c..1a159a10fec3 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -11,6 +11,7 @@
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
 #include "hawi.dtsi"
+#include "qcom-adc5-gen4.h"
 
 #include "pmd8028-kaanapali.dtsi"	/* SPMI1: SID-4 */
 #include "pmh0101.dtsi"			/* SPMI0: SID-1 */
@@ -142,6 +143,189 @@ sdcard_vdd_3p0: sdcard-vdd-3p0 {
 
 		vin-supply = <&vreg_bob1>;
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
+		qtm-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX2_GPIO_100K_PU(0, 1)>;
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
+
+		wls-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX4_GPIO_100K_PU(1, 7)>;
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
@@ -836,6 +1020,20 @@ led-1 {
 	};
 };
 
+&pmh0101_gpios {
+	qtm_therm_default: qtm-therm-default-state {
+		pins = "gpio2";
+		function = PMIC_GPIO_FUNC_NORMAL;
+		bias-high-impedance;
+	};
+
+	pa_therm2_default: pa-therm2-default-state {
+		pins = "gpio3";
+		function = PMIC_GPIO_FUNC_NORMAL;
+		bias-high-impedance;
+	};
+};
+
 &pmh0101_pwm {
 	status = "okay";
 
@@ -863,6 +1061,11 @@ led@3 {
 	};
 };
 
+&pmh0101_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 1)>;
+	io-channel-names = "thermal";
+};
+
 &pmh0104_c_e0_gpios {
 	sd_card_eldo_en: sd-card-eldo-en-state {
 		pins = "gpio5";
@@ -874,11 +1077,246 @@ sd_card_eldo_en: sd-card-eldo-en-state {
 	};
 };
 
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
 &pmih0108_e1_eusb2_repeater {
 	vdd18-supply = <&vreg_l15b_1p8>;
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
+	pinctrl-0 = <&pa_therm2_default>, <&qtm_therm_default>, <&xoagg_therm_default>;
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
+	channel@14b {
+		reg = <ADC5_GEN4_AMUX2_GPIO_100K_PU(0, 1)>;
+		label = "pmh0101_qtm_therm";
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
+
+	channel@274d {
+		reg = <ADC5_GEN4_AMUX4_GPIO_100K_PU(1, 7)>;
+		label = "pmih0108_wls_therm";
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

