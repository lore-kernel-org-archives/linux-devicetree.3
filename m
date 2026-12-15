Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341636;
	b=P5u4/8YY8+YNfhGC1doN9O/fHOE4mKIndxpQjhocqvQhqGkjd+yPeiyXxuIteuUu5oKq
	 p0UHOtEWr0ZwtckakeuIM5WdXMUvHgJLBZzGnNHBznADr0vwOnqgTGcRKTMhBIA29W2n8
	 e1Tldyr+BCvot9UdSk65CJgfKdUmCXJ/yYks9MsBOs+xV8tRjGq4uQbkS++D8YyupyZ6D
	 vj7qleg3EPnbjX1zwYGeDqVbpS0PhrxxMwCIjBICqK0Q6HJmdgXnAjb+eADwzyPyeNLEb
	 MmsZem2qQCWlCRFp5WsIO+3vop+Wzfo4mzGNXU/0GJQYB/AYpR41xqPpnlWg6VFsz+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vGEyhegJEoZEMurV2EI087u5aw/+R0fQWRCoH35akrQ=;
	b=t7OkwbmfdTroJ+q4qbuui+ZCFq/QruBTRhOeAQeItGQLzSGEgUBdmBsAnjCl8g6B7Xst
	 KyVDC7RRk46yGAaDM//YQi7uJG2Rq5U+geoceeZBubcxE7xemj/G4KplnnFcZVbJFereP
	 qBo3Fkqg4wdlGdx1eVqqrvhOVhmZM49jzR8VNGw+IGWYRg6AhImp8cz/Ood2Dit8d1+qU
	 JMzFsBabVH37JO4V42NDy1w5J0Wj/ZarXgf44ZgpO2MBkaeFbnyvWTdmOiWUm+ax2fDAs
	 nst3Cm2cEW24a8FM/8uqJ2DfbhzYRfpDXPsVsziTKUfTDelwu8VNXpD/Fu4QuxGf0CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=huQVeUsB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DauDro51;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36714606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36714606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=huQVeUsB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DauDro51
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2aP82052210
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vGEyhegJEoZEMurV2EI087u5aw/+R0fQWRCoH35akrQ=; b=huQVeUsBALPmME0F
	TEtjwPSE67XvACgbZVKLDo4E+sHy8m0F0swCdLTeiNM6Yz8RIVmX6+hZafQoPO6c
	GeGYMPeR+HjMSw8Eage51/1t8EOGCBAk5c2oIWTnYaX6oJ+dQtnOU4Ih27sJDL/1
	RWKoMwuh/7gQnE8luWDG1bd9hsVOS36aGlkIOW4OrSZQ4WnTYsKRZT3HZxgURZ6v
	yoxu6yIY333UBXqUvd+nsJAsw7qPR7gd7ZGykXvZDhsMArx/mZoafsDEoz9z4NfV
	zi4+ONGkgfjrg6PRU4niDdwyx48vX3h5QkPEMf3Q8RW5GZKHJO+aMCe2FMun3pE6
	PcZRYw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtyvf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:55 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso975028b3a.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341634; x=1797946434; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vGEyhegJEoZEMurV2EI087u5aw/+R0fQWRCoH35akrQ=;
        b=DauDro51M2/f5AZzAPNE0hemmHsr3whn7fA4/yeZzqwJc3w/ngV2FO9Z3qHAGuoGcx
         l5YAoW1dESkI6ui8ElB1zPJgfqsSvs8Ok2j83Kfl2n4rio0BIIkg6i+a+XR3mc0nGQIh
         kHYT7mb0PP2P5jMrWqyzASqkZifUTsFxDevtWkdJqA8tJ22SM258J3V0Fo5vf4peHV91
         +5zQ1JtVAVa/Zq88JIDqEl4HOJ/yRRjW3u2PgJLr4pjJch4rsJsbyq+S8gljIxv/7F2v
         u3iG7NdOwxhStjeF1v7gqfx8iusYyoQvOeWDxl2jnipe/RsAStWqmeJBhDhvuZvczIbd
         z5OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341634; x=1797946434;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGEyhegJEoZEMurV2EI087u5aw/+R0fQWRCoH35akrQ=;
        b=ebrQNYncngOy5HqXA7y1eu9tFD+uE9eMI6jeySOaWfJMfa/nOXbxYGfkOUEHrZ6Pml
         8JZsMGr+f9kggFhrtekRi2qkavA1GQqg009qXou0YQ6wOlaxRlWllSKXptW52/tWdhKl
         YL0UKv7saKabrWzoN2BP+lA/JnfBLKru0EKV+2TOIgv0cw6Yj5Q8LS1qzfOerXLwitgW
         FbM8h1ePhyajg74mPJz2r8ILONBQYavD5/SIebAqLE2Mw9gghidQP6axeH5Mei80ioGT
         zMNfsHJ00nv4smkU+fShmA3K0DQ1NObw2QxoXX8ZG4sa9b2ulwueG4uCojsh0qi6BbLl
         avzw==
