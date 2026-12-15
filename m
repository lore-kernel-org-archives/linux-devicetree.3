Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354906;
	b=oH0VM/3TWJUukDtpZY5XqYLXpbkluv+O/d7d9BHljpSNy/9LHavqNF16SXvXDhrg0SNn
	 H4SFiYLMWtAr+wONPrhI5lzIDiU9ohTx9w5FhvaTNC5yuu7RjH4rKTKW4XKUV1Uu18+qn
	 01hsTLMgLubMmfNjAI43fO4BzbnOPDcFRA1z8lfMXp6uP1pHSeKD0zWwB2FTGu2ExUE02
	 Pm+Vu92UHhwO6AAeKGyKZOO+mYeBGlgmmDxAGCeX3/rqHfATp4pgPu+C3zOsFm1X7K0sj
	 EozIiDMLPmi8ofQ+q76S4U9mv7G4cRrDJhNplRN2mwwEos/MGxd3qimGHpNgHx6BDcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
	b=Yt9lKLYzbR7vqZOtKtO/f0DF4dJfnMR9F6BTEhzBc1Z0mZvyPnlAdlyDBOow3qWantoW
	 Jrfppa+s3LzWhFkNpw6t9zt+WkRwAEZRX3UZ1LUzT/okj1tEj5eo89MSZQwK7upMXK4ia
	 cx7nejKxIE/nZ2eMPLdj4LcyYlVNqW1D4y4UImoxLx3nVx1BF1DEpa6r54hurhJIFrGBY
	 s4Mc6AjZAFvnvjLwZ8AGc8FPoDV64FKcW5tGphLOls4X3aQ1vdayxxPVHWmYztxcYMCCu
	 5JHTixXvkPB2Bn4r2BgVLocQuNDaMFiNOC+jW3De2KklDmzdRS5j0fLGqPR13eHzz2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZ2vXNS8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBVM9hdF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA840606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA840606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZ2vXNS8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBVM9hdF
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwMC64031804
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=; b=ZZ2vXNS8lln6amTZ
	TCxxSR7PmRIo19ek+j+7Fs38EynUssW1M2lw0pnr9iHGejpEcWIHmgXGETIOxYgA
	aDhl2JXseTs6hQO6dZsBup6oGVDPyfO7ZRrB5wfUZ1XNDAzmhTMgNVsktXHucWyq
	gubUtlYgXSVuuKmYN2xWQGKNJa3mZltIoghBQfiFFnECYd10Msc4Y/qM2SI39zYm
	wiVMo5JLjJQVTSy6VG71NWbivDO+XOPsBSLqz7i2oTgLukA8nwQO3zk/y8g18C37
	q5NpgAUVgrxALiXjd0dO+yrmDD9fXahJtKyOsArcZcnCQpAfBiHlyMBedAbvBm+D
	CrdXvw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabmaq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:05 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db3623d63cso151425137.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354904; x=1797959704; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
        b=jBVM9hdFcScI1PoJIhZ4wtQO62ULXnmQZvO6bFKtYiDapwlMatB0BtjCEcqD+TJWux
         adNr+IYQzAL5HwodF6JSy83LA1jGbwfuChO+/lM7C6qimR8T/U6VgrC0p0osOLWHFfmz
         +2Cg4PHsv5ScDHF3CpLsmcB6ua4pBty7U3di8csg3gu0SUDi0lix0FsEHrdzGfRInDZH
         Um2kVNWZB3+FVbBlMtlacB3LwBn41MhgTfqqnV+xAB2quksKkggsuKcE33y7hlBvocKv
         JTo9p7gOtNA3cmdvcdY72t1tyPMMD6UEFmzZJqMKsa4JCWPNJItnRy8iWI28rQBHEXWA
         PNCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354904; x=1797959704;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
        b=WnGZYw2N/2JlNTJvVvWowQLVfWFHfADioHkOnlj5h4vqQfpnBe8ctciP/IYsT2xj6G
         Z2tYc9pX3gfB0t9XlYuGjebBXVh+N0b0U0hQPmDijgw/pdSSG5zyWIOb4Fy9U8Yite1O
         gotQZDQQwaqBVP5nDTahox6jO6mjnrYUaHMVuplU3iPNsfWsHkaxQ6qlkmvBD+F2rHfi
         fU/+3w1DbrVM2HktHzec0Ysc0XkieId6FbR2EiU7sQVXuvyC89mpAEdr2DuV5h31eXjx
         7P0sE7oyjf9+WZAyJ9P9YneFsFkZ6iTDdqyB2S8gzOSICYcGskIiaRWhtMmCuvC9oIyV
         JqXw==
