Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205619;
	b=uEfMPIKPLUopdmCVPrOV9E3d+3fMTWQRZLX77HjmVq4cJHH28o8FZMy7qalmHGX8C2DE
	 vLUjFPAejFJTYztxXdTyvgEdWfEMACQEV0J9Kf2LLO3MyLWR80ULQFjwY3AoAJP9wPRYC
	 3Q7THiP4rlkfKjerqL5UmocnB572sfySz665j4jpOFrU0U7W28hWzjjBECSLwvibc2+nQ
	 VqauUjSzh/17ioWOO956bkXD5ypFt+8iK9YR3aDH+okjxL6ASTdV1s/0D3C04kmQ9v/lJ
	 IPObfHgrHbtnRnJGQPIb3W0bJUwJSADgkG2K+sqdrHaO4BEuTvjFNV0fsTU2hcJwEIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=;
	b=XqN5kEqUsWlTTO9sCkOhqJzLKRHf/OyEvyq9shtklXI3UMW1c7Ds0dNQAKKHUhKLVCWj
	 ghG6duiGRU7bI+4bVoFkx+Bnsk580kgYuvGc8t5D2ig8TUlqCB+Ivzr2OFbOv8z5IWJlA
	 z4/6rtayGUkfrSX2ZIY/8On5GhnqjFY1lywyQb/CgZ5pb/4bZRnpLWlrI/kCFV5nGNH53
	 iGuZt+0uZclJrSj4tamd9OdisZMPpubjY3QMJhbX7MVltjKN7qu57zUJgo+Ni4v5JZD/x
	 YlY7XR0Pd/3RisZo37uIBG1MZEPq6ghSN12xUUUpBdTD+KEdsBIRwm4Hew+ykhdAzaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jrGCyn7g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MJ6yqI/l";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7669606A327
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7669606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jrGCyn7g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MJ6yqI/l
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p90l018913
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:00:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=; b=jrGCyn7gva0KmTEu
	TmSe18jsP4GrdvVBwrOV5c8NwvIuHVv0q4UgvARg/i6mNNgsKOcJ7vO2mP1nsYGy
	MEwKkZD0tukQOizD70WOIKC5Dz+mAPhZwhAD9ePOe1+eiidQsp9rZTqwq4UyWCQp
	mbWBcKoaNF8V52EccPGW3qCzNUc2cM7VT6ANodj3sE2YXpt0ex4pDQIPIIbl8cXo
	OE5QEPV1TZScGDQMsqr5Y9KxRyfwYJ4iOz+XJX/B79FEyJjDSPK9wwXAiNHtTXyZ
	HlS7tDsLnGdH98U7ljHvh37ei/2hYc/da2p6mfgGmMZ+ceWAo+gF5/3cPYG2dFJv
	NXnGeg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0aww2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:00:17 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-920fb8b9859so196830016d6.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205617; x=1796810417; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=;
        b=MJ6yqI/lcq1VfatfiGNqlKhVKZSloW+m5cmeeS2uQTvwseEt/MtUr+SgUfXVU7BdCf
         AL8sF+/ET+zi7Go8t+95/UUqKXEdQyhKsF+CMS+/AzKDA1kE0TZ7rYysEgGNRvtzWCMx
         8Nj1dhfItG69wwyQsDPcYwV4PFj524JOzlqtaTBuVS/RYl+BbRpQPy2UXQa2CcJXq3St
         OffKKcx2AUZia53e6Q5l8pXzMlbemGZKIEMWcqNxH5iH/3odT7gJOLFIrCZMxu8ol+AI
         1SIIuM24J7ANQpkkxYdMxNf7lH1Uy0XGlp9djUCN+WiNBilIAJRRG1/m4aK4gkfQ3s2E
         ONiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205617; x=1796810417;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=;
        b=r9td0iT27tgODjVPucQl8RXDcE3g8t7rOJ/6owKIoJYDRbp5IHY13B9/t9ZTswixXz
         Awls85rsEWQD08ObrjGz3fkKCB1eDLSGxpQziTdzXq2To+dAZX4E3Rb2SE38jsPZ0/JO
         Un6MYzg7gU5zPU4Rg/nns/BmWwIXXqzlxR5pqX9GBFVYPkeaqk9WDyyhHcSIblH8Y7Fc
         EHYMeh5B+f7UO1RjoNNKS2CSrYSU26DEvRQmYk5ug3tGvo9XKarUCx0yBeMFfUwB3XE6
         Ry5Z4UOg7kt1BAv6ZVqcGe4CvsCMUMCELKNXN3UqvrWrG4s4G82tgMPc1rGaZAi/sCvC
         TayA==
X-Forwarded-Encrypted: i=1; AL+hErEFR4eqWHBWUguJzoNTNB+nW0eI+EnPFxJ4qraMyKp7J/8H3zMvxgxoD0d6B1qNJZbd2Lw5M6exjZHv@vger.kernel.org
X-Gm-Message-State: APuU4Z+QngmYtiZxWRF5e1VU49vT2tFEFP+O1jbVmZvyHZXPrwCi0P7I
	ma4fHCJoq9MDoqf1P6bH5DhpAN9KoBkpcubh0qMn6vfRi3lnS8DoQJB1a5LOB7s4Kze1wbqCwiN
	2hcDzPbz350RJEj4/JaGk7tToRJC4IDQxY+InBnrSi5NtfWQP9dvc25uuwEnwjhra
