Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139209;
	b=EsmSNyZVFveiraiHgNsBqHJV8nh5wKnIIfrmputTPUGuiXPwlPK0vX+mpO3eoUscHl/g
	 rO9yUEXeQJ2wTjjM2iwUUwl/7dSQwCWuNV2QZoiMKwxHxTHfGk9Wp0MNmPACyNs8qeSTi
	 iPuLNy15tvfP0yUbDFrihVY7h74/df/yTAWqQn0BTWXk6cVqggNWSCMPfesOUJKLuEYdE
	 AeUDoc+vv5KZPGAb48DdP2lz7OGemrY/rg/FDXeiVSdf27ff9qrHeVcPESs3rNG/27fQv
	 0uQGq2rqoX82y9GvjtHgpzmKdT1zT2u4NhN46iqOAU6aAhbV2b6B7N4amx0caw3rKFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=;
	b=YrJ283Sg2kPHY6VichkxtGlaoU77+e7siDt2TiSApH4Xedy3+fO2ac9Z2v2jKfoJ76kF
	 /Hd4r4xC+HNuWtVNXAPQZ7CJ0mhs8PKXSJ8Efb4AC4+kNDgfASQqWz2FAjmnFhB0Cxiol
	 AKxbcUvF0lfe4nteoSl8xsKZcqA5iLOIfp7lgnxIughDHDVSLgubEcIbJuACGBeKxHgJC
	 UmbgLAKdHZ40amfqx+AMrpwJAVUiFc9mwB3qs38lmnUnSNXCMTtZJ9UyN6Nhre7fepoin
	 ojS6Owwc6yUB22RjxooheG3gqCxM87dahFoeCwfzDOvBoIrDD0sDpkoZPmOgfrAGkJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nqV06y6C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JzMphVfP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9D9606A331
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB9D9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nqV06y6C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JzMphVfP
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F75br1451740
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:33:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=; b=nqV06y6CbphY3Nl5
	cwyrD0mhF32cMGVycoR769uM8QwrmEBXcVSuPB29ZfRPG77L9u6nzpVPAelAXGHm
	JRvlNVcf1O4uPMLy+6fIMlnEjRaewHL4SBSelLABBgTY4NQnaKljXnOoySMKjV3I
	DPfXKmzYhG2vX0OlbvA/A9a3otxurKg0DpDdsPCbfhva3e/Svqd2gL/LthPKYkqV
	clsq+vu3kq8oYJVKAcGUlHE/49Y+9JYTpLlthFh+RU+Wrt3+OHhJt13jk/NlOrnb
	OFvf1RC8EZxzsc3NFmanXuc5lDHNrAc8rclEEkKI2lbxJ4AeSEgKmOumqbnAB5y1
	Y8N1ow==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2q9q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:33:28 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386b8624cf7so7283500eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139207; x=1796744007; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=;
        b=JzMphVfPcREBbPaB+6R+My79NIeIrtRAUEea9xx+kHN/WZSQrSfo2+p2NMtMt0a3c1
         GSabFQ8boEg5q5VUIupYRDt9VbaJid1gzoCdb/CY4YocUAYOPLCkMpjrTzt5aCMmljD3
         BFQByRSf+kuvwRc4OQ37N1IQREYfb8C4f9nofWLZS72Js2gqr6oXg6Sl319RZG3rFqgG
         GiyQV9vWpm9L4DE8mZldvh5BDiwD2PQkwbWcqb86z+Z8gIThyUXOI8tne3TsugtfcIew
         vHmLPxP+LlbTrJbuyDnqLAJTBThk1yH7FX3C/9dQtmjj/6l5yZVgny04A2bWRgiI0oYO
         AUdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139207; x=1796744007;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=;
        b=BNy48SvfKhD1CCLMSQjChCmPbD0sddlkPPiHwHTJ+sXNJ4iQnKOaQ/u9AaCUk1uAwS
         oC+RzRS+GIORGU4CJDwZBFAZecj0TGK6rReZkdGQLPHi/z4wXk1uugrE/3kOENeMmpzX
         dzyYRLO8+H6BvMmb4HA4JXJtoH4cAZthUi2bs+DUF9rynSkzZ7SzsvJLwfTC4yRhoOfJ
         K6nmqzIqa1YEY0lnUdcvFrUzcE140B7sLxvBpVwZ+JbnS91m8d9IEUsdACNv3PeFuAQT
         1qvaikIha8wZstrsL6r80W+N/Y1IY0aSmx9k3K7aWCuePGOK3RSgJLNEtf4L2DDq/4kt
         hwQw==
