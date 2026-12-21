Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835550;
	b=IrlXxvZH5dhXqKBRb0WLotZqkSkUBumX3N7/RbcEKcmvLWH52JEd0NlXZ4fMrTnupQPO
	 05dTjHTbZ3u1TXgk38cXRQeSzPm9KiZS4VA7PskLprm6OEL287slSs4Ew2q59YntThA5D
	 AQxevECAr8HAPPSLbYYeZV0GIATn78yTqCDt6TIBouuKZCZUHRrI8Rmdn0H/DL6TW+fQd
	 Rgyy1/nngQm37lP3jgoO0FN+aUmuim8u0RcZOt5/DeDFifySQoG8qBA3QR1Z7/God+vGR
	 vLIi4n7Xtn4bQ+X4B8cRQdXVS7kq2qVaKxkb4wdl4a9lHbjvNNfn+gBJiGpiqvuANgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=;
	b=U2N26uSyhw+F2+AI2cnhwxWzdwJIR2LVhQT8+IBPZ8tgR3L9Q6KWkKGWSfjXjDYTbcuH
	 Hp13LKspiADXYwXYmuFLvp0GZXEBHbZTlSQxk9i2Qr88X60RE6dSMuCY5gxWjJaMK8HCd
	 9pZ9TYw/+tZF4AC4ZZxqSGeIRnrsynz7I29aLYn2y+V5+tRGEnPdjVvfDXPxjWeRRAYr8
	 SX4+37cJBwP+FA7mlv7u9FUy6CgZnrZDnYkDD7kjvz+6jClWbC9nhzURMcu2oy8ff6NjI
	 Rmxulc2E3xI9Kdq5Em+rmTBRBg2RrmGYqXID7tRYXeSckGw0AnNGWa+buD5oZMpWRJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZQBvmWR8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0KuxJbx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0477606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0477606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZQBvmWR8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0KuxJbx
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6fbji2634403
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:45:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=; b=ZQBvmWR8wosB/axV
	Y8AvwmZsdcIJADtZzT7B4bwL4gjrCtz52mSHgM8YKzUXc5fzYkG60feEghugcDRB
	tOOsFebmmzbqjMsGEPfJmv26OxxRmNxU06uuBuTGqACaZvVOm2s17Un6dPhdhZ2k
	aPsPBm4CtAGP0e/99N/D/RqI0vayxKdMJg/r6BA7EDsbcamBs/5aGA7QU6WiGl5K
	iIrLuc25r6+ZxrSqR5SuSAA4SY428jOst9cQsp2sZlC4+bYC9p1hdJiqi/qnUm3i
	DSnZeavD0NyCTOfKFa8M4j1X/EZdyHl7OS0Dn+ZGroomJ7nMgPnIMZ3jez/JZ3+4
	xZ4RMw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qr0dq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:45:48 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1c68ac7feddso1634513c88.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 22:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835548; x=1798440348; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=;
        b=i0KuxJbxFMv1obAJsfPpp++yrWwboHHyoWTRmHQP6rcKtNoonVEY+80SgOedcgyY/g
         Xz6D+uxfAjAxYTpFQ+T0Dmfw/lFyq6PdNV5IUMmKYe9en1+Zr29b/Cs4oKv1+CCLPURz
         r+VhsN3l4kKHUX6wlCfHb37cDqOuguonq4spwjSpifDgtT6u0mWlNylQbE62PQBqtGB0
         8OUaGGtnyKymhi1MBXcyi5Q0wHt/zYcz7B97Fb/1tlF7qxAzIpSHI81sstZqcIH/11Wp
         rDmkyxuefpmp/T+IFiZJ6tRwNU8IeCfmhSjmWqmVteMyAvXFC9V1+OxcI1Nb8quiBxpu
         wduQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835548; x=1798440348;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=;
        b=AHtNWGSLhoA2YqmLcRTnRU8WDUliKRRIYKp0x/OTEf05hFia10NY4qtcfX00+jiYE8
         qTQOw1o/K4vJ1v5qjQ9qQzmNVC4mW22FxG3BpdYy8QSy+yC64aAMPg5yyz8nk2Axh+oo
         DxBn9bP8VSORJUjg5TfOrmOnByF3je9UOSOVpNMcdGGpAoo0weaCVVp/H0S1pNUu+dc0
         LqN2jy9Z2ngb48YMmrOi7YietYsif5+MBjDoRj+oRpDAdR2L7DPKqy55OF+RE9O6vpCa
         G94QF0YVsRLsLLOTcgVOh1kb6p/oubx+8ik++0hSWF85gwbmcPpcaou89ow/36s1+wRu
         l+BQ==
X-Forwarded-Encrypted: i=1; AL+hErEAdjLqBNUBAyoAfCSzIX0pUHOz0bM/KamL+n11PXYO6PXWdcp9TCOxKB4Z5H39ngnYoLYg/U7CypGp@vger.kernel.org
X-Gm-Message-State: AB4q+uExGl1g9/ZWWVA/Ioy0m4QSRHZdEYKB13QnOLpgGM5IPfJBPZ2o
	qFg4cidu4W3s3YciiVzRjKEB0wolm7H7mBSqRkBxeHW+Lkdt7MN2FcXpEV0htxXB93CLWnTMSev
	W/QBEKmRaTJX2X/QNJj8Zbuhe4fCAcYnGwm+M4iR4x4X6LfAR55tht8Hor2vopel3
