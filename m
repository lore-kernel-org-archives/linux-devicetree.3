Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876283;
	b=DUvj9jk4y4DVT7SRkKnn8r8ydEhD2KbF6JR9lQyjj23bs9cCATXDR+LgCY5TTswjJCKD
	 g275kc9yYd/BvLVx3Ux0UY/64ioTKByYuSaMCRQDmoX5EIXolwFeNJcnso1INo2AIIE1w
	 mSwlX8VzqFsd6tVHVaIXz+LxRxDJFAXr69R/aysYQHVrAL/W50bG9v246v/VVg8LDD9Pz
	 jeufHcnnmA/fj1CADK7d1iAgl3lAOLmrvYy0jNR24iWN3+Ve+jl7+34FalCCnanTT3H6k
	 wboH7l+8fkM2YpwPLfzF4E4GU+FsJkTzvogZABRho2iR++VlgKBxrb4trq86rhUQsjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876283;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=;
	b=W+2PZnR6mkP+S62dJShEd64sNQsYnllPKvdRljAZ4fiYiZyBany+RUfeJzHEDnDHHb/J
	 dmBnWIDJlIaaxvON3NuBvYqTeDKUgeszzJzLe/96W7Y8KNpcyJEk38ydKpEKeFfTujR/t
	 8Vrw7O1n89tRebJDsE4QtEb/g4RuCxIW0+hxEXtB2yR3RHiERYBV7HuswZbVuHWxFio/t
	 0z8EugcTJaUgCHUU7/nhdYRkyMneGkzZ0x3elBlge8g/206U2GJJKwsLFrvNFS0P7SiYS
	 rYIgloVY1w4QtqaUQnuN9pSKZ6q4ysUSKKO4QsqkyVdDuPFtjShtRfiMfxm/a+/PzjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eKOVMFLs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atjT40AV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988C86079638
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 988C86079638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eKOVMFLs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atjT40AV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFRSOp405786
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:04:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=; b=eKOVMFLs70QD/hnu
	90KTd39rkQbwpQp7wi1mxOmL3xflHAx9wNx2N0o4SmF9MfWQS+C1XPpTKbQDuGks
	jo8u+jV0FCUdXZkLjLRpwn3fqW/b6+B6OOFnSUdp8f3n0FCh2DGjaVVBaEM6UVMz
	NrZSDl2Wxhmigez/TKlb6IbxNt4SxyoLNZakVoPu8TFgIkS1OI//MlELlhRsd7Ae
	Z83OM+zcXl9AII4L9hEK7dwVWe5Ng66Fiz0gQEW78yHAQSMqq4EPk+hOoG5Sa4Lz
	r42ZLZl4HEMV9G/H9pG/ZkZfDEN0q4glzTVsznClWY0QzWnc3w/RtuHrKJA21kx2
	r5FEsw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6tgtm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:04:41 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71b09ea9eso734395ad.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876280; x=1798481080; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=;
        b=atjT40AV8/8aWSJymr5o4+1+ICVov4zq5S930jXPnk1X2HlvOjhWdIrZO7cFmkSH7q
         gjplOseFlaztTbz64/CQvvr5+N9ycKXdwyK1/u7y1W+IhsUGrMOIDVfdhWOAKviZZ900
         EYYcT63kMmRalKBhNoozpyoWPam73SFAartMnBaNL99Mb4tciij+4CQvLfWq0Riz+hqu
         9qMWUuJoLEtcdaqLN2SRbVA/mOkV65QcMRCwMdWz/XZyU5grnUAWuP5Adqf04vgLvR6X
         cXB51XZoVjQ7cCiMXkJwp/0PJ/wWpxcAfiB2N28PVxkRqDMrbn538kgZXS9VMsHK6teN
         ZFcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876280; x=1798481080;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=;
        b=PyRDED6oR+SEnM+pLss/qBLwfZnGLKLMu8Lc+eC0kOe0VzC++nzh8lAce9YxB/psHd
         gepyj/W0aTGk6iNMqSgVsMPDxiV04b2U6RqLv3y0xVLoBg6+jOdtkq8a1g0Pd/Uh5W9j
         M+l34togN/GW75OuLvVQu/WKaAkrc4Cw7yBq8zt4TimqXUlnwaQZar3jP0VQdvSn6sJm
         5gCwfuRV7563QnFA1efZ6lkaLdJ0Ka7SixiPjFNlAf+Oj2xSTzH9xFEVdm2j6DMQtQ89
         1lNelwaVRcfEhWpLigTtsQ39tO+87P0n3/3Jfhx/7kyUszHePQk8YqKpyDUDdGuW5Xkq
         SKFQ==
