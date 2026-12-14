Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258589;
	b=4bmBBPIuv1qfZiwJpJ7JDZRc3/kj/LRbKAH+kebUgkAPXoo7O7NPvxWiLP7kZ44ev/hv
	 /8pSUrKg+im/lCB0f1kfG5aS2YBMni0M5LdjDSVRK1D29T3bx3zgnQy9lPRV6Z0Q8Ltf7
	 IMlcil9XWa5lEvcRLU/K7HnltR5BMIS9rG0BhP2n0A+tiYY8wRXa3zxK8VEdYOuBcU8k7
	 hnchx8uoc2PMxKJY2OeF7qcn5dyN0bgJOP2mw2xZskitz5YHr3XB89xCzQ2Onk/zYttsZ
	 FVEIQM/63j7ZWda7HT3xdr7jNeN86oMLYm7dROTTXT5dJKC/pwztHrSOHxTLrsGTnzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lmerqtetNBmZLj3/YIVcSPliubeelNN+kBnNmkXxn/8=;
	b=vnYyBfRZGxTJQrH9tpbZGzCGKIPXvQvBtJEMPE2D3Kn9NB/VtGtqe6Ar01+yxdVRJPZ6
	 Q3HlPG73lpWu92x0f+68r6LFGn1xwAxdJ8NIxmBXcKIbtu0Fb+7Zqopv3Q3h4XEuKQRDV
	 PV9h3alfN9iv3T6dOt3jGkF3nS7Itfjfy+GD5wxZ46jU1XRxH78pq5zCRlnEWklFiMzlf
	 v/76k93fz49+YCJxlFOQfwpdLMGhzp20gUSLNnKwPXyMJo88rbwo+OkSXfHb0mhbUuLHL
	 chO2ixfGhc2NG5cF+KV9rzqOlzt/xgu0iXOtJ+cGxiRj9T7/C2m6WVkLSGO77G1e5uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A6ZWjDK8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XYF723Xl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44664606A680
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44664606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A6ZWjDK8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XYF723Xl
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk8Pd3637736
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:29:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lmerqtetNBmZLj3/YIVcSPliubeelNN+kBnNmkXxn/8=; b=A6ZWjDK8+31kNlPw
	HNfOccPpyW4NGFQEKRh19TTHNfBteHxZgbjslmOWicovJEnmqKY5HNQqPLja1xiq
	Wj1GOPBCz2lePYN/cxLKARepIrK+35GWOxIBU4IJJiLsdqTZabqsTXQgt99Ji0Sd
	ZNkhRLdN5B5DeDOYNEqRrKlPC/P3ulzeJIz3eykOyyjun8kK5vtyCBXb1/3M8Vv3
	xwtMEGv8kEPZiHYEjQmi7RG4G8FhUWg0OAOarS9uVn3S0OZrqxi0FhQPVfhacQ3J
	nYxYJiyB/4aGt50HY8/97hE0OCUWcqQc5Ylyk4AksZVDBUyPm9ThMulQiLRXYPXJ
	ZAyC8w==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd996r7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:29:47 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db0d4cd685so2892713137.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797258586; x=1797863386; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lmerqtetNBmZLj3/YIVcSPliubeelNN+kBnNmkXxn/8=;
        b=XYF723Xl1GBZDIavgWjUa7iwe3cX78htLpLQBiFHJebF39XXEP5/TbQZxoA3V/FvQw
         dqLba+NBXkae7xb3Mky1iDiJ5eEXV1yMUw2WAguaVgFqZyWO4CYjnuQ5u21AjHcUDoXD
         5p8bm/IISWRhaT4slX7CIfM8AnZb1BSG7WVvGzhJL86WvM/EWoEPjhAF1usiHF5LRZw5
         B3RWUPN5+t0GWwMLEAc5qvZIuchmMlJo8zvXhBptmcwmzoQ+UhPDf1/wWBgbJwz6K1R6
         1Zf928nNOrR0gq5jKf6HoYLEegJagdBVcVxizu9xwRdtWWcPl/OXUMkCWka4ZaGoMvEi
         gXBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258586; x=1797863386;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lmerqtetNBmZLj3/YIVcSPliubeelNN+kBnNmkXxn/8=;
        b=xMEEFtT383W/EpGC7RLWkoHGjtOhAiES7kT15rx83oou1CJDMEGydR5Y04fuJQ4ndf
         RxUV1OQ0vsqIWVTWHgTnXpBsK3yixN88nDHXapQ/V0RkMn/bkw0arIBKrAeTNprVhvlS
         HvQTRHAyUMZ8Twv3smDjf+XqUy7Fs+RTu4ocp3GtxIH66McuB9DpQQezpOb3dBP6FZfn
         +a1ch7/SkcOK2z4DLHmN8gboB9Is7L1LPzOGcyusgEnbYcKGqmeUQYAo/04IjxAbplFN
         8KfqT23nmiryUKhPOi/K2KxH1+pQE3Wy+FMKFSQkbLqr36YMuPC95CQkoLwDbRQv0vBH
         jJlQ==
