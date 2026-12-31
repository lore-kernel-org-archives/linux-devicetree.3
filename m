Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710738;
	b=d9P7EAP0eBeD64T4CzNb09x2AD2l8OLOUPAWGv6oFfPnnixfml4uEh0DjBF2I9UR65vV
	 JlPHmxVP0nWBd7Vl1Hhzfsn24EqHTCl2B2OsXzxvFBnP1NiywNuhvu+T6YIzT52ldEJE9
	 Ev1IjsG/4iuIIJKZ/ANi2zLPN98PhjboKcX2SdQ7ffqBqOLBUp5MaJp3GbF9SKc3JnOBx
	 Ubg5f/cWCeIBDgTmiW6Nxo1CZA1qirVvzH0Zw2F3qZEHf1EdzHpTAhp6Meg9joTxMRMy6
	 L6yEZobiAdnYwUeu+VC+0j4fvBlMXzQp26VirdODXmh44EpJs98uQoWdptdDwozBaaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0+1IF6MZZfV+s/U2Wuif1+TYpS3Jw4Ys7hOvFs6NAL8=;
	b=R6pPNS3J2PIfWJUZXWmmomxgdiP6wDeZbgLnJWMOaWFqm46bnKMzfvkPrXOGq8Gpy05b
	 W8HjUONsreI49dhxMPzyb1Hk8zt+cVARiX9lWYtIzqYojNM+cszhnrPgAacXOQCMTYvkJ
	 mDThL/Ws5oATIILZnwZHuzG83JvtMMknIlhuHn0LHtRhCb1HfPmj5AVEZq05yKBkenWRr
	 L1zf5F6KTOPragbx+l27L5Kg3xf4wbP8mxtv8H4H8u2tMwAbOgpBcvQrg8qVCugt0ULSy
	 XOUSgS5QezEPndUYN88OQWP4fpPI3D/wlxBVAD8UJQj7367rV7oSc0VpxIyY2++iKnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=apcCxYCr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W7emwx4E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB99606A699
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAB99606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=apcCxYCr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W7emwx4E
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VRU11762908
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0+1IF6MZZfV+s/U2Wuif1+TYpS3Jw4Ys7hOvFs6NAL8=; b=apcCxYCrx+U0+cr5
	RO+WI1uX3fkmJj8L86IpoUh9IAg5zbRJEc2ITZ/jSsg3NPWoYnSAC466rpMma/P8
	ocWhS9Sbt75KlIP0n0m43GNAIepFEuFGfQxHT2pJ1cdCIspi/gVmdPrheIokt/O6
	ESFYGQubdDfKlyK4Blqc2BKXW9EI4hDQs9MDMw1pEGBu1l5sfns3s+C7/04f/x2G
	i3NLBTBn4vRcgyEEeHNYgyoGuS6HCfuHaRNhpTfvGKxwAHK12RHImZ4BQTHXucXO
	ZRkNEKNqvqYfCkMui0oPJMZ24UAXZoxzoOGFadn/3/a0+/7D5uZpwlfTf5ra+l/i
	NLSNYQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfh58u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:17 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53a47041bso66233845ad.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 01:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798710736; x=1799315536; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0+1IF6MZZfV+s/U2Wuif1+TYpS3Jw4Ys7hOvFs6NAL8=;
        b=W7emwx4EWNOnmst5qTAH8hN5HmPARBHSW4L3SMlDK/xbxTH5sonca1XXv6VSFVtSxW
         r7oPvSOdC2vBpzIO3FV1/DdzKcD3CnEgFXRxJPHUvlmyEnz6t7kiLVT1A0dF7nAkjvh+
         j/ntOPTYURiLQsby6Qkwv75lOmu+K5Sob9wf3GssSzc49/GAIvJ5gKK6kM3hnnMbm7jn
         pGuIC6D0qS/wCGGA1hYO6MxnLULjpfMRtISCUZQrJU+0KLo4zVvEJUvcXn/okbyF+Wlt
         lzGn7N07V3grhA5WUVALSeWexBVIzFs5QE1SXvhyX/JHIIJOkABcVx1xrSZu+phA+53F
         0qwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710736; x=1799315536;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+1IF6MZZfV+s/U2Wuif1+TYpS3Jw4Ys7hOvFs6NAL8=;
        b=cxcmG+jZyiYh7V7dZfmzhrUWXHMPWl8y2vVKKMOr6MLOp9uTN7zkR817lb74CFUbIm
         w81+wrgYI1abT4RcNUNW7Nkmw12kzKuuzurueWl+VS9E7ffNGkUbvHb7tZrbQsKKTKDH
         9eAThGZ1Yov6rcici6NxLGfTLE+54VXbUF6nXGboW+T8AT7VP8Oz1aVJTrOL2Y4DzanB
         gk9RYf4+XjcP9AVhqKbUdlrVTo1HbVQb6nW5UE7bpU7hl5K0lBfMhnIbf8JBsPTGG94p
         X5OI0u41oVf+IGcVY4KVOZN0UW2Nd0CKDCtL7zb1hBjj8Y4m5GK0Bs1Cmkcyj5PGWJPI
         64/Q==
