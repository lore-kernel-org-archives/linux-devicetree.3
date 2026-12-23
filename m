Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985062;
	b=sX/aYmh8dkW8hJBtKwksgxWK+vYECgR2Tf4NpIf3vVyEaZwmvNvW7OACcpEabL+czuwe
	 TJ75NWExFPJ5LgQBG5cafW8FszU9KfgmlVKbWZY19Tvgxd+c2G3dKGg1t+Qw7mitpRixM
	 xo62noU6ovKJAOTs6o3eDgiipqkFVqorYTznITXrlnGhQGQ/QSBb1ZYHSKjgKdj/3oxXv
	 HnJW4hSXG8DR2+p42I/uo7lE8Eb9uuJgIqF1XYshBYRx5M4xxlcM1QBOw1h2hskWnKGsB
	 lOz/clhuzLbrj++Mv/X+Z6Ybqf/peBRu9diAhXSdGSxx0nhvpcdeKaQ7Cq52xT9mmQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=;
	b=vCiyFGpy08nFqsc5zn0OIeoopuO93xjZLG78Jhw2G8BG51yhoZPo0vSh88uvsHRzV9dD
	 lqb/ydKhn8ytasfR11S1KzNtvCdrUYqZGa0hUxR0C+i1oLH46XCu4LkEVTBN/7fU/W+Ly
	 4Z7HIvYi67s94mqzDxlmP1uqDj7yEFxwoFvRcRqar1cDvuWL5CMvp93R3iCG8hwvJ6wMu
	 81qm8zojR0UuYZE3tUHav09Xdf7A6lK+moIAbF464tKfQq9UdFS6HYBHYtCALlSJdrJUW
	 mygIReXxMUk7+4gNnOZnDgYIweOqePVPIVpSoDNjM9eSOCEW/366jfCe0n7xGF8LHlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LuThoKl0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0JnClDy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955AE606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 955AE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LuThoKl0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0JnClDy
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa5Fa665958
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=; b=LuThoKl0mbIrVu0P
	2+rpZPwepdLaCunYhPUGRUjXnetB8zKT77nvoVhM2gOKbS4hz2LuzexZbhaclnIK
	cHYB0Y09EgroshQkZO5K4YmSpI8/k83A/t92wA7i9R9/PMV1smPu1beLeYXr7N5N
	vpck8p2Po67ls6YVmr8huR/QSruB0PqE+05zsnT3954jrFSAmoMMqUXO1iaeT7bS
	o4cUf5ZftZojWmpgXWwBygxfLqgIZzlMQs5O/iFOeGMV87MAZdanDcgtrtZS7U2+
	BQ4610QUwuxYa/C3fmfkBnswnrqQ0VKhxMlI9g3AkhTsq1NDClSD6JWjOigYPJLy
	UJUVNg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2rc5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:40 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9523d235933so181283485a.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985060; x=1798589860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=;
        b=e0JnClDy9kDbr1j2YilQpl8sCrO1oCVd857xYSeX6YbPYnbC+PhFr/szayfAdq1d3w
         yBJO5fFP932TEXxs3c9y7JjJ92BAt8fCccGYls4zgFrVfIUNyw+ju51ZKiUsfCzf8zTY
         +0X7Ctp6AHFfTtr3uFrf1W3+Xa2lEbPN//hSYk+tikeEhMzilczkua7GZGyq/NpJsTVW
         XvzGzScWoUptrEC/eUkP9Li3/0SctW2QF4p2GD7whR7lYG35/TmwPGAmCPJj3hRsaiKU
         KpdF6Bh/yU/AdmUCWNIiX4eZIH5Dv3yyCeO4GgGFnxCRZpU5snLS+nHChRajWj+btgOM
         Rn+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985060; x=1798589860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=;
        b=s3l26yoxv/hPN37aVZkCcZXWCR0PouLyojBLD87wVRZ9Gee0Jwia2i5viSKE2IwrtZ
         TSj+NgHjwe/WsMgHA5N8y4Xsf3aJHot/ZO0iZ/Q9WcHNjRlaiOQgMKlE1keNjuLu6qoz
         6qoenB94+7cpiupCXrxfI3jxW+DqQDZMHb7uere9CD9mhXLRlKDloPxS1qwc8TbSH5JB
         A5lcyD7hsfLRgJEhNbymQadmSxtZcUL6ARRrUSPKxQM8uUorc/b0ofAMwzAAJJl2G2JK
         f54v6VpMsFbGvFWOFjZWKdJS3hlE0fj2kiOR4CDGZWbZwftO+shETKqwrx5cbH8vRswG
         BM0Q==
