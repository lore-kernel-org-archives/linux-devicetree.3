Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083156;
	b=AExExDN7im3BZr1vkTsa/SKiZRVnTylQNUQIR9cJRUCDBP9K0UnN7KZTRTeRmyEJRLnE
	 bdwSGVG6uaDDTVfflb1bw5BbYv39aeLcxcwfdNN4+c6lMF8b+fi36aMv9nfzkrQbdkH3v
	 xSYTOzzzJJd1Zygx019gNjeHuNkYNsaDTK02WXGflJenUuWrCTATQmw0w//GJSW88ljQG
	 7xlFupk/vq7XXgpVwZpQgLx5Cwq4KGbiFpHv3tVcW5NPP4CHVo3gphDzSt3Rx/89biqo7
	 AK+j356MGhdduySJRShfxbVj9m2fh/3f8aIsEoxmOe2U71OqnChKxlC+wrS1ffXUXsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=57wxhqlyL2goL/7QsRptvsBBSuPEJemFKsF4JletG5o=;
	b=Fh5FPwXPLjhSLTMAJQiHvRJEkJP5Uk7UMEbxcNao3kmO6SgcYYY/0hR/gAReYg7H5uo5
	 bunZgB4fAOadKrv7H1uulz6/jmX/N7XuKTMl8uHwQyaBUIhsPhFZMwBeDPOLPTLqL7Jsj
	 huZYDL5xyhtn/bGSlO71jAkJyt19I2PWwlMkFzLo/Btu71zmpvFl6DifNZS9cbFgCf+ui
	 7sYbvTEiLkb7cZQr3Sc/YfYID6w9O9eBrEnldE17+hrIP8rNWH4xi95WH3O4uNyRmcSm5
	 MT31CnUJ+wdSI8Srn0oo+362vctqL6SM85Evlxgeo6KKLJd6FAmlkNguNGWPQ7Y1rkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UGO/EXga";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ERXVt+hc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE7F606A336
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE7F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UGO/EXga;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ERXVt+hc
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1aHUT3153307
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:32:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	57wxhqlyL2goL/7QsRptvsBBSuPEJemFKsF4JletG5o=; b=UGO/EXgalnZzsHQw
	XEP2saZ2p2L/lVauhQzvlYU2SE9Ob2k88WE/3GTlx1jqSMh+eCKgkwrKiqP6zRkp
	qnAYcM3u0PznIGqDX2VTDKiw/YsH4EQ+i8vExtR0I0dI/1nnyfR9rtGboLN4Nw/y
	gy0kmxXleY4rWkncDd0K/HZ4m/LXdA4KcQ6EWCH2umuwTFZI6BVZUlNcTUhrxkAa
	jQ3l4lU1AYLVcZtrf1VhNs1/G/AdieIcTR1Gc1b+MkJMzmxB7al1eWjm1G0+kxTX
	KAm6CjXHWhurrGmOfbaQrCiFAE1g01vCdKXh8eJJZ5kljbwkH6IKQMtYWjzAfduO
	xGFu+A==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcek2th-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:32:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9528b562a8eso87377985a.3
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 19:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798083154; x=1798687954; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=57wxhqlyL2goL/7QsRptvsBBSuPEJemFKsF4JletG5o=;
        b=ERXVt+hcfAM6O1DL7RvdK0cUs9lvVGzAsCYSHFNML31EEj3+Etk+wXaK0tGUYixtnY
         OCPIzSVJ6dfwcqzf57jN6IW5d+5agsYmZf5yQ2QZbhsZazXL8dqpAnZDoFt6QUDhrISM
         h4xU8D612/oEuSN6lRR9JX53gIh/GsIRWmkQKbu2FvtD5cPkdNvQ5LciYjo0ngZ1gDoF
         flPwc8QltZxrufdJ8xDJEdSIiqOQe1zt4aA6IiPL67zS/8mS/w6UtJ/IA0kVlTOyB2D7
         XiwMlQRzLe9PGK3uliOhNHKEDaHlNB0XhcosBevcrO9sCXmTLho0sn9c19WqttLxkwAl
         GlQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083154; x=1798687954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=57wxhqlyL2goL/7QsRptvsBBSuPEJemFKsF4JletG5o=;
        b=xNvD0YSP6NEtZYO9j7FP3qTOsSKxN8A8D/couioP8m8rAApKO5IZpM1BIElD+zz0zE
         n5Fta/dJ/RU1ImXLTrFSqINDNHv469zJdkAhVK7IP2dxgl2A7XAKMJHaTX5IW9lXC9Hh
         p5E5v8s413B7P+VUBH5sM4vWPTYBaiZAu9TZQoWmjtlnulJQFL3PgUXxVU4qcL97R0GO
         jM/SRo/LQqg5LS3zjo6JgSKwEkMwbJyxqSW26oTvnqgX+5Ih1bYpZdC+G5zVGpy9bX2Y
         537KIEkVrV7uNu9SgKv8h6pYLhc+8zqimz7iYE4OQ4qXtlir7+LQmK6FOBiBCzQLxAtD
         VfZA==
