Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536745;
	b=0ZDMGthBSxUQzmZAdiQ6hhtjC6dpq4EEO5Pa7TPz5jZmrI6g2n9sb5mpNyjWvBi55NDu
	 eugnq5C0eT9zH/FTig0scguyO4FL6sv1JJRfMNAvgBj6w/zHO9IsRLY+BtRCfBQKD3Fa+
	 +7ZuONdcrsqJxcUzhOgFBmMzDySDKGVqTgsWMKFd/Rnl7VLj4U2BQWnWsy5F6Gr6J12PN
	 nELwgA0DWkQjNaExPoWo2YFVSm637xncSieeHou9orrug/XbllTfWp0FHO8rMf/938TnL
	 47gRhrDA4gfVfQ9sJUgLnz+yg47rGd4anb/ollqjcjqUS3ezvpwh8jQvWBum+BvUivw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536745;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sl60gaXKf2S/omQ9OeiTibOiGyd2mDTKuPakxf5fkmk=;
	b=lajnpwlbJNqxApcGpZuLGW5T3z/yHmaaP+2hwlCpDMhXHVqCKZX0u2EysqystQ/m6l4s
	 dWUhok4oK+QoPXH3cY16vfjEcnFX3drmveM6VRZIT14UiKsxQm7D6s8bmaYVQhMVcjYwZ
	 0wCvsYtxkDhJtvUfa/bDCyxsgVcdEI+YGJgZPKRFLMQ3RRbhTwJyy2rNRx/swxS7Ed+ao
	 NIZXZ525FjqsMKjRN4S4oyiSmF6Yt+9KnGEkpPKB2iGdlau20VVYtJXH8VIzGRAjL/EK7
	 QRdNzfXGBHSK2ZhxhQfS/HTbKP+IrZXiU4TYHTrZzSfnG5K/+ITfKHtw+mVsZVOY8jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8uO7BiG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c2fr+oas;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9116A606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9116A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8uO7BiG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c2fr+oas
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJb0IV225092
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:45:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sl60gaXKf2S/omQ9OeiTibOiGyd2mDTKuPakxf5fkmk=; b=O8uO7BiG9garU+UN
	zYWaYl8v7kcwdYFkHX7XfWiaPSWOz/8YCoqDZy46KySe2nEFCGJi0kk9PMuuAAmv
	Qv+6ybnAA75lAwj1NsWThJgbhZTcFMBBLMK6BNUpzbsm7zXdzyGh8igdLm4k+i0K
	bE1qydu0RE7fpxyXRJPJXMEck2RMHWuRU8urycmwo+BA1Xo2EIMC/7wwYQKhI2mt
	8CO3o3Wned+ECTboLw8DQ7KiPyGfs3bqmLJsL2Z8vHnqDKJ3VxpiNDUx3K0JvE4f
	BCB37nB2ZOdxDIS5m/hKFhOrgD1OuJGKUUdI881Ep7gSCl+etc3n1DtlZHgFIGqt
	U96kiw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq69b12-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:45:42 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so241462085a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536742; x=1798141542; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sl60gaXKf2S/omQ9OeiTibOiGyd2mDTKuPakxf5fkmk=;
        b=c2fr+oaseRc9Wz3PffvcY3poYclqPiQ2709P9iUXbr403C3Zgirsb80K44vE8ldEnk
         sP2RdvDuG/ilXm1ILzaelBUWSLeUlKZvDzIgLnhQCuAvVKjcAWTSyIWkqTUvN6u9L4Ym
         q3eSSJRTyydbK8wNh4lii3ilMOFMkypMqPQnDjwD9HKuIECequADTwik3HI8rcmTlASq
         uf7hEXt6aHQwGhxrVdzEMLlG1+oklza2EW+gmiQ05NAynCgTr+RbhF1DMzFBPLJWPFMo
         FkSubZ/dMfovFIyFbsQYjnTzIgDbW27Q27ZpNYMpGdp3FYYFfPHmdL0408Cl/OgXLGxl
         R8NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536742; x=1798141542;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sl60gaXKf2S/omQ9OeiTibOiGyd2mDTKuPakxf5fkmk=;
        b=nTL9XvYkfD2FhE3/GCDDHSb2Dzp8YkwfRP8b6c6v9bxImJqQ7FEW6Xzd7f5gIAgXh5
         vQJKlTroAstoT3mjmRPHQw5KsBlCYmriJADoO8euBdTAvoz1P1cgbrScZux5Cuwj5qlJ
         gi0Ym9sA73D7d4lFhC2LZlLz0SA2Km+87mGaUWFmCC2VgWzMkrzIh1flDaIFIxm0yW96
         ZTgnS37oayY9H4ASnVPwlqIDNTsziWAFpvjFBqaIJ7qNpPjLyNlXjaYH+OF9MJJ2R6hU
         h0sSkYWLCq+KzWbfob/URnb/sgvrUPp/vysbaD7ysVpmev9Zebcs6h2F4B5DRhqIrSWx
         tTNQ==
