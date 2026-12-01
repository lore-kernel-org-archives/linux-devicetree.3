Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139215;
	b=lAHEmi+PVQu4ecbrrGboWjIJFDu2LWlYTvsNaJ4iCSS4xld3/kdiHl0Pf3MiKLuY26I+
	 awnfqUJZxv7eoZiktnQe07Xo97WqE0wcw3qWyrknNArzn+cmdQsky7x+VSDTeb+6/5CEC
	 Vrtue8HXN1QYWzMhkaDEssQZkPmR5xbAvFlzPSIN1hHpKkG5j5kMQOs+MQPB0eM/u8a74
	 KY6/PbHjF1V6L1f9jzj99TftJQn4rWNBc2oCOj2utQjG5CgiCLFxBgq5mmjAKKM88X+Wn
	 eEaKgQuX1CpR5qn9nbZui1RCBFN5UJFvMnh3L1c2TEOEh+7MJAgvj86MDxLJAgtZapw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=;
	b=KnAnWycygcQqtfowi3zH9dfqAuf2VucQ53S5JfGx5ztJX62xPaetPAkqiUJFxon1STOS
	 4aivt0H6VeZSA+v77hMS4mc571UB4CGWLIe4nnMzJaTdYlNgb+VXC9r6a1JANnqTIhM5I
	 dSbxqeJao+OWAUVtUQhTtCsLPYXiVXdeU+zlYPBQBZNxmg29ndFSUuAXPb7/Q06Lbdz7q
	 2mx3QjiFFcBtz5ZDkvykiFmuLS47cF+hIROiBO++QBvVk7eDc99exep9mZv1Pu71pnqwL
	 ptffwZttON/0WsO7gP7RZ9xA6GbAVSQsKF4ywqLkcWtXbtro5QJl1U9ShroW9uh/7eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JzGBAQt+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FR9dYQvf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7C7606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A7C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JzGBAQt+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FR9dYQvf
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6pJc1079491
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:33:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=; b=JzGBAQt+lVFEUzQm
	IocVMNow5W3u+uqFt/KXi9jsRRN2Kw6hRxboZilSoiK+hbEafcu6zqmfU3nzvGei
	M/lFs/ybYG0ILvyaHKY3JOXKpw0lfj+P1wHJ98vhbT3r9Fy1XNWK5S2UCQaFkHlo
	8gsuywozVd+dl5ixxa4bv+bj59sW+spX/j0I670tG1hM+u/sIGJmrnKP8X8KjNnh
	Vk3NPbw2+Gil4LlH3SxZYUmCykUiVLNVZs+tJLB7pjdtssYGxIWQ+wPicybRvR5e
	dwh08q3g0nxbkOWV8C11tMKv3Bo/3dXxx849F8VE/3Idd51HIoH4/DnSNM0gTu5r
	l5MLNQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2gwk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:33:34 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869accaac2so7695434eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139214; x=1796744014; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=;
        b=FR9dYQvfc3eAFkBa/Lhy7cGJOD4gEMiSb56kFQab7KRUWwhmf8KnesI09AMWuTsxTF
         1K68mSG7QFf+3XeXHzFN7lu65Ils3Wum5THPKVdQy15CJMAPr4i/nNCBkkgZDE0oAFE2
         XH1Z50DKCgyYxovOhtBhK2pxpeDjPxJ5QPAQ8jsMp8a+GuDpIGIwRV7pXSJYhcVPNJMi
         yFYn3hqd7/zXd4UvB0BFrxuOe0VW82drOROAOu6KtAelUzLmHvWVS+XsXZvnEtfv/aCd
         gi5WY0WAxjR+aYbnEX3X5wuSscxec+wf49jOVc6c50GFAQl9lmKfe4zomM/3aPS/FY0V
         YgLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139214; x=1796744014;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=;
        b=ZCCMSTn6IgLmw0lq/LZt3ZHsNa1WMhBUx6bxCVX1JAmYmo53X597edjaVJhK7BkuHO
         PPm6ooJphDTfw2tJ0KoRGrn/jkkYfjx+WT9GSsUhfM3fpTUHJGquhquenFfCXbyGjR2q
         94qe+buER4w3omRseBOxLwfik/Y/OLiPMuZJ+YpgLMeneUCIBLX8QVlQoQiZau3ZxMQc
         O9zuSRVFy2n5LkjMa4HQcBZkLZmiezvkP1telSsU4GkliyTGwsaJmiM73B8yTRpLWnAq
         1ruXvqcZ4cb6k0M8Nl47s2thtw7XOzqgK5MFQuIdgjV798niO2PcTk2fmievAjnIoTzg
         YL5w==