X-Forwarded-Encrypted: i=1; AL+hErEekY83Q/ag+UD+QiJ+VftRwfMFeGcRstDsDg0YiDp9oNPaOvW9iRFWVOJrzm8K1I/faOqfKa05Rcj4@vger.kernel.org
X-Gm-Message-State: AB4q+uFWYIUCRWAOjltou+jS//ngCzK5Q30ayGoOTrsBIxGn7JD0kTvQ
	sTPsb6GLozfjdQDmfLypztB2MJKYje8GhkovEHn6rQrSPzV66xzu9Ddb6mCQsGv9Oi2liCDJqbW
	lwF2ytriAhEgJva0IkJLyqHAmBJzlYCPNMMQcpcxpwaEgbODlmsUwB/5xsFs+mOOR
X-Gm-Gg: AZFdTZczgUZXI86AKBg5Yx4zG0UbNSKWHXUvSLTKtCmpf9fsc8hQIcmDnoYpEMfemwn
	6ROqaAeU2fMOkzW1i/CFas2n9/yWuesW/nMD12QvEU10jwWF+i2k3bzm/aLVbrKqKEuBjNmCbVg
	iQGRHy/hP3qeU1dcUOUpksrs0ogYvgJ1KInw8D8UoBNscH/WqdRARpFQ/ncnFoG4qV+OAWwJFpj
	6tqrhj16Og/9Frf43VvgKBgOgubnFC+83jMFtIVhTYSHDE4u+s6cJmiJCHbhXX/YMhvKIVZNPfy
	qhritoiSSJr0P8MximLc6hmSmMVdyVzVCaNKrLxh7ma3rreB0m9N1gFxonLp4vhT3bdD96xifhT
	3MzaIyjHGTa8vTSER69MS3ibJZEmX9iaYOgitJfuO/7UKKA60DThL6PgSjhxRMyKHrBxhNaggUV
	InwlpyHt89HEF2O9dfjn9/A60SlkRnrJex4wE/sb/31RYkFF+mcYDQcLFOwxrIqnYPpMotPG2u
X-Received: by 2002:a05:620a:690e:b0:94e:4830:40b3 with SMTP id af79cd13be357-9562cf91760mr1423097385a.66.1798083153693;
        Wed, 23 Dec 2026 19:32:33 -0800 (PST)
X-Received: by 2002:a05:620a:690e:b0:94e:4830:40b3 with SMTP id af79cd13be357-9562cf91760mr1423093785a.66.1798083153008;
        Wed, 23 Dec 2026 19:32:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8b3fsm2833270e87.27.2026.12.23.19.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:32:27 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 05:32:20 +0200
