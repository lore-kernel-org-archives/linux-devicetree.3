Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139249;
	b=USYF2J2sw45KVMB2BD3wR4hCYBG3guzzRX1wxseos+xEjXR1HCPXNZeZkPg2gsvtVSnd
	 uPRLrIjs02//twGByaQGM/o5Y++jKmYeCnIBuIcRvuqjxTuLF/OPB2Ju9o7PCnX2SYg2Q
	 q1YTwzAy8TtCsctCk7o8tLVNxmCOefnkAW0dOdbu98vKj2WCCAuRq0fDvnrXaIJF5DS4A
	 urzJJndLNA7Fu9r3XodiuneiVYf8PSj/YAni7zij5FIY1ih0XvKUMBx4lyZicn74Iia4K
	 WDAN7pufJ8s10wfP1npsIe8CVsze+0u63tDAeH3qUYumV1ipzdkyx9/ER66kTcJhmPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139249;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=;
	b=PmetiLoJS0E2T+ueLX50P2/tn6Wc1C+oB1JKSmVGpqsC583F9XJzjL7vDx3t32l7oNwb
	 opnKnIYG3v95Q9/tb1AtLKCU7VjRX7Ym9nZPWgskEPLbFsfIUa5h+itzCVbXINk8dW3g0
	 +eTEo2GA3CHqCiCYBvAHaYbBXIKP10FTGo+DpEwuJLiTPGjeujtKHLFIRao8DaJMaFK5r
	 /2cJdB+pY9oR2SeuZbQTPV+HTOAUdh99HzorGuy/j0pUMNhyCZv98hdkb0YlLhRU+DG+O
	 zBOuCLRGDEpY5spLUZnjfryUr1py6jSg5Po29exEs9GXdkT8lVPhGbdgFdAgYQhU9/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MP7MInUg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R8w05wxn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838C9606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MP7MInUg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R8w05wxn
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6iEr085338
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:34:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=; b=MP7MInUgOwrYCV9T
	Dg8lmohkDBndHalJu/arsVHDMDEhH7rAbS5oxtiUisOdv8ElsbHk3xLbnEti6mmj
	8fTu1Y49EhsrxCtM9yoSdzvcszyiVQ3RfYg42VDsGk5qNVpJ59SYTpYdhb7R0SjO
	p20La4u+dNVBkkHoHJNtBCI8XKEuRBtX+3Oh2QLkR2jWRif6SkK6hGl+Ar6kMIKV
	g85KYdnmSorXJ0SBh6f/gdg2xVu/Nx0Rhjh+IGbTeYjsCc6yWuPWyp5y7npEv1G1
	qwKVPInLicbP3JpCwN0+fbK8CQOv24JDHWOdWUemGqxCazAz2rL7QsG+e2PTJMwz
	4gmFYA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw793g7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:34:07 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so12921853eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139247; x=1796744047; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=;
        b=R8w05wxnghQcZbRt2XI6ZoYq9KweRIMrkUIXO3KyhnQRZnkImVZDDeQLrSogRfIVKo
         5t6rHh25TUUN5vmB71/3FVp+2LndZj4V3t2tPkBERU1jd5l5ICGyaIusgEijRqd0aST1
         B8F+nyw+bW+wKhe6JDAcJJIrdJq+hSwbQwu8XyIpwh+YxyDOGzehNhrCSuU/JdZnZeFC
         jzrGhCpITH//yDh8EXHWNzB32MiCzUzFXQ0au37IFHx7f2ehfXzdQefdab7MIzYZ57KT
         YMLUY1CWKjcs+RHwJE/42cL/EmTsyvZq3h0s5hj8TP3IRgCyE1TNW+MdI75MOOi5iNS0
         be5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139247; x=1796744047;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=;
        b=0xd55QArlZSdNz/TkKCF88AtO451D5vKkEg1KQW2tC57SfSd9EynpMZEp6HP5eSt3j
         afrgKDAVnJU8pEPWyzfmOFtJN5E6GiUUNo4FZH1JQesI7Y+iqpFjcXoEEhcy6FLjg35W
         0fRfYX2HAqVxs/kcz6FFNocmsjoJlp4K+3W0WsGAtYL/62B5L75jFry3R1gSx2hRZC28
         zZecZ5UnTvaqzr1+BXpkZRfk1XvftkcXXRkLj93GxBwupzRRBXuT4EaZZCCsi3YqtEwJ
         Yzfgtw1jR04dsDVJbK47KX5gJ531fa4zfuBjnOXpjvVUcA4TRBXl/BSCFnBjjs4vQRmW
         zwgw==
