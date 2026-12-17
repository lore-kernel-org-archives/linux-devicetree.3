Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479789;
	b=PMPYyuE0+6id7EMucnfA/MtSpdqUyrOw/4T7vKStMaEMx8wgihTzsCNEwa3swcIJ8RtU
	 QcWvBRw8BuZWbmkP0A1mkk8YKKGICjVG2AZA3C4A/Lhf0lVRDPiDifuDhUbjHvTXdp4z6
	 820lx+VgVtawK2m6yGmpS7l/IUnN0elEWS98M29D5YB3NYOSGGbt9ayWARju1ZgprB4iF
	 nyScDGCqV17DqcOSZNYY5l76Hkx9df+WLDI0BOqLOWUEmav4iYXwxILKqSnOjjbjtoG4h
	 QqQaNb8CSl1f4nTd4x3DMIzCASkVrlc50s0yStX6UgYuPJnZa6ab2/qePMFrZdDH7Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=;
	b=v2GF2aU6LiJZ2eiAtBBq93vA1UJqiXHqIVoTz0BWX0U8F7CVUSxEolQPFrpyrChJhPc3
	 dimqgRyFe84/1r4WXQZEzMlm34AIGRY9en4Dl9fI9c89WYnvGWQdbwm6IV0Aw40EJWegO
	 AGmC7V9kn27HGRogt6PBvw/f73+E63Xp8XyLaMfL0lVu03jAGH6+uLjc+pCElco2kd0OE
	 C61vEzEtSAvU86Wr/1R0IKxuGKWctfnrqDIqLs7WFyaNfczY4IMlzBs1OBrnSFIRfXpXS
	 h6b2mLVAL4q6peekjgG3dhOCUSPuwHjNbZDFKievKWoi7Eno1gmewUHMtmO+ej+mbrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OFMd9BqB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SwqmIXjD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50E2606A321
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C50E2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OFMd9BqB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SwqmIXjD
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b5ZI3584183
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:56:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=; b=OFMd9BqBQ4JmDtUi
	yVV+62m4o1o8zqy+9hLBZFYmbTr4k9on24uvWeLg++gcMQcDfO8KboJBrdIlZylS
	ji0SZVWkZc3BPMvtpaKIwPQbmmay2T/onQ+K945ia4qYsiEydKZ8nqeCWbKLhsFw
	A3tfTgHnng6AeRpJU0aBD1I5VDvGz6UbDYoolpltJXeh9FQvWofSqj1TaU4rTBKO
	QrJNaMXmaPacu4nv4mlM1XbryRqI3GOk3M3W3f6KjYkwZzxHqC5848ugE4OE6p28
	X2lAVOxvVrcNfrrnRR8Dk11aICGxAiseI68P8HQGpuOslyMp9d6PtJ2z8+H3xbRj
	cVojbA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse73s9h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:56:27 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso273531a91.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479787; x=1798084587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=;
        b=SwqmIXjDVnYC0qIiYM7cNwcVKI8AuJRH8XncETQUxvOcUQ8IUqAWmvDQlBg2TQ/dfW
         BD0YsvEONT71MTTcvNs+3RrrhyodPnysFF5F/6VFv/i/ee5q80wfV4pDFWniAJfKc6de
         2E8ZdIZOzMkjHfMK/0UbDnOeCoRCFgH4D89W8Jzx0gGf/udQbtFrKOle9FJdtMxlPgJa
         I6l30HTjFeCAX9SUNMWInsEjuIKpRtXISuBVzCkP+ma0cQJUjoVcAcWtkGGApgN7xnzT
         zyCRMLAqT85SryagAEbOv6pUnRs6NPB90NPHpu9FVW7W/VQMjF0cFBdMyPJs2jER9lej
         Gi8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479787; x=1798084587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=;
        b=ZGRaH4U6elyBV7wGQLV7AM1GkhfAiTzfS7koIEFJPTmJeZs/8jUK4KqrxjH44OY4Vk
         3LrQk7aQkC4AoglefGOiixDXPZBE159y9msN785he4o6iyk/rPOALpalsCVjikVoJwSM
         kSnu96PYIyK9q1qAOcP8N22xBe+QPWcJbAfWC6A6kW4UYh5+sUnzwRj2Jp/MTENQQQQz
         BWCgzADKmXzr1rlz8qGxCfiWRIULeX55GOoMOjV6yOcUX2rfwBwlkbdNNwp/wCC37YHt
         ffTEi5OEPvkySfMaEXPuuD+LcJYvyO8B/GFKTu+6i1d/sBoLI1vSXrIjiWDyKF4lkCbq
         MzNw==
X-Forwarded-Encrypted: i=1; AL+hErFuVVSUlB4cPD8DcmFjQF4Pq59LRksPEPgGcYQJcgX3im+SCrcWV5YNPmfCQ4wsZ9mUsCW1J8eG7PnG@vger.kernel.org
X-Gm-Message-State: AB4q+uHIVF6JJ+8BmLvUWOlNYpJjrsLZsnZ8z5P62sKKROL27o/b9CUp
	DDMzhBAINRlbZ72puLuODCBH7IgU90Y0d78SeF3CEVdoXdYfnAQb3MYS/OBqyGgUTmIMYM+q18M
	PYQWotg8vx2bJf86abHmN6Hy5fi69IwqM0XywxrJ+BXtjwJhko46h6HNpHSiBx+xQ
