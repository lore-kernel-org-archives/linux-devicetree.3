Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985066;
	b=c5WeFtiCm6Mnp4WbuecDpmRQ3qEUwJWERQ0k2Uej6TTTqNsPC2U6kkedOrwRVxwIbEaT
	 D/kBGKDuVlMIdxmr1juutKRPz1SgTfA1NBfGLy2KLIaGQtjgo/Nf9lVE3b0H3iTnAj26s
	 T+Gy3ZIQyakeE9laalsWQUhR3ysP8TvSKmoVA3JmK8et0Na80Ng6slfR7KvN3FuDEPDX3
	 9nRrhZ9MMWL9zdEw/ppIHYY3wgTl/OdqtnrBqAtcos2cuU1PFxoe12LBx36No8sKipkuV
	 ylrUW34eeZHjLSMPhGcbEfQ4RKJbkirSOYQkWJqF8jnJP+Lks0SowBWfJQI1UsWw2IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=;
	b=HkhyNepSqHVCB6oBsBh1N62DFdQtryrQv9E0xWUqfHVAzW27NTXI+G8C5jT+2e0Ve80A
	 wSfQZl35bm5CNQWmgrYTaEbCYAAIL/WC27dslH5puAWt4rB5s8uVBRmDr8Ruv7FAkhY9C
	 dY5rAlozO+XtZ2W58pcl5h3STpAeyO5HaFjHt7xrY+cMAs9gtLp00uiaEuegzJk2z+cjT
	 PQ8ycxWHbhnmseQo+RrOx4HDVMDxpQXGz7y9HjE3wBxKgvAGCUGLNEXdXJAZZcJpunOEu
	 /TItmFzICOEdtBQ6utV73DqMpt5MQ3dHzd+ToC6oMmbH5trTG4Kwel4YZMJhCGwjcDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SELKVjjy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g6aNR9GU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF24606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF24606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SELKVjjy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g6aNR9GU
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa99l3718173
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=; b=SELKVjjyGt8Q/wbL
	Z8dtIeFQm9/u4ne8hrPmAJWVZfpZyIdRn9atILUaRGKDpK/voP7dhsDhqFTU4yKq
	jjf682pg5TYer602jm7b7wW01ZTUV8Ah1cXteEwiXZy4HIz+X3Soun+u+v1KCIck
	x70QmC2x8R4arLMe9Pis1/Sam3wBO+9cBrNczdinCJkkRqKaLEmYVxRdPfpB2QGr
	ej/3Xv7KivsJ8WuhTFSvx4HBVBrjG8Ntm32uKnlJbv4fV+CASlBRt6QwuNX7jJ52
	mLZrXlgXWuqvgz92JUFT4LzkjODku6mYBMeFNAdBcY6Z7p9ys8AI2PsmNSkRPahD
	4CtNIQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc42tjk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95302c86b9aso235102485a.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985064; x=1798589864; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=;
        b=g6aNR9GUr3TFH5xXKGfVeshSba6zu9faWpkryKoVR26YKfCJgWeAYRmRBOgBZPWgI0
         eCeY3HWOl+gZ3F8zudFDNi/87vhoMRSkeKW/DDQDkSO9WOEYMAvgw9MKcNMnBIufrdvz
         frZ7VRonyfx96o3ukJkPyo6oVV1AEY9qjR4dcCpw+dvGQvy4z2L9jS/B6DIi92Svbfy5
         cA8rZpBHSwImb9IPWxHF21HNjbm7q1Km/TKrwsiM4H4vijnLgRs09GkHnpsOzmY4gwQ6
         orLuflxcFmLHuPIS3jmtpUX4sce24x17+aZ0PHaOSx5bUiezy9n59qxcTGRH+rGWU7+e
         dS0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985064; x=1798589864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=;
        b=RDcsGnevZZAI5b1hUPS+kEr6RuhexvlURwuSCsya6KHW5ZE+Nn5ye90feyqkusuutX
         oITyUQxeCVquf1RRaK/A5B1S1pnZN+wdBmmBcQX7SGPTqfWiIIdOKL7pJNb7i5Ymbm79
         GPJ2aqiZal/Cok93pJMfEahzhYjueyW8SXxhO0tRyfsGE2WjWMAtnd0NaSXwrq65LGih
         V8hoHOeMNOItY3RNQlkFuylLTHi6U2bAC+tlaut1Qp5a4WvjzeH8p27TYNdjTXEZN3qE
         sqBNDmxgGr1evX9Gam4A0FvD1o/FOW26FFMyvnnexDUfZrtUPl9uDktg4cBN2iavIRSb
         0vZA==
X-Forwarded-Encrypted: i=1; AL+hErGnW1hgeRFgOBJDw5QpOjedGk6bB3x5vl+/olvnKrMKeYfJbWGwqrZjpyUjRWFyITZLLbzHU8phr5XI@vger.kernel.org
X-Gm-Message-State: AB4q+uGevH2nxrq/Q5Yp6RW2WsBG5CX3YcklrriB7dfRMWk3uTZBvu5j
	hbytWCyL7tgZk2RrnvO9gfZlgy1Z4iZyQ8aSIyZrmD6x8zZ1C+mh/+7Ok3sYUBtgn/I76359b+Y
	IpQvSxMwuA15cZng0orZ2thAvmRaJotCbeirWo2LEYyOfvvRpEN5wybOE+l4SckAe
