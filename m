Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139236;
	b=bTdLShxyQZ1HKhs6xkV5jbcO7G1EkcCprNE0xM47Zlp1YqNdk4lBHxCwUqAjCFL3jZ0p
	 xZ0NxsgA6IwDopFHX5G2ubRPOhThatCafoUN2Iu/qkLUgxwopzQh84jWpiono/RGPrj/W
	 6b7HHL6NhIr7IVKrSmaLNz7JuAKQSJOlNCWtsCQD9aGxmCR4Q16GrKnrD4/FDHvqzbret
	 op9Rpr6B2VFSk+f/rX6rb3PPnmLRn8ePkB3ZDnlgaBD39jQyNvipk4bgJALlyd4baXnY/
	 tSsgI/UkMJEjsDWfLlDi4bjjOdqW5Qwer+rUF8ThgxLpoHFI7OVQ1U8vrfnxiljqGzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=;
	b=M5101sCKwuiYUhghwLRnai5l4mgbpIYjk3s+BhNRUrz6c19l98jFbmpyhpZ0UI4aXTqM
	 VOXb5M7OqFWZVJYpkeb8c3T43owFKrsXbLz+RdF7nvJqVuH+7H+gFKEF6gaE+TFc4g15/
	 8T2pSuQ9cX853JiT2GT50kqa8UtzIocBTbUIoLjWlmUqjobtbLGp8HSY8CqxB/hzUDiGr
	 RUYkKW3sAgknJu9gXs0MeamX5oqtawV1XhPQWxCNkKppjWy6gi0DJF7yYdmnh4V/HXUB3
	 iMF4S/ngbVf55oxFa9/pU2kc4xnBqFtDIdXm7gK5jtMAhfyZjlm6MMiXJ/V/wkF7oJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UUIOb9PE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=alZk5Ahe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C54606A329
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C54606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UUIOb9PE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=alZk5Ahe
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F78A12749452
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:33:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=; b=UUIOb9PEjBFR0Htt
	0QJ3a1Sz3lYw7rOaMO56KpIu+BzknDL+bG5nTDQsAyngmCTjM2wHnt22F7OzmPA/
	KKgcTQehBokZgwipVJCY9T9QMOZ2RKdQkR0cyPYN8qW0XkYAZ6Hhvfz1/xkjDOMb
	ibWNSyVw53jjiNHojYIy49u6WB0d28u9zj/Q9imE42wDc0S13c9Eccv81Wmiwn6/
	O9iYXtRLkGBWCXDgLbYG2Lwo78gpOh+ZvR90hdJlAVo9jLrpHMY/UEvJhZ0ssWlz
	H2SBY2KXyOh/YWa+9ban0HGbs2gHySlOLyIgo4PmigfP/myhgYITQ0xJAsTZvLah
	6V7J7g==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33evy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:33:54 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b592e9841bso10704623c88.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139234; x=1796744034; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=;
        b=alZk5Ahew6sorGeHlNG6PE8FiHfvm6qjOF7r3WWPR/ixj7heh6YppBELxt9ePMQvYK
         31LwqyT4/VsMwIq3ewvQE0+ZpMtoxaXpWLrxl1SJvu2VNnWGvBv8si5pEj3vwjLLLDJe
         N4QsZNGic1F4nRiqgDulEFJtOPiY95DBck5e6yYxpWdqI8XsujpYE646n6nbM2VVpKJa
         +f6MtdeuDjcCv2kgFMFuOwPgOP10tqapjRxklNbjDUQ9X++pZL8ReecGF8OVSlFVYB+k
         DPCeM7xNIIMPnyKIdgU87ARhIUQv6t18YGJz/OKYD6ZLeixQfgT5O7N5N79CVFfe1EQP
         lFMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139234; x=1796744034;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=;
        b=nLBBxBLoeyXDGrSeCs+j6alSTiX5Iq9LXMfkiyy3lRlh54nyGPUmyQjXWav/PUipBN
         nc7s5azoGasA8ixGdYjwRPf4RI8yk/HRzzVz48kEY2ZkS7rqgSeONC1+HoyNliv0KTTg
         xgbFX6DYh1+y0mtQz3SeiAIDZWYsurXbzgPJa9EYaA3dsCeN0bd8psdPSqfVRT+1Vi0T
         ANEyWiUxw9IaIvFc5w2PRfifOyrejir73uoudKo/955bSDi6TqOp5rb3S1EVPpaR9hFf
         xMX3JY8qoEIQlIE0hX3h2GrvIeIq5eVnBcvhgkV22TxdTJghOqrR/KVCGy1Uee7raRip
         Rf2g==