X-Gm-Gg: AZFdTZflqapZZg+dV+1JWBtkXQB9RJktma42dcZkF2o5PLvuf9AzGLxUjId0oUcaEDx
	gRXMWbu8SVn0FjSmOsoZ2BfnEH4YIuFrFQa/knHzH5uCu0KZP/NCC1PfGtA5C7/ir/ZNb0NaQum
	+U0/IuC5f043hTIWFrXU2Lipc9ZA0SlQhuSNe2VD5qHhjDvE9KBCqxGpRaubZqKN6bwK+soNvfa
	maJSF1l4wHjoKX5o/uWjlxcUhwCc2xGEm7ROiaWqAjBsPT6JmNdy8QL1hKzpeJgp+t0RPmBuz6E
	WKKhJYXlEvW4mwdkMmi4WAh5IDj/J470xtCPgccNiRpaYqVXAMKZh+fUpzbCgLLXZaieLYDZUmU
	zVCClZRF/NuOycVMeDbvW9KRXbv36A0jSnfIWJrDCfwQddt37cEI6/gA6Z7iCVi0ticUpOzmFGl
	HSOB7rnT3LiuYth3AdjQU9D8ecaZE2tJta4pl67KN9UsaRJCY0JiedKm46XErrfp1/9oVU8CqdY
	m4hh6AHRMVnOS/utw==
X-Received: by 2002:a05:693c:2387:20b0:38a:a6c8:e5d with SMTP id 5a478bee46e88-38aa6c81094mr4800652eec.3.1797835547840;
        Sun, 20 Dec 2026 22:45:47 -0800 (PST)
X-Received: by 2002:a05:693c:2387:20b0:38a:a6c8:e5d with SMTP id 5a478bee46e88-38aa6c81094mr4800636eec.3.1797835547383;
        Sun, 20 Dec 2026 22:45:47 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:47 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:29 +0530
Subject: [PATCH v4 1/3] dt-bindings: interconnect: Add Qualcomm ipq5210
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
Message-Id: <20261221-icc-v4-1-51f95f1f668a@oss.qualcomm.com>
References: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
In-Reply-To: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: dEZkVOj_Tuo2A_SifJeEZuRSPR_6ZsRV
X-Proofpoint-ORIG-GUID: dEZkVOj_Tuo2A_SifJeEZuRSPR_6ZsRV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX0SJQvXVxOvjJ
 GGBoxB0x+NXEdao7fNH4QGQ3cDsHTVHWCV3C7yxHfmwtXdaHVUJY/TtlbUqRsPI8815NzEuxixN
 z41uxGCNAPw/urX6KGmaYIE+YDYcyqU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX1tPPOZ1aB/zI
 ZOQMCpKLw6Eu1BQiFEweeUPr7/qyLVKxdVOyP1s6pB1JIKgaw2A9OJHtRJonPKc5Nw4b1J4JDfC
 w4dPvcerXIlm3HC/wbYQlyTUbO/qxq1ddGAxyw+hhwXMGXDWYr0qKfrTP+MSAr3GZhZtjQuk7+t
 mNdftCr+dRi7jOJrb4zmxpY6m6tTZ+83eBHNzLFdNG56vUBfdcO0fYCMkZKAPYQENtkRYyEyAnY
 RpkQAQflSyvJpUDolvMOYbNVHROW+cppvZhlYjfes016agkGNlJbjSNb0kgl7keGiy5aMBa1WmS
 l7wFcQ7X5d6oKgxJLPaNDuSvq/7vXP3smh95Y91M3802nqkEEH5cj9ZcsdICL6YIokos2biV4NB
 k6LV+GBlEMBAVhJ5yvked298p0qRT1TEJ+0MQESRLZkhD5jLope7684y/w0HNqLPMdtrmvKcDFr
 kqaGlfKlBcqPIVxA1Mg==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b28cb1c cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LXs94aH5GLyjx-_FEpEA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Add master/slave ids for Qualcomm ipq5210 Network-On-Chip
interfaces. This will be used by the gcc-ipq5210 driver
for providing interconnect services using the icc-clk framework.

Acked-by: Georgi Djakov <djakov@kernel.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/include/dt-bindings/interconnect/qcom,ipq5210.h b/include/dt-bindings/interconnect/qcom,ipq5210.h
index 44f8d35a372a..370d7dc7ceb3 100644
--- a/include/dt-bindings/interconnect/qcom,ipq5210.h
+++ b/include/dt-bindings/interconnect/qcom,ipq5210.h
@@ -15,4 +15,15 @@
 #define MASTER_NSSNOC_EIP		6
 #define SLAVE_NSSNOC_EIP		7
 
+#define MASTER_CNOC_PCIE0	0
+#define SLAVE_CNOC_PCIE0	1
+#define MASTER_CNOC_PCIE1	2
+#define SLAVE_CNOC_PCIE1	3
+#define MASTER_SNOC_PCIE0	4
+#define SLAVE_SNOC_PCIE0	5
+#define MASTER_SNOC_PCIE1	6
+#define SLAVE_SNOC_PCIE1	7
+#define MASTER_USB		8
+#define SLAVE_USB		9
+
 #endif /* INTERCONNECT_QCOM_IPQ5210_H */

-- 
2.34.1

