Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139189;
	b=NqG7Sh/qJmQIMFpi7kNzVrxH4VUUex7bGLcpZlBKC/oFWcSxqdcafk/dSALFfBwGnhxc
	 hJurrjCj9XNkg99EsLvcYkaaswZRyGCHDJ8clVW2bWwXsPuc+2swO5p065mPV34DvsAQM
	 TOCy6IxO+Q32hO/k+s/Js7q3cfTZtl0INKafPSjpx3UJ0kLqM395pQMskdwmFDNHh8+NG
	 PgBRXRtIVQGdqdMKdT/7QzlOoEClMkqPx/wrcIJ1jSvQrgIom0+/GnR1fqCYz9OTWJ4fR
	 tlETFjJv+JiJho6CKEsleLZ27mSikdGZYQLnP+8vt87ZpCMwRr1YlUdlntSBQTiz52Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=;
	b=Vanp0vHNwvdwi8Zn14dDC1qSKWzflXSgloIDPMRvY8NPnyu0b7TIowbqIlC0ZfB/6C6/
	 AjscKHXtE5jQuWjVK9IzDXWn2ZeweRjUSV1jFxNiQFjhONc1kLdIXxWDmjhZmXPr/WTlp
	 RvZSULC1r41t1cxpNyYN8SOh6Oqm1bZeTwaScKKpp9z6KgjlGhV0U8qPx6MNjMIWW+Nm9
	 vTRZkEEGMre4wsQlWE7rZpTn1A8cKsIKs67bq0LNJVWyb8u2SlYzjMu/KlMyYMqp/Iswv
	 btCFt3z/AXej3Rj9U1XDAnIkxNLioXEjZKGAgkypUPIWvauX7umCdziLFWwboI8+v1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RGNB+EAI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fv3WAkhZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B424606A33E
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B424606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RGNB+EAI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fv3WAkhZ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6sMH1079609
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:33:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=; b=RGNB+EAIrRs3qkbq
	WSTC3vZFWKoln88MXTTqFhiJr6CHvK+8jxuJ+kbG/9tyQI/wqKvYNxp+0n4TlHAQ
	JS4DVgopFMFyavYuHWI2qx+eHGgChJJQWVamvX8jca+2EurLeXerMoQT8Fd7cmxj
	A04Xp7kvf4DglGMor/fAOkRiGAVjYEH8NGNqQZHdBPxTNvFvFS0oT5D/NrAs1Er3
	zLb859UHv7M4p5ymk3Xnu9irQDwprjNp/tvYKOv0kFF9Ptlkc0stQvCpsE8iMiAD
	gSFzr8Izkfc1cOZKtCGZ6FMfGsTaOTWo9bzlO9w0PnlWS/rLlGdzsExxXWpXTndG
	GnI8ww==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2gt2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:33:08 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso13882688eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139188; x=1796743988; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=;
        b=Fv3WAkhZHfKOwo164giXfJtad2MZWCMKRtUrCIoMIcZqMx7Y5vRZAAxOurddGdbeRv
         IdN1JG1cvNvPIVcQsz6Nr/XG93jZTLVBa565xpHq+SFLugAEAOdRV8uFoLy3gy05hHnE
         yFOwesMLAEs9RGYsOXFp2SbkJyhRImw/OKp8CBmqJJfLj2YM2dtBAXWsWIxLIDWTko9P
         oVqjyj6vfgJSGheVMKANeCgYCNWEI4t9g5659kafBYWJb14AQBMDz1sHG3eiqd5Hwrhe
         mQ62yr02AyGZEUH1aT9AI838+AcmPJrx/uQOOhcaYP7I5MF6QBobeMND79POqfCXjUv1
         yOoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139188; x=1796743988;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=;
        b=k+yjI/V6E2x4yfSqKrmGVnqpXMCnj750zAocAoEQoYGV19XLpLm+CJ62GHFpTWzlgh
         +c3FIu/pH/pg4Xm54oL+DpNrXQvdWXig16Sk5VKO5Zll5Dql+ZtOFVJy5tV98BzOrcTY
         pYIrKUP/qHxFft7JuZAuZ0+xzRlCjl8qW8L/nRfjkg06csvw+MDQ3yI0Z0QuKkHZ4k6m
         Dnp3VTlfV9PU9y04roat2N+YxmYhv41O6LHjDQyjRV4pQDLWec+v5qzEepWUogyuFQSK
         4bbFRVt48zs4Fe06yiB5hVbqNwXwuLp/jGe/HAF76zR7DTJuYyCdfkfv9/+IeQZjePFR
         SAOA==
