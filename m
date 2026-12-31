Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693045;
	b=e4mItVXGyoir4hHgOx042s8NtUxPw6rctN1fd/V+vXDRILkgsl5kC1vEFcrmxbnbosNz
	 qvKfQwB8fLeEhMcHjMWBRB02uj0TnQyIdU8Ya7jgowaoFpbMGmGT0QUcX7WJT/g0GK65U
	 51G4wIZGHoZ2btfNCvLv+nfiu9QrzRT+UgxF3awR/p0pWsmVX5KnVpmaU5vWSD4UACemu
	 7QHauXU4yGIku6mybjLMeNDNglcuw7yUTO4XGSLhaHrTbK2G+gFuWyXRNG8BNFNyqER0M
	 rwQakLl3bkdtD5KqrXGDw1Bj/p3yy+2nM9LtOoqRGjQ635yi4geQ++/fuqb4Yy/DUfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693045;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YEZLZVZI3QLWse1BZI0ycq4r1ZCSE/hjY+qCq+OlKQ8=;
	b=vAXZoFsAVpk7YEKaAFuq6tdpX+yYu+Gi+Z1FakeiiAZvUXoflJi8Za2niTdQVCKMfxD8
	 RgsPVVSWcLGh4Qi3VJ0uWO91B6GHWa3fkyOLP28GIauujVAbWX4DBzsMiXUvf02D5vVZn
	 ykpxg2vhWOvtqiLkitRwzJmrMVuFINEykYeBixfBVPcYyzwb/lYsdo8+ycSeWfXBTs+2n
	 tHdcJiEG8RJl6NSJ64JDFDe/NlXF7c6gFzDY5eUXdvNCijv8IDY0QKmXhrXwc8+DCOnHl
	 cdkGyHIlo2s+BCf3jdZZANsOyUHcYvTFRs9jiAvUSIlTZ+lFjyd2cywOFT0Fv85RPzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TP+DY0pf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FfP9T57b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB207606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB207606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TP+DY0pf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FfP9T57b
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26P1X2347258
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YEZLZVZI3QLWse1BZI0ycq4r1ZCSE/hjY+qCq+OlKQ8=; b=TP+DY0pfLyqoCinA
	oHuqUI/YY1VxmQvpddhwQjhZrtuppM8xSuYy6Gr9Dh9m91OZjujaMI7d+qB6Xh1e
	xJww5EXQ2ImFirjikGEquriFpwhgHI2NkU64pOGIboS6cpE5gh7kUBfVHlpSqVMN
	c3AvlHhfW9W+jjha8jvZhsvkwh81gamoj74+NE0C2RO/qobBjdWsyKw7QXN5gCcl
	/TEKSJgXzN6+iHhMeSiCA4QKKnJ+3iKjHoJLw99umjjmQK27acwYr+cqdAtC4wnW
	JNeP+rnpeP2iVN/yRlngrdRUw5veY5PCUArA6wncYFPe6vQZ6wScB0nxiVN9ooWG
	cnj9BA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawmfgs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:22 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbdf41fc50so7941220a91.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 20:57:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693042; x=1799297842; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YEZLZVZI3QLWse1BZI0ycq4r1ZCSE/hjY+qCq+OlKQ8=;
        b=FfP9T57b2Fh5D3bH0xrMr0YdeAzGDfpdRhmlrLSCCS6P8S7yqg4YdCGInRZ5rpLeut
         4Wt2zcWXSExwck8JefmeAAlsrRtdwYfGsqCWkf1cqzSNDBxty98omGNnFSoM+BZ3y5RJ
         Iap7tEnioDfx6cqLkAD2/Q0A0sqm/GvDLRe9n+briigRFgcl1KnySZGfwJp8ri5Z8F53
         n3aDdJlO1A9vorBtCRxJB1GvP/lHs1mhC7yQDDhs2TAahm/j8ByNDpcjJL11Y/ZhnJZr
         b1yjjDKMh2Gk1Qn+nX1YaoXRetjuVVM3Jb9Af5UdJIJm52wPkW30qgcJ6nOcDd8DgtQM
         bnfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693042; x=1799297842;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YEZLZVZI3QLWse1BZI0ycq4r1ZCSE/hjY+qCq+OlKQ8=;
        b=0oqNSebJ3Nj8BDHyGk5cWmaf800+f1iP1UeYTIJCMxuNjJKXr++vRDALzuD5hfTHxa
         EjAeit/YYB1AYOqqocnHHkNaqP+asWtUpgCoK9g4r0v8jMqSb9iVEeq+F/oKijwHK8eo
         64bfQA4JDkrqhDoLv5ercnbA3z5p2jyt9jV0JYRuydWammXUb1Pr4g31ZK9dss6MKED8
         GwLhsfZ87wW3s+v1EXAGe8HxatLzqW3wywY59D4T9SgDsLpK41H6JB4r0bjhGt01QG/A
         x2EdocCPfnbZaglvZx2p6n8uzfe4HVSBn5/7/IC1GyOb/tCjv6v8OtiOMb+qX9RTb5p3
         a7Jg==
X-Forwarded-Encrypted: i=1; AL+hErGMVULjBgO2pkVsiYonHsE7VpKlMoJgkkUWySpYK7HfXWP3fTQ4B1ILrv0w7jXSh3/j7w3B8RRNIofI@vger.kernel.org
X-Gm-Message-State: AB4q+uHqZSIZoqLtx+UuN1nMjLx8+kbgIGvwkDYJZg85xuVx3+obZokW
	aKA2WqZAgUFS7DjuxkRq/BBMF1gBvPjF0wZshpic0yAcFDMKeXo7mpG3cnqEhLLMxs5QxQJMyWe
	mwAFlO1JiMyIpjI3WaLy6gJJFpw7vbosnR8MeC+viCgSJpzv475lg722mFNmZ5W/7
