Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139197;
	b=aKrnVTPAaV8K5L40HygY464+4gwnVsB4gTHT9zUdeCbkynb/D6hPbnCrwLnBsTvYcDh1
	 ufnF/o4B2uvQNHwc0a4GCJSLTaGSEDXFmy+u7nQnkGlCatcTsHdqj2BphrzzkuY7CN1H4
	 BK3MjhTivmrgXyMKon9lzmc9RZY7lRLc/e26qm9ZLqlzsafSXHl0YTnhsrZWIpr4mWhBd
	 bRUsWa/Zq9UWqY6PizmVgsWwueZqAx041Jbf8rdq3C5hSMpYGYdKRX1+xIaQDpt0a5CbH
	 6r28c2MOKGcLzJV9AurWcrPtX/7cIlD+3E7KFet55wRS/d/Ngg4i6sGgPBrDN/UNEcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=;
	b=DFFNRDxwUC+lLUcCkxPvvcwXPSOijbH09T+WGXmYEscxjy1yTVNABDy2UsMVMDLHnUaW
	 QchLcqe2Frqs1jYkstQuyZ3KFDM4Q94vy/7qfmYOe/gb1rxLxVrZtG2CNz2fuZr165FK/
	 8Ig0MdSCAF3mhcYRJ3NjPyw63OBELPVRvMVLRrQOGKXSHRKof6Uw4i2sLN912To7oxJ5j
	 r0rSU/BnrPYbvrphvNPAnkZnJD2vKGs1gxYDRGyzvLEPkxx+CFTnEDmW07DpeUy1r7DOP
	 6nJzD9J9gOMuCEmpoNQkG79yIl4DTwdgg9Uayd6ARrALthYUjUwjTEOoommizxKpyNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f9qaT1Nb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aR8BoSLs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712ED606A683
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 712ED606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f9qaT1Nb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aR8BoSLs
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6vDE1451504
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:33:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=; b=f9qaT1NbMyUszmF7
	T69kxPzZPN+1WT4m2DQr3gfV5xFffD2Tr91/sW/x4fPbA/K3Og+VU31ibQIER6p5
	zIMpf2cGV80BlOS+SZcdfbBghczYp0k6MBHU3PoCPG0lS8Nwskocl9KffCq6SX+X
	FZpKYklvxJWIQyTHpiNGbpqdxWMwTkds1ClbkLMBLQH4QYWWTUjdDDgD4zAs4SeN
	EbATo/tbP0hhViUITiwNgBalgDIB+7B/3cwaVVpcHtBBSdo+9HT9u+5Yma66G+o3
	fEpA4lmjYCQGhHEPbojT94uI3lmWJOBLUj1+TwlCaaGSdPTSYePwWLJyRQmMtZO6
	lINQIQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2q8n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:33:15 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386ad819860so7563215eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139195; x=1796743995; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=;
        b=aR8BoSLsgHNsnO8pJbXwbkFvKLOkEL/rkQoq/rNS8AdE3uPSXALbuP0XjkAZk9crJ1
         JoFwAGLQa5hlbQzTAlx1iAaGc3rtQDwqLrKCIAL7APxmrSSZ5DCekn9eONxef17hST5k
         H7V5gLBnBbxTmH6R2s/I7Fhzdh8s0waq2viUIRAfwz7ONbCfWgJRrefcX8AMJUJmGXJz
         MB7tVVa1BSoIBqqjYJf6iDXs3Ga70S/nCJrNpbVHlcApYzd3NAgC/L0LN+IB9hFJNHmS
         KP0oKmLXcr5Mw6j+AMqFtAXvgNkPK2A3ikbm/r9w+iNRYJctJrIFsbVyn+TbrkrX6b21
         8H3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139195; x=1796743995;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=;
        b=qBPI+0lYyvyClQv3k29uVKwK1QuUOV8RmaDAvZnueLrB9q9lr7hCq8eKHzWf9QSF8I
         l25meXjal4RAGAv2kezTdagsj49YNEJbR6dtTBJmn2Zv4QBxriI5uZG0DhPzvrecIAGt
         ONEPDE8JiD3dN5xe39Td/qXMkJAH6nPpA3uxif23MPHPovFgcM6IPj3FFhmJAeoa6C/5
         zXbPtFfF/KN1gYG9uQILAEfc3imjdWiYyRfTrunR0pGusk+F21l6eRvUhvLT1XRhqnyK
         maJwq4UznshxtSJMTlIl3AGBOARHfFzTLlLWkENDJAXORQsmJ9wqP+cTyBEk3mMIKroc
         aOXw==
