Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139167;
	b=UxbgBFyXyz8A3oNliQ1Vn4+y0Q8ndBc+1E/Ag8oh6cmNOJQX4TaPuvnzg8Jmhs1XLtQU
	 idEuNgbdzfuQud8F0bykeePrGEyr/A+2w8MvperaLF/SzYbwdm/f6bNCV88bF9UskGWb9
	 660pvwcREfr/Rg7UTqyx296E/TE2JiAwCIVQwl1li9fKRXSJjBXT+5aNJnzbQ/6MsEjuD
	 FVXiJN5mnAkN394ghT+LktpVaQnMnWlMcbia1WYAuQlig5SlVbybm1Xc9y934sKtP3Z9q
	 7iXwiN6JVbr4xNqJzomZUYci1DGOsraug4Y2rsQhjiojHbByhRXbbadDT8sgoc73sfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139167;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=;
	b=RcnwdGt/JtQWLlyjnVnp1rdvkHI4dSoj0bWMVfVEGRTl0yp51ZEEn8jPUlBzZ+z18v6D
	 dFpVPBsmszS6AEFCo9PqfhvuGECKssKgjl8n7F/wqYj7pN0u/OaXwInj85M1dQBWlyYQy
	 4H/flUe2XwlHqXKLd7FX62NqKFy0j33ZmDxPgdlpprl+tsD4k2J0OXJmcADQq3kd6hA6U
	 XvwYOfkNxvTua1kU4x6LdIKYHrUdskLZV2u3+L/gB5zyEKgDyjXuSjLmw4u6gs4RY5f2X
	 4iY/RlXtQb2ihPJNfisosH/39wyNceojjK4LpSWGV+Um7jtYA2ofguf+wA4tFYcrbdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cQ0AOCy5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="W4/qHVCZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA50606A331
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA50606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cQ0AOCy5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4/qHVCZ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6wI91451524
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:32:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=; b=cQ0AOCy5nj412Qh6
	R4XZdduuWYUJLiVa5IBcOOPIFOFJy2p99qc3OOtPHZ6eJhSWgZ8MAxev9GbBP9Ty
	wsm2MvdQavOdg718xZ88Wb03i8IL1Y/slLKpsBwf7wA3eaLjyozzbELloo4XfwH5
	huSCPC8nYJoKQi6z1I7YQOWxMnCGFGPow1uqTOvgZsfey64AUs500PeSYOyTCkc6
	AF3XUg74XXat0Tcosx2wUqbr/eulp9ghmVE82R4yzJZHbHGL4iMnOSP8VsdoiVBr
	ox6ftYm0UicDr3DE71j9TsbLMDhQHVJIeZjRHSJcW4uLAfhpr6O4HgJJB6zltxDs
	DFpVZQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2q58-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:32:46 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so11007085eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139165; x=1796743965; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=;
        b=W4/qHVCZLgrQ8m1K+Na9dkrxHLufefGFGz95lNAoRwzTSyZbZ4KhgvHsFLWcFlBgvp
         NJYjzpY8Tec5lhXq6EBkR8lOypmqLJJSfmVLsBxSb1ccq/ONg3N3vkPxOzxEk4wO5xQp
         KXw0npIpn0qMO0BnUPDH3C4y70/vUsBw77A4sUPy7YRZst8HEkC3mqwSmU6qL9XWElmX
         Vprac9MCoGhryj60TXy+6MgLdUb/LMrG4wFgj1GVGQQQNYf1he4y+gcRzCIvRIbxCj5s
         ISMLoV4B7AScxxrBje9UJCMiOdCPw6uS+zhTz1KUrllowtbJI+nHVPrhdUAVs0bMqsJs
         ERqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139165; x=1796743965;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=;
        b=k+T2ha8FELeZUCHb0jbvy9pHxXXUkn/5cRFstz0nh8izq3vyc+1o9BY8urmZ15/lzL
         yd3CNNBDuow6X6GaFvZAz9sCIWrhg/gKKjNT7obzWvYqnIHgOGvORh+5MZGX2gSo3DTc
         Mhtq72gpQgss7QM7xcYWHdTyfSwCWCX0Tw1WIfQfF/eWUDKR2cUoewzP7uVd66EDq1CH
         8rmtbeCIkg3d8aT1pYOzX3GhDwwbFLNgX+0AajeKPMxWtFI5jXd1+pJvtYM7NUF0Y/IP
         Sd390ORR+asTzoDvv/eHJWJZkDHHALLdqTv7tSGzAkZF4EA46UB/jl+cv/mfp7nzFiwa
         l2Zg==
