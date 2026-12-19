Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678802;
	b=Dw51iJ2x43p+9C9en66Dn/LM6XW6FWIryWlHi2bigLL0WXubVReki6abLlifV659SQxG
	 eeCVbmRIc0SDK9hLYbkyOPzLcdviv4J2GEiZ+Px5YNQpRWN6GkSurK1K5xX81WmIcgmKz
	 m1/kNS52lbf7hQEQ07BpuZHkuIRrVNcyYnwBIbYTI0xP1TEKzwWd4tucxnFDBXjjwk0q9
	 xppqUtmiWe5xvBorqrkEKJUTP98vYav8D/2xIKusknGboJUYE9GL3jyiy2Gn1eHTn3guS
	 7A2O4vYU1GRfSd7CznmoK0EQrnbkIv1lQxHmSIJNGAdTt0BP+eeW6DOZ8Epbk4vi/+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
	b=lHBxRgpYqTQ2thJ+jHSS4eFYDN3Yra5PCi7QKmZh29VXzplNcbFo87BNQCuMNKvrXAd8
	 nJ3pH1uSQMliN3j9eT6Stg703jpKOiczY9HfEW+qn2043epzUUz5JYf84uMwI+3F8ji5k
	 qlYd8QEZaTU8UfvTwku2tH2eDUSQ4iMsrNuNNpKedyvj1BDa900xp4rAaEL7zTLABJ4CA
	 p9njNtHxWIZy3AYfnSUp6tXgzufQaILKtWFR9wTRu/AuIn5xg+jlmeep0vcKxcNqD+gHy
	 MJ9TXtv6Y85ddFPwJlhaHCPZvUlQlaoSS5V+rIjveTkfKyWBOxQ1+BNkwZydCs8lGpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LO1Vp1JI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kcyiq1XH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AF0606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58AF0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LO1Vp1JI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kcyiq1XH
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u5PA2132616
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:13:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=; b=LO1Vp1JIhaC4ho5r
	ql9euh8k3/h5lSAeQpJi/A7VD7QNIYOXwEy0nUs6vpdqDgGchZD1tc4JHcs+mSLS
	esrFPU5f99E0+QvXuExO6sQuKJUIp9luk48uIuhl+mbOgqaTMHHdqWmu+RpZ/AY6
	ayEOuNgWFdLKFk97qes76fOJbe9xrby6ZFJtZnJvlLN7fzdxy0X6sCE16uAvJ8/k
	XxX9bf5AgnJSoTGfZ4WFejfEPYfm49ud/RSOiARira7bIfpZ8zJQ//4y6gBki/1H
	18kj7evGabnfXceWeLwb/4ER2bphcP4VBt7xOR0hT6DpsJRF1ewwIP1J+1ih41t5
	28CPdw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9ns618-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:13:21 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9524f0b3854so56161785a.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678801; x=1798283601; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
        b=Kcyiq1XH3FVI1wNAYZ0cmquGAekHYtdjqhehzE4pR26xokyPDNHqKRAtBxCnVL4lhm
         4eB9izt8gSK1ouf2/kuviSwKQyASCSnx8b+LrHhyuikwqmSl+p+i5hmUX7JDJsQz8X9t
         EtxeBB6nFXo57N7CBY6iQ7kW24h3HkbD/qRH6r8Tg8qwRyNscshObK8RXI/6PCpLhrHJ
         B+864JnkVj+VI4iSbrpmWrkvfLHN2sHUh8qLtf9p+xwdXLkKoN4iSx9UznXCfUX0Dt/V
         BYOc5OsRlesZld0raSYQLDWTy0gDDM55DtKkAvObK49gGATR5n+A3phFTA+kpW1KVIkW
         z/nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678801; x=1798283601;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
        b=vvI+fMHCjlmTVQAuN7qgQsARTsJF+5kLDnWmuWc6Wp2/dzMIgLrUz6t6NLi0MFk8DA
         XxBhu2TEdRBD3vZcYV7Dqu+7ST98qIe+DOLK7jGhUdOdcRmdK7g/6FEDx8gx41RiwT7s
         wbmX//1zTBdyxo8DCFChgdUuEBRFgpgD7tvv1CxeHy+eC1mH+NW9RyGU/LnS8aqyBqbQ
         tBgOi1VQAQE0siv9dC1R9ubNUwGPUrdMcLzuTclK+yWRS1i/iQwcDyj1gAfreRW9HlJD
         7YUpNRBkngthlQW2HfOKC1XLErIdmFHLDAoe4ajDDwTlh7ChFKgKZjP7TVp9wWc5Gb3D
         NQPQ==