X-Forwarded-Encrypted: i=1; AL+hErEnvaw5IY5mxKN8izbZasViPkBFaxL4qVgNoU4JeyXdYbzq9Kwh8XO+7fC+qXVXPK6oHhTVjNkIXnRU@vger.kernel.org
X-Gm-Message-State: APuU4Z9lU36X/gO4fIvcAxWtdSofk1bze+sSHj0T9/P9sepT03/qBZsF
	zl44YIc47EiizajqiNjSK5HcZ3lk8RumRXMtmojx9U2EBFykoxDtmvQqJHfSxwrW1UFFHsWwnB6
	rvFS21xtmDYA/2L8tc4NCoO8hTyEvloXx3RD5/K1ksJelZ1YHPRFeu/XARSckIYjW
X-Gm-Gg: AZFdTZek+oayc1Yzt2Y6Wif43URfQvlYRwSHF9d2qmW+fFXuYJdhQ/ITUrttwfmtv39
	qsmlEk0cvobJC9nWKrXBPZPu0qgWzyYqcjPGnM95uk3YpTdzv1UQI6faeycjVn4Wqk384kfGXfp
	TY6NEJrJ3Fe+o+0yu76h0nDuCL93c/thEkLPoUAkPOt5YGz0TZ82a7MWwrx9nH5gUJKYqjKWN/d
	vQ8N+fvv05JW4VWuGfPoeiHjq+OY4IwVj4xxuFXtp1fpqz8OPuPmVI9f8BQTTucc5LzjK9KrqGK
	TZN+3kY5vCFKQCEk5yKqsUiASJVac2xRXbUaei1ngOXxuRA1CBosPCdp/n2MIMShQDfYnqIZ49/
	K/fRjO8hsOGSyFclNmf/nhER+99OSFFyN+0KRigpvJIvQKZFQ7St2OXIYtFlafpBmrhnmn0oAgC
	it9AMA
X-Received: by 2002:a05:7301:618f:20b0:386:ad3b:a48a with SMTP id 5a478bee46e88-386ad3ba7cfmr28884292eec.5.1796139194400;
        Tue, 01 Dec 2026 07:33:14 -0800 (PST)
X-Received: by 2002:a05:7301:618f:20b0:386:ad3b:a48a with SMTP id 5a478bee46e88-386ad3ba7cfmr28884243eec.5.1796139193693;
        Tue, 01 Dec 2026 07:33:13 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:13 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:41 +0530
Subject: [PATCH v5 11/21] arm64: dts: qcom: sc8280xp: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-11-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1149;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=0bx5H9jEw5Va8kQnIGRQh5k3xU3zKqE0kMtfKcSXGxo=;
 b=D2G1jXuU576NtZGpFVDs/kjpcDslZy5t3QL+I7oT/7VDffO5nW7QM5AH5xthSdEKcmF9n347i
 wX60rHAVT0jBaD6roATb+pERWdh2lso0AWuVRFSuMuZX21eUo2+CZs6
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX/Lvj09N4+shZ
 ESivQeH5oZIS+AjsULJeScSD0LxetqBa4Vlgo6Iz0QedEZPRcPxIAMfunpa5ks6vvbdqDATHKPk
 4V1XaDObTAkk/ENXpdRKomAuw16SUBo7IKdw/s1kUGPLOv7FJoU9YiIpSblOJlZuJM61pZnC0X/
 uiKIjpLVXUCLI3o2fknaYzT2roH9jIIhrXtXCC6Xod1ZL+yLbBDQG8BmATJRAgzuSYh6MEOUJOg
 pN6Fda2QPUcjl33TR8WjrOwjNWoK9BVftVeAbEb8IGz9DICwFdzDjKDlaxlyeWoPOi3bG9QwIIH
 FdukmXL1af0A+LCrD+jyQEZzA6up4qKnOVyy5AkKqWIyRfW6rUHmXtaQ3u4EZgMH3FuEu6VV6Ku
 /BhA35M3lP07JISstR4qKkEQ4KEkQh4dvdmtfJsdCoQscFKEyKNjqISffPlKk6EZdTPk9f7rggR
 aCxbWn3pW054WKgUZbQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX+nnLZilknSDS
 R5vJUL++x0091lp4z3e0GKqQwtwCqqsRLoGwpD7P7P8YIw68L6a3Tx3m0YOdbZc1vN+Ub4h//jz
 wyoyGHq0+DIZS4b6r+c1SpGZUWbcioo=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ee8bb cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=gJkqCKp5Tu2al1pXNpwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: JnoBgH7KzUX01Nzc5NGA_Xa-KCBC5WNI
X-Proofpoint-GUID: JnoBgH7KzUX01Nzc5NGA_Xa-KCBC5WNI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SC8280xp the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 703b4f4e2059..74c53e70f0ba 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -3564,6 +3564,8 @@ gpu_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		sdc2: mmc@8804000 {

-- 
2.34.1

