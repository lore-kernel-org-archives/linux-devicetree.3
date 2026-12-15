Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341645;
	b=YvSfAaputVqg2rJZHU8+cLSo32hxLm0SKe/vQAd3JPBYsfxfRo9a05JuxW0/bu3BdDkH
	 xPmftrFsJSzgFaQX06RSE8PthhU0HSTD8bizXGA0pLqJ9SEtrW8+rYopJPprsoLjtGyp2
	 7prki7pM/g/E7oSInTd2ufBiYJyn0JRc4bLtzk13VGs6ceriXFqbBEoUifb4IuvLUPxWi
	 dKrdG7Bptte3DXhAKlZMqdR2TmSABx54vzIfWbrV5Xt2kGV8C+TyfxFqPGbQzrp6PhU4M
	 oup1ouVwzBDw5yupg15nmpSlxB9CSsyzPcSCTkLAFV5t1wp1PYFjjsdFJK8ZcLsca+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341645;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RzZi+eocWh/5sxmPfEeOGu5WFgo1YsSshTnO7yPTvbA=;
	b=WP6g7ahE1juvrHCcFsFTCluQx59O7kvW1Laz9Qd1liVPVBohcWb0XaR+LMlmj6iEac3E
	 3dX7z/fA8Ywntncq8xtLUR8yVFlDh5FbV4c+ouNaSsR71Ht6Zj2S4XQzoqpONPoH2pCFC
	 Zthho6AcWtBfUkyaWlh4IU81PGt6jwjM68NxjAe8fZUtKnVaUNM+naxw/JpivYcwUCbqz
	 szOZkJzqlKTQ/XP5GS/mASboaOgEiRwIU2xeMlDHrCd8TotzhpEKtMUvU4FC+64T6ZBME
	 AdLbqtMH4K4jvVFFb5erfqXs9A4cGRyaEMmNvDkvoE2nni6jOwdYgzkmCt6coQQWzLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MA3HNgEr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OdxWLnmq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449A2606A326
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 449A2606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MA3HNgEr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OdxWLnmq
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1qsN469255
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:34:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RzZi+eocWh/5sxmPfEeOGu5WFgo1YsSshTnO7yPTvbA=; b=MA3HNgErsAoOs4Tw
	84x5S/ZCHRlpvPx+r8pigJjUO45PwDjtxcN/X9NTQtS9NfDrTfbc9RuBZslQIMMC
	MqKajXEwq4S0ye5qFp9usLalo94BEy9ggMFnZSqV9de73aYAeCYFiCZ+3eNFoRsa
	MW5ZUpey6odnXw5qJ25Ywgsu2PW5egs4bojlp6H7vTvJ4Yy6b7r8JcQf4BdjtPNV
	vIOu+wLkoK7M1yGn/u+ipwTRICQWpS783mdRSEortR+GooqepMZdVOEtgdwhlkKe
	/Xck/5a0AiFMMJo2FPoRhj0uXSTdAuQ/rXS7Fq66xbpqkFQ4bGr8n9A3yc8C30py
	+nnfBg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgskuk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:34:04 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8ea828e2415so483370b3a.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341643; x=1797946443; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RzZi+eocWh/5sxmPfEeOGu5WFgo1YsSshTnO7yPTvbA=;
        b=OdxWLnmqJctI6e4SZYtfQ4SiM1OBmDej1eUP+KYipGDMmIgdO3cmfw6kOEAsn6Lzv9
         ghOUst99M7uEhZD/ZlZhpFCtBwBeJfUCvR4/NgWBVXJw6jrb6khiSTCodZEDTQhELp4z
         L3QkSpMPmdCbX0jBHiwwFCXxoovvfuFfsBDHn5UNiVBJuC5ka6S+fbPZK40/QPIMhBg7
         B9fBbl0U/FfijTioXsKPzErna9PWncqlpdmIY1pYXdLxR/6zgXiZ+xvxkHajxNzyZOp0
         XYHMCeAbe8kcwaqCKPWo7kcw67KCChMSm0xbVsum9GrZaOLe3TPTS0a5d2Ep8/9GcP6a
         hGlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341643; x=1797946443;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RzZi+eocWh/5sxmPfEeOGu5WFgo1YsSshTnO7yPTvbA=;
        b=dOIPdZX1uZ7Af9RRLjFHVbCK9ALCVdP1czDMN70r/l07DXENH6Qt9dBUtU55+onN64
         Ri458z7UQKrRek7J2WMSGCNQSvCaF1kPp5oZ+TxVhPDmT9p7FV+SIbVAF9nm5mtMT8Jw
         xda6bWC0ZDUsoKm2ijo+gPkOlYTjAdeZoZHR0ikwN5fVnTrsNWLfzAjhkWgXIM72kIDN
         wcTQaoZYSfevJdIufwQ6BhtcJx/WIVtFclfLDbNeWtPKeiDgJ+s+tWy1pv2NSdG2htet
         Ro0Ety3ZIxaEFTtOjNeI3UYK94cOA6aI59zZfzpA0XQBbhny05lJhuGOY9ng4w4d0bgh
         UD1Q==