X-Gm-Gg: AZFdTZd19Lo+Kh8rhQBRkEYuQCrzANSNAsnHFCCQoSyaKYHzhpBr26ugQFJ4v2wmJzW
	QTwRa5VE+kYD07ji668TcVB0F1VhVvtpGgAgCJPSR6RRBOg6c+3eyPlq02bAZivhoms9tjvLB/2
	QIQwJ5loF4IpSDOaJLgBMRWiVRVFNh3IrkAcsyFBLa3Un+L8MP8BV73hkQVWm97SzAkaFskUAOs
	FmHwPh045lNS65pTbfw5lBVTf/CUl/4z//pniP78Y39ENIH9MKMlD/ZC0PWfwnHeog6vtIuifGS
	81Dqx9YOd9fuDi86ed4vuEMpX1ghFKfOtVrBNwHyhfuVvMGrOFicrXzREOK5bRHbwkR+Z9XhHIX
	TJ3Dq/e6kxJbGhAuswzMrFPNCT+FmODwR8w2eI+5aZye38peATZfFReE1pI02Qe5ceMoTtxFESD
	59vZrgJnvE
X-Received: by 2002:a17:90b:1dc8:b0:3b9:6188:405 with SMTP id 98e67ed59e1d1-3b97017819emr364814a91.29.1797479786648;
        Wed, 16 Dec 2026 19:56:26 -0800 (PST)
X-Received: by 2002:a17:90b:1dc8:b0:3b9:6188:405 with SMTP id 98e67ed59e1d1-3b97017819emr364773a91.29.1797479785960;
        Wed, 16 Dec 2026 19:56:25 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:25 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:03 +0530
Subject: [PATCH 01/12] dt-bindings: clock: qcom: nord: Add Seca DPRX
 support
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
Message-Id: <20261217-seca_clocks-v1-1-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX6cbCAyNw/NQ4
 f64YbgCBpvhUV+GBZRijqjsMBK6KA+DCp8/lda8lolIx3r5L8xJXz99FKcPhz8aOjF/r0llqRyr
 5Gi4ReJ2q6IfBng1SNNLN477QVuuEYk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX6AJl/OuLpioq
 BB2/Ng5+SWr3HqJZ/cvXm2nY5+bnfUPlsXkcH8MdCx59LDjCD6tHE++eMC7Yw1HZQFgcgnu/dlv
 ooPU/dDxNTan63Pk7ns/WL9M0/KDgzmtJ+KcGJ9of0ev18ZOivzsijZRmoheWFVkteqCpZrLeT3
 wVWZAlXAOyBpI/d4Ae24WUUBVI1EuGzUYQRzPVPLDCqOdIjDhh/JNjz3b/rNIqThU1Q8ikVxAVV
 vtXsabSQ/LuCBJRUlANczmtEFuRqrtPcaYrkE3wecZD0n4qCRc951lAjyB0holAgnXa1+RXdADu
 W/a3JMn+rmE7pptTWkv/omtixwQmPyGMjsbuSvbcvubL6GQ2xG7Y0XoJGxXt6chp8IFwvekxTtF
 l2LFoiKxWApQBKzwd9ujqkVxpr8oJbxh7yyTPv28csd+Y47xHigv17SCAyg/y1ChSSQCSPlBJVK
 qHSlIwggX/xdDSDx7JA==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b235d6b cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=swPLJn819pdep0cUObkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: 8OCboavKuIFWKpHePVvzSXoJHfEuA73V
X-Proofpoint-GUID: 8OCboavKuIFWKpHePVvzSXoJHfEuA73V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

Seca's Display Port Receiver (DPRX) clock controller is the same IP
block as the Qualcomm Nord DPRX: it shares the same register layout, the
same input clocks and power domain, and reuses the Nord DPRX
clock/reset identifier space. Rather than add a separate binding that
duplicates all of this, extend the Nord DPRX binding to also document the
"qcom,seca-dprxcc0" compatible.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml b/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml
index 1d5d6f89114885aa4faab565dbb8a6dd9b3bbf1a..4f14fab80d7430546de33cc41c61702224d41376 100644
--- a/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml
@@ -4,14 +4,14 @@
 $id: http://devicetree.org/schemas/clock/qcom,nord-dprxcc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm DPRX Clock & Reset Controller on Nord
+title: Qualcomm DPRX Clock & Reset Controller on Nord and Seca SoCs
 
 maintainers:
   - Taniya Das <taniya.das@oss.qualcomm.com>
 
 description: |
   Qualcomm dprx clock control module provides the clocks, and resets
-  domains on Nord.
+  domains on Nord and Seca SoCs.
 
   See also:
     include/dt-bindings/clock/qcom,nord-dprxcc.h
@@ -21,6 +21,7 @@ properties:
     enum:
       - qcom,nord-dprxcc0
       - qcom,nord-dprxcc1
+      - qcom,seca-dprxcc0
 
   clocks:
     items:

-- 
2.34.1