X-Gm-Gg: AZFdTZcwZ6/YoGsjhOyeeJHtvMgXz+I6h+JMpy0+fndkol71QpN4Xbbuy/6QTUnQtyi
	wqYcJwE6V0v8zlaRjD8XDZ6ddMiIQ8vzBmJonkFWy0/z1Xn9tQjTVcQOy+o0CgMeDmsP2e6ua0l
	XrUTHiK6q/8cC+VyeGBCw/enywPstdVtO22TU7C9Vu4kG+W3E1len3XT6MXlbtCWdTk3kVn1IHK
	0B3XSGQy2za6EQqBFgvZiX9L4sLlfT5xK2T4jvrj1dN7Y8rGYsQ+c9E1JeRe97zv1EMPxVXFcr1
	2R04yX+Ay+RdhZ6P+nY1MxYLdEQYvYjowUJwvZcbcpYcgRtC4Ub3dpsiq7maRoYSFi6MuCmR2mV
	18LgbydBTno2EpVuxt59EVL1iD1jJbVjNxum95sFdC+laz7UyCUJyuL+2ko4BWYHY7pE03JsWJy
	pOAT6xu3j/jsp8Zmqeiosf4lvG4NE+sxbafNQKbKPh6Q==
X-Received: by 2002:a05:6214:5243:b0:920:fd83:6976 with SMTP id 6a1803df08f44-92134b3f391mr750028336d6.50.1796205616882;
        Wed, 02 Dec 2026 02:00:16 -0800 (PST)
X-Received: by 2002:a05:6214:5243:b0:920:fd83:6976 with SMTP id 6a1803df08f44-92134b3f391mr750026816d6.50.1796205616132;
        Wed, 02 Dec 2026 02:00:16 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:15 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:34 +0800
Subject: [PATCH v8 02/23] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add
 Eliza CSI2 PHY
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-2-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1652;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=SpyN4bB/niwBFGAqhdOlRIa1Ze6fqvGRKP0ZRLx2ZUo=;
 b=qOK/ouMXIaZXKoCg1pOYdihG2//Xz+FsbJoa1oVM9lE4GbYg3vjUeANaOEG9N89WCaAkqZ8WZ
 Rd+cWcrYBFRBoUIut3h8mrFBAjClessMxMay217Xu8pTqDc/G2exs3E
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1kC2/25zMVCF
 juKufUMvRcSlaXZDUtkhAuUqQsr8SIQkWVUSfrfoQC3Yvp4iTRV+h2b6QR/07jkRIi/uGDoZupH
 gZGWWfGiAo8aH9+OFmfiCkrkZsFHfyK52bpRn2ztZTtuFF3EK6dU29Z7V0iBERQiyOjALsUaAm6
 0CYVEUwHyZs1WJ5A+atHwag130dsGnD8L0Al1FoJ2V7mKqtHKzS+qEBJ+B26Z7W+zUqpAIY3gCG
 LaWLahyk4gQ+h663RRjJv18FA8SXwpJhasULWsbEFEYwjGfu5dNcOdzR3WqbHt6+xxPiZwC2RVi
 F88atuqeeO5+bwHU66pXsFTNOIKF33WNW4i32WOyfHuOXXBZ544b3pl3j7CWyVsse69xa/YWyfn
 x/Tdc7SHl6SjLteDOq/vkqFyyYrYFvjQjPNeMm9+Q7L5ojHaMPR1qNVRh43ah41OQz2RBJ8MqIa
 kUlfVPJ/nXVHAxClnGg==
X-Proofpoint-GUID: 1aDYIhVyygxAf0zCFoepc_hb6Jx_YXOO
X-Proofpoint-ORIG-GUID: 1aDYIhVyygxAf0zCFoepc_hb6Jx_YXOO
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fec31 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=EkbDzaazYXS0S9PKDw0A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX7bW53lGCy2Xh
 qwqddg0qf53wZZmsDFcA9zHTNNrdxuNadXNOlUldEFkH+aaOtoltS4n7F/p1v2D2q5OyG38oSz/
 +9qcvv1JbtEucjFXofPlsl4jt3htjR4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

Add "qcom,eliza-csi2-phy" falling back to "qcom,x1e80100-csi2-phy", as
Eliza integrates the same CSI2 PHY IP.

Eliza has no MMCX and MXC rails: CX feeds the existing "mmcx" input and
MX the "mx" input, so only the power-domain descriptions need updating.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index d410b8fb9a13ca26ddb99ffd22ffe08e0288140b..42718bdc58baf9558a327d2cd72aa16adec56e5a 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -26,6 +26,7 @@ properties:
           - const: qcom,kaanapali-csi2-phy
       - items:
           - enum:
+              - qcom,eliza-csi2-phy
               - qcom,glymur-csi2-phy
               - qcom,sm8450-csi2-phy
           - const: qcom,x1e80100-csi2-phy
@@ -53,8 +54,8 @@ properties:
   power-domains:
     items:
       - description: Titan Top GDSC - Titan ISP Block, Global Distributed Switch Controller.
-      - description: MMCX voltage rail
-      - description: MXC or MXA voltage rail
+      - description: MMCX or CX voltage rail
+      - description: MXC, MXA or MX voltage rail
 
   power-domain-names:
     items:

-- 
2.34.1

