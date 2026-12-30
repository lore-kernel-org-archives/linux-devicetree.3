Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621808;
	b=W6fSRoIas1LG5WubpTJkuWuQfyQI8pu8wvd21l8B+WqrNMxWjhnLfGRBnf1nop3IT3bB
	 PEBxAdFFHjXdTdrIij5G/A4WpBJe9LLsD4WrhiA+8yLPIrCflClJoN3wpGYqiXghcmXfA
	 O2aqXzalmNyogiIXzT3EgcgP45KPogzZOs+aPl2FV0yI377EChTYe5q+jecaBYX3RvGNb
	 yknCoRe+3MiVo8+KgStNP2ThRvxdD4yTE3RtsbA426iIHB707l/mJADyTOLyxqRW4BYen
	 B0JHHd8IS7atdaCRE5cTGihLlEI6g9eDqX8dIC9vsTu79Tno0Y4JndHU6mGAF/ojeEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=EPlmuYlBwAu46Mnpklmv+WepJPd9cDEVIR+oQBRAcZVhQ+wlKqMA73zpMNMIF86uZfAO
	 WEZPP30d4cSXVz/l3tjE3YT3lz0TAg9FXXL8hyXEsEZ1vxH731C+25XPSYWU4V9Cq0t9E
	 2x0zYPLizjE479ZodxulmiRrkpw4KBlGNvEkRwn27NZLCj9E5ZYqqif16PZ9qHRK6R2ZB
	 0mU1fqy3PW+XStactjfti3oKpgGuWmv7c0dkNl+SmKnFxs5Dbp1wRtwZA1V4IBoqq3VCx
	 iYrpZgXYYJbYPqGkOtB8Gyi+S0uvtcZl47OBCsz5Feyu0ByUvPccSOwKLmCIfbZrXFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Juhxnlrz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjbxpP9K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5D2606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5D2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Juhxnlrz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjbxpP9K
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aRrh4016886
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:10:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=JuhxnlrzGu0VCidx
	ZbxhmzF7CaF+ksP5Pv2kOKjXjVUFjVOD2lkeaGXEQ1XWL9O7tbu9F2vDaNU1Glbe
	gq48OwCVBTD9OjXzi7S8FtgqZJT0tA4IaQEV9I0K9PHDgL8hM9AGULaObi8TTVht
	L5YH8Rp2uoU1EXKwmFW+mOT9viudGLDZb6g4E/txzrsMLC6LLfDmJZHvsuRgDYXo
	yFbtjAtUxoWqdescKNrLMFqHPM7Id/e8fmniShnqA1skvHKhf2PYi5jy8TKmwoRC
	uZoYZE9ryq7drAsjrbGwlpq/2urKmqxzKW1r7oJgU8FhagbVCqYtFsmcYNv3B97D
	amZgmw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawhsc3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:10:06 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f775b08b46so52553165ad.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621805; x=1799226605; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=LjbxpP9K9mTuWhYLsEDfyGKdHcLOQRVZaeAagn5Qt6VAP6pOxVSzaxxL6hIFZZERYK
         JME8klzmyqKpvGc3f2ttWNDYWzc7LzWlNnIaUk/QTWSP/RTLkz68m4q6HQrO+LBi1enE
         GKp4PeLg8KmBngAYbryUr1YTkzjF5UgDvuhtTHKK4JrkTsGC3YX8aWPoNmsZ4svIJw5r
         PvUhCZ8tQwLacoP/Iojc+csszQdOts9a0kNLpfgpeze5lAxgS+ZVBh+LaHlmRCnPX1+T
         0ApISI+R/EcdB72SPEDmv+mzv/gm4KZC2av4u9QNXEesSjR3RfmbI4VhA0Biso554A0v
         iBqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621805; x=1799226605;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=ZffkLo37yooFr17CtMhdEFOq3MXO1+lJQHuCdhUAkJoBbtr3+VD4SKij+CmMyX1t2/
         u8Uu6BjH1ZTgIo+JFDwrF/imc4YxcjOcR+e3MdQiq00BhINanwg9qka7AwILUSFotwvR
         uzZfDCFrjdV0cxmCen05oixFL9/VtubpjLQC/B97nARfBHRdU0kUCtrtWM4vIkio4V1W
         uy/M5pcI4sROHY2ouTiaby1f9WwJChNexdTnR1/Lgd61JY7CQvo0dQe+XDUlTmI01UaZ
         LYkQ5nPyKZbePkz3nG2Sy83kCWkkueWBRZUgzwh51ZX1f7RT1/Lsr70sY2xdaEiPKzV2
         hFww==
