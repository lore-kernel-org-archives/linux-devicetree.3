Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139160;
	b=uLrSl2HbIpjO4GFfsbPYyHijA0zwq2oz77CUddbN05ZmhG+beWiDZDFJ4s7pJqTqKMF4
	 vOHxztRSAOVHzcH38CWX+VVexkCS6aoQvApEvOfM4BNbO05lPXfcSGyjlFUuMaNZQt5T0
	 UR2aGOvItwfqWibUOIrLM1/R7aNSGhdg5SKh2QznF/8hkhPoAnef31tD75gnSvBbJrW02
	 tfVqZzBNCAYyTYi4owTNvlKixfwUv7Q5S+wcbTGQ/n4sKqUNq1lp4q8pkGMeWETMES2/I
	 R/EIOXvD0Plivfgpozk0au2LlEVq/0K/AqrUWYXn8XakrbbZ+Jy4L5p72fZJr9U6ypg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=;
	b=Vx79278LOreCaO8l4q9IkCpPzm6NRg2z0Ct0YA6q0rcfVCuuweQPZGluWPyZdFw5HUwy
	 f/F7k8bEPjU3g8A0LYd07Luy0cM/AEOHLjsnCYWEbzH3HKYMvEcXX7XtlofvXx42JKl2a
	 5P9t35eDxwzTvBKXNY+vudVRmaR2MhzAIze5PssZP/h8VtUI7a4AvPszckOqRSmCYLKSI
	 6qqeykuTTuS0tPfXqvGNAIMQ8wcpSOCo/6SUBurF55MRCb4lSX2hWXH9TgPPwcx955fN+
	 yrl/m6wr9as3mJEmR2jb986IM0T+g75ITV91mJORr//sh+RTn0/r4TMoAo0T63rsNew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtLm8mmd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="D7JMLE/9";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F89606A332
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F89606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtLm8mmd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D7JMLE/9
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6edk2347303
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:32:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=; b=VtLm8mmd/yZXl8xW
	l+vIXQd1mQl/m7ziMc3VA8ZXv8IjzvOt0K3Dtzm1wltjxa9939AHYtwQJMIoc3ns
	xLbujzZdpSb7vFGfzzmB2DXjBypQKUu02aUEW9PiceeKbilvlG/xWE3TPUJpzxXr
	DrrS84npmm81LtNqiTWl4IJa3wk3Tq34BUgs7ABNY0Xd5MSloYsPIsfokkS0hZpy
	pgmnsecgG5UPv9Fq0XnPlDHWJVOcmdBMmONqBJi/OVrl1aI4gQ++0M3GTWUkPAiL
	WSV9dp4TMu/qMC/O47PgsmvvbKhdTB990a/TYwfJTzUpH3J9n3giqrpOtaKQJ6ce
	yoXRtA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadj493-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:32:38 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so17342497eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139158; x=1796743958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=;
        b=D7JMLE/988OvR17quojqPotgY9UybirGpDqsLSqTCg9zTcYJGJZF481ElfNXB5fg3W
         J5JlGqHV7QKY4yiZENCukaFKni/RjJ6I+WM88u+CJi/uTa04ZK44jzfE9m/aA603gkR/
         sSA5rQj9eN7yqX1UQhKfGDgrLjvgXdGDFZJZeb9N2ckVnicGKAt/bUV/a0eK2ESV0q5t
         bE1NsjAmKOJ3hidgfLhIsJbfpr5BZAGmuz13Rhi2vS1+6soVZKHMvL1ZwdMHHBvYU1LP
         DvF6MNIb0AoNRYys8U6vv6eANGlRKVbGxsasSn7hYokRg++fDNVNJ3mnxJ1SaJ9anL9u
         RHjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139158; x=1796743958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=;
        b=L92Xdqu+r7LyPOZCXyEl0u9SCuE+Ce9Wu5gdXwQDzHnO0O1vSFYVzYkb5GeJJVt/25
         BpkDb9I7LMM5HLt2/rcoO4VH8hzSJZ/2iyfZJTamBry/xp5Knrl/CXYs/Jwt8zC40Fxq
         HpH1UoIcCzMLVCP8teZknBM77rijOThdjfXvygn1fCe0lIs+l9R+oaFXV/VDUuXJcuZt
         E1FmkzRqXMklke0TVP51wGBIg175uU9r2TbaoCL1D8qgioFKIghS21C/QZFSaM47iFu6
         D6mvlPnvbjURAW2o48z4uXrLhJPAP450niChEdhHgRM7C1H0pUcsAiNQC9vN1kuAon3C
         zE+w==