X-Forwarded-Encrypted: i=1; AL+hErEwNhbC7ohE+xKD0DNVTOYARlq9BEMBqPK3kI6PkhM6urGPY6ZJdgsV9j0J/j5T9/C2diqPV0nypWTK@vger.kernel.org
X-Gm-Message-State: AB4q+uE/kpU1hoVQ0HK2j/0pT0duc3KBeU50lecsX/0YjQXW0U5hbnUU
	sZYbBc2DMDhIUTcvZXsgaXVwglbWIZ2A0INI3bUABEcwHhw0ffWCNB9uCcgaIN1Dt24cvag3FJJ
	Y9TNK7CMIN+gExVAyaEvM05TD9nxIfJ5apCrgRB3CVOD35AbuhHpELFz0OvvV+z8Z
X-Gm-Gg: AZFdTZcggyEcDRTaCZiyPJmjPuWYGTVCNN8rydsHa4rs2GkAxAlt80o4H4qULWEDohO
	4DsTrcuYhRRPjulQDDfA1/scgGXjmsuuvL1+IaVZ9AFyZxi/sMrm/zurL02o1miQE9Izdc+x2KD
	L0t6m2Aa9qqCLac3aSp+TFTxLH7CdOxUz6GTxMKY3z9xI69N1B/aFd7vVs4tP0AvOYPGNkppXzY
	Ojy+hJYb/tgyJvDU478GhxInnaVceCHG6pMmQKGyn6TrW+5vAVpqdC1u/CjRe3r3S28VjlQuBSX
	B0Gh3gt+8mkbOxB3PqKRrK/y/XKsBJw4qNbeCoId9VZ6wh/yZfF7t4i1d8aViJY1phiA0PzFyVe
	adcvxOBHyt32dh0EomtmTQcncDE2q5C4LtR6nbOzrnKJ1+RtgPqKf6TDEEHQC6P5BsTjHvU4oTG
	V/oNqvw55X
X-Received: by 2002:a17:902:cec8:b0:2f0:3d60:9165 with SMTP id d9443c01a7336-2f590b3326bmr69101475ad.11.1797876280462;
        Mon, 21 Dec 2026 10:04:40 -0800 (PST)
X-Received: by 2002:a17:902:cec8:b0:2f0:3d60:9165 with SMTP id d9443c01a7336-2f590b3326bmr69101135ad.11.1797876279976;
        Mon, 21 Dec 2026 10:04:39 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm50245655ad.21.2026.12.21.10.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:04:39 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:34:14 +0530
Subject: [PATCH v2 4/4] arm64: defconfig: Enable the Qualcomm PWM driver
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
Message-Id: <20261221-pwm_qcom_shikra-v2-4-128cf98b2ad6@oss.qualcomm.com>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
In-Reply-To: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX7HVvgtZOpwqz
 HmXw6CnasPNntmVo9AMyCD7zKcw4XRlwOH61gNYvWlGXXjiaeq5tsn1NcpI9RvY1CjhpqJILH3A
 g12M1tEnvcTumvf3HbtR8VqDIeoOTU8=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b296a39 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=sEiqxstMgsWj4NH4F_YA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: 7qe6bole7y4L1e-fqNyv0cmKtSLCaMT8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfXwwjKaXsXtBvK
 oTbvqnAVdJbTU/SihhHRgBf1/qgySbIkQFeTfVHCXCK8GcmT46JCAKOAoKxoKa7LxGetW/6lKH2
 MA9isH+86PSu8JZIvDmpiMbMrSF3sD/DmMedAdhm0hOKGsp4HWylfSyVVr708oGw2izNaqxf5qN
 KWz0D9KvwbFUmLda4HzCsMBSFlji9O9iHnik3p+t/wszKCTWsPR5/7IVcHKmjRUhICG80CYVH92
 p4HvFJ+prLuCoi0mXDrwvY/uIuzsNB8/nWXhaNFj+w9jY0k5SeFRV6P4OdwgE5OhEli65VTCwpS
 Ui45+1ZuZy8Q4odmDATfqTNUdvrtKU4GKb5YNj/LE2tP+Meo3uoL6uSnn3kuABJomEixjr9NAfl
 AIssuGmCnABjRWK8nLeLOWMc9cxQRaxl+/kZ+ShgkclSlEltKvBdIeyTVsN6TRZJ56ZOjORHBOE
 qHTfUqofoz6a7CP22Cg==
X-Proofpoint-GUID: 7qe6bole7y4L1e-fqNyv0cmKtSLCaMT8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

Enable the Qualcomm PWM driver as a module so Shikra boards can use
the PWM controller when enabled in their device trees.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 40202afc5e837e7be16212b8193dc84a025ce297..427934902067411e218decde97fc5467ce7780fe 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1627,6 +1627,7 @@ CONFIG_PWM_IMX27=m
 CONFIG_PWM_MEDIATEK=m
 CONFIG_PWM_MESON=m
 CONFIG_PWM_MTK_DISP=m
+CONFIG_PWM_QCOM=m
 CONFIG_PWM_RENESAS_RCAR=m
 CONFIG_PWM_RENESAS_RZG2L_GPT=m
 CONFIG_PWM_RENESAS_RZ_MTU3=m

-- 
2.34.1