X-Forwarded-Encrypted: i=1; AL+hErEgkIgebjmEv0wyDK4OngGgm8NsrqJAJLqZbkAdv4KKPw1hr4krLgC6p8UjecwYZ/xXoGXeJhMstV3o@vger.kernel.org
X-Gm-Message-State: APuU4Z9T0XzT8KOoxeKI83cw7U/JnOWj6b3TEXIVsYez6npSnhXY2Q+x
	8iF8ZV1pOywaZI6tSs3xKevGY72Qbb4Ms0u2nTvfYYwD5Zw0NRTWpdgeb4HBwEbpYcLL7+/BOd2
	ITRffbGoMzVFs9vdC8K6UkoBN3AWiAzcZqhGUV0GugUZd9SLjfmVVazvnFPuQVtk6
X-Gm-Gg: AZFdTZdHk2NZBEKkiZNq4NaYoR5/yJ1unV8rl0rQl9+9xmEbq7qM29M09Obm5gw4unS
	jfxBVQuS6IEiKDZLSE+EWwcBfZmt9vbV3GNGGKrqo87hF/6+q1KSC/8IpAZQ36SCLlVDFGCzaaP
	Fdstp16SvdfswkqL3+KYuZIJEVkiSeolCsFzilUSXES49ngCPQgSCQERSDsf/uG4VKZD3D/hPy1
	ek/mTnMvhhMoj/n/V11pxUAP1PQ24lHMgQV0ZtgxExAEClvjGm8v8QyoiqSKPU1/Bp3i4bicFWE
	9uwqCPoZc00FgrewUq3xhW5S6xS6UgsbI5yOi7h+hL72Nh2AgPFzQxipzumghRBDLmURLzd/Hgc
	ubQ3eT32z0CDaKjwg4djBioWYbxR8/1twN/T+vuCzTxlmThoFJKKYrvuT832PHpQ89lUdkY8zP7
	7Um6o2
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr34625081eec.24.1796139246261;
        Tue, 01 Dec 2026 07:34:06 -0800 (PST)
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr34625037eec.24.1796139245559;
        Tue, 01 Dec 2026 07:34:05 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:34:05 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:49 +0530
Subject: [PATCH v5 19/21] arm64: dts: qcom: hawi: Add GEM_NOC interconnect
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
Message-Id: <20261201-smmu_interconnect_addition-v5-19-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1170;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=+3q0zpQCX0OCulygMnCjiAmA03HVgSonjDLXCxw0iOk=;
 b=OUk+XyYE0tJoiSoHcunPqH+2ZlWhZOWAYUABKjIUJKZWT+9uSX+K0bDpJKoMbBMQu3bbNjv5k
 VVtF+uItymUDO68KtCQeWLdVVT6qYxDJeMwWGPkscGZzXKUJQU1t9qa
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX8Fs0J2UBWCsY
 4xOnRi5bbLtUOVZCrtW/rdLgdz815OgNrjB9zZqvM241GOPul6XyWVvdyhuJHgFoXJSYaHp/b1r
 memmT47X3A6Mq+mOdGPlVXzpRtTTksrX6H/XzEXtPvyV9UlKND/g+0c/QqeSPRAnpx2MF7SY9JI
 z5Ix62pjNj2vNE+sF1rmdj/KC/4koo+ki8J9xwsiLIaapSbAo4FEBs0U3TP3abTw3v78/+DDNwh
 V1LAsqujtsLs+Y2prJeYQMuGbLPL6uSY6QPNVKKvWmI9ZAv8ird35BMpb5F1iy9p1dAe9PczTVC
 vCJfZJKu7G5WkKJjIHajvFqloXDgniT3C9s0aFP8Z6TgX22P0fcsmlj5adYih6I//qNVor+A6/Y
 4tAjwBBNsfmxLVcZ0MYwrIf5XF7ZSRfFNHq1L7fx/YM8R1t2nr3T8phfyKqguwM9Y9bX8CYSf8Q
 jwtyHFPY97JWHwVQ2oQ==
X-Proofpoint-ORIG-GUID: 6ARIK8-oarqRcCfkM4CcltaYiqhbYN1D
X-Proofpoint-GUID: 6ARIK8-oarqRcCfkM4CcltaYiqhbYN1D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXyeM5N8yNXgE6
 Iabg+7EtNdbHsG4wPSZ1divFtIGwOc/+0ecAQasrJPfX6jU6LnIRawqsIm/W1yyqrhtKsxJQEaU
 jS5M9GETVThEn8sOXI0GubEYZr6n7LA=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ee8ef cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=-u0lSa1b7RXV9CCC13MA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Hawi the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..bb60ed9384c6 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -3685,6 +3685,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		remoteproc_mpss: remoteproc@4000000 {

-- 
2.34.1