X-Forwarded-Encrypted: i=1; AL+hErF4nFnrJ18EBWusjwuozpARVuzDIidNeq+g36tlCj7UyS0yOwpwiEq1BtZ+ZYJxqd8+qoszDEC4sStB@vger.kernel.org
X-Gm-Message-State: APuU4Z/MydUxc8Tt8XRqL0w7dUGJQvw3hCJDanxsugAoi3Ur2oMX49CN
	SxLPCKdJdnuOCmBuFL08jJ76vSK7C3Ie7u0A0BrkObDiueHoc1G9rQQ16uVS3qC6XjwhAre38HN
	APSNiuM9oo8S7NV9EiQDXSWpVJgbMSmZx2vV9KTbXH/KQwjYu80Q/c5ZDK4S29LIbtRj/DmQ6
X-Gm-Gg: AZFdTZdx3qrVKvIKNHOpLI/T8dSMyTSgzr+CIIYY8bkLq4La3bGJMSoGzN6ihCCpMb1
	O5o/XdSLMx0IZnKf23c/UQl6LzlOic457+hlK91qrQgBUnKxhzXyCuHo9j6LGGJX5qkSUyHRzrt
	eBTVb05l//LVv9xj/JozoPGocDZ6UOQ5KMK5jmFrpesCHEnimFyDYkZBvlDm99EjJw2gRvopSeX
	xvF8d3TXOxQHrUVD0zMVlcC4JtiMNueHrzjM3dqZlMTyBcg/zJ9LdX1sP7E4hSx+MJTweEdXb5m
	2tBg0CSXDk3xCbwizc9CFAbInmiaiWD7tcGCmj0rUMho+pWRoX/GMvNr2FR4qgPJzDXtg60o9nf
	hxFFNMxD0ormV1PVej1KhgW5Q+k9yJSgJhLDIqjGJ2AzT53Z4fd8W6bhUENSkMRjlsOkoXK3hdf
	J4DJw3
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr24609958eec.5.1796139158071;
        Tue, 01 Dec 2026 07:32:38 -0800 (PST)
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr24609921eec.5.1796139157305;
        Tue, 01 Dec 2026 07:32:37 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:36 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:36 +0530
Subject: [PATCH v5 06/21] arm64: dts: qcom: talos: Add GEM_NOC interconnect
 for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-6-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1106;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=HByyKfcaaRXBSAVBtt2SOKU60GUFkd8eClhCxo7H5eU=;
 b=gPA1BWGMZu/jYVVr2zFLmsMNj7d3OYmM27nXVf6RocvR2XN1MkTZ82ojtfTzyFDox3mft8pcq
 SA0gX9g9KdwAY+vzj18scRVpE6pVGerhvaaAUpyS+6HAFwle4+37DCo
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-GUID: eGA90Dy9c66oUeCDR5GjPQ7k_Ak69yFC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX/rny8S0AaEWY
 mU3cz9fh5tBvgZgwDdgSXQS/0w4/7k3Shnw4m3vdnnCvGQFLNnLE13wvYWAECEjrGYX3V3BWUD+
 oU5GewDAYMM1CK0pRNnETmBoDg2Qoci3IoS3dJIHlhBeWzaBqX6/r4rfH3Xt7MbN2QRo1jwduqz
 Ix8C/RYoF8VSYcY12Jyjm9U81gJ4T9nhT6fE+5pRk1A/rN8O9XVLig4ZUHtWUjEluNcVfYDl9S4
 Ju89fARpH+oWF1zMZ7lA1t01EZEjSbSikcEtFTvJjPxHutAlDFscIxcWhx3utPMLFEDdqmVfKpX
 NFfbUpXCnmk43+q1J/JZZ4LZZcrTTJMnpvdsGtFTc/W2m1jwGF8mhgRWP8FWDDULR54V5FLsokP
 6DtxTpbc2EfOKOTFinRbzCnXYengcsG2ghSB0qDOHmQpzv7zOD9gjVuuwTZP6NoOdxMtgrnTnhZ
 dUtXjIH1+rzKlgZhSaQ==
X-Proofpoint-ORIG-GUID: eGA90Dy9c66oUeCDR5GjPQ7k_Ak69yFC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXyAMjgMhKmg+M
 mzBUIZeuOp451qGDaWdg16hTMloG/p4qSsBkTB1Tu0JAKgYmYKJbT/0Nw2xD/b2gz6erfbUBDmx
 r9kbhw/w+e9lLzKzvokNIQRfOE75rN0=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ee896 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=55tFDwK73Rs-p4iooc0A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Talos platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..f022a44ae5c8 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -2102,6 +2102,8 @@ adreno_smmu: iommu@50a0000 {
 				      "iface";
 			power-domains = <&gpucc CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		stm@6002000 {

-- 
2.34.1

