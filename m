Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139229;
	b=c8h8R5L4XXT6SKmWWkIlo9ah3tqAyMUJ2kLYUUq24xD4TJh6RzA06kBc5DbJ7JbQBVXK
	 8ul9/GMDIarWs8Py5eMTgpSny7rggeesPogC5hUNAYinVzg9Ak3iofxtQ6YV/RLEsYjBS
	 2Te/qoOZk3AtL00FxsZwJSOnH4mpCyvvdbbfxaBaVhX5X+7SAAWXobtETWOYhKEIVmnTe
	 K4yvPTyEk7FC8tp6TTFCwvTHKO9ywNReglT56e7WGoO9lmyN52pJdR0bzHFBwx3Q37J7j
	 EFqVjKZLqSyP82OKWl153SdAOeUbCAhX3OrEzv/DNtGT9CgkyqdylwQUnzXkStkyYMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139229;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=;
	b=XXBF+qONLpoDXbWcXdLjBCyvzJ5sWavuUCN+KFadKr2CJwg4Zm9vLSLRFwCIKeSN6WE7
	 ZfxJfw0zrVPnGnqRoQGffiCVkavpC/SqgXGOVMnmbjpW4k4JGTj5UAa35IiZrAdoVqMAu
	 mKiQ182YZbmwfJoraCgRwAiCitNszrgwNhkICptISjubdEcfLTRAemQRMCuwZ4fiU6qP8
	 QhEy7AYwQ2cKSwz7isEw5IKlF8ENGWUukthemEvbCaVg/gSLP8HECy7X7KQiCZ/E7dKoA
	 ceo65WGPZV6bQUp8EXoLwHqEG3bM7BoaNGqim86ErMgl3OndmCaqeywvin4dCYXkI6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NU0r9RA+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU9v1Y8V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3726F606A329
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3726F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NU0r9RA+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU9v1Y8V
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6l7T085497
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:33:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=; b=NU0r9RA+KS8MuYVc
	LVvx9ffRNpd2ii/aF32NZX35QvC11tLhbJY4jpHrQ5m9XwgyUkAhhlLofDx6/s2x
	PydRGzW7qf4ozMLt4aPz+C8QWnqf6+yZXd+QTL9M8PQCQB+08LZGdV6NWiOTEbNT
	/lGZRBUdr6fNHSeJ/kKfx5QtCT6WfsNA2bNDDLKUPns1zQcbkN3QMFUY6CLe80G5
	S8TFZnL9tqDCDuzhajPgeeVfdd9LtaHqWV8xcF20zWWb/TaiWW70ViKe0frS9eLH
	J7jEKJxbz3Skbl+Wu7Eix3p+f9zsDrQ5aCUqTGYaWaNypgBkD4qmh5XEddu5Vm5Q
	ogXjhQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw793e5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:33:48 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386b8624cf7so7284376eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139227; x=1796744027; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=;
        b=RU9v1Y8VZmLmGINDewQxeSqMgcvNmRu+A194oSOZtTEWGMJPglw0VwLF9Iv+Z5XSXS
         is8byH8kxuR6WEyoX3O4KpDNEEsErpmRF2nZFGMg4Bo70WzI1OT6qaGbSFL5Hur/127/
         IIzbZB8D9jySvq5QQDY4ZOn33obUGdlpMPmKaCTXsWeufaHcJfw9H48YddFIF4SzcZKh
         qjdn3nJUpdfZB83vPVH/OvOBtCVituEeDEh0L5jLXujkwPjzM+sHNSXC6yECsWfHNQvJ
         zfVFY2+Ftr+J6oSUdr82/utG0xvnuBJzuM/+FzlZkD8Q7D0l+n9KPJjS4TZy6uCEaoKN
         WSgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139227; x=1796744027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=;
        b=IhunFrN9udzXiQAIIh3w10DGw4lXcD1Q0dYt6Qnao4pTLjHzt2nIAstz4oV2tBUAqP
         cqu1rjsBm8YaV+eGY1yjLT1VIAfwl/IXv27YbzzAG8NmPWD5fwbOPeE8RFYeTczpWzIy
         KOkqgvHqMXqV43F2gbPqTSZegvGFSZu1cjs93vGoAiDEcc/84p8yNuQbtRIL+TrsbZMx
         GFQg3aM+eVkukbyRU3hSWGJjiPjEgAOYpsg5e0Tl4GwxtR0Ie3eD9z1Lr/jUdGs1fBF/
         Bpfs/vGy5n3r2AMWkIai1v6k9y91MdcECTcw6fjC6dpO2Jl7+yLvQqBs1VDLt8cpGTh3
         izrg==