X-Forwarded-Encrypted: i=1; AL+hErFlVfcNmNihcA6Q28cI8ONEy5eUnBKDTH5oEcjwp3pSCwXEsH9j+EU/luPocIsnpmFkycGMn5eM5Eq+@vger.kernel.org
X-Gm-Message-State: AB4q+uHwXs9/IAr2y4/vl/cUnkKH/uluaaOiKS/ufxo67n1/468iZ3m6
	xPWd/HR86DoYjB03Dc4z0HYrWoispjOi2J599b/ZgOcSKS6XoBwUh0KvSfHbR+lHbryENbaj3gu
	dqJZQuHtqgToYIQzqgw0oM/UfLlCRtpN7Se/M9oLIG25pMcIfbW1C9A8qgZuwV31g
X-Gm-Gg: AZFdTZfgHxwnrFhUYF+bqcMuUM06pLqUV5k5pqHJhX8ufW5foOBgdoG099xA/lnYcGn
	zcqum+va0u1yxx3OCkj2UT4A6yHI7stqcn0kuZ/FSInvKOlW5bbahsUtAAzvdzgUlgKUv64qIDr
	cuAaSuskfUKSFqhyiVv9bMBMyIwaW5NeF22fOXu1n7BEk/XYm/0QV5hFFZkIlJZTq0BskVzAIv8
	ihqm/NYTKXG2ELzZDLo73q9tSsXVl9zuKE12EOv7y4echd9708BJES3qff250iUvGwJRpPwiwz2
	a7ZhZnrmagiXphcM+TtHuAGcya//O4JovbzhkpO4/OcB3e1NIrHck91eNvUc+dv25gnVujnfLm5
	ppONl+mRNB5Rg6sUWL0g8pbsCEIdFxXZY/ArZEx922I2ujDhvnLmuIBVh4Cj8OtrcN9uUT6kjKP
	frN4u90GLEymjx9Q==
X-Received: by 2002:a17:902:e80c:b0:2f7:66f9:c653 with SMTP id d9443c01a7336-2f7722ea32emr244088505ad.39.1798621805187;
        Wed, 30 Dec 2026 01:10:05 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f7:66f9:c653 with SMTP id d9443c01a7336-2f7722ea32emr244088255ad.39.1798621804689;
        Wed, 30 Dec 2026 01:10:04 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:04 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:43 +0530
Subject: [PATCH v11 1/8] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
 compatible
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
Message-Id: <20261230-pm8010_i2c_support-v11-1-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=YrJIBA8QotytY7Bv6n4TLdHazjzaIyAGelHpUyeDH/vjvpX7KUdm+37xetEcv6K5THnZgqebv
 CHKYjYWjRvPAfHAjnM9rJziSf73lelZfXjofG1IYeufUA4N/c6BU7+N
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-GUID: ePm-oBGxuEya1GHZ_jRLT2H3PyoNDh1B
X-Proofpoint-ORIG-GUID: ePm-oBGxuEya1GHZ_jRLT2H3PyoNDh1B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX9R6IH+7XbjSq
 nu0WQ9/YlugCQSEwsfw6gThd/XDAc47FOKRP4sVTTC1jnov4DPG58Q7Rv60K3LBZMVCaTtEy6Vt
 emjMZSUnUOST8X/uAlmlaCVinGbJDDk=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b34ca6e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX/fwenfJlDSlM
 r3k+jJh1Mt/HpS3fnZN8xd+NbjR4Movpkd57SuqgughQohhyrY61G4ly4mPDzb7jxeqm89x+ZRg
 uRR7PFEhe9L4vCEOn4hDgQq7RvRpa28/qJzv0uCTQaKJo1G28NHql8D5T709LBoeekzg29TNYJI
 e5UJNrd+o4nJRFx0W5vZuhjB4HFTS61R3q9XeW60vwtQ0OHVybqj28C3pEleqXrd1efvgluevds
 WclSUGFrx/51NxvSGVbfEmdcenW9Wfipvf6cHGXauEXwDc903OiN+K3Z9+qakDTvbwi/7FLI7W+
 oue48q28zfDerCcC2Vye9apQHBuozktke2zTKsBlbMhQaEvrm3ssNfN+o80PTD3utyLlk9hh5MM
 Y5BMofaVG6nisnXTqAL8ZUqPTh84ANng5lp2l94qBw4j9hAib7jJyVCh7fCWLkNIb9d3eEskkzQ
 lEz0bfy6lhaQ0pYBMDA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300034

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

