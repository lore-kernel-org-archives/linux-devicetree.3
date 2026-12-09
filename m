Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834721;
	b=XrAZ6Rg69jgPHSf4qmhOXxrJwVVaWvP4m+tyCs2TsQDjvtK/27/kUdlD+9gn0KJkwDCj
	 NpdFX4AZTI0JYXj6tVoIkRRQ3tUe7g502Tl5uFhFEgfnxqvTwqzdbs265WO/NDuKPU0Zh
	 kpxOd2IK+5yvuRv/pAnZjvn9mSIBWAWbHjgMo4rlyx4nfdCpyfjS8IstGgio+oAKLEYrr
	 s/siY/W6c9CeNO1j/Je1UfZQRyKBgtOqNEQ5Mq2bNh9Oyd7+91BTbAJGMb08zOQD6KPDv
	 GAl7FNr8SN1hcu2lmo9wkGbguq4dBmePLUQBk4123FhUwGKJKyN2FJWpPmfDnNrO8Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MidIfZj2FjhqHEn0m2x8Nuxy/m4c52b5aKW8nhrHcUs=;
	b=NG3J8Pm4dPC5uloDTwz1D8NDdaQcCNEFXqyGAeJBN6R30+RmIN48MqVPONhbU0PH0jJ7
	 7VG7qCSKYH8Mp6kqOvcJZsBIK0J01kRS9GolZX1c5D2eDO00jUlAauXTB+hk3gvdII7tW
	 2iJYTM42Oyq026BhAJ6mRRFz7YBcg1+3D3gXg8dD+WQq7siQs1MSSj1A7UlN/t6GpeDBT
	 IidpCoC3CHj12EFKoMEUdvsnbrN8wR4DfAaVrQMzTr6a3au4/2G8jjuASPjhzIgwxk+7W
	 0fNNWEL75oM1k5Bs6u17FV2FGbxcwkwjuh0kXAeXIOdxTWOVNPpzt180c6U+RkMo1Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LTGalSHe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZldjKeQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A821606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A821606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LTGalSHe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZldjKeQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FjV4e2567478
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 16:45:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MidIfZj2FjhqHEn0m2x8Nu
	xy/m4c52b5aKW8nhrHcUs=; b=LTGalSHekV5i+sYYAR73KzdXhMuaHUPk4kT0xY
	3AIaNd5W9+GbqLAioJQ6yMpjGhbjVdr+PlE/95M3UmwKgjHlTymQdAGH48sVCRA9
	OaF5V13LwSqZcU0H6OXnKbtPCtTcrmPCfTklwwWe5eU6El6+/kqGWsZQkI0HhR8N
	3Xn22kj9QFuY9WzM0Nk0fUjx6TKqVE6wBIeVo/5bINSXjPHu8LcITjW8VdIn/kXH
	0uJajR4EGUWaT+ALpP2e1mONqsgDNV/V159P/2sexz/hrzJrTixNtdwKIYETqgSY
	y/2N5vYK7z1++nDvB5i97T6wGTbQb37nQhdpu+UUqy89ZmHA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerercgu8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 16:45:20 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2c5f10ddso18164961cf.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796834719; x=1797439519; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MidIfZj2FjhqHEn0m2x8Nuxy/m4c52b5aKW8nhrHcUs=;
        b=WZldjKeQFcb1JBqgMlUCBdhxmp/mDiNYx5Cxe+VM6JcXv+hJ5I4F4S0kwtZvh0Eljt
         cjd8Rdk6UdXm05q8ainVQXVwY7CvmrofsciNLtanq5I3EHJJjthZPTZtIcTAQ3gQQOmr
         Uq+PXMYQZ32CBqAD2A4xIyOg2QVxi+J19BDmmLqhdVubijozKiLm4GhMUGpHcWw+EmCZ
         ekG8mF+J95NOZis0sKOD3sLDfpnAQIy1P8UkVsTyScZmG4kr1/Sxf25UV6EOCzVkv7hu
         a7zU3h5pvmEDNn53DOKMBXEhEIJsB7cVGTxUYelt6KMZKYzrzknfl1hX8Yr7uSMGIgt2
         ZxWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834719; x=1797439519;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MidIfZj2FjhqHEn0m2x8Nuxy/m4c52b5aKW8nhrHcUs=;
        b=aqQMjPryJsIw3XJmAaykuuL1G7Zw47Go+jaJ6rKQ8j4QaEYGiZTw2I5Him0YL8cZN4
         L1ku105q8xBm6Xh82bBZVCC4Ym7oBsAt0n6sDEe+n7v0LbtnKLNHlhOOOfKWiLBOcjOM
         M3bRwAfvocfNKRjEhcyQwm3kjEJbn9JYLilehLxjkdJSkv3FcdcSeYzYT0KJ1Bxoy1oI
         Ae+orwAJZxo2mk1av7gqiakhPi3vlX/1NoXFm7wAdoYdoBY8EKW511zmnoB1ksNZg6iq
         pJs7T9WTwpyYnF5KrcfE1hKohWFPMHmlrjNt2NJPUEi2fw/1/akrg0Zy6va12g85YjxF
         Ro8A==
