Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680969;
	b=mL3ucKKWMZLZks5SD4wLgg3quFamCJUthzni9aRaRuZ8+VJ9+GqOQMFq2fJntZmL4LrR
	 QwjRPG1eshNDW9Ip53x2oly7IFt9wMaEJkBtk38KKjFbkYtwOdgs4qxRHlJ2gZpDLaD7n
	 7XmMCz2PRJ+fSecVODoQlky+yrIoigSdgSEHv+flAHbJ2tTlUp9I3RcwgZy+j1yuErn44
	 sHPw5FD1pXDNej4A7ufHrIPQBqp52oKolufoBbdC0eiW0bWrWQ3Dh87au1OGbNvSmcPQk
	 bCaoFsnPL/u0DU1fN7cA1v3gdsuSyUszz3T8u7Y2/qwAV7y3pVv7uZd7sKqPcM/8cPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680969;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=;
	b=Pi3M5pMGTjnvZQdnmjic7QYPy2vPxMD0MdHf5kMY3llosJOa8/yqW+pTtz6WQubsYoDv
	 f4Q7qWPblH6sipARpB8YjIcZ9lhkom1FXHO8DCsAErxo9XOHNvVEpr5mUmr9PZSKrO7uV
	 NOu+znEcTeW62Yb56P/J7EsDYa8CNIBzKkPwj/aseVwMnsTeIbbqI8jVyxWi+zAhZO9zY
	 Z5hv+YuG/DXUG1eXpk+NHv7RslOHX2dBsrk9ZopAjM2iBmOAZ4Ys3ZMaepIxCZP6RHi4P
	 sln2Vk78HFRqlIMIz41E0Gzc4Q5q5oB0Td3+RbfOpSPE5ZXtR5UtMYrpPLxr/hAFQdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9SUpRfx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BNVL0J5P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA9A606A334
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA9A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9SUpRfx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BNVL0J5P
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uKgJ774455
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=; b=F9SUpRfxwsbQKdVd
	zANyrQMnWjzi312+3HMPIG27xIjZYcK36NTs/5cSB8LatcT+VeFi2RGI/GOPnTgc
	8Ao7uuZtrh266iDUgR3NhffW/hSde1HbV2j4G7y1iAyHJGvGwYTEGofSkD4+NMQb
	qlBz2FtXTioAD8clpFdnNdomaVu+4jrwKC9Ocl/363fUJxw8TYA8xjJGaqvon/y1
	WD2NAVdu3bWSqBAsOz0n8aBktP++QTUDrqFscstNqHNP7U7qE2Xy4ybQnIzSGc3m
	CJKHz+np9aXxRCObJ9ZZxHRISvQMWtUX3eyxMJiFScYEMsLuogGAutPrQG8Kuahv
	mg9wVA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes6st-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:27 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b03c45677so571212685a.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680967; x=1798285767; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=;
        b=BNVL0J5PazQIzCPY3bbyh5Q8q3aiRviXWVmsCvXGp0MEiiOkkdSjl1vKcnOIGsrGDU
         vcoc6hnOZeyK1k/EiKdd04g+zs1kT/99CSwaLlVGuc+5rq5lyT3gCZBJARJu9j1j3teR
         DmBJxcxJdhv9HDhH1JZXA8ajBG7o/YSmbmswdTy/ch+v/QQggfgEOfTtZLUKIbzL0w2L
         9+8bmQSQ4WBK8aITW19Rf0ez53mFZXqcM+seOrpzV+N5exfEEOxMpk1xr1VZfL6D+FXH
         o1DpiwfULz5nSESB+pwE6q5a3Nby1Nxx/KYYw+u5Gfcb1HUB2FY54tiNwKEMc0XXRcDc
         h8mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680967; x=1798285767;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=;
        b=xYEmjNNhzpfgv3sIrDFZ7YIA0GiGyq1RQdl0AOJPQSO78QstB56mAfGJ9/GQbDL8G7
         92J8By8R1wRNY6Z0fKortBhzIDNYn1v0LYCfTF7Vl2AcRFbnQDEH0Evbsfig55eunp1w
         n+akqJWef4hZq6fETu3ZDT9vzRKK3C4bW19axZYwNH4rjl4/lrwg8zaiBBqwYdyggELW
         4cbRsp4ZBT+2RmMvofP9Rb1thGenWIdMXbm89EWvu7rX5puT+K/vSR0DxXIyUPz2iNtn
         q7gur/e7U4bkC5PfRDcR2rUor0E3MWlvxW6TSxJvNdpea/3gyezjVYHF8mYHcc+WyjvK
         yOaA==
X-Forwarded-Encrypted: i=1; AL+hErF0WYOcyhGjSbi1vpFZ9sxlJaU0sdpQQ97tUULxUiM9sLiW/KHas5kiFtfOAwlqm+W0Q7bX4BX730J4@vger.kernel.org
X-Gm-Message-State: AB4q+uE0fgC9IBuKPBj028avt4T3kTXgvXSPqXXxda1EtJbxbkK+jK/q
	gtCpq3ly1LOaRaEGc6W5N+YdxQ9cGxvcy7Jj+ra0KEPfbxExFqw732DhOD5jE8TJ4yikjnT6u5W
	uBcIiJT65HK9P1/1vb8mPmD6/vYrZzusEsC1hojt9MotU8PgikZ0FCX+Fyw7hswMR
