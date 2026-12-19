Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655125;
	b=AcoBiDz+ngLWxW5l9LB9RggfA88FEdBqhJkBJ0YJac5v8jGulgMfVXdDAHGGzUxj6DeH
	 WwWflcrjYJHEbpItWMeRLb3l0PN3BJVVm0JUJSbp5syxm8QYolKcji4jMoF+wZ+0gPGwB
	 yePIMjAsvRwmYarZEcThpe5MKMFtDz7hpAAvVDusSLOh8bafX5Hx1Zp7QNd7tHDsFZZzF
	 sCG1+VNkv1sCnIv/QfirnlnugOKdDUh5x733/Io8tInPy3yTksrHs5MX4ujc5OOcKPor+
	 ef1FfA0t5aczhkFoNc9yzgLeg2qRctcrft1lmA52fLD62L7hohl6joHrESMxWd5KaDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655125;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=se5gRR4yrHsLwZxrqeZYR3FqjvZh1PU4Pe2bMyi7a0w=;
	b=Ko5bsM509HrHKLzpYpofc3nmHiTkpakUdP+LF+pMr6/OMD4F48TId/lMU0qpoU0JaM8U
	 Tdt+KOteqiBlidDqW6s2qKYEv03gpNzK8fVG6zgtv2qkM1U0NuUYX5lC5iHNP/wH40BX9
	 hu5sqCHB+OBFSFsKCf/QWBXAeQRYUsuHSch/BWTpx6F+NsU/qjZW94HWBN/LCGQ8Npdqz
	 5SynWSMMOb+NJUvkJ1mTuICYlFaa/N8U0IgWObG+MbS8sYIcEz31jzxxTPoLV3Q4Iwllx
	 G/cp8Nyv/9E1SOk/J47nIrgzFL7hTEu+VdErZd8wXyZZm/eghhR2YcrGaz2+A+ZFk5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JrugkF4z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RmziUAuy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C559606A338
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C559606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JrugkF4z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RmziUAuy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2kpMK290422
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	se5gRR4yrHsLwZxrqeZYR3FqjvZh1PU4Pe2bMyi7a0w=; b=JrugkF4zlId5W15b
	AwW5zLjVwIw6B09YuPo9Dwdqtew7mDnX2EzpbPa1tm2KTZpXo0Xht4VdhHItexwZ
	AhdkNldEWzy6S73J1dABolGyOCwOYTiKGiMw1QecxbpCsVwjBqXsXmp1zM45sp/p
	H53ez1khwTTdYhu11fLAKSNYCOGrEnleSx0GSnHDmeVQ9HNzX+/BaQzYprwV8PUG
	rGGnqIZb4qHf7DVHN6T/DggCzCcL6z+tf604QzB2pDJxs/moSULTKZg9jh/IsRn+
	4jkZEwvHrJ4y6cHv4yPYQlIuZ/vWGO2kB85paDWY8rNi+DsAcBPwrIWO2o0snrx0
	SGaCKw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6g9jg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:44 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso7255334eec.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655123; x=1798259923; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=se5gRR4yrHsLwZxrqeZYR3FqjvZh1PU4Pe2bMyi7a0w=;
        b=RmziUAuyjMKWaB34e4aAQVXLC62DqbB15jwv7ztXptAxvD40pUEyiufTBHnjYgosqC
         4hPR1L3fj8WQ67YPVKcIn0nHizEi+/cmDAISx8Ys1JQ9Tk+/NwhNyMtWgxy2oIw1uPwL
         ywnkISTWgtTEDe7TuFOwOO58nWHZyBmst4veUl/tFwhJoj/Twn7gUqGOGmnEumVfgM/L
         FUaL0jeBYbhhnc5YEHNnO+489YbX3zJr3eLYJI/9rOrfPP1Yc4ydYiXHA1r0C6Qd0zwX
         /g62FUKb6S29yPTNK7INTHUPrDgIwrFuEJIwWYe6fUGmWimcAnOuC4Fz6jeKMV7+iUQq
         Zd5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655123; x=1798259923;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=se5gRR4yrHsLwZxrqeZYR3FqjvZh1PU4Pe2bMyi7a0w=;
        b=QEH9T6WY3WYKuH+Zdp69PHops/XFE7lBtducmwBZUX/Une4gRkCUOWxLSfD/qPXgPI
         MeFes1NCg/LEzNoSZ7akWn7pAessPEoFjkQ3/7pC/vS8A1kEYJXz2vBAVhzqRDszy3ex
         UtqUqDZXj4PilppKWvXU3Ad+M9EyBkLcCQRJxe9McPkGxUxiE5BudijyRW3W8Tql/G9G
         pqgTZAIN/9e3ezkZhMUb6gSU2PKMB/Ab7m0oVFXaVruqH1pDLHhhl8Cyt9h6y2tmz19l
         AlcSCmfkzBZPcb5RRRa6+k3cGuXwL0hFUNVjmxtkGgA8DhHIyRqDHfjKwRb3oihaTehQ
         6WKQ==
