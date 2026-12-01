Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139180;
	b=hVDGgR7FLgX4Kj3Rm4c4N+vfjNC9ALGoR2qbNyUfYDgEmYJCtkuveb+U4ftuDFtci/EZ
	 2QwXS6qz3VdLVDstU3PePO2tOF734Y0Jrb5idHSzo3+F1aQvoG4D/57TM9yk28lqHGxqD
	 rGQOvn+6h9xnz/j+pmdtb0knDK8llq8/VmCMUvzFrH5kXQQPIkjP2Iek8tANsNULA49l8
	 0eI79efr50IwC+mCi8NK7uNX72OlrG5hGIbsJjLO6PIlGHWN/BgBqLAIbElAxBVSxwvDe
	 yw7KACMdkNq1NZZ6MjVuKYMUoyp8w0XHgo8VrY3vW6+IBM/6xeF9pCY8MPfA5M3K2uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=;
	b=0LNzFRNLZHeVK4JJZ+fIefP/4BGYrw+P3Hq0wpK1W48WnMrRj86dZ86bqhLVa8AoiCIp
	 k/ijWQOLtZyqJYm6gViMQC7ny1IXuGEac2bOIl/+HkbZdgnk43hwza5hM36oh84G35ayD
	 z5D8G/L/DzKefEQP3fbk1DPjvWRYkzIjlFA9WYjv6Smdjp8IfOG81v9Zau2zjZnQ5FPdt
	 DYl0u/RcCq/7V2/M8SJem6SwdhJCWpgMb69HFIgSrH5sjUfinWCMaeEPoLN1HM2UdKcVp
	 3iR9cHhM5a4E37HL41UT7j/Kbtea6rdWLc6nrxBNrsFqinL/eHE4SJBKx4zXvtWXSpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKNM1dPl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WLn0fHOd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA28A606A327
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA28A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKNM1dPl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WLn0fHOd
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6wha1451542
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:32:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=; b=YKNM1dPlTtyxHj/F
	bJ4IAPlkaNWjkP4UAcW4q+KeDAFwnY5bgmhzz3mAtVX8d9NNZMVjYCTY7/UGDV7B
	m0ObREG90ArFrOjUd8AkKy9VNNUpGeYBO+MuFxmRNpZgOh+Xz1WV37sTBziG7WNf
	cd29GKROgRpXHyqgYEbCCu81AIPmWv7hs6OFE3UieRW9iR3LDdSlfEDmQ5aXZ+Od
	rdGl9frayyyBqrjCWQyB3jS7uRXBi0fjE+lSqMQFp3Y7KGoRbe7BBpchWZByckhT
	6ZTzWpaMR49yT6r9+BLitLJV6RKRPqzjx6XRMhpB5Pyi3dYr+VnZuCtJTkwljCY8
	IMSqbA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2q72-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:32:59 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386177b0516so4262755eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139178; x=1796743978; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=;
        b=WLn0fHOd3xpOBtApoRrqF3Vy+i+uZ7lVqKkmRt51BAFZg2C2U6Fo0Nk17Cz4qNUaeD
         yn9JMQsbCJt1oWuYxTJNStLRfO8J2TvEF025fP3VfqHl0I3zPbPSyhDdbZcXytfchnyD
         dSZh3Gyv/sB6kWzs45BXOzGwqRLiLJItlcWQTcMeQFYMa8s3pLsMsbdBPQGCN04e7Ev6
         6rBffyY5mHARuDIKr4E899Zjr10jZSi8PpT71F3uFQXaDfq58yMR2i6dgepP24Obd741
         6ksSE14PIqO6JgKXiVsd5EAzR9ixvn6fDXdQJGn+HTWaWRJbVfbA5xj6RhsgVhcTInGT
         Wlww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139178; x=1796743978;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=;
        b=OfE11N3gvi+vtUhALliq8rAdvbEqmt03qOiu3qS3kdv8fD77QMCAoPeNJPkKYj8uYo
         wCi5Axt4eC3Q/9uDHbSfH7QyHBSM0mX80zSyC4dBhcyt4swgN3iQj1bX4Rbo/5Zna+4S
         PpvBoe/Ka82N5DHv2BgSOZvsXEBkVD4tHaW6OOj4H0R03FadhPAUvVt0hcHzioQi79pe
         tggwrszmT1YtKXF7afcV9r1xDJzftaV5yqGjazCVFk7LuJCPHqW7dScdNIjmr4A8yeNC
         UroF0w3vdIh8SL16xNKXBhOH5sGGK57+nog+HTweU10d3DrILXzCIz34Cug/mh4NHtOY
         gEDA==