X-Forwarded-Encrypted: i=1; AL+hErFGIWDWVOGWeHnOEjTl/6J/KsN9NVxXkIVY6tWdZTxqDnuMaISTQKb8CdajLhPvblZ8VSCjFQ/so0pS@vger.kernel.org
X-Gm-Message-State: AB4q+uELXZLEVRe6jKx6Mcs7b9amr4wmgPtCEDwYZECBwB+W6KEH0P8V
	rJZhV16P7V8MHRak70VAtZBs7MYRMHtocEJYSKLr3WTD5OMqgm9nLa+MqfNxV2QEjjjbHe7DCat
	Qum7LPOGD1ey+o/efEP5O3rcpN2jYW9Ys7lNzZ8r21jG7PHlyCysBpBFCme80RBfi
X-Gm-Gg: AZFdTZfNfjKt7puyUpUolpi9W6VM8COvyMqKbLExisPesYje1pAP99wCOGaWW4Lryde
	QANO7bcjPdUiU+5yAQqu2YJEosyBOdx64FLELtJH6YjGtluab1nIkHdC+w5g8MKwqtDsLw40tVr
	Eo3nCUIOjTF/sbZuVJbTNgO4C1xcyjH0vuY6nFl3WPBIoPeI07gx4OljvlupJb5BfJY000ka5Yl
	0cf2M/F4yRBLkZ0v4qRyJfuD1JWZ+4Fm1cXYdmk3H+9i3HthpQqkVykOBv3WlZGTNQ4NDX7nZSj
	uha9MbUXSUDGjk8JE1WdjDopwj75kY5CV9lmgzEakTZgDijTV2UZ5+6ifjj8um3mp/63ztUjwaf
	c6cFfpbuto0HImas2TGwO1VU7yX69yQl6wgKGTThpL+BPSFsucVCKN7yin0blZQuCQmtQKiG8FO
	btLC8SbAsYLiK6cEjp9/CVJqDJUEI+TSwd0z6Zv3tMiTay5Gv3DSQ/hZ9ek8UmcCv398tJBgvv
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr733432385a.61.1797985059879;
        Tue, 22 Dec 2026 16:17:39 -0800 (PST)
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr733425885a.61.1797985059340;
        Tue, 22 Dec 2026 16:17:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:59 +0200
Subject: [PATCH v3 05/19] iommu/qcom: don't touch suspended context banks
 from the shared IRQ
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-5-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3768;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uVg/8gzmtSOygKBOqyc6ccgd7vDDd/NHizb34RN+tzg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL/4ny/eOJXfc07/7s/RG+9RXzJIpWB9JTi6
 CroKCH/y22JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/wAKCRCLPIo+Aiko
 1WARCACaK+oSXfaULoZxKxSLXgXV0YDzfUZhCvqGAkLzNHgm/BKDADmXvnOKBtnwly6LAWK1/CJ
 FRMX7J0cCEZuPbKJKEE5M9FLFI5cNaUP5KvHdfGjVbz6cn4BhK2kzM5yZvhI4l88+d5gVvLVSUk
 aSLDBADXXO9gLZM8py5xQDmWbzNN+cc1vt6hqumiuyBvXBgCN9uGoB2EpfMDq1LJCBaUGxxhukt
 xat66x5aIKyz0AM2cM5Bd12VhHlPgninNul4c8/vIOafduNAooKv6jl3Xw5AbHKDYBEd+G9iEIj
 ofBhi3WxdZIYUCbl310KesETjnja7StpjqpeG9bE7oPSb0cY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b1324 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=MoXYhBvdWetROAcPBqQA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: u8Isht3KHzG7NiMv-yXqEefCXVT8FjV3