X-Forwarded-Encrypted: i=1; AL+hErGJ/B3EWIp1k2+iv6+UiMDICmKmYcijAGv9PAJOkpTtcjvKcxe9uGSa5UOOlYltxxELO2m9bmzRqPw2@vger.kernel.org
X-Gm-Message-State: APuU4Z/WD1Wpu+jkJDB3M/z+y2WANfyAIbNIsQ9VzxdC2uXzI3X5SmLE
	VPmi/tzEcCTFT0TLjt2T6zQoiww1gyXcnzIlXqF0aVEeE4GyIx5oz9C0wYVwwHgAxMwXK5FhZ1L
	8VJjYJcbhjfwlsdqOm2yeuyzcEzXFolu37vOT2vKgGcUpR1K6xgkIZKCavSkR2Hn2
X-Gm-Gg: AZFdTZcoPV3PkRzXUTTVfG3qyVC6MpA4da1OScNemBjVnnjytiY+t+YN2yuGNd4wlT0
	7m+qKdcT9qiswdQ9KxnEBqhCp/XB/6YalnI9CYZZfWRSS98lZDSqNLPcQMhoq3I2RmrQq0bY6ow
	wxqX4NeZLOn23YhRqnqpEEFf6l2aILEi3Ba3Y5L9oGW9pcuHkQ6EUvHGrKjAKPqFjXnINUT3Nmi
	C/FTh3E52DrxtHM5psJrnRVlhe7vSZVDBf9mpw3AFcE7Njo/ZZIgbHIEYqFB36ftPxDWfkTpqgV
	hahpl7aRcFdW8ABxSMJXK/HrjTOn8Pnj4xJkDe9sWiti/hri/sT4RT2CJAY/mMNc05DSN2um5TM
	aU9H4kZ16dPPPye0PGsq+v5MVF3V5vamOMD4Xcc+bRY+Pe9lZQ50ZAWlC1/rlD3wa/tWU2oRQQ/
	eUgByD
X-Received: by 2002:a05:7300:c695:b0:37f:73f9:aee7 with SMTP id 5a478bee46e88-3856c9a6408mr39102555eec.5.1796139233222;
        Tue, 01 Dec 2026 07:33:53 -0800 (PST)
X-Received: by 2002:a05:7300:c695:b0:37f:73f9:aee7 with SMTP id 5a478bee46e88-3856c9a6408mr39102519eec.5.1796139232574;
        Tue, 01 Dec 2026 07:33:52 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:52 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:47 +0530
Subject: [PATCH v5 17/21] arm64: dts: qcom: glymur: Add HSC_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-17-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1168;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=MH67vGYtZeDG4vbmozWQuzLgZKpDjlsggFoLfYwvIrM=;
 b=4khh46gv4+cAPCguP5E1f6V8IhBIenffTHQzt4XBFCPKnsfkPPt84G4LQ5Vp0Wa6mY/hPpwjM
 AX2Z0zTDPYhAVIt+BksK4zsHt3bvj3bl0Mf6OUVOiyD8L5n5bdZp1I/
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: qw2AruQpRMx6Pggz77342utQknpW9tOx
X-Proofpoint-GUID: qw2AruQpRMx6Pggz77342utQknpW9tOx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzQRE1EBcMAQs
 jhei1ge4I77eoxUfCLEylWvBvWW4QHd8p7y8l4Mx4K5e+IVzQISuzN3ovCNnTVpy6eO4azmLWW6
 trKuU7zDzKRQhZugDA7SVYjctvOuUDanZL8zy2xjsCTuo2e9jVc0cTZzWKqOJls+GKaZPqMYAa2
 qxZmeVD7WIy1odfiwEi1yK4NBLb6XdLrFPbTKpHMloIwbjj35hU1Dq4cD/a7oN0kBCSX2gJ9rFG
 RqidRV8RWc0pqZXSLXH7G78P61U8Po14h2d5+iTO+knbxqpp8lKVAy/tcbaFAg+pkFbZEp6jDIT
 61ySLADpgLTG0ZutLW101MP8+wkBIPa7IDLfHd0xqUSMUhJ86dxlVtX9dW3bSlNUeIOpciUjWc9
 7PzVOfG71XYFco3rKrXgQTFmP84LFGYMZSoZ/XKLTjnrHlvSprLk1eLXhN28RlEXu+tXr7FrY2M
 bsAlhz92m5oUf3bJkEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXy3qexdQRvIIH
 f3+34koB1LyCsHxYh3dJ7aIhdtZrGokEgE/Ss1IxVE1XaHkZ8VQ8lMXjUbsNY2D+gadEjfegGI5
 mNdAbdhU2SAJlY5Kg3swtkdtd2MJU10=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ee8e2 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=a6KFA2mGowSrcUvabvcA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Glymur the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on HSC_NOC. Without an explicit
interconnect bandwidth vote, the HSC_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 165dfa11f17f..eef46433f674 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -4497,6 +4497,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&hsc_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipcc: mailbox@3e04000 {

-- 
2.34.1