X-Forwarded-Encrypted: i=1; AL+hErFWbIdARCccrC6101pqdyJkL2tPce/9jxigQhUviEO+h0bME/5Ndy1Z/sDK1pfFHiQmyQMw+JINUgN2@vger.kernel.org
X-Gm-Message-State: APuU4Z+lDy+x3jME5k67I7Xqm8dSh7oZmZ2hac2HZa9GomAiEecSGf3N
	1A5HIBbp3c/e2nXCaAVPcd2hakME28/pEHG2LPW0yhE2YjNE873tsUJwR2+BBYZTR5UIJGQjmmm
	n8yLWQB34+2D85dfS21Dq+lSH/7GBS1D95i1Q/HoFNIcGi7HI4BcjXSYJ1cc2tKgD
X-Gm-Gg: AZFdTZctNDhqz8MGUa5SGpZVX/AepYS7vZchuno4I5iDDZXdIGWmuVVeDqJVslJiAHo
	dcH9xGp0BxuHOFIsN6BdPqBm/in8bhGZ973b7xSF1vRjz9EjlNZz5jHy9xK+VJDPIuX8ojnZ3EA
	L/o/E4G7zLFB7DBSDQOuf2LoQp/L0uJoQkl/npgyQ1+kPjihZU37dDx2RSfuPDfYE5BSSZpl2St
	B+8YoRKV3CqfSoUeNm6ymYdDXarfJQbvqNVndmD4PCzS++rIlpxdp5FTuxdnzLoCe9yrxbRtT8M
	BxlyhrwloA6bOA2TFfaJjIBq6ZFEjjT0tpLBEgVcDL6cSeGT/Y0GTqtM+67C71PZ109FQq5o1wM
	Z2W3Y926TIDAKy4BgwdRIDwRbSYHTVeRayibawS7uAhfT96PhYf1JmnuyzFt3+jtt27BflVG5pU
	evyp+s
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr52176265eec.5.1796139213820;
        Tue, 01 Dec 2026 07:33:33 -0800 (PST)
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr52176208eec.5.1796139213095;
        Tue, 01 Dec 2026 07:33:33 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:32 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:44 +0530
Subject: [PATCH v5 14/21] arm64: dts: qcom: sm8650: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-14-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1152;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=sdwPxWmUJeooZGoKjgEuXb+B6GU9FTvyWXYbHS7tH60=;
 b=rqGyDVin80T2xulMuOAKbPyniG19D5NmK7ZO6s/w2Mqum2GMrJl2NdYvdKXzUorApbZa6itVA
 sP2ynNdHDbhDZvbmKPI8SaIHk1J0SftkCDd7fHOUcjTJdHpjAQ17Pjk
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: 8H_GzhEIFUiDHKn2KNUw5dKTyiiWmlYt
X-Proofpoint-GUID: 8H_GzhEIFUiDHKn2KNUw5dKTyiiWmlYt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX6DheaUzkzh63
 jXDIHM9mHQIPAcIB3RiBQW8nmFtrsm/zpK5trVZsFFuGRaCBS8B+4OijJwT7oiXMGKmg6dxXBtG
 BAghbFxxhPlvEdrbwDkGas1WgEDmZVY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX91vt6Sd86Dvc
 ufBT0fNm9PS7rVpoPmqWugij9QLSis8Zf9fsBDDg2ca4Hy1uUCQ4mUQz/8pR5OKQQTsLdWcai7L
 BVWUgOPdkzzrPPQZ+ANcN1Hb8Y9Aoh83m6SnW/TZYdbL3PZ/TPPUq2NC/Ij2bNj8UFXMALvLxna
 JfBsS+DDSMBsG96taaUlKkmtUDr8pW/xLTVMPjR3R6C5axkbTz3CpCi/1ACLJmNXpmqO6Dopy/A
 74IDGTsXQUOr60fZpOa/RWq/aNYl7wWzVO5U00BBDY3TerTdTI47zYynGbZYDLINs8+PTe6B73Z
 Vph6I6yYg11aXOJG5hRK9WwxdYrnzby5cIsvoNTcOSBjyl8p2tjFbiJlDdsXhMR/uZpbz59Qcew
 tmnvXRHZFQAMuAOi+G/ID6YLpxgQl8o3fBNCXvb2rQJFZwWSWz0qiADGsCI70kRJdhhwNaQK8Wn
 6q6nOUQ/r0EQCkdekSA==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ee8ce cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=LWIT_UWqXYlThNCXQxwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On SM8650 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index 5a030f9646c8..ecd051ecd680 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -4413,6 +4413,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipa: ipa@3f40000 {

-- 
2.34.1

