Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139271;
	b=2pCx6XLFv1WafmlS03MPAClkWVqEGXXIbOSiZWHyWywXqv8saG3hpJB1/E5vTWXy7j+K
	 biWpQs2KPaHMVY7y891euByRVsyYoQHTfBDXyO+0K/v9yact1dvqLXEZrmuY7S/LWN8Dw
	 TOlPg2KLFq9FYnkiWT9a+l99E9Mf3d8bgnmfC3+OkNaXuBo4ZuN4JrJq8K+EU3fjVlD6z
	 I3Tjsj4HQXi7K60iBXTefl9yMthPDQTlZLLZtF6TsFukkxJC9deVCjPT+zZvMLkCF1wFd
	 dimeEsphSB0kbOHhqc57zaYpjUaymwfuTVMnmj4dH1fog6jt56FYLLEKVxtJr2lQMQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=;
	b=cBNVmaPb6a1qdL9yZmSwfQoCr2/hoPYEXYiyyfj6KM8g8gQJy339aZ0UuBiRzDYo/32K
	 kSCvBKDxsgLZq2n8NdSbgFw59oUSGeG+wiWkQL+3MnhYcv8jBDti0lYizJc9CpsPTnC6s
	 zKDZ6fDD4Rh9dSO8IHyw/stFrgz0yCJ2ROcgFx/JYcfCpDtj5E99Uchg+ATY4nGgMZbZY
	 2oLsnoiyhkLfG8NcWDo2/f/PB60j8cNrA1ZsRGKT91LPWe5jgQY3OvSourjfqMAcgiZm2
	 895Xq2ERqNb9+g/bISNGnkyztKmdIZSwnYgbRiIWfYZB2SIEYKOIwHZZ5KEht5jHLtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKQxqdGf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lgdx2Rzi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4020C606A32F
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4020C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKQxqdGf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lgdx2Rzi
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7M2W3650097
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:34:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=; b=hKQxqdGfUpIDEqXR
	lqzVKeP8wrLKlDhMZvDQFRJxO6W/F5G3nAUzTEqiHOUtRVeMW+zeoAiCBmMHhz7A
	tDAQRKJ2eneHlWogmZisxIX7CR9kjuhCcL2zq9mO3zSFJu+I7Pvn6HaR6AhBcJGw
	ctOH52OC91H4+lUpwth0vLa7n3Pl2jovlkLJ1bOMi2q0LFzxu/NdgcwWEgwPXy8V
	LC3/h489m3yqBddCGxKlJZADtqpWkQfaDE1mnTA4Fbf8ZzKbLitWBIbd5xCuVUM/
	MRMAitUrpaoW9c7IfTa22qrevnQEwcL67xFltzxU/d55XHf2+j2FH0iRRretUYeX
	+G9exw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1hu11-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:34:28 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so9434853eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139253; x=1796744053; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=;
        b=Lgdx2Rzi9pKv0W48ZDpyyZcTvZmZygHq7wIlNpiypQD6p+GfdEHQwxpqHta7ilxUsu
         LKcry3loeP1KsohGIthXskDKCb8TqjwPUb8BzQL2lAt9pbTuLWc23fSsVnUrejeny9E+
         gYONTGtOV0/ebTzNCDpwzBDSPlXmeIXCAB52AyHc17ICN0IssX5ZSWMQuJrrWKKZ/xNj
         0wecqX08uS1sBdcb5ApWZg1PiAI56HQP2mLgnVO2qU9+bipXW6GjM/C15hQ82u+u2JOb
         e+HGRelGuoRHHeTfJ5hS4pOOqWBNDvk2mKLorfRTV6mYvfKftaj/+fskTF3zh7XXk5wu
         Nvqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139253; x=1796744053;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=;
        b=WIZenPz+EDYugXDCdp1K4YXY5josp7NUnKVGguWTf6VI8QBT8JN9VgTwY7nq/Vtap7
         P6IdJQUgAjz1QIF/eQKSRnq6i7AUHi7cVRyeZFyXsbpzIdI82PIhSGq8XpZAqEEpdSPp
         GD5SoMfJnpN01fnUyDr+q6Ext+Bpf/WwSeSAzfXnC03GKslLmOTMCy7v/YRax7Hmh1M7
         EU4JRErEki6dEcmMtwHObWTfxQrbfoZDj1XntjNE5+to65oFuOb3fVq3Mak1F4N5rPzG
         mXSAHvLb7KZG8z2Yw7qr4/uVIvSrRr6QsPCmEGYxX1LODKGdizSEfMkOfBmGrPgpS3zh
         qtbA==