X-Forwarded-Encrypted: i=1; AL+hErHeRdVEeKiMzuEQ0dtws+1dbLadZ09LeEKDjvQ9fuaIp5Sa5c61eDni87e/hT4XcNvdqhEcRw0ucQ3q@vger.kernel.org
X-Gm-Message-State: AB4q+uGTUQm74hkLsECoPctTLKZm4NnoZPjD/9VVklrNgL45zcBvILeH
	vfJ8o3WA3WShICo2FGfsiB0XFUCvlj+auhoOQuptr+xABofINjREe7TIM7CbblVto0SMJ+BYWsl
	WzZ+fhCYstwf+Xak/ip2QVKSLbMOeJBSv2YHI1tYH1ySWjReG1duowWLF+umNcrB5
X-Gm-Gg: AZFdTZeNMdB/gVXP+/NN5y3VRPmtFvG3n98l3yLoqiDW++Zwy1GeIDFs3PnPneuUlpj
	NLxjlixrn2CnpJxWJ2IvREDpo71HxN8CVknQrG+QC433mg0XP83FIf2wujfQUFF9bESwk1eJ6N5
	TBSkKe6IsJYSCff0GWq8/pLe6JtjLNvSiAwHyDgYVYSG0Pl15yyclC9ymb81+AFYhRM4/7MCjqE
	6l2SmtyoLqvYSNl9VNc846vMTI9HIOwfJpXK2hmS/g1a5F8kIVr7dZpIvHubNQ5QN2WhPp+L4Ut
	tBiQpM9+knnMa81yh5X21ZqJT8uhwhXyAk5+F1UnNnr9vJ4OBWMiHtbv6CSLbSBftyg9myK5TCO
	nwF4kbsdySLgZc0W35AQrqF9Jm9cuG2WYZN8Mi4UdDeVx6VIZAKka27+ENWqo9oQHRY4Dj8buc4
	K/DPmLrPoExGWKaTX5VGaVOvEdahBEHEI6dzTAs2KGGvWA5LGEuzu40aduCP6Jcz2vEcYi+BCn
X-Received: by 2002:a05:620a:489a:b0:93e:7944:b869 with SMTP id af79cd13be357-9520b2f074emr160001385a.42.1797678800722;
        Sat, 19 Dec 2026 03:13:20 -0800 (PST)
X-Received: by 2002:a05:620a:489a:b0:93e:7944:b869 with SMTP id af79cd13be357-9520b2f074emr159998085a.42.1797678800243;
        Sat, 19 Dec 2026 03:13:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:02 +0200
Subject: [PATCH v4 6/6] arm64: dts: qcom: sm8150-hdk: add display card
 overlay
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
Message-Id: <20261219-sm8150-display-card-v4-6-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3993;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=muyrWJ44XGp7lNJ8sCDHllkxvGFgAU5l8SziSTODqKE=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Za2p6We7UeH+uFLE8xbTx1Z9K/0mRf2Yq8ec3HnzxSe
 NS7okWzk9GYhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQATya/kYFgoKHRmT0PPpNNe
 611uSn0/N/nx7j+FIlcZPrv4vrLQKnLLaLfV6tV9d+od8+L3wc9duHaoxX06YPChq7j0ne0FU7F
 pXsYSezaezr/4tvjBwcm+dvMjm5bN864rlJDw4+D6LSP0smBlscKC3ReP5Ap7NDJsjn04ozogp3
 7C3K7p8x4IM7IpHG40EIxd7cDi9aBInevQfedFK/rSY/k4zmzgypESNUmzWu1Tp7Wgd3Z8/O/NU
 20ta2I2rLQ7bTXv59IS1qBNB76vchUWkdY992Gq/MmQT0Elu3wM6pm9GQMc2Cac8bwYNbl22l6V
 Jdetg24H5OTwuBncz/f0X915zm1pwXsb+TTNmFqv3x9EAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b2666d1 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=k5xu95HCNwnmwRhsQXIA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: LRC7LglPfEANiOLxslv-YmXy_jxsmUhc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX7hTmcQHEjgk+
 pRKv5koqqHoFW6HS2O03lQBKorr5zZvjsIchfbGxmE0vB1dtGWK4AKz0rdoqaDXvRzm3Ypp4HN3
 uaAWW5q/sJUhp7J4VSdEbC5nbi7c8h1rfu+pjbWRLKNpSk5e3HCgYDOFq8cUPl0Ufp7ZC6NHYvj
 ojPdYulKsam4m/dE6uJtbavCebTBPL01/odo2KMia36+9PQ7gmaY1SDjF2SwWvXUIkvyG3q+Zp+
 6pYyJ7Is1kU18rDd1NddyMjYqPT+wz9pvXiwYHlFXHlwQCjRxFLxaXguG7tIFtkPYdcGqhn71Xd
 e+COrNF4WU2oeeu8OMuhhC32thmBoHkqxi5HOdpzZTN4yVbrBx9EtRyxZ03Ez5nbacQ42s8xfry
 Pxzg59ZLYleUTxr7qIzXPc8F2Cz59tJ7XxL6RLnwHMTbqvawuQDHM1ODp5PicdRNH5/O92gopxi
 fhv8HEevEMW38iTmsFw==