X-Forwarded-Encrypted: i=1; AL+hErFs1+oU6w5506Z5BHo2nFznOm8i1EP4JUNsOX++tDBdMrfchrDgDnm4aJFXku7Emt5+hkmkvfPUBySj@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZOfdfNYFvCH1HZh62EuRs9lLfvmD6gowhNyk2L/OAQxn7+uvQ
	J3sPmOo9iYBggcfsoJ5CWgguPLeOG7RjsSaaIk7/mGzaRzfWvB5ezaDbiGvikAKuptPitV0NkXs
	yeBiYqrSjhRtCPnPfp4ytvM+PmexynMzG0JxkAC1jgRdjZoIcA2XpWc0H3oT3EtZr
X-Gm-Gg: AZFdTZfKEF2AdrxrjGs6WcSpb0ko/RF+A2QNB/+UiarKGylx6zj8V+H4P2Ir0pb1tPV
	85GeI3MbWJpqt5VEWfCxMvVBYIIukeboi0J7EKFasxhGLVp8z3INNg7FJH3qAOqS46HsQbKWB1E
	8uW816JjTaFlZC2o4Diuh3xp+dy7wUM3heNKj2tG8CS2Tn5HJt8DEQy58VqX/p7vpwWxA/Vj17x
	o/UnIVefhEf242eiqeHuWD/aBGegFaPxWz/QCHVecdYyj5PhrWjugTjhGaffsrN05PDm2xE0iUY
	+BTsKn+1Gk03rG+tvp8oa1lPt2dYnSPwPn3Xss49W8g7CXo9i21auO2AiheR0LMhmUXUgDGXP5u
	APkxKhuYupbh79+CERhKbw+LZQNnvwZaykvhmQpIZXLb54G5InlIS2RgV2DzQRPvdwzUYThCMO/
	PLpgq/
X-Received: by 2002:a05:7301:6184:10b0:386:a9d3:6ce8 with SMTP id 5a478bee46e88-386a9d36dafmr28134564eec.7.1796139165000;
        Tue, 01 Dec 2026 07:32:45 -0800 (PST)
X-Received: by 2002:a05:7301:6184:10b0:386:a9d3:6ce8 with SMTP id 5a478bee46e88-386a9d36dafmr28134531eec.7.1796139164262;
        Tue, 01 Dec 2026 07:32:44 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:43 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:37 +0530
Subject: [PATCH v5 07/21] arm64: dts: qcom: sm8150: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-7-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1167;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=w77IgbTiw6OORp2Ed9Lik8l7Q71GzmoIkItp1EOPtYg=;
 b=mabNM39gMjwO+6O7SWSsSg14Hi3Ek+c8heD7y/+7UMCoLe0rmj54Gd0CrK700fEw/3Jepojvx
 fiGw8RCoBGBCwjPPO9thJFhQR8NuMk6hnaRXk7g+JF6G9/gu+xDIRJ0
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXwGyPLpZE3W8Y
 2EfUYNL43unmZtzOn58jjYqNpduKH1tbzHJ6TPzbLDu0z0IG/r6oMSsDt0B4O+zD1dZYtqRf5x9
 WDtoVYr6ZJU2SZWBVSo36Kc0NlrpW8corTBTDbrE0vyX0B/jxyZwj+fjbVsgNVi//FiBDbTU8tK
 NfFBz2DKEOx3EUkUACfPtx5NIBQXzh4PjcDUKcRuIf+m3Jml0OqKpfaJl2sQ3rz0JaHIwH5Pq/E
 YKRejhwC0/H2BvIXXyiqKRAV8IAOR5IP/1HQcyJ5QNnp+jpaqEjOWD4Q6jlTScK1cEqQ9eyPva9
 FV0wA3lJcipptSRUIPm4REAB0yo/aSeyNdXf2B6W+vQH7h03ygNGdVOf7c4vM6GwBlUYO92kG/D
 E4krhsuppiz/6lIM9nPDKxwQXr1yFsFgXdZNklquzEuv0r0hisLCl6P027N/kqqSWja6PMsYB3h
 //jZsmoR26H+QTDXv/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX/BIjImCjQXU1
 HxBEGUn4rkEHXhnIJPKHu9F7JS6Q9nO8eqYKpirTBdprFPJhSxlqauwhCJFh9kHONb/wqGbZvDe
 rm05g2eCukbtfao8RAndEUeN36zIwZ0=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ee89e cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=2mEde68aHbpXMYUSS8oA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: zW3vvkpr-c7ooa16dXn8A4Z24b6lsEoD
X-Proofpoint-GUID: zW3vvkpr-c7ooa16dXn8A4Z24b6lsEoD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SM8150 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index b9846b424a93..4b2ff316db72 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -2396,6 +2396,8 @@ adreno_smmu: iommu@2ca0000 {
 			clock-names = "ahb", "bus", "iface";
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		tlmm: pinctrl@3100000 {

-- 
2.34.1