X-Forwarded-Encrypted: i=1; AL+hErEr8sWCTgi6ubneHOWZ/oaYV3JG6s1W7upRdJOVXl8IrfQVh6V0gu7si6L7XjmMwNTvmTpQY4+AvWC1@vger.kernel.org
X-Gm-Message-State: AB4q+uG8Sa+xUR82ti/aJQ8pphup4UsgjLWllKxUYv2wYU4ddkDZ5Dnm
	foGitIKl/7+s2aJhod0mIF1Ro7OoBM3/vzoHxYmT9NI7T4cIufGZF9J734rVT/yVw4Z4o2Wm/6l
	ntH4Cyf6q3rSBOSEt/03wXhr2vb8B2ISy4m77mgCYxUXQaJxzZCvOgCZfmQPpesmb
X-Gm-Gg: AZFdTZeBouYL0SCm96x57TqCpzzOfvgKCSNT4zyUp5CPleVA5bc9CDsA1U44CebaKku
	3xlFqUmU7B4fwN+HsdhbEZEl03ePAJx4B2tvW8IGiSHXiARwqYaIvGbZOUOhRKs8C/Cq1xku2tl
	l9Gtn+MERs+FLhXCLLT2AblsOB5N8YaIPKMqimM0Jj0jzhYnh9FcQ0oMjddw2kHGCJO7DoUGZhW
	Pdjid8uev95xE+lIrN/gi8ae10zI/rkV0/h4zaW51INcuNwkmXNxFqwhS/tPZk+CJcQ4DgXoiDu
	XkSQO0/SajARIZjBjwpojG2m7GNI/eF4c0ZtyGrCGKJHpP0Du/p7hT1kG3F8aoIHZfcsNED51Xg
	rx92WRIw6S5sq8tDcgJcHzD+iRdyKlM+LiUfoB7xscApSbvnsetV3sf41pRmXb6oMqOW1BYexWQ
	==
X-Received: by 2002:a05:6a00:1301:b0:8e9:3df2:d542 with SMTP id d2e1a72fcca58-8e9e9fe7a60mr8360389b3a.14.1797341634075;
        Tue, 15 Dec 2026 05:33:54 -0800 (PST)
X-Received: by 2002:a05:6a00:1301:b0:8e9:3df2:d542 with SMTP id d2e1a72fcca58-8e9e9fe7a60mr8360333b3a.14.1797341633524;
        Tue, 15 Dec 2026 05:33:53 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:53 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:34 +0530
