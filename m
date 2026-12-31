Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710756;
	b=StoJQ7AweF86h3wQGbjMCnxj6CgqWwwu5GyjecV5/gjDVj8E9Hh4GaLvU+XG7AnlXTE9
	 k4WnKv1LYrtteZA4dmxbb92d+DJh+RZ1HtW07+QLzsBP+BvQU1QlsbVHgPf4cJh4q3jb/
	 kNvqq9egEpGnslGjcj0keUgzfDwzvqGYirxW28c/uKVjICNgqkaS8rlvtI5uAX2C+4bk9
	 aAdTogBelgTd1u/Fe5DbnbmvhLJBKX5hWnEgA8v6BFKhU3FNwxOldzFvcIfklydVrqVas
	 UxpHDK7wyKNL0UEMLo84dXCVMRs0mjAdcgjnTfgVJRcPjo2jCaWrq73rs4+r7W/DJ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r/DIpvibjbP4OWPMmRg3caSuFAFSEzjvizgTFTFbGLM=;
	b=wSKk8jZlT1IcNzkhyE6HZ3Dacfg4SHuTXldWmjB/r8A3wVOwi5jSVJHOMysBXzSXy5DD
	 ZZfp1bVFDMhcAjemOkPwQXa2FlsNq4OZJ5ClnfyjhX617fft7OoqIE+sdiLMhcJtqZ0Mh
	 /FwcniKB2OV5CPulV4dhYwigNxGFWl2phGV+4GttNAJXragfPLnDvMchi0a3qFHtZhpDc
	 huapLSSIWy3KGHWTG+GYDxqTo40b7QnC5a2iNGblz1sRdWexcL8ZuK4bNynJjhjjHxuBo
	 I6W4sroM/vShNeSh4EGR9e66/TLi5dGyn2G6JFGZkbVzM2n3d5k8yRd/fqn1e4gs7vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NuDAl8Io;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GaPHD+cV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FA3606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FA3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NuDAl8Io;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GaPHD+cV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9V7rc2608544
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r/DIpvibjbP4OWPMmRg3caSuFAFSEzjvizgTFTFbGLM=; b=NuDAl8Iod9mx/AxW
	z1bHoYiS6oCuJzp/rjvoTYz9zTNkcPQDs5VXMlkK52WTXuOunoJiSOpJQ0hcnGLT
	D+FOWdndosQ6Q+Efhcok2sFVEknoY0bccXLpd6OQjViddYvEewzPlhffIc1hk7T1
	VEx3ZaPg/LsXFEAefW4Ipwm8YydrRfPtG0OdZb/xtqOKB+VuqToyWTUMlQLj8cOA
	0JDkf7TQphORCMznV0tBg7r2yuyZxx9n0l684Yb5bOM4L7/srnUaYENZFJqNsVlD
	b10XJhAjWXDlzU1QSwpplL0TjBSM0xyLNMSfzKJNEF9nh0hZJEz77u+FSYxJlUv/
	3snjYQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqs414-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:34 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f82255c3ecso41205345ad.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 01:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798710754; x=1799315554; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/DIpvibjbP4OWPMmRg3caSuFAFSEzjvizgTFTFbGLM=;
        b=GaPHD+cV+gDnhUxnh664kclv2MWDnKq7tnfp7q8ZBYViBEWkI/J1b+rC/N3/dQfEqq
         LvCYIb13ZYPRg1x1exzsnt51iBUk2r/q9bYdAQhskvdbW3bR54SYHquCINpp6QRjtIq1
         6AGLUvPHX5bP6gmhEn7wV2vg60PyuHayB/aehdG2fyb5cWpcso/mKDC/RTToENMu2eYV
         mDxlzkTdUsH5H38T4hZxSnoKBiewzfKkG1lLOFQHPpG+/lDU/JHcvPopyn5fC9Yyh1Bc
         MauZzV8O7IisHHDCNlbAkWuvE0k9oYWjHAihePGfoVcDkPfNj/GapmZYmDTAW8wenRfE
         /3Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710754; x=1799315554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r/DIpvibjbP4OWPMmRg3caSuFAFSEzjvizgTFTFbGLM=;
        b=l1L00zyRfEFop25DvP02RNo+boh1VKuk5A3EqK+P91VXfkviNvYmEnOiD+eb+x3aOW
         Yhks5BZOFad3N16IKd2Ofi32vDbFSxCkLsIn4QCnWaKL9gznZ1rhjbbaUqueHWWSMEE8
         FMSYu3tu8dNvvt+K0Th81nxRXD8zK+NAF+aFC9/HU390Yo+UKvkURsoXh6/l/kX8628D
         XrXUzg1eJqJm9CdpZQqK9r4MU/7PL73NA+f8eiQ4XBYxwV3nQj9Me1+bGHNkv++FoZJn
         1HO70+h+bP3LMH3CqP77WtgBsNUME+7iK0piZa4jMuGlxGupETbV8XLKEuGykEf4v6Zn
         dXVQ==