X-Forwarded-Encrypted: i=1; AL+hErErbaDaR6nAc2qbEHLDdqrjnpxGkmSiTAPrLhqdpRz7ok2CtbR7vDU87lVk0UF/Jljw1FAKXMaKRqRj@vger.kernel.org
X-Gm-Message-State: AB4q+uHjwHEecW5VkjOvuAQ/REGE79gIp/cKfK14b/Q4yODZ34xeVfWB
	Ue4lodGMvYwbMMTfn+AC8Ey5YPBIA56kkkv6tS1d73hesapbdhSJOvbGySTWWUO3OPfX8ocQdu8
	XBdquCmV0Uzz2j3KHCQpSjExp0ywehuF5BE2YK/EWrGYc8Gl4pztIdmK6pBsgDZ1w
X-Gm-Gg: AZFdTZeIHez0frcle+qFtwLBK1lTsXVf2iCXt68VsZ7OWoTMnzdLIu5BdF4O8MlmLuW
	x5rjF/Q+PAse0oZQPXJ1qczW+jjNVl0ORXUkOR6IE7q/FStvX+brsWgtoWgrrKd3YuFKN7MwcuY
	AwQ99/RTZjU5OZSvcL2BlPTfEzrnmY1k9cSZ8/JXRPBgih9Kg4VUx2A4Sc/nODf1MfE9YMQ7pIw
	j5ECfQqoqwTk94iAHTyghQzYeAAGUP+99fE3qj9E2jzPwcoeTf72aNeteQi3B5wI6dvSW9szN2L
	WTkvHR1X65XWJrXvmck7pboUClm1bm2knjghSYmW6orjPFBxOiOmmtdCbbnAYerczMzLl1965sM
	AbMyh7BDeEOfTE8UlEzaCnJO9Jb84Uv0773vGMWkFNHY7+J6bZdFINIhlDaY8/muK/IcFBIx3GQ
	==
X-Received: by 2002:a05:6a00:340c:b0:8e4:7dfe:b533 with SMTP id d2e1a72fcca58-8e9ec05cd84mr7849234b3a.58.1797341643162;
        Tue, 15 Dec 2026 05:34:03 -0800 (PST)
X-Received: by 2002:a05:6a00:340c:b0:8e4:7dfe:b533 with SMTP id d2e1a72fcca58-8e9ec05cd84mr7849191b3a.58.1797341642648;
        Tue, 15 Dec 2026 05:34:02 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:02 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:35 +0530