X-Forwarded-Encrypted: i=1; AL+hErG7wcxMzYN2lqZC13jQp5RxbGaoZpJV1ietPGczn3gOE+x23DnHNw4hPY1ctAU8OdEEXbMR4ft1P4B3@vger.kernel.org
X-Gm-Message-State: AB4q+uGorAokxSTcZKyKJakUcS47NaPLXGH4OtpPTbyPX4pcAjZ9jmCI
	ayYDgpSLNWl1Lz728neZRLY+iGHiNCoYxIHsY/fC1+m9H9WihYKRP1k1fq5/q/6NHBcdKpgpQqy
	Yk8TzKovvBfCpjMhCUiH29vziuaCUghacx58Rn/exwzHPdmz/0whP0qfT9m+fggsW
X-Gm-Gg: AZFdTZeUqf0+iTPjhWN/f/Ir3bYYWmQ2joMFdIo71rnSgsmTHarhGtU8/e4d41J9vOu
	/K2ki0RMnSjo8MYgo5u0CaRIXQ4uMSRDfXX+zd9K5f/pEWFUXSiLAMA0sTSD74LbqgsV4U4x7dG
	JVLbjNWDSUsly3srxp7vSoWXCsmmwDHOjOI6k046+/7Dm2JZBTegHoaAoV86iFnU2sL2DASU049
	9JL3EUR5Meu1r5BdNByVkV37DzkjU3k2FIszx+q39qd+mLKup0t9yG/coZeM4F1NsLY/VUeOTtk
	JcDD20nhqLvNGbi13Vj3k621CV8sbB2McySs5qeUG1ze2MqbHkOvH0L0OQcA51a6GAkPHTkAKEf
	nN0qQgViOCXvxrYVoixCNU5pKv0VdnW+YbHkmPlbAUuGnwDi+Pp5cVEdnmLXrHnAShWEBPHLFNf
	7TB5iTufQJMLYCvuqYaDanhjlbfWtLHxkTg4bvVutLnMXNFu7O9SRzdzUjGeiDluTY9jRgHv9b
X-Received: by 2002:a05:620a:8009:b0:93f:3120:6c82 with SMTP id af79cd13be357-94f13b339a3mr458742485a.78.1797536741556;
        Thu, 17 Dec 2026 11:45:41 -0800 (PST)
X-Received: by 2002:a05:620a:8009:b0:93f:3120:6c82 with SMTP id af79cd13be357-94f13b339a3mr458736685a.78.1797536740965;
        Thu, 17 Dec 2026 11:45:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:29 +0200