Subject: [PATCH 2/2] arm64: dts: qcom: drop the second PM8010 where it is
 absent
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
Message-Id: <20261224-rb5gen2-absent-pmics-v1-2-70304eb7c0dd@oss.qualcomm.com>
References: <20261224-rb5gen2-absent-pmics-v1-0-70304eb7c0dd@oss.qualcomm.com>
In-Reply-To: <20261224-rb5gen2-absent-pmics-v1-0-70304eb7c0dd@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Joe Sandom <jsandom@axon.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=14345;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qccjSqkAjmyocAB6I6cDQQdhIh8cDyXsTKE+ke2LEbs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLJJHG1zlCJJ7iqRdK2S3bzctQS3GTiO1UN8uu
 qf0bSXLV32JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayySRwAKCRCLPIo+Aiko
 1UAvCACq/p3v+siLr0+ZWSCvTFQy1PUI2elcNnvmKUlTPLLvFxq/v1etq1spfJZwS/0LtTPBaqu
 7ML/HiW6lsmcYm/QCHsbdKERbGZZoY3AteVzDL4bwr6apEPjSLQ19QWs/MRf7xYm/NSCSMVvhRq
 pIKFRkKbCBM30CbDcgtCnxei/CBLzp0LdzNOydxsPcVnBMMWtNQkZNUg+sUKN2mlcnCu8vOAreo
 nuGhCmYZ3R0I7gG9j+PEFEIpIX2UBWgf82uTcqxF5UxOJ/6xfQyM+6DnH50k5oWOrdMbj3T/D5R
 qM9XW5bCzo7eoGiVK3u/+dGq3wCu3XOuQDDiVlztl9/myZWa
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2c9252 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1rJRr5MF01lVANQczkEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: VLdjkIF93seo8spQx4awZD3sSM7QwUG9
X-Proofpoint-GUID: VLdjkIF93seo8spQx4awZD3sSM7QwUG9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfX7JfVhsJfnmVY
 c+JI0cPfwRmhgvggWb2H2rlBEjSgFRsah3zoqbpcZZKV163bMk2JVWFfvmKMo2QlkveNfSMwNa7
 Vqe8DAHDjYD6uhO3+oFE+nV/LBxK7Is=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfX1oeN3ot6XRc2
 qDJ07NtQbg2T+eYIkY9Tls2dLXbWtIENsy3dLRzGA9ZdRcAGme5De56bDjse3RIXy0k7zqrn/Vq
 2LYxfJMKqnR4pkl/yz4U4dSbX3Ovi+Bc4yx9LuCMjwnM2OqaDzWP8CNKm85fENwVIOQ/AXSiHDS
 /NlC//5HOt4VfuMsodvHQPb8KsV03Oib/Opl3AwSccyoYJOPt5zvt85aNU+CjsjbEcBZDiurTyZ
 Ghwn75M0UILW0VKccLxAXUpVG34UxTrNxXVmcwbG+whm2ji6g/WkJZI/xPlaQAy3Kgs5cXyerNn
 ecNCuWzHW/VlQAh8klIIn93x8TzQg/B9aO2JLIKLesN6MXNwbxSJ1tDiteamu5NpjwiO4H2igu/
 VHu23WOTNQvMJWhO+5AA1LFd4vdRJqplg0EFrWxc2IFROATTUPIyjzsTyZvrzREWWBtJNxVrVis
 vzXfusccfiw3IV/X+Iw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240013

pm8010.dtsi describes two PM8010 PMICs, but neither the RB5 Gen 2 nor
the Xiaomi 13 Ultra has the second one (SPMI SID 0xd, RPMh PMIC "n").
The Xiaomi disables it and deletes its thermal zone. The RB5 Gen 2
keeps it: every SPMI transaction to it fails, pmic@d and its GPIO and
temperature alarm don't probe, and the RPMh regulator driver finds no
resources for its LDOs.

Split pm8010.dtsi into one file per PMIC, as is done for PMR735D, and
let both boards include only the first one. Drop the regulators of the
second PMIC from the RB5 Gen 2 too. The other users include both files
and their DTBs don't change.

Fixes: 33cae252054a ("arm64: dts: qcom: qcs8550: add QCS8550 RB5Gen2 board support")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../boot/dts/qcom/{pm8010.dtsi => pm8010_m.dtsi}   | 45 --------------
 arch/arm64/boot/dts/qcom/pm8010_n.dtsi             | 57 ++++++++++++++++++
 arch/arm64/boot/dts/qcom/qcs8550-aim300-aiot.dts   |  3 +-
 arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts       | 69 +---------------------
 arch/arm64/boot/dts/qcom/sm8550-hdk.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8550-mtp.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8550-qrd.dts            |  3 +-
 .../dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts    |  3 +-
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts  | 11 +---
 arch/arm64/boot/dts/qcom/sm8650-hdk.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8650-mtp.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8650-qrd.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts  |  3 +-
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8750-qrd.dts            |  3 +-
 15 files changed, 81 insertions(+), 134 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/pm8010.dtsi b/arch/arm64/boot/dts/qcom/pm8010_m.dtsi