X-Forwarded-Encrypted: i=1; AL+hErEa7WpYq9WUqoy+Py4aVUtPxh7ogPd0Nk+TmuzpQNsiDkbVsZSGAlgTw23sbVJ+1vQTaeuS2tCDl5tT@vger.kernel.org
X-Gm-Message-State: APuU4Z8g1J/6b0eSAosXkfk6dufGJ6XAOppL/EkZozmdMOC0xVj3aqxY
	uzuuRkzzygzg47MGzZklPBqdk1ieMsFaKmt+KCHrZxPp4u78o4KgotVER+gndB6/BlgGZBzYjOW
	FRoWdMJruimuAJE3dRgGZH8nJ2xwZ3LxZ4T2YINcms3j2zhAXox9j6hDTxvI6leuv
X-Gm-Gg: AZFdTZdEmHlCX5O1hVWn9rjnImnLiiN6u/D/AWY7iXl1CPW6fgR0sUfCd+ZT0Zb3Rhc
	vdlO2NGR6SD2yjgnlHJRXWaEZcBy/OfZwr1LlfVi03Yg+29b/1FVjvWYHIS3YxyS9DZaWipzQfm
	TC2dHOFTnsS/NJs7mE/1vOhOO8GsxyJVIyhduYqhjeoWnRzwtBcjyjtjJmsFKV2u4baJ9M0SVsu
	g2EiJFdjgPCrW1Sp7zahykuXxDWMHTHvQf5dxsb9vc4CCkmOus3KP1eWYqzFQ90JWUzp7qfXvrs
	0RJIHRQXKjfa5jLdQEGNsUPhJkC/XC79UV90F9MSXchYOshYe8p0v9KdW95NGoHYasslEBfrW68
	VtZna6c1X5tZaPbAJFqoEL3tZln3jIQxpR61BeYs78oA94xRC/reckLyVAzCDTU8+GQWqPp/UYO
	ExUgwT
X-Received: by 2002:a05:7300:d08a:b0:386:240c:19dd with SMTP id 5a478bee46e88-386241b6dc4mr33029289eec.9.1796139187381;
        Tue, 01 Dec 2026 07:33:07 -0800 (PST)
X-Received: by 2002:a05:7300:d08a:b0:386:240c:19dd with SMTP id 5a478bee46e88-386241b6dc4mr33029256eec.9.1796139186728;
        Tue, 01 Dec 2026 07:33:06 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:03 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:40 +0530
Subject: [PATCH v5 10/21] arm64: dts: qcom: sc8180x: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-10-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1173;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=KCcMjr1u5LE3+jEq63xfrpSFdmElofczmGLFTFvjT8k=;
 b=vwFbzvNQAKWVRaaI9LG9n+K5iyD4Tj3dgIwt6yjrb+IiHF1zUCsXFsNjk2BdA10lzKKqx3cpJ
 iC/c0DWzM19BywDCnCPuQNbbjZh33oKmJQiZuNB3CibKE1GejAxD59U
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: HefXQkivWNXUfFijuthzm3MlJ4kHMZJ_
X-Proofpoint-GUID: HefXQkivWNXUfFijuthzm3MlJ4kHMZJ_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX7yuYuEpa66mJ
 TUU3cEilMN90lJUg9ebcHqQ24Pb8NzMvg64lsWah3Bfz7N0pABjSw1NeWuNdfdVIZZYNWLWzPM/
 KnMOKF3Jd1iWgcRtA4qSAFujzBU//uQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzfwaVPxtgfiR
 IZwXW76HcCEW5lu63ir2dT7Fn5T6rASlfDVytXtzdy3T8GxLy935xcxz6hTGBVGwhejHbBER8p6
 6XrL5nClibZ2rKSr65r3cE32JowR4AQLQ7ZIUnwmUrbzmpz4EK5NsbRC+cknE6v5TT1CNcPOWto
 fQ7O3gHN4UvOaufg8xULJe+VP40wb32DUicyWUDBiIQKqr2PGk1MUZ/ZKQZZ/kOFxsTk2+Fwtii
 SG6vUvxxW+Zke7nP1ed9rvsqL+UYGekjAXgJCrzWFsKfPmaDEJVmATKo4jeK65iz1hIfwif9we0
 CsS74A5WfSHBABzNhvRw+U/VHhL37DyKUb0JSuKqRCEvMd3AKbH8wDjHnu/Fu69TSX4NlgkMU4R
 u5xkAFOrAvD4G6MGg4VBuvKjWE8jZ/X7ByOiXaCWePma34VK4w/X5fOjKDhqZXDtQ0a/RM5LqX1
 7s3zquu2qc9qHmhFsTA==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ee8b4 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=THzGGTBd8XYxRjXI8TEA:9 a=QEXdDO2ut3YA:10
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

On SC8180x the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index be79608b7161..acd05eac700c 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2410,6 +2410,8 @@ adreno_smmu: iommu@2ca0000 {
 			clock-names = "ahb", "bus", "iface";
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		tlmm: pinctrl@3100000 {

-- 
2.34.1