Subject: [PATCH v2 09/17] dt-bindings: display/msm: Document A850 GPU and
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
Message-Id: <20261215-hawi-gpu-v2-9-25da554ab8bb@oss.qualcomm.com>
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
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=3722;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=Lr7xCrAgusSvbjbdxz3GsvSFDzwFCnxQ98vUCjHXhPU=;
 b=eBYCirgtqrcveKSIQ5JE+Dee8NimawkjF3fdv9SwJyI1XzTWxWd9JD4KTSWJTOTiQdrDQVipd
 Kx112A8PBNSBNIxw92DKaSmIfky3Ax8UE7AR6pYg7T/74c7j5rz/wEg
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXwNNpwDgcj5jX
 Nlopt2Bz7bMP9YhR0YI26kedV1qm3CwqJgY+EylR5WqgYx4TOad3/nDxCJj/EI0fasCzYHy/s2P
 IUNmX6PVP4MzW98WFEifzEsMWaqQ2kfVp1bITscQ01h6OOvAQJhpIULaVtfuYH6RLaxWzFqODZV
 zArCTcLjyxxp7m1mle5AIPQQjqXQTET7apJhuCCFq9JoC/4tkhyw7N1VpAb6xFPuE64Ep+v8mj9
 vnWPXCdAV5MYNv1t8pLjiEB3/78vE6IG4q2lL47U2Orm/VwMYQ/OI7BudVdoqvJA79us1E7plxJ
 oLsPIWdpMVz7fVgZiLe27Y4JqzAaJ1N94WDhal8NGbqwEh6fhtvfC1/OVb7B4XNlTnWmB4Cx/yd
 PeXhfm8i/9rzntJAKvxT8herNuEwbTzJeR2fO1E8u1p4itdEfMJQwwjlFJ1M4EqGKZBYTFKVQPv
 RsOMvo7dXfrrHaymLDg==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2141c3 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Q1FVK0DD5nmWnbWbGa0A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: X_lZP1gUX7JtT8JNhEZo0pSlJqKZN_1H
X-Proofpoint-GUID: X_lZP1gUX7JtT8JNhEZo0pSlJqKZN_1H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/8aHKABajs7A
 RzVuMnZcimOj7EwFngaGQQ9dmVBDaiqY1jj/CSFGN1YCbOHilQg0gDLhSCtry5E61tUcT4sXiKc
 hrc+BF3CSmAodXq9p8GXLru3b+7uQp0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

Adreno A850 GPU found in Hawi SoC belongs to the A8x family and is
the successor to A840. Like A840, its clocks are described in the GMU
node and it has the following power related updates:
  1. GMU is now powered via a dedicated GDSC connected to MxG rail
  2. An additional power rail called Bx
  3. New MALU GDSC which is managed by firmware, except in case of GPU
  recovery

Describe this GPU/GMU along with the new compatible strings along with
the new MALU and MXG power domains. Bx rail is completely managed by GMU,
so it is not exposed to Linux.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/gmu.yaml       | 54 ++++++++++++++++++++++
 .../devicetree/bindings/display/msm/gpu.yaml       |  2 +
 2 files changed, 56 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/msm/gmu.yaml b/Documentation/devicetree/bindings/display/msm/gmu.yaml
index 8e040e654876..12d9e959bb7d 100644
--- a/Documentation/devicetree/bindings/display/msm/gmu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gmu.yaml
@@ -55,14 +55,20 @@ properties:
       - const: gmu
 
   power-domains:
+    minItems: 2
     items:
       - description: CX power domain
       - description: GX power domain
+      - description: MXG power domain
+      - description: MALU power domain
 
   power-domain-names:
+    minItems: 2
     items:
       - const: cx
       - const: gx
+      - const: mxg
+      - const: malu
 
   iommus:
     maxItems: 1
@@ -396,6 +402,54 @@ allOf:
             - const: memnoc
             - const: hub
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,adreno-gmu-850.1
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
+          minItems: 4
+        power-domain-names:
+          minItems: 4
+
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - qcom,adreno-gmu-850.1
+    then:
+      properties:
+        power-domains:
+          maxItems: 2
+        power-domain-names:
+          maxItems: 2
+
   - if:
       properties:
         compatible:
diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index 3c90a09febe7..b6651ac84897 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -416,6 +416,7 @@ allOf:
               - qcom,adreno-44010000
               - qcom,adreno-44050001
               - qcom,adreno-44050a01
+              - qcom,adreno-44051401
               - qcom,adreno-44070001
     then:
       properties:
@@ -455,6 +456,7 @@ allOf:
               - qcom,adreno-44010000
               - qcom,adreno-44050001
               - qcom,adreno-44050a01
+              - qcom,adreno-44051401
               - qcom,adreno-44060000
               - qcom,adreno-44070001
 

-- 
2.55.0