X-Forwarded-Encrypted: i=1; AL+hErEZT5bLi/8vGouSEZUOz1MOGre3NExzCvWokXUktrs99YaT8be22CTLDGByjcbGNyj5o1Z6Z3DvlI7x@vger.kernel.org
X-Gm-Message-State: AB4q+uGcpWNnsGoZtr9LSM9ToGudba7FknhEcZLwCC98CF1dxsxBeh4w
	Hk5SjLWCfoFxOB3CC2qe9PV0f2f0Y+11pntgjvkdI75t8k6acHv3fan5fC6OewMuC36C7OCninF
	IzffdFvoSCCYkJqhuVIdtgUn5Hs7B6l+ko2LMhNHGvigSHA8Zn5YILKWURBsGJUivA607jAmo
X-Gm-Gg: AZFdTZfmnMixLlTQq3DYeA/mqmEs4nu9R3kwsTRgMLxlc9jQ8Zssdz2ETWc29T6n2+T
	ztRpOmkB/tEtezPPAsHr9zTgDmxCgyuZRTFmnStqbGBGlChZ9hqx2ZvUmeSrUHAV3DhejR4QLEn
	5pUJEuwO6p/m+0GLU/4tIgzbOXeoG0CmjX9RyClJrXGgRdNYFCfVMPp72kJd3WuWsOX3DbDmgR/
	r3ZQYfEWiv9/aAjKKK+UXSROmfQAo7iiBJcBrxQ355YxpQhg7tcOCX4VyVc2yA603Z8Rb0B2HoK
	OvC6h6vrm7NYEBYCUaObjCd+PlXwAJheoqdvkxOgn5/nnZjXclpVZArPEXU9q2xNlR6lM9BO5ec
	rUSwNpxEtda0bLEddsyX3/R/ogfxDe5Gc4PVlRjH+oStxNoOu0roiPn2GvXY8ren2NppUF8rtO0
	AdL3MQ/jLFm3Qs
X-Received: by 2002:a05:6102:e07:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7db88cc6d89mr3739112137.16.1797258586627;
        Mon, 14 Dec 2026 06:29:46 -0800 (PST)
X-Received: by 2002:a05:6102:e07:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7db88cc6d89mr3739099137.16.1797258586216;
        Mon, 14 Dec 2026 06:29:46 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm261277765e9.5.2026.12.14.06.29.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:29:45 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:29:35 +0100
