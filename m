Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139146;
	b=POqW9w6pHNog0g6WWK6lRaz/cfLeXgkfXbCWUX1ZC3rTed37nTa5XimybyYwMFt0Nov4
	 YM7jXEjDXVLYlc+ce68019FwMA7qVPH+5yeSJx+IYEGx0rELL8OjE/0lJfu92rfbtEeC+
	 yf0S45XtK5ali5AFBBQUxtwhQZq/TgYitMLXeXG/DveqcRlYbh9/eHj5CRE2pvH3mU3V3
	 NRD6/0PaK+UNRo9JQ/IcmqEW+bLnirJD8/e1+tUyk63iEsMhEd/TxaFr2G/7QaBguK33M
	 lceugwX1d35x90LeaOkq7C8nYcpDLFiIRfUfCNWgGzlufz+YrtUNhMhtti4NEdgT4AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=;
	b=kVREq502lDnj+HquMWyryalAFk1vfartbyA4moKvyZYvj9ufXHBlRs98HolchAJ+aVvh
	 qtNR2JnD2ZnoJTFRnYkFCFxQL9+Fd9iCXlmmwE734nEKzBfEgu5j7EJ2AM/8s8OF6+hOJ
	 pQygLOq77bJQHip5ipuMrpqvpZt0/ITYklPD38g+YJ2iNpPFQanP/8cr8m1RFBWL9PeuH
	 Y229dlC7unPX44+rdkV8sJvpoic1IlyONMshvtaXo49nIdTuE4JU6E3yDKTW+a091goZE
	 eEjTktbR5OllGzYMqYjTq3O7s91XggVqEkmIKgMD9aSe1baNhO9ppLvSNl9UkollQMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l31PINjX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBE0CEOi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BED5606A32D
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BED5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l31PINjX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBE0CEOi
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6ukx2101060
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=; b=l31PINjXrvo+lxQB
	0ouMtVgbZwWMpBSvUPYNyD4w09lNGT4rz/KgRfucXWY7M6CsMTA8W6ZVo/AV1HhV
	HTZ5y0p59VwlPtx78EiHe7TPukmZ5US+x8DZogroV9nQ6EEM9LkkBP1tBoVWYCj+
	6aWFqb66t/iMkv4N0cKfwYIt4Jm77h0LrmH+22DfqH4T6jXm6rtq/RMJGHEllg2o
	qVIn7pjGxMPxx2wDcWsJ9pXI2q2YpBMWVxkY51H+/ZVwIbK16akJlQ0QAZf0HDC1
	GEjYqOEH7u2C9jdA7VEI0qagwB/pABQbTVarX/Vi07xmoiB9wGEDfCrmajCvSOBD
	S5nfNg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4thqa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:32:24 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386b8624cf7so7280416eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139144; x=1796743944; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=;
        b=gBE0CEOiGDuCCPiKxByK7GGxuAe/EmUkh0pI89p1eY9GaJ1dIFLpeQX5uljacAMaGV
         88Qu3MlcAduGpe2oUMxdwf9drHUR8/5ravwWok56zMzY0BGhQytJcuT4e6iGi4g4NYzf
         K6kR11R3GnFMMXlJGRbajkh9gqYVaDsXP9h2ID8m5MRj+mcgURXNc0xaI85eUNdocbeV
         UjQP4+LCqnvqJ7W52Q5iq38sQN98EZpOQ3lthqNRfxZIqqw2d+fO8tYGVbRQsjzVZIL2
         hrqjVVjn6mWcJ7J+pZ2NPyG01Der/6ocHwjQeHJo9n6b21m0FlHD3XEdzjQuHeI+aNQX
         JxSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139144; x=1796743944;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=;
        b=uySByWjVYco8LabdE9lyVlvGw/lRroCqSEHlqTCuHYWHAjpDjemlor2AV8ilooNzM8
         IfysN8NZVVvuJGL65q7Entn5Nm5Dn3h84ceCjLZHbHGHgYcLOiUtERniVQI0NcGY2i9N
         5Mx/vKRELY7F9EslwiowMHwWV+L0ybtXNKZtAQ+tGIC+n4Y/Jt2yEjcIJW5yD8LFVcE9
         T68WdcNNRZ45dnI+yNOWzarWcYFnhDNGzSApvYX/nZwMMPcD+z1cmApt/upuTabuhZmO
         R1u8V0dQaJpfIUiVeoV0/wwWwAEvOZcyBiSVmgd9F6Gb8TYU6nzhiRjnmF2Lu7ZInZCZ
         GJ3w==
