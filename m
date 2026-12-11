Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984749;
	b=b/5DzmqMGhC8X8OgQSwXaNp4sywe6tIfKpO6P2MtA7opHlXP8MzDzW4ahCSFzG+VTHI2
	 zod/O0x9u4TMLHdELPpZnC8TGE44y0f3P2qRcZSQ71wpaCO4IQxMBWN51E5ivYKXXLqCR
	 CyN5qT5a0GRx7BUxg9xbFLOXtMhkge+3tetJqt2d/kyQ9XvTN14xGcegsEHmV2TG+EyO4
	 w451RUs1fqmzVuHEAaEwXSyWOSXK1hoTdHtrrb8fvh2Auw+VDoTrnlavKaoOJdksfUcJi
	 BVmCMtPQnP5NiwJXL0SmiTuXOgVl8Or/ofRYbbnUT0NBmfXeWqVICj2h72/nQt97OKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2RYBj/Q36tSJeR0ViBGXUv4A7DUcurM7KZGakjm04JE=;
	b=zeNGHNfYHKMI2Nju8JGUsz9yycP6AAFYQrRTSS+I5J9xLweF/lDMFcjaSGS1VxZ1h+F0
	 dhAa7T5sy4H3sDmld+a9/5cfXNQ+BBiM6KRk6lDOhOln4MrlfZ9cZyh0zCjOWJGFutnvz
	 +l1wCpAEZAJIwID9+bI3gWjbLj1UINqypaKM4k90XgMtMauyTmjAyj9en/3vRoOmpBbql
	 NzPCP7fbrz2tVqhFvZCyEGT0JENz9yJngCO4s17nDJcT32HMA82JX+I0qos97qbngWHS9
	 GaeBcDsZleHsbp0RzBzHXkk7dYe434fnuLMtVQvYvBfUTapz1DwQv/dghPfw0P7NJfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+QQ2zEk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fSz5vzBv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FEE606A33B
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34FEE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+QQ2zEk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fSz5vzBv
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAiu1473768
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:25:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2RYBj/Q36tSJeR0ViBGXUv4A7DUcurM7KZGakjm04JE=; b=V+QQ2zEkR/xQKAQQ
	1lkD5ehEDvqRRdKCet+kzCDom4Q4hYrRSPQXET/tn/lrNoCHC+ud/ZfAqotnozUM
	TEE+9/ydEJT1mUSVY2KEwpgNFrvyrEqEY0wxJM3LIgKi7MI3MwGFGsO3F5mTjSqP
	INx5L31MwzELkiXQljwYWmHMJNjuM+4VPZHLW6w1jcbc5DxWu+fGYhduMw44DBgj
	CLVLOCA7mFhJAdfdsOB0a8Ejgt89D3o/Jcm2rLbduyIuUtyVMj6jRz9F0hi58uSy
	DZ+dFG+9MvhsXgI21CgQyHagPRmHKw56dCRM25Dx0wiT8WHFIJnWzgj5AlFobFsx
	b2Qq6g==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf0v28-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:25:48 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921df409d6cso426376d6.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984747; x=1797589547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2RYBj/Q36tSJeR0ViBGXUv4A7DUcurM7KZGakjm04JE=;
        b=fSz5vzBvY0K9Jimszr2ZI6xLWcxMjFILleI3bgmtNw8z0fW4FZbGBDHC1QPBcI6hJv
         wIaa7yRR1l17TvxSyYpppOgpJ7uX3gRGqg0Amwuk7hEy4jiDnqxj1oOwPqx9DKK+D+D3
         A/gcpFfLs7QMpKnTDe2GpzZveyhdF1V4v+3Ke2/qExrnyY221+WkU4GFz627Qz1P8iPY
         eCy+aSNJdPt85PAR8yzjQL5g2esChYSlBnxXf6yu1iS9wthbHslgDNhK7+hkSgr83BGF
         g08k2ZzZIsbsej8Sv2PI5o8EOx7tecAL5mmIU8BzKqwKdTJEQ5hZVaVgeVq4j1ASrcJr
         nQJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984747; x=1797589547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2RYBj/Q36tSJeR0ViBGXUv4A7DUcurM7KZGakjm04JE=;
        b=jAzV8BRnysdFyGbqf8jnyUP2kWj+OrXHqUpw+qNKq+QkGaUUtZ2mEAcnw18GUArNaF
         2czhjodD2P73Tuju6mjrL7MeV9x5j2xecq28TWaWrlK+nTr58o8nDOFYrINxwqmzhxWQ
         wE9zDAp85r6hnm4PFfZxoHS3/t/UW82FY0cQR4zvjDUui/5S8n3nK7A5dejNpDEw4Nin
         L77hoMoEVzKfZ2sG2VSKTrJptd/PzQQy116zE91IO8TOnHE+gqrT9p4dD3leo2K88T8Z
         NsGc1e8rVpZtoUw8gE5N1BBFfHKEU0YaZEXuRpS0ZUD8gsA+2e5EMDtf3aoW4ZHNhIfl
         ramg==