X-Gm-Gg: AZFdTZdzAArU+4KBcJor9QAwoGnWNS/4s0ZVWsZUE8Ew3K6ZOr7wcsJbFnxlS8KFi9S
	axN/EjLnFOSEIfpMw1Dak9P9pM5OAMG6/QXxmvOP0tTbnHMv/OTYMsZQx7MydaqZCRumJb0jjND
	C5CEYevNycT1qMDhNhzfN7fmVzUn5jWYQFoIXO+HBvAzIGDV8e9MzjoD7TKFUnh8QI4SIjawIVZ
	qACighgMxP1w/V5bt9SG83L6DiQSug40f4y2KHGjs172GObhDJT+DDI8A1hzFZXiIAVqjX/Q+Vn
	5t/l8vKzbu/wI0fOUXo8ElJd3PMB+1hYGB+edh0m7+hBRBfAiuB7ZnFLuxDbj55/kApT+eGgcE5
	0b3shCqB0YcNLht8fBIgKF+uzLRrAMnJRb7LQmB8jyGEET593OYif32E5LpUTXJo2EFt4/W9DsI
	T5JOrO9BZz
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id 98e67ed59e1d1-3bbbbad09b3mr23237214a91.62.1798693041995;
        Wed, 30 Dec 2026 20:57:21 -0800 (PST)
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id 98e67ed59e1d1-3bbbbad09b3mr23237188a91.62.1798693041568;
        Wed, 30 Dec 2026 20:57:21 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.57.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:57:21 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:28 +0530
Subject: [PATCH 06/10] dt-bindings: display/msm: Document Adreno a735 GPU
 and GMU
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
Message-Id: <20261231-nord-gpu-2-v1-6-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=1952;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=/2ydUWxR7N/+g9TpKfyKMW4JLUaQgJwughwfAnq+3TM=;
 b=9sadjJYKiSByUS6BIfPd5send+KZF531iAkBHSo1EVrIS+YP2AVz6O5ReFI3GxN3SnQPatLV3
 C4hnZmOdrA0AhTpsae41DYusZ+oHSY/IaAfunQYDBBD07zJjMb/dsmr
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: sLFuWqSVmJ1b735gpyCYwPHjwbxL1muO
X-Proofpoint-ORIG-GUID: sLFuWqSVmJ1b735gpyCYwPHjwbxL1muO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfXwbb7LQ6y0uQv
 XDjML+R8bbrMxK/77CFzD/yGFxJtgMvH3hUPa+rFbybP9K5PZCV/Obtv5gC9L8ZBels2oS3dLs5
 H8sjxDUJ58aq1Q84zbpgpZBDgHxhPPA=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b35e0b2 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=RKY47XI1zMLZdt3AztIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX3bwcY6rV23Yo
 yoWRqsl0g/cc1wzNQz55IViK6GX4A1DnROdo/fxCTVkCCg7vxnXsv3O1lhka6+YzugCmZ68ycuD
 X+wauWFZoZM54u9g+v39/RoQ+vvIux/ajBN7k0cGuUHndw3ySd3dm8gNGOzV6NxJU11RShxrx6I
 XvmJpRvAEMDRVymfim00NDLV1Qp0AjeHg6SyFwb/xcJYmwtngMFtA8e8bA6D2lzRDcGPz6nvhqA
 0kO0HAo0KihunCkVXwAieC8mIXbGps5q1S1+jxedVd4d1AyjhCpo0i1MhS1Hp+mmHGxzal7/wk+
 lffJhqc7WR9q67xPWLOnJFp4WjJ7XIBMDajnXqq6R4APeOaXll1iTxkC0AacKP2y/5oRpzl88ag
 R7uzO/leImVF2w3aT6Q6fE7/7zAmW08omIi62+CbhBjRzIXhL5pzo8tvk/KayvIFL7NztXtINGN
 qJ9VwVH9/GEp3Rg1AqA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

Adreno 735 is the second GPU in the Qualcomm Nord SoC and belongs to the
A7xx Gen2 family. Its GMU has the same registers and clocks as the
Adreno 753 one.

Document the qcom,adreno-43030e01 GPU compatible and extend the
qcom,adreno-gmu-753.1 constraint block to also cover
qcom,adreno-gmu-735.1.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/gmu.yaml | 5 ++++-
 Documentation/devicetree/bindings/display/msm/gpu.yaml | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/display/msm/gmu.yaml b/Documentation/devicetree/bindings/display/msm/gmu.yaml
index 8e040e654876..9f5423fe3381 100644
--- a/Documentation/devicetree/bindings/display/msm/gmu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gmu.yaml
@@ -305,7 +305,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: qcom,adreno-gmu-753.1
+            enum:
+              - qcom,adreno-gmu-735.1
+              - qcom,adreno-gmu-753.1
     then:
       properties:
         reg:
@@ -334,6 +336,7 @@ allOf:
             - const: axi
             - const: memnoc
             - const: hub
+
   - if:
       properties:
         compatible:
diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index 3c90a09febe7..b75d8df2bf34 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -448,6 +448,7 @@ allOf:
               - qcom,adreno-730.1
               - qcom,adreno-43020100
               - qcom,adreno-43030c00
+              - qcom,adreno-43030e01
               - qcom,adreno-43050a01
               - qcom,adreno-43050c01
               - qcom,adreno-43051401

-- 
2.55.0