similarity index 55%
rename from arch/arm64/boot/dts/qcom/pm8010.dtsi
rename to arch/arm64/boot/dts/qcom/pm8010_m.dtsi
index 031fcf38f3d1..e19f37fb1aad 100644
--- a/arch/arm64/boot/dts/qcom/pm8010.dtsi
+++ b/arch/arm64/boot/dts/qcom/pm8010_m.dtsi
@@ -27,30 +27,9 @@ trip1 {
 				};
 			};
 		};
-
-		pm8010-n-thermal {
-			polling-delay-passive = <100>;
-
-			thermal-sensors = <&pm8010_n_temp_alarm>;
-
-			trips {
-				trip0 {
-					temperature = <95000>;
-					hysteresis = <0>;
-					type = "passive";
-				};
-
-				trip1 {
-					temperature = <115000>;
-					hysteresis = <0>;
-					type = "hot";
-				};
-			};
-		};
 	};
 };
 
-
 &spmi_bus {
 	pm8010_m: pmic@c {
 		compatible = "qcom,pm8010", "qcom,spmi-pmic";
@@ -75,28 +54,4 @@ pm8010_m_gpios: gpio@c000 {
 			#interrupt-cells = <2>;
 		};
 	};
-
-	pm8010_n: pmic@d {
-		compatible = "qcom,pm8010", "qcom,spmi-pmic";
-		reg = <0xd SPMI_USID>;
-		#address-cells = <1>;
-		#size-cells = <0>;
-
-		pm8010_n_temp_alarm: temp-alarm@2400 {
-			compatible = "qcom,spmi-temp-alarm";
-			reg = <0x2400>;
-			interrupts = <0xd 0x24 0x0 IRQ_TYPE_EDGE_BOTH>;
-			#thermal-sensor-cells = <0>;
-		};
-
-		pm8010_n_gpios: gpio@c000 {
-			compatible = "qcom,pm8010-gpio", "qcom,spmi-gpio";
-			reg = <0xc000>;
-			gpio-controller;
-			gpio-ranges = <&pm8010_n_gpios 0 0 2>;
-			#gpio-cells = <2>;
-			interrupt-controller;
-			#interrupt-cells = <2>;
-		};
-	};
 };
