Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533442;
	b=FpE42gv1ZPW3u6nWqiLjyWWA6cKaGMYWhqzgv9rASet4+dH1N25vSn2qMLBcDk/bzJMG
	 R0Ho5MgnMGUGaF8dlvXjuCt+Gu9RKEtWxICKkVmKMeCV+nfnjlt/fuxAOG1jObtjsz8h2
	 vQ6av29YRYe6lBHxrgp75w57QXlBCJcqc9MiaRqUDJOWqzB5bKtdVKpspVDpFO5sgg+QJ
	 OoQ2qGjqkZCEmDEJo9OrxKeBLmXHZiX5ol4W2grSFtcEexKNZ+RDuxxWRlomWbbnreh6G
	 V9MGYwbSn+txxvHcqEorl0L3D9b7asivB4HuWxJ4f25Fl/j5rSOf90y1dWVRe4Qhz9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4C1Yxe2+1rmESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=;
	b=bKiSzIBiK2qdGcqLn49aIhywfvf512YMmWhk0gbjgEDwCSvtFPJH7aPtlBI+CPE93AZY
	 T9AoMa76O7jUWQmfCTK4N96VXiVKCZmWWO3V8td5g6l7HEtSvNOIIr2o14D1KWPhzIJlo
	 5+t1ots+/aHuRJ+KLrRirU+3FbWnA0ZZgvLqft2icBhZjPcXsNOHTQhZAEkHqH39QVE5X
	 1Bek6hsfSVGZxIR0rimViqToH8Pl31fFCP/Yv8Pn0ZH/CAafv482dSA+GMruBrv/6GSE9
	 nHnq2e4mxjeXwvgf40ZBE4iEvPysCduc2aXq6CIfbgqQXEKp2PT//dNWPosRwoUuEig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kOEByb7f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0tbDycF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAF5606B947
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EAF5606B947
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kOEByb7f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0tbDycF
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8SbJ891001
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:50:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4C1Yxe2+1rm
	ESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=; b=kOEByb7ftef5r5wwfoxm6exY9ml
	vUmxrJKeQvGji9RwZz6xcEE+sDUZEvAOxucl/+cSGzUoB+NIy64ePoVfHNwaQ+Co
	1tOmH3HwYO+S7G84rRLmipEIk9SvHGfwDI/0r4ZAjMGagET11RE1bzxjJOZK+zih
	gXrB5AMxC+GgVgiwwy2VeXJsH5UulANBLiyKIpy+04NaBQVmGKySCKfXmEKSQ9eE
	Bwc9oRxe7GWoI13QquAZMoBMyPLQYP1TKbldYCyEPjwpirwF1VC7FhvSeV373y1L
	SXGfUCodgGz6MaGXYjYI/+HJp+IWDrQMV+Mifoc/tMu569lhpFIY4fA1nvA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s20w3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:50:41 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f53b32627eso15404435ad.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533440; x=1798138240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4C1Yxe2+1rmESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=;
        b=E0tbDycFTeqLrG50R2LW6Q9ZPrY8/HbhzVwqKaALjF6E44gtqzcDPu68rImM1bW0Tj
         Sel9BBZLAYzlOJn4z1krrgDnPtGW2OATInbAeX/t3INZgmZNs9W0FJ46tSDCljMONdDz
         VSrg2d6/BwDNWZKlpfhHS+syBX6vOch9iuLxRDppMqgefaS95hD1+lM5QdEUYw934+34
         Aqs1hSXzlfnQKpn64x1KXBEOG1a16r4ZTiae0VVaj/jr8bFhvFweMTpfPZFYZJ3RWcCs
         hsScbM9jjmj7yl5TtyHeQHvg6MTpmPBDDpRIv0cyKFoyyXn2wWiK6bktlQhf2lpvDVZy
         xD8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533440; x=1798138240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4C1Yxe2+1rmESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=;
        b=MAZ7pJCcmv+c6qT1oQYkz/AKGvOw/fYXpjPp9x49ZA64dyDA5dnemecs79+dVQpuv/
         VwJlZflK29R88ZMjtFXDbOgtaNTi/EkdNRC20PTCmNFmKR1g/8OoQ7OV7jLTf2SsEvQu
         aLsEeSnJ3whYt+2Yb8+i7ogmH13suoTefeOiUQtIrHBB1qcNoIngxIgU/04CXzYqnRPT
         fCH957dgxsaMQ3Vw0jjpZeJ3rYtcsPayhcX1LGjnyYc2hwimSFuFn1B7GOSea+sMqMT6
         xBcBgsayAITv6Ko4AprEF3zjL7uFZD/hR9BTlkL46Aq1Qx6obCOOMkQ3vYgpldhRFG2W
         Fjmg==
