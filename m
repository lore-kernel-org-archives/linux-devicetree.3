Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219215;
	b=Nicw1Obt0GD4klqlXD8oNzmrOhfGUi6uVnsrSUngOCirD9CRTI5uSrBbpJcxTj0Qvk3Y
	 4cbiiyprhTjrr3G4FLQx+Zw6xfZ6zDuc4dQ5GFTdXEToOcjQ2AMZ+/fiJBEpsMfVekLMH
	 cSKYQc3z7wWfo1OtNHeJ4JZFGBkDaZyK35iQ8AFHXfGcM/CABmYWPP1VYB+EUKoUMyoBL
	 XYDdqPp/bwLHJ5HM/Ps1lq1GXuZq6nAe16o9qw5FM8o+tb5wQnk66suCS31h8fKcBR3NS
	 9Xn0HRv/i885fV/O26TQDAgEszXB8UKhtlqvNtDb25lr2tMI4Q1zbcEhbma8fAPgGlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l2WUIZiRBA/wBTPm4gXFVg94JZXUkqqFPcsvG6uwnIg=;
	b=00k3UW8Ck7h7w83tVRDHmjfCpfDMlkCKscIMbHwl60EgIdDUtjDEru9ScLq7zxGz7RPt
	 8zqLp8m0Zcb863I47s24ZFPnff/BI6per07XqOjTUfx2QjadyC6tf3Aa7lDBCUgvNy9uW
	 nIFnq1+4Kw98PgVlv7vu2RCNylRHzjZzqVHkSzbZVLnyC7Uukp5iIj2JvmoxELFR4vFS7
	 Ia7kMYAlTB4FuSuoVtXWjTJH4iTcNhsu1JXujnaUTNxwfqgTNYnJ6aFCLVLDxlA0u2HKK
	 L6UXfxPfdnHjQHOSeuvR71WfUobVktNMdIbJcYcXQgdY29vAQLekvIssblCEfzFhPpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYYI6CKz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WjNeT4f+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8507606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 13:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8507606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYYI6CKz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WjNeT4f+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5Ja84159932
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 13:46:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=l2WUIZiRBA/
	wBTPm4gXFVg94JZXUkqqFPcsvG6uwnIg=; b=XYYI6CKzHzwOxAXnIMkOeOEWmP3
	rwgLDHxND4jw5LXjkGVN7fgBDKqo5mXZtMXmCiikKVWnfauKRofvy/cLKSvyFG6+
	5GSpoUlc4vEjvwSfVxDNTvjP70XnT6I05pBUj8M6mdiiF1JGu7wVvIWUdnZ7Sq0b
	FBlIykSlxxZAq2/XZfW7tzB+m1p88kmrrIA6Di9YrCC+NMb4zA/MBrOcxLNaSEAj
	QTnVBYGUyyPjQoRO1Fske9YOAid+iKyc6N50o722YXrXLA9nVisHqiPJtTMoaMdO
	j+V9g65BN/6EyM0O/YR7iuqhEtWQcxy7N6ZZ0QByFo21l6vKF/NMealH0WQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a0hue-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 13:46:54 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92179251e32so138579976d6.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 05:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796219213; x=1796824013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2WUIZiRBA/wBTPm4gXFVg94JZXUkqqFPcsvG6uwnIg=;
        b=WjNeT4f+0BX6/Njdt4LG1RBonYbR4bbiK2DqbQJwocYqGbZWNe0cfUqjXZWz99/u1o
         FcQYTb2emYygkavqTjbo+D2zRdBNU5hGKC2b8/SkSI89fKxzfqGXO+lKQjwBlcEUm88W
         MOUDscwOY56sV1c8QzRsIumVhHr5P8PydwkbX1XTeCvqvlD5HM/OruIITnvXQy92ohE/
         blL25BtqSKPwaadnvAuHDgvHmkC6UMGGKTg5gcMCx7g9/mhPc40uEaGgKw3suf344x4a
         uPCiUc1zrrIWQyeesj+qlL4Ir5RGiH5k3JoIgca+rOT5Jj6sz/feIyYlVLh4WdhHV8u6
         jqWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219213; x=1796824013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l2WUIZiRBA/wBTPm4gXFVg94JZXUkqqFPcsvG6uwnIg=;
        b=X8mY+Y/Hb9XcWxXTPqr+UDc0dK6MU8GF3u7Bu8oFIou+YtJ79bRRyMQdrST+MXeYmO
         mNzWI2iA3AVH1umbXIZfr+C2KBY/ggYNrnR6+OPBd8IAbmhgHNfmLm/AgxT5btGT9XH2
         a/fuEgsOifEbl2dXY75GflX/y9MFWFNi31YSZy0uvy52+7O3/HalyK+fcDCjWKskXzOT
         V9zu7hFXPt5069+Wt9cyZw7GkIREwua0Y1UHdEibzxUyhk7Wz33yVMx0begsPfbhmtKT
         t5DRARQzAYxHySMsHKo/jkUm+2LfVxWXZa0isqcdqTz5E9jAJRGd1OhinldEgylqaeFa
         mHCA==