X-Forwarded-Encrypted: i=1; AL+hErGCq0pSHeSk5FISDmmsnfvqzg154lZT0jwqKunCfcevvy8b7u7tvMkVIe7zYm3KP+f3ZAsluwEv46wH@vger.kernel.org
X-Gm-Message-State: APuU4Z9ThDht62PANtKlgdnceveukuR51x/vS3wKtTbACEOAPbJCXmIF
	BHxRBi06cck09ktUp8mbzXIcVkeAw882FqCJJ9yZ3Y8gtHULGBaAMqda3Iur/AYaR5mSVFa49Uk
	1fzZgE2PhPFw1kOThBwArt1ik69sGVSH1d2xgqdRGQxvaUO7r5hbybtf1Ejk8YL6p
X-Gm-Gg: AZFdTZeEHefr/Ap6dGuoKCZ+B1r4rFdgQpb4CzQtcFreK45zhdOAt7pY7JHm7o33NAC
	06ZP8cKMKcl+prcx1o0O4OWtSQywkpmmiFoZE3eDyP2Y9XBm86bbdM+j8Da3+NicWW3je8S0KqQ
	OtcDBFhv8abQ30JQ3LOlMJ3WDx6H+O/LXbmk7hv7TbqXtSO85zFKhoB7TR+U7cfhpQJ48Pj1Lsk
	Xkc6rbfwOWefzA5nqJMRtlZnJQgQZCsLCAMgR63034u6H3tt0Zg5tQDgig2rR2LyzrFmwsqkR/P
	8x6J2XBcFVQWYLPkRZHeQPehbmPPC/RYrNO0Av8IaQGk0Y+kSNY0rIy4WcQlSjjXy93dLjSxGR6
	f8BJRNipFL1q8mO4Jkv7K7vD3ryHmt//XODjwG7a4kJ7ZawKu8M4Ofk6XoFxyCngUOM7w6LlYFO
	GIl6rJ
X-Received: by 2002:a05:7301:4301:b0:386:548e:e533 with SMTP id 5a478bee46e88-386548ee6c3mr35606974eec.18.1796139252758;
        Tue, 01 Dec 2026 07:34:12 -0800 (PST)
X-Received: by 2002:a05:7301:4301:b0:386:548e:e533 with SMTP id 5a478bee46e88-386548ee6c3mr35606938eec.18.1796139252053;
        Tue, 01 Dec 2026 07:34:12 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:34:11 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:50 +0530
Subject: [PATCH v5 20/21] arm64: dts: qcom: sar2130p: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-20-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1172;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=l9tXhIqTJ4SJRM+WSSD6H6krfnTBmahV9r2gL0Ndhcw=;
 b=KNw3OUNSuQbasHcnf6ryrEaybGnFAJzssZCqLRHCXCu+vFhoQZ+9amJvkDb0CplAvQNw6fcYO
 e7QWNQhE51KAlXGDGUdW3umF1zs7GKQ4u00kfg7BayrS+VzOpMy1Y42
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: xqAgo8muCavPYsGCBGMl2KFsK3Q-KUYq
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0ee905 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=BzZyaU2VGnUrTJno3XcA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX0QDjOmVgQm/C
 EPhCIYPI+S9x7suk/7UMcWJDZyun3hZScGOV+WLwCDKiQUEs2R2YPu6vSqUczw6mt+jGVA4LkQG
 KueAVhk5tkhKwuuZJrQlZDVWoH1Dhf8=
X-Proofpoint-GUID: xqAgo8muCavPYsGCBGMl2KFsK3Q-KUYq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX0EwALN7sASRq
 vXzBjCwo51sBqcGPkbe6iNvG8sfklVjkB7obe0nTp6IJtjxzgEYOiZDyvzeHC9Vg+uzrE1JJnax
 PKUEefWDDqsU+FO0yKN/zCo2eX+MXyiM+OPzLhz0XydbO+9zCoPPzTPAUi4knPUURb33QpFZrF9
 qjkaQqoHlHMTtzZPJxO4xW8j3voKymBItt4d3VvqotCJGW+lrOBhIDNd6rB6aq1LkyEjF0J/Dg/
 G+UVE7ks/dXI9NqM05Wh9lbSemUpj+rBEbnsOJG0NIJR+37BCtmKh+lGzqUprcnwc3XCmpFexHG
 CKLH7AXI2IC52LGEkwrFlLP/W2+RboLDiJgupH6COcQ9fjp5CaYzWD3ol3jHoJyQ5FDiDTUV/s1
 A+ujztatyqz5tTNPSPdGsznx+TnPHwiOb88E3pK9VTJ8msH5GH2BwHlk0MaDZm1LJCUdDHexYco
 VNYSmJhthtyUcJ3SfTw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SAR2130P the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sar2130p.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sar2130p.dtsi b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
index cc4077005e66..950fb83f26db 100644
--- a/arch/arm64/boot/dts/qcom/sar2130p.dtsi
+++ b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
@@ -1857,6 +1857,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		usb_1_hsphy: phy@88e3000 {

-- 
2.34.1