X-Forwarded-Encrypted: i=1; AL+hErHRxWmBMRNrAQJ8enDk/ntUqRxX0Q1nxoZ888kUo/z06VfBoVcN1P6SfA/3mcDek55DcL0SB0WVwURt@vger.kernel.org
X-Gm-Message-State: AB4q+uGLIadYkbpzDDzeo41HRLjPqXTUlkfviIuUJCDDryzbdCHB2Mxi
	kNcPL8MMcJoFCj4SsghNUuAZiKbpbuxIduRcBJyAAXgKdD6Yr8sSEa+R958fe1Zc74s/QZtw4m5
	UyC1ULSAJBkDeszJj3uUK1M3ucjU2RU0k/nK//P9lhj7f2gTJr0Oec0A3B+DpEAFO
X-Gm-Gg: AZFdTZcLp+FojuHeUTAUux2U30SA3fIpKD4cT5ZGtMbHLFEoze8rq9d8RnGfI9Hceaw
	VMedPBhttqiv44vj512RIUCr0v5D9AFNLZWjmW9bo5aMIvjWxWN5MGodluiC0JqKevCch7HyOHL
	U2bqO4skR+yDCjtjxNDTmLjuh9cY1FYesCiOrrxedktHYA3k2rbTiB2iNWhVjf0ye2zxFuIpbnz
	9Abia1u1p3cGrqyRB07BwO31JEmnlyDavpymiNcNLOike9A31W4PW1t1gjNe1BdyhF3/P9gdsq0
	qDncZIzS/LyvJoGqae9P1TwLZJ0ns/k6q7pToR5Nrs1TZoY21ESGUDj0GhELRp5BGQXfsbZQImd
	XeiM2KIa/rvw/rJ1twKp7EEFd54DZ73OS5ReVitSg5Y/bYJRGVdj9pCDIqexrKm+KyQNtzSN+a+
	olFVU=
X-Received: by 2002:a17:902:db05:b0:2f5:96ef:d4c with SMTP id d9443c01a7336-2f77239dbeamr261642055ad.56.1798710754027;
        Thu, 31 Dec 2026 01:52:34 -0800 (PST)
X-Received: by 2002:a17:902:db05:b0:2f5:96ef:d4c with SMTP id d9443c01a7336-2f77239dbeamr261641765ad.56.1798710753447;
        Thu, 31 Dec 2026 01:52:33 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm239143735ad.72.2026.12.31.01.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:52:33 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:21:58 +0530
Subject: [PATCH 5/7] arm64: dts: qcom: kaanapali: Add ADC support for
 Kaanapali boards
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
Message-Id: <20261231-gen4_adc_dt-v1-5-0e0a9903e8cd@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710727; l=18244;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=8B2BNKymVvQVdtWC1HRTSge1MeMBMqTKP19nDa6gKJg=;
 b=CO87utBIALP9vZzFEYue2dcOGG4jK3EkCwAgaWP82QaECmFj0iV9J7DKfLKK0r7HduUye7kO3
 nEJaUuzMpJuBnQttU00NkMWd/v0bfbt5b18LjHMCSETf19DJnMj9IWe
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: WoHbHwhMpxw4BCbB0gQY7sqJhAEf3dfm
X-Proofpoint-ORIG-GUID: WoHbHwhMpxw4BCbB0gQY7sqJhAEf3dfm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX27BNGec2yYze
 yURWFCV7LqSUFxYAiJaY8ZwGM1dDWkNEzq9gThnNe8bX3dMYu2IAJit4ZFdyA7dNceBdB0D8kwu
 yiTQwoYLxhhLu2mMxgfCBqDNLYqtV7E=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b3625e2 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=-gt-0JG9nzK-5TbwpXkA:9 a=s1QPRix6-FcMunpE:21
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX/s4C9Y2UxtOl
 u4CGgXrzRG8vpKJH7secQ08Rxp/E+5gLn7e1Yg3GVoqXRM3IPa4L+CVBcNcDWCoaW+ou7QAZVFa
 NGImA9r145Y415swzcUc95PYpXRQ2CXNeIcYXyM7SaE0bmIbgaaoTBM0SejKiP4gbcVLWF/HvVw
 rpA4lFbXezZTyXhUpMBmzHEA6Wfd4yZ9gw50+MZGe5Hhlszgvrffs0E1zyHueoxEYiVHUET37R1
 puWhaOWLS+OHTXVLlE96NLvR0AJpggUM4PKmhXI5JepKCLiDzWVlQF0fAZDebKWFjCJlKFSs144
 642Wdt2wZ5ovbESXPG849klIgs0zfoVU9fnBuhuV3psr5J3X3v70tTsxGKBLXHRBAFT1cikxsCb
 YAYSz2tYs8mLRAYI+AryRw8ePnKalTSLDDOC15jkdH1uk/o1syyM7BPeGxavNB8dStJkoEGLbYq
 BRuaj0LB4xYKGazIU4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310039