X-Forwarded-Encrypted: i=1; AL+hErGnfDeE4T2Zc8lb+gtfnHaZ2jchSRiSUjqguyxoofx4rGHEnxy0OflLCPCUeP2iQbpyXUv/PBB7bY2W@vger.kernel.org
X-Gm-Message-State: APuU4Z/FLT4CkLWWzs8xlb7RXpMhIpyASkL7uIDmjbvwW5+VAbgL7AD1
	2yt0EE0DrYZZKJJaQiQmKH73Aw5zJULz/S5vKqqLllg9TpTQyMUVT1U/JSkYlciVasbKVRdsUVy
	Jb/ggKsFQhDurX4U5AwLWixQlO55EzNphp5UvSknXtqxh9PB8QFnwVuno+AaqEMVy
X-Gm-Gg: AZFdTZfgzdgO/OcAp1+sGNfRZEy8p14NUGdQaJn79TlzxCqk9RXH0pXl1xz1XRAwMTC
	qxGEawbbOaB4OsdYjXIjUi/48RzPpfd1AJPnqW6hKGFR11C7WJCPjb4y3xfLpdXiQa4F59Fz7D0
	8Cwf7P7n1hRgeDWaZPHqW1VnB02nao5nGg1A+ePFW97X7tQjSkuRUF325+YFs+AzRVLuhA9GBIE
	KnSNMqcP8eCoX7Gfp1Yd8w/E/IkL7rnoYHi0YzzP1y1NR3cgQp9/CCu3Y/jDqOdijKXVTICWmW5
	RvWNi1cQdpWedcmDd2YF5w1Y8gANADrxql442um7Y5Q8SLTx5m/SLVLx0ydQcm4UEGPLW+9NHsO
	sY3gxj5XUCZHZMBXqTWy7qUqb8urxCZAFRQwtblAapNeySC8RwqY+6fBYXvp9G1l4rdvZ3iuNus
	dkvBSDbRS89ghA25GBqiEZDiPE7/fXKQ8vM9ahK+kH/D1XqsHcUGLYb/w=
X-Received: by 2002:a05:6214:2607:b0:921:8919:8cd6 with SMTP id 6a1803df08f44-92189198cebmr392928346d6.11.1796219213015;
        Wed, 02 Dec 2026 05:46:53 -0800 (PST)
X-Received: by 2002:a05:6214:2607:b0:921:8919:8cd6 with SMTP id 6a1803df08f44-92189198cebmr392927916d6.11.1796219212539;
        Wed, 02 Dec 2026 05:46:52 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fcf5b5csm195957216d6.16.2026.12.02.05.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:46:52 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v2 2/2] dt-bindings: qcom: geni-se-qup: Add compatible for Seca SoC