X-Forwarded-Encrypted: i=1; AL+hErHVz5Bq2BofLkod/H9xfsAwCSdkG9+xE4km/OgK50UfLg/FhXZTDBIRHMt6ZbltsrdSPK/Xsc+QrhmS@vger.kernel.org
X-Gm-Message-State: APuU4Z+N46JtFlKfUzwUidUIDceQrS/8xby4UYLdoZsMdyeKpQpUVkvA
	iA4o2j5/3nl4d+nfKxeM3ZNLmnwP/+0IQPMJ9hXZldz845hbSxjfEsyFRsc20OCRcR/EzuT8iye
	Z95p2qXuAeTx9h6a52JSfLypQFYCEjy3OupmkTz3S1GMdcsqjprVywGdM3a44yj05
X-Gm-Gg: AZFdTZexgJcjwXwl2aCyUh3iczCzX8BCUMW+7r1Mf8OIquJlA13xHi4+adzQUbb5lGw
	wRuCmavoxsTnypQ5a7STVEgmMGbKbB5Yj7xS0zb5XgJqYHshvj68V+t/rqRJHheDFJ8OYvkO1Hu
	COSWXsKHJywnmUxJG68/ZqPcP8Cd7sbR+2OwBCveJYAP1UX6f6ITr6xHFc2A1sMlE6OKoO4SzrQ
	r4CgniR5oTFKoZFPhdEpSSwaHIyh1CXmu9IK+6a0mkVLtqmyzNJ98Qb+OJjDflwp+E1saTitzrQ
	ZN/AB+qmN49B0oyftfkHdOAwtc5TqfHHapSf79a5U2+dAZK3PwItf/D++1SgC4TbY5WnXna0YVY
	QuDVnWQ+LlsO7+hyN8deneDKnoU5NBz53D23ybLjj3N0mofQZkNLMK9GXa48kirA7ZZHpfOXJh3
	16AiIV
X-Received: by 2002:a05:693c:414f:10b0:386:cf0c:8482 with SMTP id 5a478bee46e88-386cf0c8763mr24999031eec.24.1796139143771;
        Tue, 01 Dec 2026 07:32:23 -0800 (PST)
X-Received: by 2002:a05:693c:414f:10b0:386:cf0c:8482 with SMTP id 5a478bee46e88-386cf0c8763mr24999007eec.24.1796139143166;
        Tue, 01 Dec 2026 07:32:23 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:22 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:34 +0530
Subject: [PATCH v5 04/21] arm64: dts: qcom: lemans: Add GEM_NOC
 interconnect for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-4-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1147;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=+VSfsHUa4M+hcSSIPwiIITvqJV3UFKf+ur2cPyenzrQ=;
 b=m7cPA+B7NnIizkphO5MF/S65NvCk/xXxAMaD78FUSDEPcOjF67h0iaXfdPRZs/vuOUDrad9z3
 TWfFw/ivsOGAeJXKoltVc8tvmra0eDzxoMKLXAUX+TlLnfctNMihBBt
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX7xPp/A6R3afz
 HnGYItvcVCgAbRqK0+lloTqL6ijWdR+LntF8DV9j8M9B7d6d4U7kqylIyGA3AmCqUMSBeYx/+AU
 DycId90lleispZdnSzYYO5u3r/OA2JQKrgpKHx0K27r8jrbDzaYmPBxzjp0QRZ6EBYkj7ko3F6s
 aexgC6EIsOeHdrLf7wgoaDm3TKSxVn1VmPggSv8vo57rMttLchd6wLtgJrZG8QzXnPj8Z2XSi0h
 gN0E5RsETx0Mb/SZO9WYdtKX12dpC5fysMbpco/bZIeokT18u9UOH6VZD7piZtWK+lWuL+drCX3
 4tSALG9msl40f5OsDHVJzuAASf8mjIIP7llrrYhgs5Jl+lCJ4VQWlTz7t6VuBtlQ2749Nc7rkJs
 lB89hozk72by8GvSIxTSapUuma+aQXLIJR5d17byPsqsng9zVLRvKBXcI8AIicjvVi8XM2viOQL
 L+YVNHiPRC8i3BnO6vA==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ee888 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=l7aLko46fz8fKmaV_eoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX5qkMJ//GLLMq
 VSVA4fxwCYLFU50oJxIGoBJxtLaYiXgpsjBIUtdoj7eP8TYMbUBk5O6n9cb/SrGlZIWNdhtqtN2
 0pirnIl1CiyUch+NkXupIuAL1HS6aLY=
X-Proofpoint-GUID: VILASd-r7KOQlIH97deXkKrQTImzzW6u
X-Proofpoint-ORIG-GUID: VILASd-r7KOQlIH97deXkKrQTImzzW6u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On Lemans platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..18505d60eae5 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -239,6 +239,8 @@ &adreno_smmu {
 		      "gpu_cc_cx_gmu_clk",
 		      "gpu_cc_hub_cx_int_clk",
 		      "gpu_cc_hub_aon_clk";
+	interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 };
 
 &camss {

-- 
2.34.1

