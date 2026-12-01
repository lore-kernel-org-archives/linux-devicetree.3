Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139202;
	b=iHgD51cIUrmXq6ixhYTY99VSLlMb1FYja9/RciPuN/g7SuWbG/nuairP9RHd3Bd+1VBU
	 SQRBrAVk1FVd+KEXuonyMVPmmOZzw2YL8I8oHewwSSj/7Fsa7/aQjMUx4oeTn79VM9vBa
	 7HPHBwn9/TMX78/Jf2pkMC9fDfjUhNSJbVf9RHYFNi6Xc6R59nhV9INS/PWsIYc/ZvK8B
	 yDkgMm/SdhoWp1iRrF7MhTbPspvs+FT+covF1YhQFXAy6HwlyZsztsOovz9dogARyprmj
	 4V9dINILOA1Lcybra1d2bf8g+M2anGWhWJeYVtqMvdlkF3Hq7W71qrIKHc050iZzLfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139202;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=;
	b=GpJyyKPkRg9YXNedy2YHBuFqCNcNevJqU7jf6p6AUYim/1QgTY7VjQ1a7oHiG6fe1mSt
	 X/P54crgi+QiscDbm0/aJV0Jvd0v6xcfWOc0loR21/hkZXQTGNx0P5cL8Nb63o7rbhcBV
	 yvNAYqcR4I5+c79f/3LMKx6OhrpFAznwegBd4/81ID9herIdIp5phxmdbG1q661SlrKm4
	 ZGVpTUWsU+eTmb/sTKacmz7QsKPV4qNzqbA5FAJHo3V4Nz2MEVf9VwAtGl/N7FR/AE7r6
	 DgN4tUvNla9/7f2va9mgjKNthIkc5deqRR4tu1G6xQzH9/Y84lYhsLo08C7fwyDvjJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yt6uAlfB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BepuuCsc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5857C606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5857C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yt6uAlfB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BepuuCsc
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6iBL2347393
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:33:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=; b=Yt6uAlfBbclejbaD
	5U5qJI4wgWiDiIOSm154UaRdp4WX7dL7YcIGeW+1c9cy0VFj8ti+Md5ZuY9xwi/X
	3bHU1Z+NNzWVMwIHsFAJdJ/hjU9WanwZOQC9Nw3tWzk4xaVCy//+X9BghsGeg6HM
	/mnL30rU+yVw5suvNCKNiF+GwKqG2n7tdpVCzxGBcCJ73+tCUCmsy9v65cJXXqEG
	v8eJMwxCVSKkcP0jrDwH8iAl9acgnLf3Y6qZD/hmHnmBU/sVDHecp91zm7RkXM91
	maLoJxEOhWA87VCZYxFH4mf4ULqVAjtr+ZoYLipSI7sfQ0auFWwXNfYiTZ84kZqP
	cUtGsw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadj4dj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:33:21 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so9433316eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139201; x=1796744001; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=;
        b=BepuuCscvIa/Dg9uS7hyhuYcv4GMRVtmmSmXBJgJAb2jUsIBmegvKByqQI0m2kqHvi
         H6deLxVlVmH+cw8Uppbv2N0PLf4TMz5Ng/9LXObP6Oc8HIX4W6oO4+3XRyB+bSBzMjy5
         9uled8b446OejxxmWKwOdI7AGIPJHqdbItvOrc7vDl4HmnkMxUMzr7byGk7j7wYC0xvi
         lzWCLpschVuGn4Ebdk9hDcj6IVuPspupVRcV11GhpFBJEPVN4quHyPeIgaW/yyZfB10s
         /T7MYHO/cLBuYbGbg2ZNTt3lT1g0N7DJLEm3Cu7swUYhR59Na1foKcutK1VeNqEj6fFP
         ITVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139201; x=1796744001;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=;
        b=FQ64j3GJeZpfyVO0Ld1FrqkRLyQGlT+uidXwVuZImjkVyHQrDit+9I71j5qB6NJMCQ
         PAhzoSUUD2N9nUC6s7x40X7+9yHgxoYh2JBHSCVPGS+s4tl/q3vsb2NAPHGdxVdVyCRJ
         mbMxaJnXOhbs1+4ec99GB19vups3UeC/oYAglVAnCPgrzlP73KvmGvgXhX4QJoxTAO6b
         lbHtYn1XqKYjjHCPRrGeF3vZTzbRx1EaTJwAKQ0JYh0MdR5kUgUs6HCaCYYOiooAnA2M
         8ww8w9G6GiphjypJmwXZxwAP5z2Egwt5zeHKajo3qj2kjUmnC0HsYhFQOr5W5uvVtYZA
         7Agw==
