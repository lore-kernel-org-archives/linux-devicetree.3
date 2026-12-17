Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479824;
	b=U8GR7RH0AabqNwfn5LGp0PKM0cjQMQjA6ZodcB1TquZ1+OpFnUh6wPJK/R6iAmCckthH
	 Nv6NC/KThESMrIxoNHIjz/i7BnhRoJGKS2RdQDTUVEAwnkFZw/tWzR4mHlnfNFyfEfdTJ
	 KoQStYVgJsHVnJ65qDFcHzUVD8AJOzksyHJb5b4souvLWhlP/nsu5x2x2M4VhSfSLat9t
	 DisFK1mcRtMVVOtuJ35xz64xLOZ+rdAWsAuWvQVGHqnmkqJFd0D4u2hx9j7RzQ1dcHCGV
	 1q8XlfQPlA39FTYIQhs2lfKMisvv6uNcgTlfXA7/TM9mBLAlOxUzU6HbqqgjC1OJw7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=;
	b=A0ZXOL+kO2bhIwFdz6hg8e/pjmcBNHYloAh/Al+3oRPMwlBXjfqD55KvN15wa5opI/Nm
	 swiYB/nxmY9LhFU/F1LnbroFVjGO9H/JknRipmE02Cy5wiqFqni6iO69Jigz45gGc0HHK
	 GobzFeG6w70rTd4IttS+7E5KxwVllzErcJlsx3JQm/hfVRZTPlUb3+jUDQLBiAmL3Thig
	 41jBnZLlVSPJn5Xxix14rFCrezPPhucqOnvOujdEM+D7x6g/k1uYI6dPItmlbV2BROT8X
	 mJ0iUk5thD5oGhxq8xSe/3NZE48smaixiHRILCWgKV8Pw+ng6AG0KRP8c6QY/cO9KnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HBm5T78x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHEylAUw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A1E606A322
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A1E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HBm5T78x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHEylAUw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b0KW2231266
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=; b=HBm5T78xvlH4bzVr
	ghgEe9oeZI36SxlIOuPfV2ymSMz2uf2jPEgSLABHvl3sDzDQA0AsWvv3YyiT5iOK
	dyIJFcYVF23TZ10RM06OfHLY0ysg4GZmH+g1MkMrgJwyY0j5bnxVPrRBRtf2Vl2g
	J2id4aXWjAKJGBVUD8655akdcd/5LrRcmD6zXfVN6lRhPPuZX5lQTRkHDoFxT2Lk
	DTz4AJW204dw/Dgmt0ambocBijqt5Uw6cygj7rPEA66tVlHY48E0QD7OgKc/pYMy
	2qsNpPFhYnbj52cO72BuHjUXYCpoCi5bMMccAoU+Wp4ZHnQ65QAUsybAFT0L82N1
	dWRRnQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsuus8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:57:02 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e798e36558so222019b3a.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479822; x=1798084622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=;
        b=cHEylAUwhuQfVzF5ig/b9+RM8Tf1sjKcdC1G4rwslRVKZBqtu8EOpeVdbQwVwkBSOZ
         gyUpTFfoiCGhbpdtk7koaDxkDLXkatkAVbQevuo09r1vnY0SVWMbb+GAMAYjIsH6Kxj3
         vVD2a1fxNV32BlLhyXCI/IGuYifzz/3Zu43fAb37WgaUVsMb0ZqUCSHo53vidvbi5jZe
         1+Dtyjo3dx2M1hLHgsnJstcwBzQ2dGpSIk82q4SdFnql2zx439Fy6UbTDdwwVWx0AnoG
         iCZh0K57lEQ2nKrpdpi6qE6HjlWF7jEf8v+GhhueElyg38W3IwZ22BZlTXSKoRcHRa2L
         /ABg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479822; x=1798084622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=;
        b=xQQy67yjux0/qZmpjxDO6cEJ9v65/++AjbHMCqs3/hrikQaAK3qwc1MxUaDmrrnOem
         P/MZT/JE2u1Rekw6vx1XJnX2JGpSVqKgJnxpA6OT2rteP0/w24Lh3z0O3rj6yl+2nWcj
         kyqv5QyW48FZ33L/zWAjs17b5P6ZyHFt26Rqp6fVzlyNdc/i/5eGnnJ3PkM4byVG6i0K
         5hC2KCNisLR0nF8f3i3f6jfcDRrcSsRejouI1sIT0SJpNGfNbg0R58fT7bI/HDflHIae
         R2O7Cv9MZ+AF9/FXtpa3DTr+Z+vPQR/117dUsMCNgDBLOpOzj0JVTsF/bixWjDjLzrKE
         sEzA==