X-Forwarded-Encrypted: i=1; AL+hErGR4zpPnhBRCzNmlXGvh5E5MzCgX29x2JrR2a89WGgNYgj+jRPVT+Cp/wwbbhCPGokZYf9UTt/THLzx@vger.kernel.org
X-Gm-Message-State: APuU4Z+zkgGQgK+cGoWlPio4ppvw7d8VTTjACRqqO/wiCyN/LOXutnIs
	OXYaJNS1ikLK4HHSPOHNk2+r+RBbLl62kj7arRf4Txsp963Gvacef53SaT1UwdyGD1ALMe8VmnW
	IsDomA/YkkSsqEXgS/OskDipGddnb+QrmOkG0wckHXBjeoD1DtyOEPI6FUCMXskHe
X-Gm-Gg: AZFdTZeh48mNr/Eb5DLTnzqBINe/mzGdigXJa+dcl8r0Ex4kIlAAU6D+oNOd2dq+0lZ
	+etrDebWVKTEtetajwun5oESq3DKH9aIWVdEX6xNaW0BtaWmvNVVj2zJpmnnro7n1BNa0ZdoLhk
	Ru5T8yXCFYWq4QlY9SGjN/AuPYmIcZAF/XaPY8bwDeJbwoguPwPav9PwKUhl9Rw+HKO65ZOmYx0
	4dnMtpAIW1/WFzG/MekuxEioD3UVCmLw5vW5TWlauM3X1pLSBhEWBWMUEkTJMD9Oh69KQOGlGiH
	6thA+2prJFxykyxzMtqobFJU1y1nvFnSTzfWV+xHK4JoG9BV2IL/TvoQqypENBFStlQoHrrTBJD
	P/ypubjX5BD5Eg3ws9GPiTj+QGFiyz/qoWwEb5ZnC71T7EDb+xZjv1shCchtQvV24elS+MD12Kq
	67wzFS
X-Received: by 2002:a05:693c:8859:b0:386:b826:3f9 with SMTP id 5a478bee46e88-386b82605b9mr25810277eec.7.1796139207246;
        Tue, 01 Dec 2026 07:33:27 -0800 (PST)
X-Received: by 2002:a05:693c:8859:b0:386:b826:3f9 with SMTP id 5a478bee46e88-386b82605b9mr25810245eec.7.1796139206620;
        Tue, 01 Dec 2026 07:33:26 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:26 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:43 +0530
Subject: [PATCH v5 13/21] arm64: dts: qcom: sm8550: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-13-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1155;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=fW1xWJ4X6yPDFZqXWkIcoQtyceU7eS8fGCbg0j1UR4A=;
 b=L5SR48oMOnxRA7m5AZLmRPjHjzmQkuwIgKhTP/FAv89zmZ6sLy4qtpbIxfLCyrRm88yY6znkv
 ltopNyadausCKeNwJfGq2eSUA4rltKm4tRZeUBjR6i9loWdinwrAn+H
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX4/yaJROs5lF0
 J55uYRza/wxZyPt0LNSY7x+GNs2saOX7Rv2IA9AssWpxQDVfrlA1ACPZipxOHMWvfiIQca2ysYB
 Z883B8v6vAa9BP+k7m2piMCVp5j9HARvBHxlA3dyRFVQOwFEOM/ky6CCBs1z2IN72S0S27fi4ez
 7wC+Z+lCHsyuSDWCJQ5tqfkIUcd2Kw7oLVs8YCgoEfKk8hvhcIUj0/4oENNlyWmijF665wkpWEu
 oqsYhHkAvzw1NCI2TV63VwWihHedjUV0zkwXZNLY+R3dWt9+Fe4dI4r/AZjYeo71cNQogQPxFtb
 Xeba0p66Gn19k7C6SDqpAqRzRSOKc5ZLtI1CRJHUiLz/+Nh6SBWYhrJQ/O+YWM5Z3yYDDm8Oo1Y
 aYM+1y9JJgqFacyBb1b8H7aKEJ5mvcAX363Ot5sLRr43AvbZEvf1Bd2jKuw1Kbw4vUfTuu+3sEn
 +2eshXCaLQ4GZAUqR3g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX+kCRPdvKYMpD
 WGqf31bkQmW/uMg32tLjcf0bDVV9Wg1fYG/JasC46pK2Bt0e7Q1o4nrXdzIa7mx1XWAneipoicd
 imSH0scAYuPKUmLBIK7ZBZ1LjMp8eh8=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ee8c8 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=JoDS-ckYLr40ggPBIxEA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: eaihed7tUO855D7CvwEO-UThnxmCGmVm
X-Proofpoint-GUID: eaihed7tUO855D7CvwEO-UThnxmCGmVm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SM8550 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8550.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index 98deb7198ff8..88175f084598 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -3073,6 +3073,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipa: ipa@3f40000 {

-- 
2.34.1