X-Forwarded-Encrypted: i=1; AL+hErHcpm27Nf/wprvw8VlCsuL4H8vzZM8nmFxEG/Pvf/i4ZGPGsz2bx6h2OFLC7HBE9382Mx0NGLZZcKp+@vger.kernel.org
X-Gm-Message-State: AB4q+uFUvZHmbqn31ahwPqXhf1cLvhn8O71NgeMEsbR+jpwuBA1nCg1z
	RdSP1qPeCOW7q2pzmx4qxXSi5sLNtjMfDFQWY7tnvENDPnbs4+QfIfpddNK6tAr9BAWkukC2ILv
	efG9RHIspAq0Zrzn1atzjznFZm1uQioN7UsMmiB7iN68LXknmyIb/JwwsIOBnWyWl
X-Gm-Gg: AZFdTZdZdNtU382xKIZAHrF8btZNQVYRFeOJgYQopooLrDWYR7Vw5iFvkfa6pU8JANZ
	5ubf6Tcj1KTsIr6DMB2xi8RWrC6WJnzVmavSbQcbchVjx7AMcMrJM+txHaEHhffG33Sij/F4Z3+
	ehzNk//veikNSLp/rAo+F0y3XM1pJ9tXwkXulwINcHiEZHu/zAwhbva2pA87v4PobU3CljPcgZq
	WoVibibYhmASz6Or957tHyCrUIRQ5P8CdZ5FMzz3efOatLgNOr1y+PH6v3qAqSbyKuSVZPh0ehl
	LCCSksJjCOuuLCYqUb55UGo5xTxe0F6uCbOZYQTTHe+BkZOlTf69fKOIOHVgOnunzVeFu7kixUi
	6mDqDoT5v/JvBNkk3umXpbyf01Suk/FWJIJO7mQ2A+faRxtzfdjeOS0ZjcGe/Axmf+mHyZFkX6v
	NPepw=
X-Received: by 2002:a17:902:f650:b0:2f0:3123:8990 with SMTP id d9443c01a7336-2f7723a532bmr211462065ad.50.1798710736261;
        Thu, 31 Dec 2026 01:52:16 -0800 (PST)
X-Received: by 2002:a17:902:f650:b0:2f0:3123:8990 with SMTP id d9443c01a7336-2f7723a532bmr211461955ad.50.1798710735805;
        Thu, 31 Dec 2026 01:52:15 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm239143735ad.72.2026.12.31.01.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:52:15 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:21:54 +0530
Subject: [PATCH 1/7] arm64: dts: qcom: Add header file for ADC5 Gen4
 channel macros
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
Message-Id: <20261231-gen4_adc_dt-v1-1-0e0a9903e8cd@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710727; l=7279;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=LOxUXcHUW8m9HTKf4+InD/drBKNdjdniL/Lo17aWE68=;
 b=LARSRJBFlAzSItgHuch44Eu1d+YTUyszxLzRHzUtDna4V3OOdsjZW85obwkz8zf7i3lU9h+5p
 JPU+DkjVrSJDa3DmKMGXt5xSCB/I8OqDF9Mpj4+pJqq1MSiZIGYyfKz
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: n3RI1XQxi_PZRrosY0aB4WE0lxjSD5yU
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3625d1 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=-dRfuHEhnKqeEr1aVL8A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfXyjoNmDv6okT+
 WRDfP/VDsQqXzbmP66IXK5RCPrwjJgUhWsYw/mqux2Z7GOBMk10YtmYPS5+r6sehJLyeAwA+7Rx
 wm7U15aZ33HQsT9nG8eGb0d+mYcADO8=