X-Forwarded-Encrypted: i=1; AL+hErF5okTCWGQpeoLy4MM2B8D5EAWyZny8Tc7JcXc1t26pxIYy6S8JpHlzQSMUM+KFaYWnHE+4PVOEa0ly@vger.kernel.org
X-Gm-Message-State: APuU4Z+8XiGPSsae5oOdbb/y5V8+vtMfBVDKrHb68PIl6Grt4mZWkNx5
	9+97lZ1zjdblV7Er/1cCOOCVBZTSi+hRuNV649ndCxtq4gA8qK7B41gYX5lEiZOr/oTQWA7oMjh
	8T/thKJYhnS7Cn8zfzDZWfCoDV5UjspPDqfJVe4zqD7FL2/m2IVxjfRDTm9cN0ufe28yfKmJb
X-Gm-Gg: AZFdTZf/Wxlj7A+E3oboqohMfQBdumxqL6CaKCwG6JucDKWTp3HlbJKS4bLuAzri6m0
	btutpRUdP1lIZ13KZFdDskdSAnazDhHte1ABScIgNOy6Vt/T/A3EXx2YPXDB0BtaLg1NcUPfpsK
	/Jzu3fMehggB8J9s2VsElJe8MrkndrImy27z2i3l2E1M42wwp5XD0TGzbJRlt25MDp+c9t9yZSV
	0nNY1lkhHb0iwhwyQR9+IPv15aaV41Ltok7WzLOex/8fV/8W8D5piU3AnwfrlSfVXV3zofEivnC
	ZJtS1XkJargKCDmhrQLKDqgLM7yh8slXwsMGk91tqwNMB80Ftq0DABHRwhGVkmHg1xn4x4uAi6l
	oDaaXEL+pNkIBajTm48jtNM+dgWrduduWaV2+w8Se66/BZ4TChNDGIn5bDWi4Zk1q1o7/yNA9bT
	2X/WbdEbiwdvTnWl+S0nRtLpRoRf0b0M5dKFzX6Zau1dWBysXkUxamdJYn9AvBbkI=
X-Received: by 2002:a05:622a:4d4e:b0:536:6013:bea6 with SMTP id d75a77b69052e-55e7d957a0amr49247871cf.2.1796834719097;
        Wed, 09 Dec 2026 08:45:19 -0800 (PST)
X-Received: by 2002:a05:622a:4d4e:b0:536:6013:bea6 with SMTP id d75a77b69052e-55e7d957a0amr49246791cf.2.1796834718357;
        Wed, 09 Dec 2026 08:45:18 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19de282asm404905e9.2.2026.12.09.08.45.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:45:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 17:45:12 +0100
Subject: [PATCH] dt-bindings: crypto: qcom-qce: document the Seca crypto
 engine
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
Message-Id: <20261209-seca-qce-v1-1-54d51b39df7c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJeFGWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3eLU5ETdwuRUXRODtETLRBMLIwNzCyWg8oKi1LTMCrBR0bG1tQD
 5W8v+WgAAAA==