X-Forwarded-Encrypted: i=1; AL+hErH+I0MpGy1qX2NgL3+T4stn9WtVl6PKCPrR5g9APl5UIFC6FYqznAIFL7g98G3ZAdyJIs7uthbAWtqC@vger.kernel.org
X-Gm-Message-State: APuU4Z++J23Fx07+wzq+nEHmCgkZgWktyXE444HBofcjNojgiy7nAYz4
	RJd9amxf4mvFxRZ1rxcM18RaagjNMrPvwtoTfVx8YZq0l1lejBmGJnjZeDDuS+nI66IZB548Tvw
	i1CLBBRkUFEqddNBF26+SeUnQDcoXW/w+ozp8MOlcWMup5cSGRTofP1W4ukRt+ehU
X-Gm-Gg: AZFdTZe81zGkwuppxFgIPaxC0pcL+I8KpQwTceLWdEaVMpBAG2rqjLvW/GX0RE5ASbO
	Gdwy2eIH/G+4fFnhtnHjE3v/t0OFJ5ZRi7oz1XgTh1IVMvBsRU5eQKOXCbtvzu3JoKlqY6ItrhV
	c7xdAAvLlQpBJpdE3uNmNxmh5f6ZiEsiRHQZKhViNQmCN41ijFlh73VaFwKxH33JBiV7auMiF1V
	EB+wPvfWRXI8xCEzbyS2OGnbauuYGn1do5/WeedYrXvnY2P67G2Pw8iV5I8ygfR885QDNOpUY2j
	qKVk1mM/Dh+eGlBFUHlas03SPj4Xwek+MNcV3QcrXSpODzO4nPyrv0UGkgDlKYyHIFCQif5WU9N
	Na2OOAn7juLrdrzS2lWvhiDdK5lrmE4n3W8GKWiUuqHBLVYkJ8EC/KVUf8UhZ9/yEtovfPU+bHY
	XBttG8
X-Received: by 2002:a05:7300:ce11:b0:385:774:fb23 with SMTP id 5a478bee46e88-3856e63b5cdmr38520829eec.6.1796139178200;
        Tue, 01 Dec 2026 07:32:58 -0800 (PST)
X-Received: by 2002:a05:7300:ce11:b0:385:774:fb23 with SMTP id 5a478bee46e88-3856e63b5cdmr38520788eec.6.1796139177556;
        Tue, 01 Dec 2026 07:32:57 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:57 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:39 +0530
Subject: [PATCH v5 09/21] arm64: dts: qcom: sm8350: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-9-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1154;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=NiURCZ8454KXc2nKDjvK6T3N9nTd/a9jlqXXlGdIBb4=;
 b=ZjhTU+e6gYUxktf2fF/tSzfmsLMesdVvFiwh66GC6qkOyauHS4KlWdg5JZwtBXEctNgsbgPCO
 HPcFPS+ZZTEAYuv+QKJrlLO7cEqmkhH8XWlgTKc9677X1xMD3ogFC+4
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX9WwCQwPcF6PZ
 7D1i5k/cWXyG37TOD/3qULto6uxPmzuhtkRPl8iXU2t9RAYWChbrhMHdQsi8ysjXFNGdnRdafZ8
 AJEVvNmmXb8Fo4TF3qdus2db25qg/O0RTzyjHWwmJn623Jrwf6Ye7bVjD2Won8OiXamJOBuetyX
 uBmqREcEzL1miboZmcerVueO9UrbalBsgjDEzZGaN8NLfubtzm1RE2U0nitBbFrIZevq0LiZzcu
 94HM9RUK8m5pledauiBYxLr6VtmLVYn/UWIsgUmsxjbzxSt4vPuFpyUfODqJU7w2/uCbxMflHQZ
 PfiaWR5z7j9edpZO6Ip5cJlMTsfAIH7WGPXTxm0NKJayr9xBPhfv7COSdNhtE5E91DMu/RW8B5e
 fCj13bAG/dCu4f0msrf2vSU94HQL4nticekGngwwxXuD1ccoffly70faFWOOzLvxCUd9BcrxQxg
 5YSfKgvhBdVh0e3iBVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX2Dxju9l1f9FK
 yN+RiQLf4m+ioXTUvlCEnbFFgY2CNyGB7M8AAzRQgpsEPUBFdZGQfWH7rIVMaMyi7sU9l6FBoB0
 ox5VvnMipvJiLMflgYnGLTP5X2QA+Tk=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ee8ab cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=tc1TWAvYerzeY2VvnAsA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: j1gzDWxnUPRC6Wq08cFDjRmCvL7iGPna
X-Proofpoint-GUID: j1gzDWxnUPRC6Wq08cFDjRmCvL7iGPna
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SM8350 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index 7b9966e8fd4d..4edcb06dbae8 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -2566,6 +2566,8 @@ adreno_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		lpass_ag_noc: interconnect@3c40000 {

-- 
2.34.1