X-Proofpoint-ORIG-GUID: n3RI1XQxi_PZRrosY0aB4WE0lxjSD5yU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX45p6RcNQTi69
 apRRZqzNf7Ra9uUPJmYPCkhZzwQ0XTnbdda+l8WiRPZqDHpTpQ9rCHljfHeJSvJCn7SuvpRRgDx
 mD2w++GlEoDqseySXY4ITwayNtIiWoGMkHWoBaBZUB/q+VjxWbu3YBV5fpSBqzN1NzkNUokZ1J5
 aBvGvumbkW34f3APp4OmPpqc1yrtMOmaSsJ+YxJZvNert43SDkwfjDVJ6dQlBxF2+qjaFd7gTfx
 7+6MLYK5oCRN6JYSK69jcUiCGefpkriw05Y927b5qbCX6dACe8S/rDs6JVxfvFWPSjmKBksNyfv
 F9KCeXvanr2O/KS2dJw3mtDLoVGwUSDyEwjro0aTqOfxdHiYQ0Idtq7MfjwXOF4caS9jJPszPgz
 8L3lvoxM8CNOogijblSqQ95SnGmf/eePW9hECvuGLB0f4SvTjcrMiyLDIwNIdIJkdkXglZLLtq7
 hEXsBZ3gL43DMMZfSew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310039