X-Change-ID: 20261209-seca-qce-40fa9a482078
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1042;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=pMDC+AQgr31yX6BsoMrAT2oWHhX04qRKXiVDMknsS8o=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGYWcCPo644COZvFhi4mVXB0XBJVUWrWlQUWUv
 6m/vJjGaliJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxmFnAAKCRAFnS7L/zaE
 w5DhD/4lXL2w/EyIc4uxFp6Q9TMHPYUbjGnBRxxo1cXfhwXEKNpGFIgZ2Kmyf85lR3FqlfM7TET
 oqtWe4GCAey87YtJYE+8rM9lqDb2MgM99KzA6WqpLDf9nkQSJHJ8Lf7c+YVtNgOxzXEt67c16IJ
 l53GOOrfy4vyMEzpYHoAv6YG5lSH++daXWwea1XB0lpVdTdprqHQ0xyuvqVz6f+iTViWC/Ce5MG
 znMx+aMVw8NlL3m17/mwU04CeOM4tv2iMLmnLU3lF6U9lRcWtn6dUExJJ+o6G4M7ITHFulwgrCO
 VwE8OMwTrBo6qje06xC5UHLjtart04ivh2oWOKjbBg38KqCDH1zhrU+VfSTGash3S1uIuzbD0N6
 w3kFbhglXkxazs8Nx68TG0PmzPnSMusABo8S8SllVK5HSTZWIG8ljPBU4vIrLdLBqjAdtw2l9df
 YsbO/bwX92yuKh//hUHw/1oLHEG/yMhDxoQq4CVP23ST9mQwsVPeBBgVLUbFLfTh33ou7veEwN4
 2gwoF74/J7hrrQnEr/b9iNtiuOCVEkKMfCwPyHhfkx46syJ6RfdP+nTxhfF5hmmLCQTRN5DzC9C
 bOW2imhgzC+gSHL8Dujype7Qlc97nO+WMCdEYs9fA5POUXuSEGWCoW4MIl4uuUYvj3JErduSjSO
 b3iGX6W4XZDH6Ew==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MiBTYWx0ZWRfX2brbAUS29GxG
 ZU4ynwEMA6z59J/jWUj4ob+q0kPO6TXacBC70PWSa+lMqfnpuGALbtqWAKn7cs15tkjy52gCX/G
 MQBZHWhu9+/FmlWt7wRcAXaFP/kXZI7a+/hXuNrF1zinumDKLtWXEo4tlIVyOQOhD5cGYuF92SD
 HQbVisVMzifrRqINqehx8DTs3ZnsjU0RTc0a9Qq4+8/wkzbSw/WmhkDHfurZAz1XvuIHB1KAiXy
 zlciz3kmTcG6HPIWic834ZRdWn7R9k0jooODOkkj20YN+6W0Ybxu1gps/l/dYyt8GqNGej0AWlW
 216NC2NsS/xprYIxsgARrgTpY4fF7So+/2nnjfD+u13xe+rjsxR7IDymKwLSNRGQRICmJx6/8JX
 8j2b9cGLHWPas/L1TUQcJjkR8fi1SbhJADQFbUTPhQOpPIezk+RrI/fixJUMx4pubaH906paeEP
 lYOmnr+bGyW8gsvvyRQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MiBTYWx0ZWRfXyAYPiHSWdTAE
 957rBPWSbYu5CH1h8DiY4u/RBqsXrp87TXHEb6cym+snoFcp39FLhg+KdUAWDL/COajx/mP4+Gj
 Vw4uv+J8c2ft1IzONhNyPcG8hlHKopw=
X-Proofpoint-ORIG-GUID: CyqojumllxKxjJgm-lCGy1X8jxXV0P93
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b1985a0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=h5gHgxiVUI2Gz8ihmKQA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: CyqojumllxKxjJgm-lCGy1X8jxXV0P93
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090062

Document the crypto engine on the Qualcomm Seca platform.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/crypto/qcom-qce.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
index 5a653757ee752b004d1c9778e512b74ece469f36..f0aa9612895a02c98da5bcac1faa97ca5aa389e7 100644
--- a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
@@ -54,6 +54,7 @@ properties:
               - qcom,qcs8300-qce
               - qcom,sa8775p-qce
               - qcom,sc7280-qce
+              - qcom,seca-qce
               - qcom,shikra-qce
               - qcom,sm6350-qce
               - qcom,sm8250-qce

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-seca-qce-40fa9a482078

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