X-Forwarded-Encrypted: i=1; AL+hErEpKgMq/ya2qnQa4Mr0HoLHyT0ToLqj7slm5XbokhXJJZgz160qVHsCLlRHMDtW2/IfKMl7yrv5wm78@vger.kernel.org
X-Gm-Message-State: AB4q+uHbKg23t3A8DNp0/UGy6OOXSii2zjuaDJmTzyryGTABiEkM5Li2
	fUpIutGZwcEy6z8hElahuvth6L8ro6WAGUOm0BL+lt7iQYkn+k3lCzMs3P1z65RX4vnQq1KdWXu
	6nT+9P9/m8KNLd19sZa42+u42rMZjE0Tr/zEq86k4hSMcJ/2oYk7pyA2VZWcBkUpQ
X-Gm-Gg: AZFdTZde32W74jrVNqiowsOyF1nuRlwjVHbTPa1xag4GT+wwBPaqdQ5BuOtfMpyM07+
	+9FmRyZ2+dEBufwaRWbf54UZrSdBHEUawB0nPsiA2WroRhQTclYlHwJvmnyJPZ5UQvJ3+Gv5eZx
	O6Dp0ZLowWIICBFOVXZjz6wyr4b/ZVMSdlniTn78735Pblu4o/KRkTKXvUjFi54HQAPOVjH/+mF
	6ctyBEb3R5O3cVBfobExIbCRpfk36yF/6UUmmHMkKG0fCprupQ3ksrZZ3MVmicGDgpUHVlJCi1l
	Y69LnCxOuZf7uByhS7dPFekKv/BSzxiBZsRiiNLJcZgDOEE6LL+m8kjLtJ6IIm7WTgiS+sD8+6r
	XCVHa3hxqMJb5Nrc2VqAu0PrK8C4xjTmi1n3RzrhvveLFe3xxuXEmL0gV4PkF3zx+bNiQKT//UJ
	niF+GFta+Rm1Q3
X-Received: by 2002:a17:903:3803:b0:2f5:3b4c:28f9 with SMTP id d9443c01a7336-2f548b6e504mr22613645ad.19.1797533440422;
        Thu, 17 Dec 2026 10:50:40 -0800 (PST)
X-Received: by 2002:a17:903:3803:b0:2f5:3b4c:28f9 with SMTP id d9443c01a7336-2f548b6e504mr22613565ad.19.1797533439986;
        Thu, 17 Dec 2026 10:50:39 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:39 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 36/36] arm64: defconfig: Enable Qualcomm AV1E video encoder
Date: Fri, 18 Dec 2026 00:16:24 +0530
Message-ID: <20261217184700.2460913-37-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: nHCsPY0JeVIAR3KiCxAlkdbkvwLns4RU
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b242f01 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=e-Ul9oxPhIZJ2wh5TQEA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: nHCsPY0JeVIAR3KiCxAlkdbkvwLns4RU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NSBTYWx0ZWRfX1fKz0r+arwg5
 DyeYaqKTO1RnBEpsYsyncAlqkPEsKkArETY/UsTsdJb2xi6nNYFnpNEzNa4WHgHrfohTFGgQPwm
 b5IYcIWISz60ooLk5IJI+cdVUUBW7PirIgL21dmedOFt4XuXzeaP6mTns6gvj6CFvt+bpTIH1Ja
 xaMEAr8jqNyvxCI8LPPyxtFsj8cTiqsYChNV1Oxdgl/R8JvktUNj5asWsbb7nhkK2jVm1nMG944
 1kb3bjhcPlwlukPeeGdG9rTohebrqercpgI79ZIbY5AMnB847t3vgj+2MvSGpwKHWz4FeD/SZnH
 NKM+AG6w7rNuAodPDW2AK2b1amYw92N8f3AAuS2OHpf65s97U/aAWAGFtTe8ME892hrkiy57VVD
 dT30NvWvhxAcfIpcV+0wqB2qeFSY0Y90yo8IW94/2r59psZAbe9C8WQxljr9iPDnkE0yb7BhaS7
 k+KTkZqtlhHCJF/IP+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NSBTYWx0ZWRfXxz1OkEZOwTGA
 HbBfvH6PkDhlStJ8JupJWvgx9BhkkNYSq7EkwKWj5sDcRSZQxJtYIFiYfpJn5YVhKr0hrgggblB
 9ZTPJKPeFM05ZLmX0Uphld+5qaFvHw4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170075

Enable the driver for the AV1E hardware AV1 encoder found on Qualcomm
Glymur SoCs, used on the Glymur CRD. The AV1E clock controller it needs
is already enabled by default on ARCH_QCOM.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21..543e3585de60 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -941,6 +941,7 @@ CONFIG_VIDEO_IMX_MIPI_CSIS=m
 CONFIG_VIDEO_IMX8_ISI=m
 CONFIG_VIDEO_IMX8_ISI_M2M=y
 CONFIG_VIDEO_IMX8_JPEG=m
+CONFIG_VIDEO_QCOM_AV1E=m
 CONFIG_VIDEO_QCOM_CAMSS=m
 CONFIG_VIDEO_QCOM_IRIS=m
 CONFIG_VIDEO_QCOM_VENUS=m
-- 
2.43.0