Subject: [PATCH v3 1/7] dt-bindings: arm: qcom-soc: add Seca to Qualcomm
 SoC names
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
Message-Id: <20261214-seca-base-dts-v3-1-b0409c8f564a@oss.qualcomm.com>
References: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
In-Reply-To: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1726;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=pJ4sK3rzygUg3kgr19u8xu+pdljWPszJL93A9DJMY9M=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrH/1V1Ve895fiHwaBS+RhhgndfPnoaCVmxHHaB
 RdmIOb4xDSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCax/9VQAKCRAFnS7L/zaE
 w04/D/0S/1YqqCpJTwV7www1+8IVNTDEjylPKilGZEndjWmkgOZ+eZY9AG4vPEgAvwxP1wZSJ3n
 J3tiPhgRe7saWvIUK2V5uXRXrVrSnokNApPlNQipObvRvNDzHwvYHazvEPEooVH0MJirekxbKDL
 ZSeW2hp7PA4HIHB1ca1xMOqAej6yClBGj6ywSqZCETUQrddKusbRqpVjhUeZazizCnZO0hlFg18
 /Az/a7gdj5TJlEgTxtjmHtBviDGOh58bwG0uzXlywzqBKJG7vExW/bU+4qoD0v6pP7HLKSuJj2o
 M8py0kQHw9ZFEwMl4pFOTVW4WZGMjQYI4ZZOeCCtiYSPmNb4o60FuiAYhgueh4xIqTDyXegX7rc
 3VIKo47qNaxesqwKmM2RBFtoQnxACNc3TWBlLfuqRgFQHlNmAWaal7B2n6Zlqq0b5h5ZIjzTU3j
 B7hGdehtHsR2nJ72NnndMzTe8IMtLN21FpJYrY3DjnxaeP2dgNw4+lAsLBAqGtPXRTiN8tXEovi
 qtiklZRiQ98J7Zr2UDt4gRn1Y52fZYZBfFWwxwzVAF8oUnIzU3tlF9M9VioRcaYFyTuLwvk6Upt
 jUKXyLyEN4f8qLYBHRSPvpdrM3VWfVOTt/munhoC792bVS7ziHX/Ii1kZRp7xvDfnLsFGHLGvKe
 k93PpOnPZAj8a2g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1ffd5b cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=8l8wDyWti4VYtbCNNUgA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: dzDtT4UClLqAnpIhJUg60lRB_MLHaECK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX9X7a1uNz5+sF
 q4oeJ/JLHp0VpNG+N+8+XNVsqcZL9l5Kcje6BMaNKSGYMGvJ3PIKPnCT0INZWsLRzCZT/L6TcUH
 3ZulugdV+/0BYL/VVXIzcgtlrw0fbe0N9lkGdfV4E7nYMDPfH9AnOegcN3zSQKFPHL7ksugv8M4
 OyftqxLNx+BCaEiYj5EH70Gyl1ryeAWXBpBxWSeMGPEnqpJgc56851k7L8Lk2wD789CG7P9mYZy
 UR2fBjGLN8kHGhQrmYhCe8MwUL1fYbligzPFTB8FEk5SG3+6ZurKie2I0vlASY+Ux8u2wnl1nEs
 s9isw6L2w5gtj0+DO8X/T9UmqD/DJH9lCmV37aDribsLFhDvv9f/PJNvMbUf7/luRwTkG3RkkKN
 95KPMre13d130CspcAsxqlmRvlfbaTe58pZsOtpkdam3wJhdROs+PJ4cdtns94tJcG/kf3x6Uxj
 tp53FuEX0WPampP/pjw==
X-Proofpoint-ORIG-GUID: dzDtT4UClLqAnpIhJUg60lRB_MLHaECK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX9/axOwxMedFg
 xDXNKQXBfgyls6/H13QMv6GBDVfibYE5Vc+CQ7nUqWArfzHdcga5NvlYHVv+KyhZbfCJeeNprwl
 5PAqLmCYKeSIjITUSJmbNJo65Oj9BJs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140057

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Add the Qualcomm Seca SoC to the codename patterns, so that qcom,seca-*
compatibles are checked against the SoC naming convention.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f02c5e5be624bd77ad8161364ef62..d6032309e18548e0137994b3245a484f479ebc1d 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|seca|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|seca|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:

-- 
2.47.3