X-Gm-Gg: AZFdTZesSvCrruco+9zrq90smGbbOEPxtZmzCU33VoW5YEbQNOt2osp6uOIT6TUyWDB
	pUMLEjktG7Jy4rt1lVQVSZNGtUZx34uUXOINfvHa6CVb5HQ7w2aLKJAv9ibQeA8kJGFgqa1Orif
	qxYXTUsmLd7jPZI2a5/1k5xoRzLB48N08ghaFaQT1nSsYKSw8ZvKZA8DD/hZeNfweoh7DBOnSC4
	pPhzaXaKOjyOdcIQyHyPPcutfo8B6X4t8/r3LjuezVT7eYxRhdwkPeTOSU9RYEuibylch0HIsTc
	bl5t8LnYe3Aqg1cm6JQvwhRGKEsleCP4yKmfMb7fY0di/l+TmKavRB9DVVj9/w0bo9sIdfvniwy
	B/xbgZ5LA2L9NMQSn0HZhxgi5p2wE0q+fNmyAlpCfUMJVcelHn2RYtTi59+BWxuvd/nTQyPyZR6
	DQRbSNwyAWWHp3UXQzLwol2tQl2KZOeRu/iDPVZCy2jvvtOccZzGqlm4ohWG39bKsPXzenkjgP
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr247148185a.3.1797680966856;
        Sat, 19 Dec 2026 03:49:26 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr247143685a.3.1797680966408;
        Sat, 19 Dec 2026 03:49:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:56 +0200
Subject: [PATCH v2 09/18] iommu/qcom: allow disabling the access flag check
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-9-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1704;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bHohydVGqKJ03ku8hHiI9hkF7Ylv2nqH6FPTpvcriTI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8rP7rX0ylpxUsyZTfduFqNW63ubxu7Vm4pG
 FcXdIKM6a2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKwAKCRCLPIo+Aiko
 1W9jB/9QIMFe/6JzkKFAlfQRNNyBIHIxApAMOMi91T57ch6rxyBxDq4dS7xrEDRbnmhgOivrEUj
 s1k3lNGimeoRRHmDiqzxfX9Hq29u2XLKSDUk53Va98m8IkCzznkQyjEGykVtAwIQAXkCrBaJVfu
 SwqjAs4U5J8Oo381jA6ao/4XO7b14Kf3VhQaDCtD6ckUO1SQ8/rgb9iC21lztkcBo0yXD6s+Bcc
 IFACLKcvMQBYV9hfqRx9zN3e+uV/dBRv6FGVe7MGKWoitmuhvD1amDNLXnNr8q2pfqFypPPnGo4
 cOcvWlu8phz3lAXGyOWIwuf2oravc2hUyKhOSUMmBpQkBQCl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: kXSJZT_3iLVmSLpMbONfyNht5OkUMa_d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXwCQp7GuyxI3h
 lsrJY9szdJIu2o/MUA26kJ4p123TUlCjxygnWGervlqhS2mharJzwUpBdbf6ioWpiWwR/EULSYn
 IhEYzne1ajjEMHAV4YUhJga45huOXIma0lIbeFT5NnwiQHLBHn/k8DxvN50NDBvcGMkFzvIQQ30
 9xao3OfwUjHotcWX9ztD/Y7zcbJ/gxQeUrF85rNBDd2GUJgl2JCY9+GfaaXEOzVNusO7MGZrOgn
 SX0Hg9lHfZFYCcJvLoKXmvKfOwv3bJECheGMAXzWv84S+FQ/gRzIB3AfwYOJxH6qn/p3fzb7814
 xIdCNt1bB+aWTfOdsWGj/x3UdmIRl0Se7FtKDuNbYV/MTZmpIOI0lEWcjyYKe9lMQJAgENGMEme
 JJuUIm23d3iHqmyDRY60uksw+d9ojBVPyhJo2KdH/uRlgIIKvGo9O0KzKdNxaYcxqUv5CbYC8ds
 uPgrLjgKq/Zw/2SkyQw==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266f47 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=N8QGO60PzOrCKgfNF1IA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: kXSJZT_3iLVmSLpMbONfyNht5OkUMa_d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX1hzUPBaLMKSj
 u/PBcxM1Inu+hFteF4fEJ7XOUe5vqwjC5yl2LDHIebu662Jatoq5NZKRA5jUY49wSN7S0++a1ut
 Rs8MBXEbZb3qXcnhChrGmzhAasshe0M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The MSM8974-generation QSMMU table walker raises an access flag fault
on every access, even though the AF bit is set in the descriptors. With
the short-descriptor format the check can be turned off: clearing
SCTLR.AFE makes AP[0] a permission bit and removes the access flag.
With AFE set, both the display and the GPU instances fault on their
first fetch (FSR 0x4) on the APQ8074 DragonBoard.

Add a per-instance no_afe flag that keeps SCTLR.AFE clear, as the
downstream driver always does. Permission checks still work: with AFE
clear the full access permission model applies, and a write to a
read-only mapping still raises a permission fault.

No instance sets the flag yet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 799a2c712d9d..38a4f493d290 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -47,6 +47,8 @@ struct qcom_iommu_ctx;
 /* Per-instance configuration, absent on msm8916-style instances */
 struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
+	/* the walker faults on the AF bit despite it being set */
+	bool				 no_afe;
 };
 
 struct qcom_iommu_dev {
@@ -354,6 +356,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
+			reg &= ~ARM_SMMU_SCTLR_AFE;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3

