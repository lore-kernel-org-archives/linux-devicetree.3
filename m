Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680981;
	b=rnC7Xh0O8MmFj2FrFGYZxTU96aTUvTbXS0PqUohpTDpWpPcsdERGMW9Lq2Ym2CwFdzpd
	 NddyLxrFePiylOAbqbArIdvaSVuMscCOScwgtiw7aUWdGt/NlBx1YzpyMcI10Urd3TuOY
	 wcthyw83laBwY/MvRO1oMVb3YOvaDWzD9l5NrKTiqJ9OnPXTf/PB9tyq19SdAGu96fSO5
	 TAFqKUfWtQcp7PRSflTvtcWsjcTZu+kMgzINYy4WU7fWCM3Xu/ZGDMhfBFaMk11nTVTLT
	 B4KKxrtSfYQADcF17beaoI0k1BarxU91VLlRQluI9ykxBdUIXvgE7wSfJ7z/a94h3hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680981;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=;
	b=pfTYaCIHBnjzJGXHVsCSz+bPq22UR+Z/mTTDIAsWxQnTRpO0bOe4oYA5dgAw0eoszjIy
	 /bm+P9Vm/PjRcib6VzdIRLuFIrZFFYInwkEqZXRAmaaU8xKrcm3KWZ3j1lVGNmRg5ZeoY
	 trh3W18SbTAlrsONloqyV82Yrf/bOcfBPccqA+T7C73xs7FLBTTZLI0U9iRjmVNfRJQI9
	 AJqOIqXOGz8rQfLnnVY5MHzWJd1iyldLM4PJ5S5e2CY1q+9eRiRSUyj0bUuWKKUS4j6vu
	 LIod+G2LSHBnCj2SBwW/m/caRyqTvCwTcacpgc0rbjcP7krRUPmE5Zv1DutPWwQyvqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kziA6Wwb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JfJ9NjRb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29F1606A334
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B29F1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kziA6Wwb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JfJ9NjRb
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tt5n2071350
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=; b=kziA6Wwbhw4UXh9z
	n2NCvpzr+pVsOaUkda3n4gSxODGNG9pBnUsQXyFpxpGKShVIPr3x/27KxadkVl0B
	EQODYNwKTtBFwaJy94QAD41QwnZHNT0NCnH7rZIulsGvi+57vrghvcREoiDe2RM2
	xpOgkAG6JGYP9W7d5nZThrJ0xd0l4ilrmQaEDy1Ue1MEA2LCPPePC3bUNWb7eN1l
	dnqdkQfFtqI/Eo+UNPNn3xNPGQipoZSPsJdaqDSbFuY33fyOEwp23G38VLVBOYGM
	hrGanU8OLdefh0oeh8xYO2b99qEsiDZUO6ZuZtXrQT7Cw9YtyhE72wCmQ+7gkemi
	XmvcgQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0p7x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:39 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d3232fso516606485a.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680979; x=1798285779; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=;
        b=JfJ9NjRbwwr0qaEmb4a8Th0ivWgyB9Krh0juGF3koBk5oYtMo5E/48L5Jtg8dOZCSI
         fe+uHaNbTVtC/ZL8o2sr8jsOuHpWOKIdxVrCFfrhsZPBE00o1OKqhaFW66QFclELcdD5
         ScVjOQxmpWJKU6GMAfpdHfB4b/EZmrF45nhB+3NgGK9GUbzTDHLJQNJi+QddXojXz89u
         x7EmrlhEiHu1aa5YL8XhgL8tSKwtjKEfSiuf3Kr6ZuDq5TEDvbzUUbnMjw1TtSjfJPGa
         Tmn/4G7WmTWuBsDhbcdDhiY+zoIn95PGSLOe0Pna25jJrhlo6oJ+0NecEDtY6aSlvfra
         pMaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680979; x=1798285779;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=;
        b=2l5ynCNWHDo5WLf84Q3mZ0U2mcJu9t06J8usIomP3gyFCkd+BzczqKsDoHJgXKDKcO
         R0UDz55BnkYcRApz0aBccug3/e0v2lFcDRKInJsh7mnJ7xTJ0hnWtMCNLZ2ib7OpRU3y
         /KnmoW4qL+ZsK0yBD3ABGE+179ZyJapBBD9TAAy+XOt2nOo9SXRyOeQnSfk8VEJk14O6
         sEszeEuYU6n7vozYGkYc1vykoc/0XD1Ke+0wgo1hE4F6ZHJk6v5tmDkTTilPXjMkTLF8
         c60aNxvn8dbOMoTHw3SDfUbtf7zSfkUbeRsGUh5M+tzyMzy3ysRNuSEylYPPOnM+soF5
         23sA==