Subject: [PATCH v2 10/17] dt-bindings: display/msm: Document A845 GPU and
 GMU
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
Message-Id: <20261215-hawi-gpu-v2-10-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=3018;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=gBiszdhARCZbyjRfNXLBljcupGb2eHpzcNWvkvvVr8I=;
 b=yuz+517HUZ7nBdrvv+2rtfCHt5NVPf8ZPHuDBroci1sddwg/mmc/W1c2SfuGSMxTpF13K7ZZ4
 y1eX60eQRYQAgXfdEarpaaGD2kkhNNeoIDw0LSZQS2hNvPs1f/zDKXg
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: 0apOi4kTMY8KqEgp3TBFZPB6oFT-bNoh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX7hrhJ3sYvCr+
 F+bWkYQbv8CAKKjAiroIPp55sXk5217DNT1nfWJKERlvtYpSZgEy9aJWTVHzE7MmgNsQI4fzU2Y
 Jgvh1PD0pF0PWWoctp+TIXjf+iajIOo=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2141cc cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=a9CL6ynMyDAoyjswVbAA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX5l3UXw9hiUMd
 kts+2nDXUB8ch4VxRIYFeB502WkmKesx/V5Irp5SMLcvCdCiB9w8tk5wm4rFcIfkjECwdmc6wLi
 ykZlq9a5IdDW2hzugIh6Uaq3KR7Nzp7otkOpaA5LOtXOUv/iu1R891+o0JOkCnR4yrSELWW/JRN
 rF4IeaSpwp0go2EBWfls8EEA9rsISRtS6f8Cwr7iFvDuMb7yJ3twkqB4dmyvnRblXCQH+/ZtRGe
 auucnrrcZSQ+LCNphd7LQbnDycxMkJKWE/dY/VB/sjZKPL5oeMSPaE+7BJ2Qh57TkDbz5DmT/cL
 GMnoh+lhh6eCdTQQKKJ+r+SupkaXTTqvVVWHh0PXio2+B0MlXA2urn+s5ZgzGRPPTxibVzdFzG+
 J8eK0xcT5tTMctoi7GVDOYcdePW7vAFNRcEWHaL3zM/VzINJJ2uePtsXu43hduIvIk8e42XI7gU
 fmBm86Zc59IsiYWfbxQ==
X-Proofpoint-ORIG-GUID: 0apOi4kTMY8KqEgp3TBFZPB6oFT-bNoh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>

Adreno 845 GPU is present in the Maili SoC which is very similar to the
A850 GPU, except the MALU block. So it has the same GMU clock list as
A850, but doesn't have the MALU power domain. Document this GPU and its
GMU.

Signed-off-by: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/gmu.yaml       | 37 ++++++++++++++++++++++
 .../devicetree/bindings/display/msm/gpu.yaml       |  2 ++
 2 files changed, 39 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/msm/gmu.yaml b/Documentation/devicetree/bindings/display/msm/gmu.yaml
index 12d9e959bb7d..b0f188dc7c5b 100644
--- a/Documentation/devicetree/bindings/display/msm/gmu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gmu.yaml
@@ -402,6 +402,42 @@ allOf:
             - const: memnoc
             - const: hub
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,adreno-gmu-845.0
+    then:
+      properties:
+        reg:
+          items:
+            - description: Core GMU registers
+        reg-names:
+          items:
+            - const: gmu
+        clocks:
+          items:
+            - description: GPU AHB clock
+            - description: GMU clock
+            - description: GPU CX clock
+            - description: GMU HUB clock
+            - description: GPU SMMU vote clock
+            - description: GPU MXG AHB clock
+        clock-names:
+          items:
+            - const: ahb
+            - const: gmu
+            - const: cxo
+            - const: hub
+            - const: smmu_vote
+            - const: mxg_ahb
+        power-domains:
+          minItems: 3
+          maxItems: 3
+        power-domain-names:
+          minItems: 3
+          maxItems: 3
+
   - if:
       properties:
         compatible:
@@ -442,6 +478,7 @@ allOf:
           compatible:
             contains:
               enum:
+                - qcom,adreno-gmu-845.0
                 - qcom,adreno-gmu-850.1
     then:
       properties:
diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index b6651ac84897..d5ac2774da24 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -414,6 +414,7 @@ allOf:
           contains:
             enum:
               - qcom,adreno-44010000
+              - qcom,adreno-44041400
               - qcom,adreno-44050001
               - qcom,adreno-44050a01
               - qcom,adreno-44051401
@@ -454,6 +455,7 @@ allOf:
               - qcom,adreno-43051401
               - qcom,adreno-43051701
               - qcom,adreno-44010000
+              - qcom,adreno-44041400
               - qcom,adreno-44050001
               - qcom,adreno-44050a01
               - qcom,adreno-44051401

-- 
2.55.0