X-Proofpoint-ORIG-GUID: u8Isht3KHzG7NiMv-yXqEefCXVT8FjV3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX5xpRvwbluUFL
 VaqJ/9+EzAr+fIUsFZd+WClux22jlIXvd8RORSSyUtqYy9JUWG4broev/wtyoLoZrsrjCNpFmIs
 0f3jgkZAFdMiNvyKeLtmXcl2+8EWtgA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX7iIjeOq+0aTc
 d5W5wzxktfpwJMmjqO63+MCXPdzIoRgda0f+V4+oe4dxibPG07bDXWgcFhponhmmvVLW36lQ+CU
 DkquJi8qHtkSx2xV7TsaphU6LFK9ACSwP+1QaU4DI9eRmokliHlKrC2DcezB/sfX+H0n2Cf0BKv
 7H1XGJHHHljgQPamjrQSBWc2hwpNdXzPXc7y/3xJ9qsIb3AsjovwUYaSNhlrWGR8SFbS3mN/9Xx
 k+fHA0jd8/Ub187GxlJLs6VHRI6ZHj0JmFSqVMWtP918rMrwhH8d+IEp+YYGcwmqDQhXE8OWdYq
 5k2Ucu6PiteSp4JONKYgLYCaqWicvU5vnx5leSN1IeeFXvQso/GrpROgNbIsvt/i9UilGUt3S4x
 Ns22vYgtxlSWBCfxoGtL5UgvToVsINCJASNc8loBpN4XSwWUUl5m3db+ldPM0jIqTUKDewCweAQ
 5msAY26nVpKwkvv8KWQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The context fault interrupt is requested with IRQF_SHARED, so the
handler can run because of another device on the same line while the
IOMMU is runtime suspended. It then reads the FSR with the clocks off
and possibly the power domain collapsed, which on Qualcomm platforms
ends in a bus error rather than a harmless read. Nothing orders the
handler against runtime suspend either, so a running handler can also
have the clocks pulled from under it.

Track whether the IOMMU is powered under a spinlock which the handler
holds while it accesses the registers, set once runtime resume has
enabled the clocks and cleared before runtime suspend disables them.

Runtime suspend does not handle a fault that is still pending when it
clears the flag: that would mean reading the FSR of every context bank
with interrupts disabled, and on MSM8974 that read on the Venus IOMMU
sometimes never completes, wedging the CPU at boot. A fault left pending
there is cleared when the context bank is next programmed.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 31 +++++++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 32dfbb04b002..2277ab8263fa 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -51,6 +51,9 @@ struct qcom_iommu_dev {
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
 	u32			 sec_id;
+	/* protects powered against the shared fault IRQ */
+	spinlock_t		 pm_lock;
+	bool			 powered;
 	u8			 max_asid;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
@@ -189,9 +192,8 @@ static const struct iommu_flush_ops qcom_flush_ops = {
 	.tlb_add_page	= qcom_iommu_tlb_add_page,
 };
 
-static irqreturn_t qcom_iommu_fault(int irq, void *dev)
+static irqreturn_t qcom_iommu_handle_fault(struct qcom_iommu_ctx *ctx)
 {
-	struct qcom_iommu_ctx *ctx = dev;
 	struct iommu_domain *domain;
 	u32 fsr, fsynr;
 	u64 iova;
@@ -218,6 +220,20 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return IRQ_HANDLED;
 }
 
+static irqreturn_t qcom_iommu_fault(int irq, void *dev)
+{
+	struct qcom_iommu_ctx *ctx = dev;
+	struct qcom_iommu_dev *qcom_iommu = dev_get_drvdata(ctx->dev->parent);
+	irqreturn_t ret = IRQ_NONE;
+
+	spin_lock(&qcom_iommu->pm_lock);
+	if (qcom_iommu->powered)
+		ret = qcom_iommu_handle_fault(ctx);
+	spin_unlock(&qcom_iommu->pm_lock);
+
+	return ret;
+}
+
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
 				  struct qcom_iommu_dev *qcom_iommu,
 				  struct device *dev)
@@ -827,6 +843,7 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 	if (!qcom_iommu)
 		return -ENOMEM;
 	qcom_iommu->max_asid = max_asid;
+	spin_lock_init(&qcom_iommu->pm_lock);
 	qcom_iommu->dev = dev;
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -939,6 +956,12 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 			clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
 	}
 
+	if (!ret) {
+		spin_lock_irq(&qcom_iommu->pm_lock);
+		qcom_iommu->powered = true;
+		spin_unlock_irq(&qcom_iommu->pm_lock);
+	}
+
 	return ret;
 }
 
@@ -946,6 +969,10 @@ static int __maybe_unused qcom_iommu_suspend(struct device *dev)
 {
 	struct qcom_iommu_dev *qcom_iommu = dev_get_drvdata(dev);
 
+	spin_lock_irq(&qcom_iommu->pm_lock);
+	qcom_iommu->powered = false;
+	spin_unlock_irq(&qcom_iommu->pm_lock);
+
 	clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
 
 	return 0;

-- 
2.47.3