X-Forwarded-Encrypted: i=1; AL+hErG3SKyP0+L7czMzxj5yjXzZrTnglGAO5WtvIpRsFXEeCNmGxOhMpIWJBTwOxcCXcybtiKKVdL3syYMb@vger.kernel.org
X-Gm-Message-State: AB4q+uHbjxkArvbE9x0AZaKqaHZTW58uvxwzL/1exI8LfAtE5nNFFGWS
	z+zlskSdSHM9TAxC2TiceCCK4pg0H3OlwHWtX0ZRABDTLid6r1U9/jF0E9tGRyQ5sPHdBvhdsHp
	93AKVnELiE9qT708FdalMsqUZyLUY4ejc3rF4MG5VBiVtkK+9vqwNWm80al0Lu/tmHsq4+Fad
X-Gm-Gg: AZFdTZfjohkxdgQa8Uw/TbnqNh6kZQWBM0dpNO2CVdsYUYY07L8ll+iFhmwN0X1J1MF
	+9AXqRCAx7FCwTcHe5efvVVXLif06+g6HJjISmnkyyYE0OfMmvKoVeIT6+kokdrY8Wn84NBugcZ
	3aLejaT0yPB2kgtwS2pBDo9qBIsrrWX8elx0U/GJaSp59mi8TZfHwU0Wgp4/HkXG1nJjwu5K/Am
	z4J2Iv8r1ZpJKvtmvueDSBBnsWt+L/tUYjTrLrMXeBTsqby+zA0V/xVNpBMqqkVSCNAQ8FVbs+5
	m251dHN+ppG3WD3DZAHTIZ7w22SDspI9Mmyw8QuDarEJo+DBNjac6YNUbGZMtAvEt/v4Js+thj0
	hSi4dQequbt7s3ir4u6ZGpgxf/L/ajbjSs7rhuzjGbX5iXSol5rqPOx/x8gwhFqd/WSROgJwEAo
	B4DWohgdxBZ91grGSONKu/avk/k8Cc8IbXJmA+rFSvGRV9FEKnN+MnEQlAePpvlvZ1AIBjsMGch
	3Zd2F9pzXv5WfKm
X-Received: by 2002:a05:7300:a887:b0:386:9a67:3be with SMTP id 5a478bee46e88-38a9a3a745emr1071227eec.23.1797655123410;
        Fri, 18 Dec 2026 20:38:43 -0800 (PST)
X-Received: by 2002:a05:7300:a887:b0:386:9a67:3be with SMTP id 5a478bee46e88-38a9a3a745emr1071182eec.23.1797655122746;
        Fri, 18 Dec 2026 20:38:42 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:42 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:13 +0530
Subject: [PATCH v10 03/12] dt-bindings: arm: qcom: Document IPQ5210 based
 NAND reference boards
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
Message-Id: <20261219-08-dts-v10-3-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX/fX0z7RYlzrF
 shNqW7+8n7yinZp8xY7TEyACzDysUdwsV164WYiGNZY3p5fJLGwN41zclr2n0HucxVE++3AsQHd
 Pjo/g0QGKlXqfR6QxfeHVZElrS98eZXc0MxUW6Th5dvcAlihCRMAU/mhFjS8k6dN0UkEJ+Izhd7
 PBcIt2h0k2G8u3Wpy//YToo0OXMfMMOPHki6qdp+VgYwubuIdJxZXsc37vDGhbJ9lY97LCpITn9
 57qGsIaqarCawZ0EegNAs/V7IiErfZXx8zsnWSttUOSKPuAWBsPh3IWHkGB39Xx9w8wm7DXoNSO
 IMfJaPu8mYuo/PkR8S3+ymgnV25d+zRWUW8kJPmAyhAJUZYlW/7qJhR5u/xbOegWA2QKd9Zo/Xj
 GPQh8qZyZepuFmi59hf4s/ZjQFtQnRF406pLEDWgeAU8JGzyeXQrG+eH6cLAeGAkAbMP5BUkdbl
 b5/BI4xFygLIb6oRrXQ==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b260a54 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=86s27Q9GrIyfIKd69XkA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: 7eFOOimYTndN1A0lz1rGn_r0rmBJ7Pux
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX42IPGCTL3dCC
 fCGShgIqHQ4qtys1NYbb1/OH0pNw8SGwjjlP/IW4b6AQNjr6exJxuHDN1dFDNfglCbjr63/49jA
 SGCDfBomlcI7x9aVeW/TxArXCrUy/N0=
X-Proofpoint-ORIG-GUID: 7eFOOimYTndN1A0lz1rGn_r0rmBJ7Pux
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Add IPQ5210 based NAND reference board to the Qualcomm binding.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..71102974ca9e 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -132,6 +132,7 @@ properties:
       - items:
           - enum:
               - qcom,ipq5210-rdp504
+              - qcom,ipq5210-rdp504-nand
           - const: qcom,ipq5210
 
       - items:

-- 
2.34.1