Add macro definitions for virtual channels (combination of ADC channel
number, PMIC SID number and PMIC bus ID number), to be used in devicetree
by clients of ADC5 GEN4 device and in the "reg" property of ADC channels.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcom-adc5-gen4.h | 96 +++++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcom-adc5-gen4.h b/arch/arm64/boot/dts/qcom/qcom-adc5-gen4.h
new file mode 100644
index 000000000000..cf94e3185e21
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/qcom-adc5-gen4.h
@@ -0,0 +1,96 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-3-Clause) */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DTS_ARM64_QCOM_ADC5_GEN4_H__
+#define __DTS_ARM64_QCOM_ADC5_GEN4_H__
+
+/* ADC channels for PMIC5 Gen4 */
+
+#define ADC5_GEN4_VIRT_CHAN(bus_id, sid, chan)	((bus_id) << 13 | (sid) << 8 | (chan))
+
+#define ADC5_GEN4_OFFSET_REF(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x00)
+#define ADC5_GEN4_1P25VREF(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x01)
+#define ADC5_GEN4_VREF_VADC(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x02)
+#define ADC5_GEN4_DIE_TEMP(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x03)
+
+#define ADC5_GEN4_AMUX1_THM(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x04)
+#define ADC5_GEN4_AMUX2_THM(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x05)
+#define ADC5_GEN4_AMUX3_THM(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x06)
+#define ADC5_GEN4_AMUX4_THM(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x07)
+#define ADC5_GEN4_AMUX5_THM(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x08)
+#define ADC5_GEN4_AMUX6_THM(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x09)
+#define ADC5_GEN4_AMUX1_GPIO(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x0a)
+#define ADC5_GEN4_AMUX2_GPIO(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x0b)
+#define ADC5_GEN4_AMUX3_GPIO(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x0c)
+#define ADC5_GEN4_AMUX4_GPIO(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x0d)
+#define ADC5_GEN4_AMUX5_GPIO(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x1e)
+
+#define ADC5_GEN4_CHG_TEMP(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x10)
+#define ADC5_GEN4_USB_SNS_DIV20(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x11)
+#define ADC5_GEN4_VIN_DIV20_MUX(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x12)
+#define ADC5_GEN4_USBC_MUX(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x13)
+#define ADC5_GEN4_VREF_BAT_THERM(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x15)
+#define ADC5_GEN4_IIN(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x17)
+
+#define ADC5_GEN4_VREF_BAT2_THERM(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x1a)
+#define ADC5_GEN4_ATEST1(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x1b)
+#define ADC5_GEN4_ATEST2(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x1c)
+#define ADC5_GEN4_VBAT_2S_MID_CHGR(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x1d)
+
+/* 10k pull-up1 */
+#define ADC5_GEN4_AMUX1_THM_10K_PU(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x24)
+#define ADC5_GEN4_AMUX2_THM_10K_PU(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x25)
+#define ADC5_GEN4_AMUX3_THM_10K_PU(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x26)
+#define ADC5_GEN4_AMUX4_THM_10K_PU(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x27)
+#define ADC5_GEN4_AMUX5_THM_10K_PU(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x28)
+#define ADC5_GEN4_AMUX6_THM_10K_PU(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x29)
+#define ADC5_GEN4_AMUX1_GPIO_10K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x2a)
+#define ADC5_GEN4_AMUX2_GPIO_10K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x2b)
+#define ADC5_GEN4_AMUX3_GPIO_10K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x2c)
+#define ADC5_GEN4_AMUX4_GPIO_10K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x2d)
+#define ADC5_GEN4_USBC_MUX_10K_PU(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x33)
+#define ADC5_GEN4_AMUX5_GPIO_10K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x3e)
+
+/* 100k pull-up2 */
+#define ADC5_GEN4_AMUX1_THM_100K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x44)
+#define ADC5_GEN4_AMUX2_THM_100K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x45)
+#define ADC5_GEN4_AMUX3_THM_100K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x46)
+#define ADC5_GEN4_AMUX4_THM_100K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x47)
+#define ADC5_GEN4_AMUX5_THM_100K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x48)
+#define ADC5_GEN4_AMUX6_THM_100K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x49)
+#define ADC5_GEN4_AMUX1_GPIO_100K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x4a)
+#define ADC5_GEN4_AMUX2_GPIO_100K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x4b)
+#define ADC5_GEN4_AMUX3_GPIO_100K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x4c)
+#define ADC5_GEN4_AMUX4_GPIO_100K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x4d)
+#define ADC5_GEN4_USBC_MUX_100K_PU(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x53)
+#define ADC5_GEN4_AMUX5_GPIO_100K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x5e)
+
+/* 400k pull-up3 */
+#define ADC5_GEN4_AMUX1_THM_400K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x64)
+#define ADC5_GEN4_AMUX2_THM_400K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x65)
+#define ADC5_GEN4_AMUX3_THM_400K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x66)
+#define ADC5_GEN4_AMUX4_THM_400K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x67)
+#define ADC5_GEN4_AMUX5_THM_400K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x68)
+#define ADC5_GEN4_AMUX6_THM_400K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x69)
+#define ADC5_GEN4_AMUX1_GPIO_400K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x6a)
+#define ADC5_GEN4_AMUX2_GPIO_400K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x6b)
+#define ADC5_GEN4_AMUX3_GPIO_400K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x6c)
+#define ADC5_GEN4_AMUX4_GPIO_400K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x6d)
+#define ADC5_GEN4_USBC_MUX_400K_PU(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x73)
+#define ADC5_GEN4_AMUX5_GPIO_400K_PU(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x7e)
+
+/* 1/3 Divider */
+#define ADC5_GEN4_AMUX1_GPIO_DIV3(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x8a)
+#define ADC5_GEN4_VPH_PWR(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x8e)
+#define ADC5_GEN4_VBAT_SNS_QBG(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x8f)
+#define ADC5_GEN4_VBAT_SNS_CHG(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x94)
+#define ADC5_GEN4_VBAT_2S_MID_QBG(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x96)
+#define ADC5_GEN4_VPH2_PWR(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x99)
+#define ADC5_GEN4_VBAT_2S_MID_CHGR_DIV3(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x9d)
+#define ADC5_GEN4_VBAT_2S_MID2(bus_id, sid)	ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0x9f)
+
+#define ADC5_GEN4_ICHG_FB(bus_id, sid)		ADC5_GEN4_VIRT_CHAN(bus_id, sid, 0xa1)
+
+#endif /* __DTS_ARM64_QCOM_ADC5_GEN4_H__ */

-- 
2.43.0