X-Forwarded-Encrypted: i=1; AL+hErG2gMXsEcG7Fke3mVljQTV1DpFjMtPTVzHBPCth0UNhK7lbOtYMDV+ycHzl4gO3j3Z53HFFE50uovQs@vger.kernel.org
X-Gm-Message-State: APuU4Z9OMCGdPhTSv49DrIbwF+t6w7uNQXouFYnixvY1KzhpRvdgmDNf
	hzM5rzy0My2PN+T8V+dYG8CLoA1FwyhpUHZrIQy7gI9g7VyfjLu546t3JjYAnH/JHs92zkuLwSt
	eB30B1s4N/FCuOZMPsJik3eiLFWMi9KlmAeD8gaXd7sMUUeDhSeHWY5uaHg9igTeK
X-Gm-Gg: AZFdTZcOuSnOtW31G4ClxNj6mbYyfSQuZs+dvlDWmeTbAoxIC2mBggJB4/LGEgmORdC
	jFrbV2Cxv2ODkI+zaBW6iUVvjCgguS7SLJ+upOjiT4ZJBtJgydHADUW1mVZc2afiDzlYs4LUv+R
	9QcGXZDDmOnqaA+BlZdpTylXxBn6TWuEFjpIfUbaBoaOL6oQuJW/MAELujSMhlZ/jx4ZmJXnLym
	uh0RWD3+4kDrACMYF8jjYYBePNVnIzxxCKXBEzMK1u8iZYuIttTTf0vSeiuTH1A19on8wK1xQ0n
	xPAn8MDmzUWGULpG4i+ZtjSpqN/X6Vzy/kOFu61jhbzd4Zj9/dOi5m9dcONw2YBSKHQ6J7qvz1e
	ikKedfRRqUTpUNxUq++9D6/3D9I1H9BBEXMoxgy2Rqalkh04XOgE5UfKvt+cVVWHHb9JxdCCOUv
	hI6y4d
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr29862631eec.37.1796139226728;
        Tue, 01 Dec 2026 07:33:46 -0800 (PST)
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr29862590eec.37.1796139226171;
        Tue, 01 Dec 2026 07:33:46 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:45 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:46 +0530
Subject: [PATCH v5 16/21] arm64: dts: qcom: kaanapali: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-16-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1200;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=jNVcJkR2usr8FPA9I+RxLzPLOvphenty9BLbgp1mGVA=;
 b=xP+AtDtJsHoeD9yAM95+L0hsEk4iTT+Vvy87pweocMiV+6iVJBorAnx6CYSq48r8+5jaYVqTS
 3+vnKWa7G4+AUh/eNLWS1D/1T/kvSiYo7j/qkPzhBAzhXtKtVD9U08J
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX0WosR8dHRLJu
 o0T+1/6yWy1YUC9deDrKYV9qg8QmpkZx0ZdPOd0t42n7fYrKzhp0X8NFF04J40uWnbJ/TLbboTu
 RGNgfH+b+RFOqj8zDlhWHlaIo2TNT0wq75AmQwdiQJeybzdsEsn/J6V92yoiBOTZ6SKt7zROFB8
 aE9CvalhV6GGWlxk8QslgUAvR3KGfKBD/1T/La8Esm2YXO13kVUVyibBk0P81VfTVfgUu/FqE6u
 4NoX6N3Q9Nhu5XyUvq5hznxErrfr2LekSlYyybqHjK7L1s1PuQ9oN7k5QbeLwtZPdHGf5fcXEkd
 H34HMmrXw2FOPhGOUBzo0FTeChqnu7NTsKw+MW638kNdeczOiu04D/CMIaIkXcX6SMaRGFcMdWE
 Otwekdjsy1oXR7py9BuRQ9JN8c1E3MiysHLzqnt3vUX+KIukwAjBKyCSgPSIOPnL+8hM+9yrEtG
 jhi9S8UV3Ir6fgyP1Sg==
X-Proofpoint-ORIG-GUID: grlP-UYezPUt8hKyU_BYi8rYkyM1MOT5
X-Proofpoint-GUID: grlP-UYezPUt8hKyU_BYi8rYkyM1MOT5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX9GVSa/crXTOj
 gNP9QYZjczwmvAic2oJkO53x/+C6nkAXt7sT4P54I8KDz+9psX8P6vpQOMSea97HzJsYx/T/FN0
 pUk9u4cOTt6ZM0SSEMK9Vco9EbOgnr4=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ee8dc cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=iVAGZxyPhfMzDMBdamgA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Kaanapali the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bf..994be9006c13 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -2997,6 +2997,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		remoteproc_adsp: remoteproc@6800000 {

-- 
2.34.1