Date: Wed,  2 Dec 2026 19:16:34 +0530
Message-ID: <a071c5a44bb756908d52b25c7bc288510e252f61.1796219194.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796219194.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796219194.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: hYpFqFGNaRJHNHt8d_F6sHpL57a7wjrn
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b10214e cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=YtaWlVEBn6bBglZqLDMA:9 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfX1ThMvNm1UQ7K
 2lX69TLHbAmoBdwz6qxUgllNyFtmz2jxhS+/swO15Cc8VnK17xHs2fswJus56ruqla8iHtNV1n9
 IRYw0EuWuN2JFi0kWC1fOfeYEyfAuitsrN2FIwRfGeO6GIaQaGSCd6SXyOedwfdtRyJO4uNi7sR
 jBI/hkHKvvT+1gnwUJZokncd8B4Ho708qHkkBZQ43DjKKpZe+RS1UodHlXPpzOt4rJzPRGhR95c
 Bx/5LYPwDIJll/dyAa80rDgrvMCz/rEyXku1GR9Id7vouFrfmf0g+5v72RCwiEIwOx9eeM904Oj
 2BhYl+i5iRj7M3cgK7xATy20XC8TWkd/ycAZKgq8+Lij0nCz7ZPB8CRQdlsrMKXcWEt8gP6gxhC
 qwWrVHV9Eqecuh3ye6Jj7UzyPEmJOebm5fRtupjiEGtW3igHgMJ8lgMnae/n1bBO4n6eWxYaL0q
 8O/zCtlgI+6uuIZlllQ==
X-Proofpoint-GUID: hYpFqFGNaRJHNHt8d_F6sHpL57a7wjrn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfX5xgMSkiPs7Zj
 szgeQlZxSkNtwONVs3TnFL8MNlesJ+3EcY0sH22owsKwqR+kVhYu1FPDvge8n2IZwGhpTQI0sQZ
 7i/OZQ2aMVyUXKv2lSe/mUkpOXmpK+Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020054

Document GENI Serial Engine QUP Wrapper Controller on Qualcomm Seca
SoC which is compatible with the SA8255P one.

On the Seca automotive (SecaAU) variant this controller is managed by
firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
by Linux on Seca use the qcom,seca- prefix.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 .../soc/qcom/qcom,sa8255p-geni-se-qup.yaml    | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
index 9c38ba59662b..c371f3f44fb3 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
@@ -22,7 +22,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-se-qup
       - items:
-          - const: qcom,sa8797p-geni-se-qup
+          - enum:
+              - qcom,sa8797p-geni-se-qup
+              - qcom,secaau-geni-se-qup
           - const: qcom,sa8255p-geni-se-qup
 
   reg:
@@ -56,7 +58,9 @@ patternProperties:
         oneOf:
           - const: qcom,sa8255p-geni-spi
           - items:
-              - const: qcom,sa8797p-geni-spi
+              - enum:
+                  - qcom,sa8797p-geni-spi
+                  - qcom,secaau-geni-spi
               - const: qcom,sa8255p-geni-spi
 
   "i2c@[0-9a-f]+$":
@@ -69,7 +73,9 @@ patternProperties:
         oneOf:
           - const: qcom,sa8255p-geni-i2c
           - items:
-              - const: qcom,sa8797p-geni-i2c
+              - enum:
+                  - qcom,sa8797p-geni-i2c
+                  - qcom,secaau-geni-i2c
               - const: qcom,sa8255p-geni-i2c
 
   "serial@[0-9a-f]+$":
@@ -84,10 +90,14 @@ patternProperties:
               - qcom,sa8255p-geni-uart
               - qcom,sa8255p-geni-debug-uart
           - items:
-              - const: qcom,sa8797p-geni-uart
+              - enum:
+                  - qcom,sa8797p-geni-uart
+                  - qcom,secaau-geni-uart
               - const: qcom,sa8255p-geni-uart
           - items:
-              - const: qcom,sa8797p-geni-debug-uart
+              - enum:
+                  - qcom,sa8797p-geni-debug-uart
+                  - qcom,secaau-geni-debug-uart
               - const: qcom,sa8255p-geni-debug-uart
 
 required:
-- 
2.43.0