X-Gm-Gg: AZFdTZc5iaqIfPzoMdq9iViux4WwGgiYaTmQYgao92+vBHTEstAz6rHztcM1AadvWHq
	H7xOkuSBqfdqyCUUSaewn2MvjfEdMwVpcHHOTJCcGPaBAXhaOX5HPJMp2Oz0d1icD9Y7zl1ABQy
	8frbUYO3wlDDeVXdFu6jmDq2yfHPZ4wRLUInnS2ujqfgdEq40ZRGIhVVI7Y1sCDmvwNJ1dm00gX
	jBh8D9JqNZyq89ebIG72tI4zLWt3Ooa+HHieBbjhqjjCMhthB93mi7/+1FR/wfYM3DxjacUJL7a
	D0z/s3Hit2Y2TvE+gigEufKpMlgZTsq6PSperz1yFhO0SXdRyRW8T359MkcyDGhUSZkRNa6VuFj
	ts+frPbAVxNDWnli5syCf0CuEY30ICNQxrgSuh6j01V01bUtSujHM7FQf6KDL2IzqFQRcmfQZeF
	EiLaxEaZp8lrotS8THsEaYnzf4Gyijbap4DTtVMeT/w2GHEb6XQMpgAVfoqm+0AMkV0VUsBU8Y
X-Received: by 2002:a05:620a:198b:b0:94c:4b89:2e5b with SMTP id af79cd13be357-9562c002d8bmr692439885a.56.1797985064026;
        Tue, 22 Dec 2026 16:17:44 -0800 (PST)
X-Received: by 2002:a05:620a:198b:b0:94c:4b89:2e5b with SMTP id af79cd13be357-9562c002d8bmr692433785a.56.1797985063564;
        Tue, 22 Dec 2026 16:17:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:00 +0200
Subject: [PATCH v3 06/19] iommu/qcom: keep the driver data until the
 context banks are removed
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-6-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1276;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=CQqwn9Cyn/QEJQkDiJICVrXeiyXgT5VKyZE4oNUJoNU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL/9uyZ3LJP0yP1hCYhjpZ9zkIlDP5sRAmBj
 Tqx1N3Q8oqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/wAKCRCLPIo+Aiko
 1SEzB/9Pranr9bZuFaph3AcM0gLqmAjTV/h09AhSBbuLg+2NSHJ10vB5v2/W6BtR2yXWROHuKza
 O49lM5rkDRr5JYJVsgi3kStQM6kC4Ems0/FXwJ9dEQYkB5QroU/FTKKjiHcJETNjfKjUUi8nzRA
 1c/chhshjh1v7w9vwc5yCC1+PwtL6XYwEpf41q6yqqY9FugyOMBqZmXujxHHS4trNysHdgYNMl9
 ROn2odeK0a0r5xxr89OJ3MrhMCuzOq3T0OyvGvOFjnvvloLyNE/PG0jbI8kE5gIg77/p+ppDKHt
 ojr4KUZPn3r8xcCI6sC8D5wBozRFCBxNTcdY79lM7QuYmP2L
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: V3EU1FxE16iet92xH-e9Oo_-6YSA6q23
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX/iS3jM9IpwXH
 tFo+XT4jGhw6myK+SOw07c9ma8wQ+DI2Jt8JEEEQpQy6s6tXMC3UB6Udy+jQaMLVJjVwvkvP4ON
 PW7mOlcSdEzOI30gymt200mb/78eplOqQGiTCoYpIDoEW1ZWqs4XOcvrhR+4NP0PIwlnCHmjFE5
 FUrlUV0WHdFFWK1xMD6nCBWLGl/HHRalVtRSai2uK+dSMwj8l80Ql+GItNOtYiVY1TvESNH62d4
 LtznYhcxXVB2TwrFe3EhY5Q6cdRCCnnMeLqQi36ru/KcjzhECim31ubVEO7QK4qIPiSlEu/KEKN
 rYdBhUKo+UCaSNY1DhSlUT7GeF5S9M2KbYbiZ3Rt/jvK1GKJHRUnbx9oFAkAOwokUHHbBIERpa4
 S9KugcFEKruXZfhzMiqxSRanuu8Z6MMP2HA9PqQl227fyIJDh464VhL8bCzTLLvcj7qdYJP/dM5
 uJOeJMZc9IS4nuWLXzQ==
X-Proofpoint-ORIG-GUID: V3EU1FxE16iet92xH-e9Oo_-6YSA6q23
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b1328 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=6ZCeNK5MqKdK-BKm:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ikV5Ti71GcHY-YUSzksA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX3hBOLofwj5bm
 91tXCDptxR+qIpyYxdeTbV74W7K2tyyI8tqUxc3SpJsq+bf9YcajYN46hRs3HPc7g9xhQiTty34
 WRPxh5ObCpBZDqrp6vkGCgPnLw6gQHo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

Unbinding the IOMMU oopses in qcom_iommu_ctx_remove(): the context bank
devices are children populated with devm_of_platform_populate(), so they
are only removed by devres after qcom_iommu_device_remove() has already
cleared the parent's driver data, and ctx_remove dereferences the NULL
it gets from dev_get_drvdata(pdev->dev.parent).

Drop the explicit platform_set_drvdata(pdev, NULL). The driver core
clears the driver data itself, after releasing the devres resources.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 2277ab8263fa..26a8a94c64b0 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -936,7 +936,6 @@ static void qcom_iommu_device_remove(struct platform_device *pdev)
 	struct qcom_iommu_dev *qcom_iommu = platform_get_drvdata(pdev);
 
 	pm_runtime_force_suspend(&pdev->dev);
-	platform_set_drvdata(pdev, NULL);
 	iommu_device_sysfs_remove(&qcom_iommu->iommu);
 	iommu_device_unregister(&qcom_iommu->iommu);
 }

-- 
2.47.3