X-Forwarded-Encrypted: i=1; AL+hErG7djo+s8v8ZqUneog5DzfVvrFPIhBt63jdX4F3N5Mzs5ArKdnbqCb0AgDnY5ksXa7bfzX1eN4ndwPp@vger.kernel.org
X-Gm-Message-State: AB4q+uFClPBYGCpiJQwBJBcmZcGgGyS2fbt6sL7Yv/ak6KOXeIiewRdJ
	DKQpObAj17Q15HXRlnVqfhJHo1JLwYhFl/16Pu2YvGNQY0MgYZL6qAf8LRKm0lAvxz/R/Or51Vu
	ko5DiBq31eBOGeUXDQEYo8dr1Q7A2vXuiLNX+HZ7++9Cw/PVmWt0LgGlHpq+900E/
X-Gm-Gg: AZFdTZeKPxvq110sVKpCXTOb76hWJANz9J6YHIJdLsovdMffDEHG/deF+fPi/R01S+0
	adqFgCMUw07jmOOMclmcmhkTwA+0xuf4O5gsJx/WZybWeA3ZIjZjdTXxnkqFL8icblPQz/0Cl0M
	jEVWNBGie0U8WDexJpl/P2kCjeYgBsIACOoDFXdhpJFuutobFIBNW+tKSga4K6U7bzqb4qkSqUO
	0AemuhPI1Y8DQ21RwJ3hAh3a5h2xNU7ERgfxJPN3VCWwOAG5Nmdh2FrErpOYMBunEL7TehSVKou
	ixK6n1dxqzKKO3DFBaLqwPZQI8yjKY+v4Lfm3WY4fPgL1u7Dul/8sH5S263sArdJwzOe4R6d6wA
	+WHed2R0R49awbM59EWfSSj2+3d63REJDDolLjCTyWgukiLTtpCyXMHJgTwnUzoFnFdxf9lEybJ
	mDCLTkoPkGW3/kVmZaMjrW8IQMgGvs7+tBittrcR+DwknHo7On6By901LTutOFvBUl6dmpqGto
X-Received: by 2002:a05:620a:4002:b0:939:fde0:a71b with SMTP id af79cd13be357-951d779bdf3mr271551785a.0.1797680978753;
        Sat, 19 Dec 2026 03:49:38 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:939:fde0:a71b with SMTP id af79cd13be357-951d779bdf3mr271548885a.0.1797680978294;
        Sat, 19 Dec 2026 03:49:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:49:01 +0200