diff --git a/arch/arm64/boot/dts/qcom/pm8010_n.dtsi b/arch/arm64/boot/dts/qcom/pm8010_n.dtsi
new file mode 100644
index 000000000000..69f04c8fb36b
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/pm8010_n.dtsi
@@ -0,0 +1,57 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2022, Linaro Limited
+ */
+
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/spmi/spmi.h>
+
+/ {
+	thermal-zones {
+		pm8010-n-thermal {
+			polling-delay-passive = <100>;
+
+			thermal-sensors = <&pm8010_n_temp_alarm>;
+
+			trips {
+				trip0 {
+					temperature = <95000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <115000>;
+					hysteresis = <0>;
+					type = "hot";
+				};
+			};
+		};
+	};
+};
+
+&spmi_bus {
+	pm8010_n: pmic@d {
+		compatible = "qcom,pm8010", "qcom,spmi-pmic";
+		reg = <0xd SPMI_USID>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		pm8010_n_temp_alarm: temp-alarm@2400 {
+			compatible = "qcom,spmi-temp-alarm";
+			reg = <0x2400>;
+			interrupts = <0xd 0x24 0x0 IRQ_TYPE_EDGE_BOTH>;
+			#thermal-sensor-cells = <0>;
+		};
+
+		pm8010_n_gpios: gpio@c000 {
+			compatible = "qcom,pm8010-gpio", "qcom,spmi-gpio";
+			reg = <0xc000>;
+			gpio-controller;
+			gpio-ranges = <&pm8010_n_gpios 0 0 2>;
+			#gpio-cells = <2>;
+			interrupt-controller;
+			#interrupt-cells = <2>;
+		};
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/qcs8550-aim300-aiot.dts b/arch/arm64/boot/dts/qcom/qcs8550-aim300-aiot.dts
index 2e2e46f214c7..db7bfe35c182 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-aim300-aiot.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-aim300-aiot.dts
@@ -7,7 +7,8 @@
 
 #include <dt-bindings/leds/common.h>
 #include "qcs8550-aim300.dtsi"
-#include "pm8010.dtsi"
+#include "pm8010_m.dtsi"
+#include "pm8010_n.dtsi"
 #include "pmr735d_a.dtsi"
 #include "pmr735d_b.dtsi"
 
diff --git a/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts b/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
index 336ec6eaf97d..bd147e46fd7c 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
@@ -9,7 +9,7 @@
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "qcs8550.dtsi"
-#include "pm8010.dtsi"
+#include "pm8010_m.dtsi"
 #include "pm8550.dtsi"
 #include "pm8550b.dtsi"
 #define PMK8550VE_SID 5
@@ -817,73 +817,6 @@ vreg_l7m_2p9: ldo7 {
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
 		};
 	};
-
-	regulators-7 {
-		compatible = "qcom,pm8010-rpmh-regulators";
-
-		vdd-l1-l2-supply = <&vreg_s4g_1p25>;
-		vdd-l3-l4-supply = <&vreg_bob2>;
-		vdd-l5-supply = <&vreg_s6g_1p86>;
-		vdd-l6-supply = <&vreg_bob1>;
-		vdd-l7-supply = <&vreg_bob1>;
-
-		qcom,pmic-id = "n";
-
-		vreg_l1n_1p1: ldo1 {
-			regulator-name = "vreg_l1n_1p1";
-			regulator-min-microvolt = <1104000>;
-			regulator-max-microvolt = <1200000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-			regulator-allow-set-load;
-			regulator-allowed-modes = <RPMH_REGULATOR_MODE_LPM
-						   RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l2n_1p1: ldo2 {
-			regulator-name = "vreg_l2n_1p1";
-			regulator-min-microvolt = <1104000>;
-			regulator-max-microvolt = <1200000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-			regulator-allow-set-load;
-			regulator-allowed-modes = <RPMH_REGULATOR_MODE_LPM
-						   RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l3n_2p8: ldo3 {
-			regulator-name = "vreg_l3n_2p8";
-			regulator-min-microvolt = <2800000>;
-			regulator-max-microvolt = <3000000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l4n_2p8: ldo4 {
-			regulator-name = "vreg_l4n_2p8";
-			regulator-min-microvolt = <2800000>;
-			regulator-max-microvolt = <3300000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l5n_1p8: ldo5 {
-			regulator-name = "vreg_l5n_1p8";
-			regulator-min-microvolt = <1800000>;
-			regulator-max-microvolt = <1800000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l6n_3p3: ldo6 {
-			regulator-name = "vreg_l6n_3p3";
-			regulator-min-microvolt = <3200000>;
-			regulator-max-microvolt = <3200000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l7n_2p96: ldo7 {
-			regulator-name = "vreg_l7n_2p96";
-			regulator-min-microvolt = <2800000>;
-			regulator-max-microvolt = <2960000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-	};
 };
 
 &gpi_dma1 {
diff --git a/arch/arm64/boot/dts/qcom/sm8550-hdk.dts b/arch/arm64/boot/dts/qcom/sm8550-hdk.dts
index 23302eec7858..69c3984990e3 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-hdk.dts
@@ -8,7 +8,8 @@
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8550.dtsi"
-#include "pm8010.dtsi"
+#include "pm8010_m.dtsi"
+#include "pm8010_n.dtsi"
 #include "pm8550.dtsi"
 #include "pm8550b.dtsi"
 #define PMK8550VE_SID 5
diff --git a/arch/arm64/boot/dts/qcom/sm8550-mtp.dts b/arch/arm64/boot/dts/qcom/sm8550-mtp.dts
index 7b191c9553f0..ebe4a6361134 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-mtp.dts
@@ -7,7 +7,8 @@
 
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8550.dtsi"
-#include "pm8010.dtsi"
+#include "pm8010_m.dtsi"
+#include "pm8010_n.dtsi"
 #include "pm8550.dtsi"
 #include "pm8550b.dtsi"
 #define PMK8550VE_SID 5
diff --git a/arch/arm64/boot/dts/qcom/sm8550-qrd.dts b/arch/arm64/boot/dts/qcom/sm8550-qrd.dts
index dccd6fdfe5cf..0dba7530846b 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-qrd.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-qrd.dts
@@ -8,7 +8,8 @@
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8550.dtsi"
-#include "pm8010.dtsi"
+#include "pm8010_m.dtsi"
+#include "pm8010_n.dtsi"
 #include "pm8550.dtsi"
 #include "pm8550b.dtsi"
 #define PMK8550VE_SID 5
diff --git a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
index a23ebd3cd065..5c6e3280c86b 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
@@ -11,7 +11,8 @@
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include <dt-bindings/sound/cs35l45.h>
 #include "sm8550.dtsi"
-#include "pm8010.dtsi"
+#include "pm8010_m.dtsi"
+#include "pm8010_n.dtsi"
 #include "pm8550.dtsi"
 #include "pm8550b.dtsi"
 #define PMK8550VE_SID 5
diff --git a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
index 29260a2145d7..74fff7d030a8 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
@@ -9,7 +9,7 @@
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8550.dtsi"
-#include "pm8010.dtsi"
+#include "pm8010_m.dtsi"
 #include "pm8550.dtsi"
 #include "pm8550b.dtsi"
 #define PMK8550VE_SID 5
@@ -132,10 +132,6 @@ llcc_lpi_mem: llcc-lpi-region@ff800000 {
 		};
 	};
 
-	thermal-zones {
-		/delete-node/ pm8010-n-thermal;
-	};
-
 	vph_pwr: vph-pwr-regulator {
 		compatible = "regulator-fixed";
 		regulator-name = "vph_pwr";
@@ -664,11 +660,6 @@ wifi@0 {
 	};
 };
 
-/* The second PM8010 is not populated on this board */
-&pm8010_n {
-	status = "disabled";
-};
-
 &pm8550_gpios {
 	volume_up_n: volume-up-n-state {
 		pins = "gpio6";
diff --git a/arch/arm64/boot/dts/qcom/sm8650-hdk.dts b/arch/arm64/boot/dts/qcom/sm8650-hdk.dts
index 6eeb1c9f7ab6..9bca515f91a4 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-hdk.dts
@@ -8,7 +8,8 @@
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8650.dtsi"
-#include "pm8010.dtsi"
+#include "pm8010_m.dtsi"
+#include "pm8010_n.dtsi"
 #include "pm8550.dtsi"
 #include "pm8550b.dtsi"
 #define PMK8550VE_SID 8
diff --git a/arch/arm64/boot/dts/qcom/sm8650-mtp.dts b/arch/arm64/boot/dts/qcom/sm8650-mtp.dts
index f3ed42f81b0b..463a0920608b 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-mtp.dts
@@ -7,7 +7,8 @@
 
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8650.dtsi"
-#include "pm8010.dtsi"
+#include "pm8010_m.dtsi"
+#include "pm8010_n.dtsi"
 #include "pm8550.dtsi"
 #include "pm8550b.dtsi"
 #define PMK8550VE_SID 8
diff --git a/arch/arm64/boot/dts/qcom/sm8650-qrd.dts b/arch/arm64/boot/dts/qcom/sm8650-qrd.dts
index 11c58a4aba5c..268fa97b2e16 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-qrd.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-qrd.dts
@@ -8,7 +8,8 @@
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8650.dtsi"
-#include "pm8010.dtsi"
+#include "pm8010_m.dtsi"
+#include "pm8010_n.dtsi"
 #include "pm8550.dtsi"
 #include "pm8550b.dtsi"
 #define PMK8550VE_SID 8
diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
index 789da3ad2d6c..1e69420c2a32 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
@@ -10,7 +10,8 @@
 #include <dt-bindings/phy/phy.h>
 #include <dt-bindings/usb/pd.h>
 #include "sm8650.dtsi"
-#include "pm8010.dtsi"
+#include "pm8010_m.dtsi"
+#include "pm8010_n.dtsi"
 #include "pm8550.dtsi"
 #include "pm8550b.dtsi"
 #define PMK8550VE_SID 8
diff --git a/arch/arm64/boot/dts/qcom/sm8750-mtp.dts b/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
index b0097715aee4..318b04cf2bb3 100644
--- a/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
@@ -9,7 +9,8 @@
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8750.dtsi"
-#include "pm8010.dtsi"
+#include "pm8010_m.dtsi"
+#include "pm8010_n.dtsi"
 #include "pm8550.dtsi"
 #define PMK8550VE_SID 8
 #include "pm8550ve.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
index 75927e1f7b9a..27e97b38b9a7 100644
--- a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
+++ b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
@@ -9,7 +9,8 @@
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8750.dtsi"
-#include "pm8010.dtsi"
+#include "pm8010_m.dtsi"
+#include "pm8010_n.dtsi"
 #include "pm8550.dtsi"
 #define PMK8550VE_SID 8
 #include "pm8550ve.dtsi"

-- 
2.47.3