X-Forwarded-Encrypted: i=1; AL+hErEnHWAGouA2IwAMkNYjobEwJ+AuvlRiSTtA+6wNSrnKXv5lrt3+v7kfPYBeJXSvQPQezAiG/GwEPSze@vger.kernel.org
X-Gm-Message-State: AB4q+uHMul2FKLNgzdvgvwJSBbv8DsoAGD2rNvEZcpFfPmr1KRPTexpR
	+TfmG0HV+0/sMvFJMF/iNTPaCpxBbOlvsAyQORJlaUP0RlTaFgBMOsE0Hm2gYcHSKsvgByr7fYB
	V0BdehMqOC1iaujW8Q0QU1KueZEbIqkHE76sbivI3Nn6G9BF2QRAymtA+qozLwRHn
X-Gm-Gg: AZFdTZdv7FHMkJ3FjWWlzCLw3I55YU+M2ArE/vc+YxblOViefmFGA0eJpDOCYb/L+CC
	zsvXrWo5+E44J1wm2mIYCDqyiAEu4Dv4h8FvkON/0X5ay7Py4YThvAXLwMWbSUkk5nqDWe7qhz4
	OlGMbh8ZRPZT0XRkg80gY73OO4t1PtEZbm/kLf6ghW1Yvnk3t2iQyc+v0afpbRKK/k1nAW3/u20
	bG8T0NeIGg/UAz9AtA2oVAkluYvvBUK8CMX4BDzaJkxJ1HMllvt9Jy5phl25OFK6vdixzIMm0r6
	oZO5nEg5QEmURi0CITBlrFGJwzTf+wOfq1QnNIAtLkoZAI7kaILkiJk47/Ar7KivugPljjTG1pD
	qHtVM9VtBGqD9a1YIsMguYsjCVecrJ5JguR7bKjKG00UXO+OOZ5u4F40rhstU4/myp3Ng0repja
	atqHCRU1FBMTF28dQlDt/yadRWZtTk236UHUFAuayaHt7E4DUf2dl27qOuklAvrNv+5hRTBnLx
X-Received: by 2002:a05:6102:6885:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7dbd0359316mr57699137.14.1797354904166;
        Tue, 15 Dec 2026 09:15:04 -0800 (PST)
X-Received: by 2002:a05:6102:6885:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7dbd0359316mr57673137.14.1797354903680;
        Tue, 15 Dec 2026 09:15:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:44 +0200
Subject: [PATCH v2 06/14] phy: qcom-ipq806x-usb: fix the SS PHY lane
 override field masks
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
Message-Id: <20261215-msm8974-usb3-v2-6-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2033;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UoR+glayrXKR6ILxNYjXutLiehRmDeSU4RVS4R67/q8=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZiaeuFnI8K8Vt63m3uF5te8nfbnmlBpWZ25Yptiivt9
 sx9ZNHQyWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJVJRwMDRGzImTmLhw3ZUz
 qnu0c5h9jG7xrzCeqLOmKctL6eqOu3wC8w8mVnfleFjuPvvH6H7wh9qw5SzC6ay7Wl9sbt7o/px
 XXqsj3myKt82pxyo/++cHybjlbTebkrWhWOjzkwupR2atOBX5/H68vvjc9/llJ08fnGZedW+CoW
 BAbkW+yNIJMUWcXxg36habnevNmvlnz/EiyT9SU3SM+2VP5PFt093s8Ksvk4N1mfCqtdNsV4aGV
 DM/LheStuJ/GheZs/zYtPydgdd8+k595nOpqBNznfI+zno957sTUqb71MTq7PfsWNtXq2n5a4uU
 7a61DIqP/T68dJBvTd1/rM3foVT1rVTzdZZThW3dF4RdAQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX0LVEOFePH8YE
 YBtUvjfvnNijMFPzrFEx4kP4Afm47p4om1B30mqhy+PUCHv4llzbXnipaj4lUWmRusJ5EeH1jQm
 eG7yriH0MBA+fwlTLsvI960HZyLnFMc=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b217599 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=6sZ6Y-uS-SGwMHtcQZoA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: m5-8PCVUufwlRuRdllWSl55aIRPmbV1m