Add the ADC channels under the PMK8850 ADC node for the
other PMICs on the board with ADC peripherals. This includes
voltage reference, die temperature and VPH power channels per
PMIC and channels for available system thermistors.

Add thermal zones corresponding to the thermistor channels
to enable temperature monitoring.

Also add io-channels and io-channel-names properties to the
temp_alarm nodes so that they can get temperature reading
from the newly added ADC die_temp channels.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali-mtp.dts | 372 +++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/kaanapali-qrd.dts | 372 +++++++++++++++++++++++++++++
 2 files changed, 744 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
index c70cd39bcb75..ce68f314db9f 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
@@ -8,8 +8,10 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/linux-event-codes.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "kaanapali.dtsi"
+#include "qcom-adc5-gen4.h"
 
 #include "pm8010-kaanapali.dtsi"     /* SPMI1: SID-12/13   */
 #include "pmd8028-kaanapali.dtsi"    /* SPMI1: SID-4       */
@@ -206,6 +208,152 @@ pmic_glink_sbu: endpoint {
 		};
 	};
 
+	thermal-zones {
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
+
 	wcd939x: audio-codec {
 		compatible = "qcom,wcd9395-codec", "qcom,wcd9390-codec";
 
@@ -1032,6 +1180,14 @@ led-1 {
 	};
 };
 
+&pmh0101_gpios {
+	pa_2_therm_gpio3: pa-2-therm-gpio3-state {
+		pins = "gpio3";
+		function = PMIC_GPIO_FUNC_NORMAL;
+		bias-high-impedance;
+	};
+};
+
 &pmh0101_pwm {
 	status = "okay";
 
@@ -1059,6 +1215,11 @@ led@3 {
 	};
 };
 
+&pmh0101_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 1)>;
+	io-channel-names = "thermal";
+};
+
 &pmh0104_j_e1_gpios {
 	bt_default: bt-default-state {
 		pins = "gpio5";
@@ -1089,6 +1250,11 @@ sde_mdp_vsync_p_1p8_active: sde-mdp-vsync-p-1p8-active-state {
 	};
 };
 
+&pmh0110_d_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 3)>;
+	io-channel-names = "thermal";
+};
+
 &pmh0110_f_e0_gpios {
 	sde_disp0_rst_1p2_active: sde-disp0-rst-1p2-active-state {
 		pins = "gpio9";
@@ -1107,6 +1273,212 @@ sde_disp0_rst_1p8_active: sde-disp0-rst-1p8-active-state {
 	};
 };
 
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
+&pmk8850_vadc {
+	pinctrl-0 = <&pa_2_therm_gpio3>;
+	pinctrl-names = "default";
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
+};
+
 &pon_resin {
 	linux,code = <KEY_VOLUMEDOWN>;
 
diff --git a/arch/arm64/boot/dts/qcom/kaanapali-qrd.dts b/arch/arm64/boot/dts/qcom/kaanapali-qrd.dts
index f6b02223f4df..46f51a60a1c6 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali-qrd.dts
+++ b/arch/arm64/boot/dts/qcom/kaanapali-qrd.dts
@@ -8,8 +8,10 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/linux-event-codes.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "kaanapali.dtsi"
+#include "qcom-adc5-gen4.h"
 
 #include "pm8010-kaanapali.dtsi"     /* SPMI1: SID-12/13   */
 #include "pmd8028-kaanapali.dtsi"    /* SPMI1: SID-4       */
@@ -81,6 +83,152 @@ key-volume-up {
 		};
 	};
 
+	thermal-zones {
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
+
 	pmic-glink {
 		compatible = "qcom,kaanapali-pmic-glink",
 			     "qcom,pmic-glink";
@@ -768,6 +916,14 @@ led-1 {
 	};
 };
 
+&pmh0101_gpios {
+	pa_2_therm_gpio3: pa-2-therm-gpio3-state {
+		pins = "gpio3";
+		function = PMIC_GPIO_FUNC_NORMAL;
+		bias-high-impedance;
+	};
+};
+
 &pmh0101_pwm {
 	status = "okay";
 
@@ -795,11 +951,227 @@ led@3 {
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
 &pmih0108_e1_eusb2_repeater {
 	vdd18-supply = <&vreg_l15b_1p8>;
 	vdd3-supply = <&vreg_l5b_3p1>;
 };
 
+&pmih0108_e1_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(1, 7)>;
+	io-channel-names = "thermal";
+};
+
+&pmk8850_vadc {
+	pinctrl-0 = <&pa_2_therm_gpio3>;
+	pinctrl-names = "default";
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
+};
+
 &pon_resin {
 	linux,code = <KEY_VOLUMEDOWN>;
 

-- 
2.43.0