X-Forwarded-Encrypted: i=1; AL+hErGQOw0Zbv6qqk69pL3KW/1JO1OytSpotWIMxevi/4qIzcUntOZEcX9Rh0RMiu1m7ynQ0cqhnWAhL+32@vger.kernel.org
X-Gm-Message-State: APuU4Z+3/3YdBVDtOhBdmWYadWZ6co13XZ7Iv/uedrzy3NgBZbKgvJh4
	nq2UJckNMZYorHWgE62h6R/sqvrvRn7LPdmKZJ9A5H4AnZ/ia6UjNUy3VGkxSuYUXUCUQe5qiRM
	YlMDks1b82/BfoAav43lVhTy6InmKc80JfUvQIVDN4QBzGIAndBXnHDWwrKUIGOJE
X-Gm-Gg: AZFdTZdXu2yplURX/9yyph89s3QtXDt8xYYUdYxk4OlyBy3mF/heHqfNnqh7B/dIkWg
	GWNCfG4z1ZXDgqGxuItaSwBBZKZFUQH4Czqg4Vix5K+jW/D8G0oLDv7moMGJLh6IPfaBkqTeJ9/
	woPz/mt2zaBitFYjv0k75iifPr2N0PGgu6650r34xq1HlPUmTdQFJg5WBSsEO4KBcu2nSuXhe84
	aOqTJWLUKOTJtat+eRs1wK9SxAJFgUqnNKV4SzxMR3KSis6VLwgknGgpvEDS3S0oHS9/clTfzqZ
	7FTE2moWVGApVx7IbWnEzBILUh7K3efoiVz7ICeGcgcDpdaUno/OlyNZ4LdUuzk9pfzf68CuZCT
	7jH4a54cCGVhod55i+TVbwbd2/9QBdie5/2Gd34KcQOPCZ5SBy011gwF89V12rBjLrviSO0oItE
	axIWyL
X-Received: by 2002:a05:7301:391c:b0:384:df31:69fd with SMTP id 5a478bee46e88-3856fb6a672mr41528893eec.14.1796139200790;
        Tue, 01 Dec 2026 07:33:20 -0800 (PST)
X-Received: by 2002:a05:7301:391c:b0:384:df31:69fd with SMTP id 5a478bee46e88-3856fb6a672mr41528859eec.14.1796139200170;
        Tue, 01 Dec 2026 07:33:20 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:19 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:42 +0530
Subject: [PATCH v5 12/21] arm64: dts: qcom: sm8450: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-12-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1160;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=+WRYxc+6EkGOgAYxMa4V8qcIFDHlHQNmK3ntCNNeI9U=;
 b=GA4Nl8++lUGz0+ECswr5WDxHvxhI58RaN9zVnGc9+tpnXxduBdcQ+oKPDtKPNTUiZyII0iYpG
 vEaLL+kh2amCRJMPEcByJxm72ORREgKEnTfOphAXGfXQ87CpWGTyOy3
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-GUID: thQ8_ZNOIMzeehtrj1k69FfFdMJb5ci4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX1qWYCA9p7bbh
 nizRKK2O0cCjdUiNPSfNkHIQYolFel1L0L8ivDmGQIbkuolNZsdT4c8wdUQOTSEjAgF4BA9TRql
 0kQGREg9taLBEIpB/FETGkReJNH08AJAKPDI4rRw8C3nhzhHSGpifokH0qkS5qbcVmbISyB2aSS
 xMXcT1tjKxSkmB9v5PboTYjpJUw/3I7TI1pTWPocyDOhLmBZxg6fIKNZbSzPagJ5E6SduXEkSRS
 ljH4c58NHiC46hLndFVTDWn9nDrp7L0WL2l7eSiyhLGjs9p0N3jT/kUdgpQKaJEeEFe5gKldhDw
 XkBV6O5OLkWrAXunjJxvzWvpfUEvoRgRCPFJ2hKhgHPOINxNfvnLNjPIP8DarNYXV9InratZffm
 DIeG6Dn6XpTV+S34+k+6f5MZV3JWHNK9W8kXOd/zszyGMYOkhZ50T4ZrvN6sU98zdmxOwDZKaLR
 evAt/SB4wz5bKtg4T0w==
X-Proofpoint-ORIG-GUID: thQ8_ZNOIMzeehtrj1k69FfFdMJb5ci4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX6kX0slRMnMAK
 /iLQhBqtYhHJqYuqdGZBEjrrXi6cV5aIsjoVpDFjiZt2+uaLRjg9am1tg5rvaj2k/rKL5AL6YZe
 IisC1ee2SfSCmqZH7pjJZZ4fT2g+Xb8=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ee8c1 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=fzENmhSgVi5qTvzIpAsA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SM8450 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8450.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8450.dtsi b/arch/arm64/boot/dts/qcom/sm8450.dtsi
index 8f84668169fd..f7dab346cc70 100644
--- a/arch/arm64/boot/dts/qcom/sm8450.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8450.dtsi
@@ -2619,6 +2619,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		usb_1_hsphy: phy@88e3000 {

-- 
2.34.1