X-Forwarded-Encrypted: i=1; AL+hErEg+GiCnU8tMfKLBGLO1CFJCZi/ajsYAjSusNw5pb4wY5mKrG9rD/W+XfuBXtMYHRodbkVB/ZakF277@vger.kernel.org
X-Gm-Message-State: AB4q+uEXQytQNk+0kd9yE0p0pPjPv75Z7L12mN10WPOwNSyzBVm5tDiq
	h9Fzua2S4nW/S275LXSid8h6SZw6EYrzqPFM+9ajwO5iNBXXSpu7xmLgztH4aDQUbHh5InJ/jPy
	4Ap6PeAh2jMHCiHCxVKQnhfLMiJuNctnlSK893Ulb6C02JWMuzAhCxnBh/Y/Ik7xJEqZJ36DE
X-Gm-Gg: AZFdTZdm9+0nKRG27HDalFJoZ9LIb5dpk1zGF0itWdHzezzau5MEsEl2dw4SxMJOlta
	pBcqXd08XUF1aXoQR4GEBRV0p1kGrGhftzNF0U6aMnITXb88a5SuJBz5L1AHnlvaFTEFVyU+BMT
	lHjpntaqSdiW6XwLoyFGHQ4qrRITtnvm5KtlYk5VFseBbRgK1zp/l183Dvt2UYy3vPD+WkqnNBq
	g922tA5WgfzkC7lfZzcXuM3P60GUOgi2RMfKkqr7PBMI6rI3KpvgmGJ1OmSyscYl08GC8q7LYAa
	TVRm5bpa9inSIVfNZhrzoA0ZSLmm+TiiUrk4ZCtvH5FtFos5XPu4ZhANxFaG1wqGDGfvVpjFbAs
	7ieSh/iYnbkmbjtkumVeUx4zJcL4VRubfG+lNcJgv9zhCxOwx4DB6sllHQDyEFIlg87UtpblEsk
	uBDOewIJ0=
X-Received: by 2002:a05:6214:27c9:b0:921:223a:fb7c with SMTP id 6a1803df08f44-923e44d2c71mr38774266d6.0.1796984747395;
        Fri, 11 Dec 2026 02:25:47 -0800 (PST)
X-Received: by 2002:a05:6214:27c9:b0:921:223a:fb7c with SMTP id 6a1803df08f44-923e44d2c71mr38773876d6.0.1796984746959;
        Fri, 11 Dec 2026 02:25:46 -0800 (PST)