X-Proofpoint-ORIG-GUID: LRC7LglPfEANiOLxslv-YmXy_jxsmUhc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXzyN80II//KjM
 RKM6ADyQgPVeovVs7rX5nWjBakLCDcpiiRxWGK5Ll1ucZS46+OXqJqyUN3Lz2oii3Elra+mw+d6
 A9R47osW/Img2Gz6xRYiNRliNxKocV8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The SM8150 HDK can be fitted with a display card carrying a Truly
NT36850 WQHD dual-DSI panel. It uses the PM8150L WLED for the backlight
and LCDB for the bias rails, and it is mutually exclusive with the
on-board LT9611 HDMI bridge.

Only two of the three WLED strings are connected on the card: the
backlight stays dark and the boost runs into the overvoltage limit if
only the third string is driven.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |   4 +
 .../boot/dts/qcom/sm8150-hdk-display-card.dtso     | 113 +++++++++++++++++++++
 2 files changed, 117 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..c7cd71b526dc 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -465,6 +465,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-nothing-spacewar.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-lisa.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-taoyao.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-hdk.dtb
+
+sm8150-hdk-display-card-dtbs	:= sm8150-hdk.dtb sm8150-hdk-display-card.dtbo
+
+dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-hdk-display-card.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-microsoft-surface-duo.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-sony-xperia-kumano-bahamut.dtb
diff --git a/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso b/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso
new file mode 100644
index 000000000000..bd57459f9c86
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * Display Card kit overlay.
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+/dts-v1/;
+/plugin/;
+
+/* Disable HDMI bridge related nodes (mutually exclusive with the display card) */
+&lt9611_codec {
+	status = "disabled";
+};
+
+&mdss_dsi0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	panel@0 {
+		compatible = "truly,wqhd60-nt36850";
+		reg = <0>;
+
+		reset-gpios = <&tlmm 6 GPIO_ACTIVE_LOW>;
+
+		vddio-supply = <&vreg_l14a_1p8>;
+		avdd-supply = <&pm8150l_lcdb_ldo>;
+		avee-supply = <&pm8150l_lcdb_ncp>;
+
+		backlight = <&pm8150l_wled>;
+
+		pinctrl-0 = <&disp0_reset_n_active>, <&mdp_vsync>;
+		pinctrl-1 = <&disp0_reset_n_suspend>, <&mdp_vsync>;
+		pinctrl-names = "default", "sleep";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				panel0_in: endpoint {
+					remote-endpoint = <&mdss_dsi0_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				panel1_in: endpoint {
+					remote-endpoint = <&mdss_dsi1_out>;
+				};
+			};
+		};
+	};
+};
+
+&mdss_dsi0_out {
+	remote-endpoint = <&panel0_in>;
+};
+
+&mdss_dsi1_out {
+	remote-endpoint = <&panel1_in>;
+};
+
+&pm8150l_lcdb {
+	status = "okay";
+};
+
+&pm8150l_lcdb_ldo {
+	regulator-min-microvolt = <5500000>;
+	regulator-max-microvolt = <5500000>;
+};
+
+&pm8150l_lcdb_ncp {
+	regulator-min-microvolt = <5500000>;
+	regulator-max-microvolt = <5500000>;
+};
+
+&pm8150l_wled {
+	qcom,num-strings = <2>;
+
+	status = "okay";
+};
+
+&tlmm {
+	disp0_reset_n_active: disp0-reset-n-active-state {
+		pins = "gpio6";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	disp0_reset_n_suspend: disp0-reset-n-suspend-state {
+		pins = "gpio6";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	mdp_vsync: mdp-vsync-state {
+		pins = "gpio8";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+};

-- 
2.47.3

