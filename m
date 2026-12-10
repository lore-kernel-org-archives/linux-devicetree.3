Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877848;
	b=V31P9R5D224bVeufWhGyQpZ/QGK8ez2Fdaq2yk+sAMeqnGRhftWbcnXYKPpV4vR/sDgy
	 Ux5S0PjVfprFZkMyTfsJLI3e6nqXzV+k7wCCy39aN0i2kzUk9j1MpgBo3DSbVuPFGf3Hp
	 Mm3zJHqOVk43Q4YXMCmQAYnpxrWFnoEC0qcE2kz7pzdQXgsuuHu3QqQOh/UZsSNjr37tI
	 XtZoXPhnWdYVK7Bet6Z0b0pHfT/CBDmEeNNfLwD4BM5LD93Dd8C++P2eGNso1B4NvZDRJ
	 t+fTCRS73cac8Zj5kLLWIQsKafZTpYgaeSe1RSpv/pO7+YYbDfGcr1Cn/8z/7YGsHCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877848;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MEUpN6DlFwxSb2zWoYePoyMtyHNXwO5DG2/3Zjs+Krk=;
	b=bpg+6xf456lrCZPasOZks3fsr50YRlNJCEO91bTd/8x5Xjg63b3Wt06HVBY5ItdAAC9j
	 cdWff90A/iZJJ4lFRwKgVXJZvG3LSawYtBw5mIt/niGeYoH/5ZdbVWoz5nVvuI1YlJ8rX
	 iZqAWS38DGTEt8LJ0QiB7p5T78aH2jjb4BfWpUMqyyvum19hnKA1oJReoI2WsSieAkase
	 fvPIfKqGKF3ieUYOQZWL2ghdq7KHFpXtEsdEoYud2aHmmAmoZwU0TWN6ZLvAWJ38xvzvg
	 qEYkhpcSPT0ultMq7zYQzZ4rBNRw8aXbmauSJeKRU1yaK2YAqqMAm3j1c9LAq4ZM0/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Omsdd1wl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FvFxyJby;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1315D606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1315D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Omsdd1wl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FvFxyJby
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA1jJbS513623
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:44:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MEUpN6DlFwxSb2zWoYePoy
	MtyHNXwO5DG2/3Zjs+Krk=; b=Omsdd1wlEN+55RTHXo873yuPRbaWn1tMtWYrU+
	qyjN6mIH5Fc/qBNpE224pAtZXJ0Xoban6ZSUJOyL94PQ/Z7Hs+XPoGgY1Vwu7n/q
	JxvW4ZGd9886GI0iyy924nsl2U2++F9/Dp/TmAOtm3RHLbuYUHidIiKJ+Un+57si
	28XipF1ZQBnfy3Rk5XYBLSRHihdlFIj5G1nOFmrXO4Dejj/f1yyUjA/YO8xHUWVw
	fG0wl1qMDulVZf6jJQPPctT/GeVEJNrat2pMkSLDzUKCep/9d1TLb1AUhL9f9/Zj
	cR8kmrCRgGIwZcZIeTpJioO0zS9OXV14T8IMNIgPcMuJHsZw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k22ac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:44:05 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so2906020eec.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 20:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796877845; x=1797482645; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MEUpN6DlFwxSb2zWoYePoyMtyHNXwO5DG2/3Zjs+Krk=;
        b=FvFxyJby49UHIS/GyGhM0eDZgaAAoL2gUvGQE88Zhhc2CtNRMwwv9unnsCMRqua1hs
         vkjg0xeFiX7yz8ZwmqEYll7rN+25b3f+vJNr1wCrEm+2u1pVopPRrnnM5XuSrGqx8ejl
         HG3jMjXWR7KX1ZvasapcxwZ32EfDliFvPDK4erAenQVyW0aeUp7pixwG1qaQdf8vngUO
         h2BL7pkuxP4c9m4DpwTUkeRYKhMu0bf2jS1FOdCsECF+r2UoaYnnDGn52E3/QXRf47VW
         kWRJzBBgOCwMdj7qPLcH3+3WdIhVBq6nuL8NBNH5/tk+owU+SvA5nRecWShLiczRg47c
         I8/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877845; x=1797482645;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MEUpN6DlFwxSb2zWoYePoyMtyHNXwO5DG2/3Zjs+Krk=;
        b=uH4Q8gXrxYwOC3Wl3AJ4XlaR9kMY4C+UlWIKTf7kJzR+2c3vcV1Zwn0L/fyiRr1wIg
         4nm1jQU84qhzuTNjT0eG2MC0ZWio66+V/6U1znNR8qNosiEPYpKR4GzUnp3fH/QKEGxQ
         lTl1cmXz917Ko+BUwiNAzMZZ4h8hIJbo9SS3eAFPlnYdH0BpOI8SboNGQZBUUA8lGJZl
         DrfqDlFdCaIJ2U7xHz7mLPsCjSxIbM986oYMtTcq4eTWB89y86HSePqN1UmIJf+QHtiA
         sC6vun2goW30Yv9ZC/KFGNIvPlxOH0RliyYXCNIlITXk+Ud097n4FgFPOuCd4ENoAAW9
         KnmA==
X-Forwarded-Encrypted: i=1; AL+hErF8/sGPqDlXyI3hpdvZmAXQZ4f/TnEk8qP2VMO/8CBIgC4iPUIB+SLHXp3uHTOoWSglLRioe7zKu8f1@vger.kernel.org
X-Gm-Message-State: AB4q+uHe+WLINaED2PF9wmZtwAjK91+9la1ObCkoxwpUtit/zHdhdjr8
	ZKxkUphs9Kgcato792h2QQmYIJONQC1j8axwyYG58rnyLrWZGKzRawbvujWFxGainEaifVG5h8X
	0hAPZz4ewr4W+dUu1kvaRE1TYyIHsqS1g5j2iNtLJNygnCMw+VTHCpXPMSkSfubiX