Received: from KDYBCIO.eu.qualcomm.com ([2a02:2a40:15fe:b200:21bf:2c0c:798d:29ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a242sm4641578f8f.25.2026.12.11.02.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:25:46 -0800 (PST)
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:25:40 +0100
Subject: [PATCH 1/2] regulator: dt-bindings: qcom,rpmh: Add PM6450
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
Message-Id: <20261211-topic-pm6450-v1-1-ae42ffce37d0@oss.qualcomm.com>
References: <20261211-topic-pm6450-v1-0-ae42ffce37d0@oss.qualcomm.com>
In-Reply-To: <20261211-topic-pm6450-v1-0-ae42ffce37d0@oss.qualcomm.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: SignKirigami <prcups@krgm.moe>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796984743; l=2185;
 i=konrad.dybcio@oss.qualcomm.com; s=20260604; h=from:subject:message-id;
 bh=dH+9lJRQUU6d4/oUzVUxjtGRJV/j4s50ZDXiWjqhvo0=;
 b=zmDMwbJ/Td/PDPUYCmSDAb8uNdBnY33ayWeBRvB/DRld7bYAPZAy37C4RXmrmc9Kg6k2tsoXo
 KJdm3H4yS+ZAG5/QXzXwjCt8aT6UGHFZsynizNnQ/TyRqjP/AJOFHto
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=SGRRMmlLTuP/lGKdQ0f4KPvxn8VVsXtXaTpdGc8i82c=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX3lPL733QNQ0o
 VwcRwqtFwzXW6FL3n+L7Lh3QDzVofqJR5KlS814gncgdjL3RogyjGF9rAU7pMOC14l+wGrkMF5q
 hZTeJj5NTtEpG7UIjugP/o9v2nCXmxw=
X-Proofpoint-ORIG-GUID: yN-4IpSqqwWCBca1_KJbid49hTcx6QR9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX9IKq0d0It8t3
 DfoJHNlJQBwuAoe+KaztZ7wG85gAPdrajP2vYLTf27EH7O5dMfCEMGgXoQBTv8s/mXi8wDJa8GY
 npoopzfXvyVoiG3Lqf6yzvUilIksVlD4nn6OBgHeh7yJuxbBmiedVLPTQQCOtEMUlhPPuaM8IjS
 lGjINbQEh71DFwkaHutOPuea8810RiND0PyjeRLGcrAAHkUQpYfTFjCYGzbubWVke4UV+TZPw5W
 tOuek2AN398VMRKLsopWiT+LCZ+x2MYmzuFdnSb3uVvAXtI0yInPtJwNaLcTeSHKoG+2Hv2ru7x
 pAI7q+8o48hWkq23rZKjzYmY2251529IT6pSdh29YJ485AzmNtYo/flP0EuLNLWaSyO6hNSS2/g
 SiiNtXdSTmjccFimXz2VjBt72Uq70cKcN9mdXIMl9ymMkLxaM1IQWcHtZ0pJzdGMdJOumB8Xc3N
 kxd9HFM+XcdtusoXucQ==
X-Proofpoint-GUID: yN-4IpSqqwWCBca1_KJbid49hTcx6QR9
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bcfac cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=U-XiZE_VuMsb_NAU4BQA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

Document the regulators found on the PM6450.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 .../bindings/regulator/qcom,rpmh-regulator.yaml    | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,rpmh-regulator.yaml b/Documentation/devicetree/bindings/regulator/qcom,rpmh-regulator.yaml
index 9115885e7985b01fc04977168397888eae1485b1..100524b2bf5d7c5e8719def765cc9d681935299b 100644
--- a/Documentation/devicetree/bindings/regulator/qcom,rpmh-regulator.yaml
+++ b/Documentation/devicetree/bindings/regulator/qcom,rpmh-regulator.yaml
@@ -37,6 +37,7 @@ description: |
       For PM6150, smps1 - smps5, ldo1 - ldo19
       For PM6150L, smps1 - smps8, ldo1 - ldo11, bob
       For PM6350, smps1 - smps5, ldo1 - ldo22
+      For PM6450, smps1 - smps9, ldo1 - ldo28
       For PM660, smps1 - smps6, ldo1 - ldo3, ldo5 - ldo19
       For PM660L, smps1 - smps3, smps5, ldo1 - ldo8, bob
       For PM7325, smps1 - smps8, ldo1 - ldo19
@@ -72,6 +73,7 @@ properties:
       - qcom,pm6150-rpmh-regulators
       - qcom,pm6150l-rpmh-regulators
       - qcom,pm6350-rpmh-regulators
+      - qcom,pm6450-rpmh-regulators
       - qcom,pm660-rpmh-regulators
       - qcom,pm660l-rpmh-regulators
       - qcom,pm7325-rpmh-regulators
@@ -203,6 +205,29 @@ allOf:
         "^vdd-l([14]|1[1367])-supply$": true
         "^vdd-s[1-6]-supply$": true
 
+  - if:
+      properties:
+        compatible:
+          enum:
+            - qcom,pm6450-rpmh-regulators
+    then:
+      properties:
+        vdd-l1-l2-supply: true
+        vdd-l3-supply: true
+        vdd-l4-l6-l10-supply: true
+        vdd-l5-l7-l9-l11-supply: true
+        vdd-l8-supply: true
+        vdd-l12-supply: true
+        vdd-l13-supply: true
+        vdd-l14-l15-l17-supply: true
+        vdd-l16-supply: true
+        vdd-l18-l22-supply: true
+        vdd-l19-l23-supply: true
+        vdd-l20-l21-supply: true
+        vdd-l24-l25-l26-l27-l28-supply: true
+      patternProperties:
+        "^vdd-s[1-9]-supply$": true
+
   - if:
       properties:
         compatible:

-- 
2.55.0