X-Proofpoint-GUID: m5-8PCVUufwlRuRdllWSl55aIRPmbV1m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXx9xF0JemjVfC
 qEjQp6NXPf88i1AJp/s76DTEXqTrFWHBWdFOGVKN0SGaov32il35IMik2XxFgUg537hrU2epUPI
 ZgACC6l9yrg6nNudEBY5ltMZobuTjItt07biIY9aW7xjGNa6EOwcskWapTmlMqJNPAiMBMqQZDw
 j3JPOsgJ0x7jklL3/QIeoHmpkjQCuWXJ1/Rxl9EAFIc3//QCyL0LXBJwbOCPlLXlBP9aqT5q/p0
 /NqmnW28lUWJcOMENYHFctGWSvNJvbo0AoYe/uxFQdgQRyD1OAQcFXbY+8ihT1nAjCEtp8GoLLR
 VDMxwRjJL7lPrOCo3TRVqadnhNg/JrbO/7stf6LOJRjOiXIMFYe3wWykIn7Bv3zGpSgnwVVUwdu
 8Bbxm0V39OsPH8HGQLm6W8n+zcG8BPQNaolLuKfje46dfo+BwtN3OrUUVpAE46cxn+fOHoSkYiI
 zJNtCAWWCqqm16rWybw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

RX_OVRD_IN_HI.RX_EQ occupies bits [10:8], but its mask is coded as
GENMASK(10, 7), overlapping RX_EQ_EN_OVRD at bit 7. Clearing the field
drops the override enable that was set just before it, and since the
switch to FIELD_PREP() the equalization value is also programmed one
bit too low: rx-eq = <2> on IPQ8064 ends up as RX_EQ 1 with the
override disabled.

TX_OVRD_DRV_LO.PREEMPH has the same off-by-one mask, GENMASK(13, 6)
for a field at [13:7]. It is harmless as the amplitude at [6:0] is
written afterwards, but fix it along with the RX_EQ one and use
FIELD_PREP() for both.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index e3b1e7a1666f..ede53e1de00b 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -87,7 +87,7 @@
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
 #define RX_OVRD_IN_HI_RX_RX_RESET		BIT(12)
 #define RX_OVRD_IN_HI_RX_EQ_OVRD		BIT(11)
-#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 7)
+#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 8)
 #define RX_OVRD_IN_HI_RX_EQ(x)			FIELD_PREP(RX_OVRD_IN_HI_RX_EQ_MASK, (x))
 #define RX_OVRD_IN_HI_RX_EQ_EN_OVRD		BIT(7)
 #define RX_OVRD_IN_HI_RX_EQ_EN			BIT(6)
@@ -98,8 +98,8 @@
 
 /* TX OVRD DRV LO register bits */
 #define TX_OVRD_DRV_LO_AMPLITUDE_MASK		GENMASK(6, 0)
-#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 6)
-#define TX_OVRD_DRV_LO_PREEMPH(x)		((x) << 7)
+#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 7)
+#define TX_OVRD_DRV_LO_PREEMPH(x)		FIELD_PREP(TX_OVRD_DRV_LO_PREEMPH_MASK, (x))
 #define TX_OVRD_DRV_LO_EN			BIT(14)
 
 /* MPLL bits */

-- 
2.47.3