X-Gm-Gg: AZFdTZcEW9AbNe8FKNOiMsQdAprsBLxnMj0V1Veq/nGgQqrt4QEke6jM8YJ55Cc+6ad
	8ICrjcTZrdUvSGFYhl6Z5BtdNmtzebrFmqYtsgUPK4t3R2srLcLREu6V/OSBx3Uy8rwwn80+4Vm
	IilWG9ROoaH9fKw3EPxCkemObWmEXN+SJl9ou1Cwm+F4uYQxPWKoKB68dwfVTfwn3fqqHbEDlHi
	zk2ojM3hiVwWHo48d2AU6q/RUAWPh3i3/NbGFEgPRP502SG77dvZHWVhtQfn+t+Y9rbC7PUEbUK
	mO2o6Wqm30BMXhCanYBno1bZxpmJPU4NXF1eIZiKDE5nrL8AC0a61f4nLzZUOHkWvPTGq1nNPYD
	LlyODolzbPY2kOA1vGUdaOiz7RnQSmlsfGsPTmDyHtv376eFc0aD4PQWGXWV5zLJiWr6Oyr5cD/
	xhGrl/xO8Yu2h6fsodjmYudDrFXII5705T9n1vGkZlihQB1Afz4U6/Z/LgXXFbQZfeyyPj1IdRm
	26dDmkANj1d
X-Received: by 2002:a05:7301:1a0b:b0:387:4409:ac6 with SMTP id 5a478bee46e88-389bc3a24a0mr4814416eec.35.1796877844843;
        Wed, 09 Dec 2026 20:44:04 -0800 (PST)
X-Received: by 2002:a05:7301:1a0b:b0:387:4409:ac6 with SMTP id 5a478bee46e88-389bc3a24a0mr4814382eec.35.1796877844099;
        Wed, 09 Dec 2026 20:44:04 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm13243617eec.24.2026.12.09.20.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:44:03 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Subject: [PATCH 0/2] pwm: ipq: Add support for IPQ9650
Date: Thu, 10 Dec 2026 10:13:57 +0530
Message-Id: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAA0uGmsC/yXMWw5AMBBA0a3IfGvSVjy3IiLFYCSo1isRe1d8n
 o97L7BoCC1k3gUGd7I0Tw7C96Du1dQho8YZJJeRkDxgpJc0Cnmpj5GlKlFxWLUiUBxcoQ22dH6
 3vPhtt2rAen0XcN8PwNYwdW8AAAA=
X-Change-ID: 20261203-ipq9650_pwm-9a8a75bf13a0
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        George Moussalem <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: _oXdSu3mzG20TByBOBuxAKtnFipd7img
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfXwh52MzgKofWi
 2+THX5iUGL2lLG7UF+0gtWWY2U1h5fkhYLfSpmCEhjehsFSqCWFoZDcmmvH3u2L1twXODsDNuL7
 pyidiqzM2E8lVHIUronT3y4aBjCrcms=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfX8wQz3QPEzZ39
 xcG8B2Oqvj6oUbHL1Kk02ULycxh5PwzWhW1SnuRwT0h2eSvDvjrf+AF95zatGtJtNZoA37zQyyi
 YwOU/YUannygXN8pnKzxYNy9lAgfPQkyvGnWKOojZdFLY3GfQjeDPy4YK9RkA1L9UVmHlb8Qcf0
 fazuzPDL2F8xve5cnl90/TF3W7lGNIIwaDpIzhachD+5aEKpI+5XGPBnzUBoz4iVN0GvyOhLBrL
 UaCRm67oJvgClb86wuMZCxrQQxHd1KWep12W1KWJWXRdmRtiKDMvA1q9tY5q37RyMos4G7Uj3cB
 Y0KMeECwGt6lnfCgTaaBdW2A0uKGx4sPhiGmP4ZQ9Z559xgpqz3ixDTMaf1O8OzUJ9sDgts88D8
 DOXWyyD8lPfJaesj2xtM9IlLXv77sphGp5ZWeckkaxKZGC+6B0j1stZLyTQeaHvYwjhY4ebPJjp
 lnzIItJlXNxZuU89qYQ==
X-Proofpoint-ORIG-GUID: _oXdSu3mzG20TByBOBuxAKtnFipd7img
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a2e16 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=hSYET9LbwbRFVwI11HwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100018

The PWM block in IPQ9650 is compatible with IPQ6018 but has six channels
instead of four. The two additional channels use the same register
layout, continuing at the same 8-byte stride.

Patch 1 adds the IPQ9650 compatible to the binding, with
qcom,ipq6018-pwm as the fallback. Patch 2 adds per-SoC device data to
the driver and takes the number of channels from it.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
Kathiravan Thirumoorthy (2):
      dt-bindings: pwm: qcom,ipq6018-pwm: Add IPQ9650 compatible
      pwm: ipq: Add support for IPQ9650

 .../devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml  |  1 +
 drivers/pwm/Kconfig                                |  2 +-
 drivers/pwm/pwm-ipq.c                              | 27 ++++++++++++++++++----
 3 files changed, 25 insertions(+), 5 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261203-ipq9650_pwm-9a8a75bf13a0

Best regards,
--  
Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