Subject: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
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
Message-Id: <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7804;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2iZ145wiLeY2TWkYfwhdUfcR9ORCxXdUtUuG6yvZTwo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvdUwc3qN17KhcAHpcNwEjHy1wAoNovrrDYL
 hnJK1vmtjSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73QAKCRCLPIo+Aiko
 1bVDB/wJIqu7u5gZcm3Sq1xAjFrnoecfE1bXNYYfmFLxX4AWTVgqGRViHJf1a00q9iipEer1Rlh
 w7IXx/vogUtc+2e/xEjYueW8oM6Nq/bwiDJwTqcDhXugQmYkeKbhgp/vS8jfEB80g4/pZV73EtD
 8w4SkPfCF07HAaAUV+/1hBDFU5GeQdfqU/ctW5FsVqEec+ImBehO3C7P34bNmbWZlxln2jqoCTC
 51gRtyI68Rq0R8m7lbFxzWdSawWFfKQFSkDTIYGhArTganHQQoid6umqu8IX4wSWcBM37dkiB4W
 6In6ER+wh7y44kXysaDL83hyCs7DrRDwRSa6be32eXEDl3k5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX2jxGlhWqkBdg
 DH1XRCl37M4rAJsciHp8Ly/CeD7kCsEPUSfoJBF0QePVTZsaCDX5sQt0a6j6ppha1B/sAGXFk9m
 EjAPWS2jdbPP12mEFO0XK34/Jsy08lSXzOJ+cfDnmLd25khJYuBg9rk3s92mBCQsqUGte9r1b+t
 A71wQpPo8JaMdCCV9L/H5beO0zTag4kf3ZRy0fFDr93nWnmdCHyRKRIouWKBMNMa5k1bPFtY32P
 IdtW7RZhAECK5tDXju6Np19XcDXV9MX63OO1w6q3soootb5XpXQ3uUpvw1O2nzaW3PkFE/iTH/b
 D2Ak00JTd5vZMTT9xvhAofyRT+6NRCrRqIBMsumkzrImQXPnU23Rk2mU1LUP/eFPx2TElK79yXp
 TCXxmQFHe4sDM76pmaYbKDYEGKHG6qrnmGACpzOf4AZ0BQkRRg4tsy4WTKVYI7q/VFcXO6QQYMm
 V7b+jzdtQDoocNlif7g==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b243be6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=ZpuclY3ltSY_Chx0AGoA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX1kw9bUzlLQNH
 tRNHS0LjbreluYOzIkVDLTWMZ1eCVM28u0XEKMcbXniwMuAOe8WFlhcCsIpSkZ3ucgiFjVttVEh
 WIyN3wlvIzAogSDUmk55G0EiVgWXJd0=
X-Proofpoint-ORIG-GUID: 79l4CZT10j3Led2kQCGkMeiYdk-OP3NP
X-Proofpoint-GUID: 79l4CZT10j3Led2kQCGkMeiYdk-OP3NP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

On SDM845 and SM8150 the SLPI picks the SMMU stream of a fastrpc session
from address bits 32-33, like the other DSPs, but unlike them it doesn't
strip those bits from the address it emits. The fastrpc driver maps the
session buffers below 4G and hands them to the DSP with the session ID
in bits 32 and up, so the SMMU looks them up at an address that has no
mapping, and every access from a translated SLPI session faults.

Give the domains of those streams an IOVA offset matching the bits the
SLPI leaves in place, and apply it whenever the page tables are used.
The DMA API keeps allocating ordinary IOVAs, while the mappings land at
the addresses the SLPI actually emits.

SC8180X uses the SM8150 SLPI streams but strips the bits, so it keeps
the plain SMMU-500 data.

Fixes: 81729330a70a ("arm64: dts: qcom: sm8150: Add fastrpc nodes")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 28 +++++++++++++++++++++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h |  2 ++
 drivers/iommu/arm/arm-smmu/arm-smmu.c      | 21 ++++++++++++++-------
 drivers/iommu/arm/arm-smmu/arm-smmu.h      |  1 +
 4 files changed, 44 insertions(+), 8 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc7b5..9b279ed7d381 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -454,6 +454,21 @@ static const char * const qcom_smmu_500_tlbival_errata[] = {
 	NULL,
 };
 