X-Forwarded-Encrypted: i=1; AL+hErGAh7k3O1sznxu1Qg9OcbBPrhruyqXdwLRmmLbBtqgAZcVgh03hlnh5asNyhL0YyB7CRmZnW+zR00VC@vger.kernel.org
X-Gm-Message-State: AB4q+uExR5lKJVK+eexjFBU0UgaVbz6fLtZVNmBLdkGcsv735tZtuOrU
	0MPS+M8wu0Il13NmB5aTEhE0qDYcud18cnrvogZ06t9kahtFXV3VeXKSOQGMb//IixPgvSHE4mR
	QtodeBimoCIiht8yJim/Hr+y1O8UG4TeaZR5lnaMHrIgNu0T3LSSpsCkA2F9+iAP4
X-Gm-Gg: AZFdTZf/a5Krqos2w27FmxzMFaDcKcTlIxGDESGu2ouZSejGZjetZHjwfXU2/pVJNJC
	/d8nHFVCtQ/9Mkf0qMdgm/wG/kvJwmivjD5bwuIcC3ZxOGqE/isjWYvsAA5pv9dLLbIcI/e7B/e
	37p3+dUCKi4oSW+KCKi62jOiK23v2BUJ7eLbdb1s+xud3XdT04AHa3EYcu+uEsC7OYPNvf3fDgN
	sR9ghyTLgJ98uw417Of7b8CSOwu5gqaeD+rgtE4sOo6X/EzTxFnkVTMiPmstQaM+SlSsTZsxtuT
	P3uzHfAq6qJ5EcXdyM0Yqb7oDx4tZEfKR/3Zgd0YzpznRZbkHOrIOfTuh4l09nmlfKXlQN+SAs0
	+erqY/34sgALnzFset2lcO/3sv8LyBHkw2vHZ8HcH1V5t9tycfEJB35kHXkWxnV/UwZhtegshhL
	Naiqv+8nmE
X-Received: by 2002:a05:6a00:1996:b0:8dc:85d4:566 with SMTP id d2e1a72fcca58-8f21141f768mr248582b3a.15.1797479822121;
        Wed, 16 Dec 2026 19:57:02 -0800 (PST)
X-Received: by 2002:a05:6a00:1996:b0:8dc:85d4:566 with SMTP id d2e1a72fcca58-8f21141f768mr248569b3a.15.1797479821666;
        Wed, 16 Dec 2026 19:57:01 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:57:01 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:09 +0530
Subject: [PATCH 07/12] dt-bindings: clock: qcom: Add Seca graphics GX power
 domain controller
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
Message-Id: <20261217-seca_clocks-v1-7-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b235d8e cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=hT7VRaO1qRQS3xTvMFYA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: jg2Yu1cmxg5K5Jb3XpDfuKxzGGhxQuCu
X-Proofpoint-ORIG-GUID: jg2Yu1cmxg5K5Jb3XpDfuKxzGGhxQuCu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfXx1mhheFHosVP
 513P+9MJ8DszlcQ7equNhFPXQhHsWwczk2DTrMaSYKablB8GYhLsA/0CRb0vCDmpKZTlWGNq6qX
 LKXKMKCEbA+h8Z7whA+1GPrlQzthiElkRI6pR6rtEP6Tsdu/Bx6Jrg5q0lSo1HgzL/Wghfk1d9Z
 XRWzAGNAPl2FzeoMZh7PlXSLWGIk0FBYM7iHguLWkC+gTukCuE8rOYPltdzLEMnV0YjRcIz3QKq
 3LyN9i+OqF8SPq8xFOZcQLeMrR8dYfmW/86fdmBzWn7wEG0MIsnjp6Jp1rgMuS1hIBeLYBocCf2
 o8zFv6ZZB0ixOhGMhIE3WIno9Duvfy677mJfqxJ56Tj7KkBPlSGRrobi+ikS0zbFVdLCfw4ZoPG
 zfx5dcG1yDFxILJiFo6PyL8lL+DebLLNtxn0v72MsarlIH4fPUuZ6SWBw9ZSw1/QkBifp0rMCaj
 oQneQfI9eMNkwVpPKsg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX9iLmM54D0vw2
 i7fB6tk8pshD+7ZTNujztFj3DlmovjMqb8hnXSAi6ZB5cB91/XsAd8Wa1BLhj8k1pnMnG2BjZlK
 GYlIz2ffC9dJ0/g/JWVfnvlotWlsP6A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

Add the compatible for the graphics GX power domain controller
(GXCLKCTL) found on the Qualcomm Seca SoC. Seca is register
compatible with the Kaanapali GX power domain controller, so document
it under the shared binding.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
index 94f84d5294c6df8d8c7ac28c26a89a27ad1b8ebb..29e018a9ec04a38d6944396f3c03dfeebf44ced1 100644
--- a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
@@ -24,6 +24,7 @@ properties:
       - enum:
           - qcom,glymur-gxclkctl
           - qcom,kaanapali-gxclkctl
+          - qcom,seca-gxclkctl
           - qcom,sm8750-gxclkctl
       - items:
           - enum:

-- 
2.34.1