Subject: [PATCH v2 14/18] iommu/qcom: program BFP (prefetch) settings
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-14-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2362;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GBgTdSba1+Ma1fwLHoykLKG4WC+jlDGEa82OK2sjHXM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8ufW4Oc3QOgqb6f1FgTPqdcxKfG3uwJKopH
 llnd7KC4caJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLgAKCRCLPIo+Aiko
 1QG1B/41RkEieUQkwkO92wWeA/TaA6hYIpr2EbaF7W2aPWdbjn6sZWZkdCIYvwy6xfrhmyDCUyL
 EHERZ1vBvjC2v5xKu/rvWS/A7JjyhKXiPyEmUBnIo2Jmb8QcICTsDB/Ef/jRQ/W7cB75OJAotwa
 zU6AtN4c4dYWiF9O+jLPPEqu8kE/C3v+2xjOPOinT9eXEzpDie9Naa6eqFoS+yhCl1gr9kFwNGR
 5OL78DvlJ8N/xsGqwxE4/+33nxcfQVjHR7oa/tZLoakigqXV5uSQxBJ9r4St1F8bd/bSxQ0oERN
 a4CdlUkITamSbNhRaZg9zWD4BrKF7fLyps2qYylp5P4x+5Wy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXy+aRk71nzG/S
 RxVGhge0VU3YKUBKdI75VqHErr3IBaRhEdRD1lgYJb/6f7EH+8t4c2lPrxdgRbn7GRfNZNSu8sv
 efTiBy/JbdWXxgjbsxDEE2G+45d17Y8=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b266f53 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=kMVu1NuzAXraACmdzHoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: hCrvSl6OKDR94rXQW8wUOwC7qlFoqFMn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXzsMYqpesUzCO
 VrrfDAtsuRoBjcFLsnxVw0S6JP9US6jEcIp7OXlbCqVNLbrv8O/8p61D55w4TOIHVpj14HkHA+V
 sbWtD/dP/tsCfPgmnHvxc1k7rBhmLQcjparOO9gCCOEefbAcF6zeNgZLXL6YqAm4Z4aNjE1tzBX
 x6aLp7feZWjAmeMu7np3zRwk1enuvbKvQvOGYKF3JLMdcSuiaZL9XM1yeHhtnEtsgsmI/9PPC7o
 Vq/uW2ZcZybUUvgZLTxtnwXb8tre9TlxSkMGVQkzHSUcgcn4KIUDH7WZzT6EZRJYX9xxrfEuFfg
 8Wck+ZrM0Z9Qxofrc14zHlMbiEep/p9en9o+aEGq+llez+66l8uYa2QNESbrtk0UrlWx1OrFy7R
 beag81VJx1EEZ+t14ZO8YSk53LWX81urkjQgrvogxHN7ot1qmprK9OYA+lXyxVWgr8uaCXOkmrb
 274KfG0A0rjZiZLW8tg==
X-Proofpoint-GUID: hCrvSl6OKDR94rXQW8wUOwC7qlFoqFMn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

MSM8974 QSMMU instances require additional programming of the prefetch
settings in the instance-specific space, with the tables being specific
to a particular instance (rather than the SoC). Implement support for
programming BFB tables.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 5000899053d3..640e8d4e3952 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -52,6 +52,11 @@ enum qcom_iommu_clk {
 
 struct qcom_iommu_ctx;
 
+struct qcom_iommu_bfb_reg {
+	u32			 offset;
+	u32			 value;
+};
+
 /* Per-instance configuration, absent on msm8916-style instances */
 struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
@@ -63,6 +68,8 @@ struct qcom_iommu_cfg {
 	bool				 halt;
 	/* faulting transactions must terminate rather than stall */
 	bool				 no_stall;
+	const struct qcom_iommu_bfb_reg	*bfb;
+	unsigned int			 num_bfb;
 };
 
 struct qcom_iommu_dev {
@@ -263,6 +270,25 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+static void qcom_iommu_bfb_setup(struct qcom_iommu_dev *qcom_iommu)
+{
+	const struct qcom_iommu_cfg *cfg = qcom_iommu->cfg;
+	unsigned int i;
+
+	if (!cfg)
+		return;
+
+	/* The BFB registers sit in the implementation-defined space */
+	for (i = 0; i < cfg->num_bfb; i++) {
+		if (WARN_ON_ONCE(cfg->bfb[i].offset >= SZ_4K))
+			continue;
+
+		writel_relaxed(cfg->bfb[i].value,
+			       qcom_iommu->global_base + QCOM_IOMMU_IMPL_DEF +
+			       cfg->bfb[i].offset);
+	}
+}
+
 /*
  * Halting the micro-MMU quiesces the translation front-end: it stops new
  * client transactions being accepted and waits for the outstanding ones to
@@ -1071,6 +1097,8 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 		}
 	}
 
+	qcom_iommu_bfb_setup(qcom_iommu);
+
 	if (qcom_iommu->cfg && qcom_iommu->cfg->ctx_restore) {
 		/* Restore context banks lost over power collapse */
 		for (i = 0; i <= qcom_iommu->max_asid; i++) {

-- 
2.47.3