+static u64 qcom_smmu_iova_offset(struct qcom_smmu *qsmmu, struct device *dev)
+{
+	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
+	u16 sid;
+
+	if (!qsmmu->data->slpi_sid || !fwspec || !fwspec->num_ids)
+		return 0;
+
+	sid = FIELD_GET(ARM_SMMU_SMR_ID, fwspec->ids[0]);
+	if ((sid & ~0x3) != qsmmu->data->slpi_sid)
+		return 0;
+
+	return (u64)(sid & 0x3) << 32;
+}
+
 static int qcom_smmu_init_context(struct arm_smmu_domain *smmu_domain,
 		struct io_pgtable_cfg *pgtbl_cfg, struct device *dev)
 {
@@ -463,6 +478,7 @@ static int qcom_smmu_init_context(struct arm_smmu_domain *smmu_domain,
 	int cbndx = smmu_domain->cfg.cbndx;
 
 	smmu_domain->cfg.flush_walk_prefer_tlbiasid = true;
+	smmu_domain->iova_offset = qcom_smmu_iova_offset(qsmmu, dev);
 
 	/*
 	 * Qualcomm SMMU-500 has an issue with TLBIVA/TLBIVAL where only
@@ -809,6 +825,7 @@ static const struct qcom_smmu_match_data qcom_smmu_v2_data = {
 
 static const struct qcom_smmu_match_data sdm845_smmu_500_data = {
 	.impl = &sdm845_smmu_500_impl,
+	.slpi_sid = 0x7a0,
 	/*
 	 * No need for adreno impl here. On sdm845 the Adreno SMMU is handled
 	 * by the separate sdm845-smmu-v2 device.
@@ -824,6 +841,15 @@ static const struct qcom_smmu_match_data qcom_smmu_500_impl0_data = {
 	.icc_init = qcom_adreno_smmu_icc_init,
 };
 
+static const struct qcom_smmu_match_data sm8150_smmu_500_data = {
+	.impl = &qcom_smmu_500_impl,
+	.adreno_impl = &qcom_adreno_smmu_500_impl,
+	.cfg = &qcom_smmu_impl0_cfg,
+	.client_match = qcom_smmu_actlr_client_of_match,
+	.slpi_sid = 0x5a0,
+	.icc_init = qcom_adreno_smmu_icc_init,
+};
+
 /*
  * Do not add any more qcom,SOC-smmu-500 entries to this list, unless they need
  * special handling and can not be covered by the qcom,smmu-500 entry.
@@ -849,7 +875,7 @@ static const struct of_device_id __maybe_unused qcom_smmu_impl_of_match[] = {
 	{ .compatible = "qcom,sm6375-smmu-v2", .data = &qcom_smmu_v2_data },
 	{ .compatible = "qcom,sm6375-smmu-500", .data = &qcom_smmu_500_impl0_data },
 	{ .compatible = "qcom,sm7150-smmu-v2", .data = &qcom_smmu_v2_data },
-	{ .compatible = "qcom,sm8150-smmu-500", .data = &qcom_smmu_500_impl0_data },
+	{ .compatible = "qcom,sm8150-smmu-500", .data = &sm8150_smmu_500_data },
 	{ .compatible = "qcom,sm8250-smmu-500", .data = &qcom_smmu_500_impl0_data },
 	{ .compatible = "qcom,sm8350-smmu-500", .data = &qcom_smmu_500_impl0_data },
 	{ .compatible = "qcom,sm8450-smmu-500", .data = &qcom_smmu_500_impl0_data },
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
index 12c3eda780dc..880ebec7438a 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
@@ -32,6 +32,8 @@ struct qcom_smmu_match_data {
 	const struct arm_smmu_impl *impl;
 	const struct arm_smmu_impl *adreno_impl;
 	const struct of_device_id * const client_match;
+	/* SLPI SID base; the SLPI leaves the session (SID bits 0-1) in address bits 32-33 */
+	u16 slpi_sid;
 	int (*icc_init)(struct arm_smmu_device *smmu);
 };
 
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index d233781dfa22..0a6f03ad45ad 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -835,7 +835,8 @@ static int arm_smmu_init_domain_context(struct arm_smmu_domain *smmu_domain,
 		domain->geometry.aperture_start = ~0UL << ias;
 		domain->geometry.aperture_end = ~0UL;
 	} else {
-		domain->geometry.aperture_end = (1UL << ias) - 1;
+		domain->geometry.aperture_end = (1UL << ias) - 1 -
+						smmu_domain->iova_offset;
 	}
 
 	domain->geometry.force_aperture = true;
@@ -1267,15 +1268,17 @@ static int arm_smmu_map_pages(struct iommu_domain *domain, unsigned long iova,
 			      phys_addr_t paddr, size_t pgsize, size_t pgcount,
 			      int prot, gfp_t gfp, size_t *mapped)
 {
-	struct io_pgtable_ops *ops = to_smmu_domain(domain)->pgtbl_ops;
-	struct arm_smmu_device *smmu = to_smmu_domain(domain)->smmu;
+	struct arm_smmu_domain *smmu_domain = to_smmu_domain(domain);
+	struct io_pgtable_ops *ops = smmu_domain->pgtbl_ops;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
 	int ret;
 
 	if (!ops)
 		return -ENODEV;
 
 	arm_smmu_rpm_get(smmu);
-	ret = ops->map_pages(ops, iova, paddr, pgsize, pgcount, prot, gfp, mapped);
+	ret = ops->map_pages(ops, iova + smmu_domain->iova_offset, paddr, pgsize,
+			     pgcount, prot, gfp, mapped);
 	arm_smmu_rpm_put(smmu);
 
 	return ret;
@@ -1285,15 +1288,17 @@ static size_t arm_smmu_unmap_pages(struct iommu_domain *domain, unsigned long io
 				   size_t pgsize, size_t pgcount,
 				   struct iommu_iotlb_gather *iotlb_gather)
 {
-	struct io_pgtable_ops *ops = to_smmu_domain(domain)->pgtbl_ops;
-	struct arm_smmu_device *smmu = to_smmu_domain(domain)->smmu;
+	struct arm_smmu_domain *smmu_domain = to_smmu_domain(domain);
+	struct io_pgtable_ops *ops = smmu_domain->pgtbl_ops;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
 	size_t ret;
 
 	if (!ops)
 		return 0;
 
 	arm_smmu_rpm_get(smmu);
-	ret = ops->unmap_pages(ops, iova, pgsize, pgcount, iotlb_gather);
+	ret = ops->unmap_pages(ops, iova + smmu_domain->iova_offset, pgsize,
+			       pgcount, iotlb_gather);
 	arm_smmu_rpm_put(smmu);
 
 	return ret;
@@ -1390,6 +1395,8 @@ static phys_addr_t arm_smmu_iova_to_phys(struct iommu_domain *domain,
 	if (!ops)
 		return 0;
 
+	iova += smmu_domain->iova_offset;
+
 	if (smmu_domain->smmu->features & ARM_SMMU_FEAT_TRANS_OPS &&
 			smmu_domain->stage == ARM_SMMU_DOMAIN_S1)
 		return arm_smmu_iova_to_phys_hard(domain, iova);
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/arm/arm-smmu/arm-smmu.h
index b9d0cbb94b63..d499d413ebee 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
@@ -380,6 +380,7 @@ struct arm_smmu_domain {
 	struct arm_smmu_device		*smmu;
 	struct io_pgtable_ops		*pgtbl_ops;
 	unsigned long			pgtbl_quirks;
+	u64				iova_offset;
 	const struct iommu_flush_ops	*flush_ops;
 	struct arm_smmu_cfg		cfg;
 	enum arm_smmu_domain_stage	stage;

-- 
2.47.3

