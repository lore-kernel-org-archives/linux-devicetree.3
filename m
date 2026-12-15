Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341565;
	b=ir4sm6/Gr//WJ9wT+LOPpw9mn+KHMdYft/wFscZPmxdy0t98u047wdhBZOs4DtJnTiOZ
	 w1i0PqLV3W0BCto4NnD750k1Dfgta8SwxEr8iIKjA6T2UGoUWdP+fyH+Cf+gaqGT+m57V
	 RZZjWt9TucEN62PcjEZ+6DpqVWxF/140MXFG6D6bRPona5mqQ8pge+irfAbhg2XGN2Uci
	 BUWKl/2WNF2F2o/b/s72rjcoWt0tzmYfDsSf4vnWDiZgGl55nWJi9LIAvZNptk0qaYw59
	 D0hbqzX1x6U66QDLtT39IHWHKHPRjDpz3NllFAFjwpHpce/7G0629pSz1nxoFM3QbMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UsiTJN5GRtxvThdn2/QShrTYQBbHSptkVEDz1ZScnFg=;
	b=oVsvMda0UDhYEhiIm7u9bNLEwIiPLEjrFfYzvqS9eEyfMKyDdU36xnWZYUnLWJjKljv0
	 FIIewk9RyWaABMedSMUq07fBqNyLKaJSNBM+KbrKIyIEJCKHb1RAYQvUnXO9sz/OXVPG1
	 J/baEYOS+LzniRfZAxTm+sBLeyz4+XdZ2+jbxG+i1IMtEboYS2E1LKxEeE4mtaGq03Nil
	 XA7c2Apc3tDmPqPwIzqs58I+thPz3oa/lrhWJKpp9mOFnjdQUqV9V6VgmDXWDUGoxD56L
	 yvfriyGKVRvi8HR/k2Zye6eLZNL5B4kcguPERAzqteg3euMQp39YhHvF/VEnVZiMYug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IvlQ4IMv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZrQ4KPzG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B7D606A336
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B7D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IvlQ4IMv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZrQ4KPzG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Tul065257
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:32:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UsiTJN5GRtxvThdn2/QShrTYQBbHSptkVEDz1ZScnFg=; b=IvlQ4IMvuOu1OIdI
	zuTv0Qcuu+QELZH2VHKhbzpiYqnwrhC5uTeSILEd6Tru5GZGUqj89DaiOFVH5BHh
	0PnIDEUPcnqO7SYKyU14yLaT655bftFI6ZBtWAJyCn94G/wmWqca9ask0JU6C1+G
	6wQv1610knSs1Mk7LH5tNb4wfvohHtCWQJo/Zge3aqsMBPu2YfYOp2ZC8RgIhSE+
	B0Vdel/zUzOrubzfN426XzdMjapNEnYnSHoNTc8UfMMxC81bBPMKH84ZhGtRgWbT
	dsRRK/FZ09/4bPJP3iTjlFUR45eHDmsNXqsOhcVyH9v7mc303rSq6KCOeZ1hy3B4
	1L2eDQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52gxh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:32:42 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b930598cf0so1272917b3a.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341562; x=1797946362; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UsiTJN5GRtxvThdn2/QShrTYQBbHSptkVEDz1ZScnFg=;
        b=ZrQ4KPzGbP8DdVS+nTIDGmIL9PcXRlnYuY/iZ1XiTQPAIdmnMcYHYRNy+WAWZ04Ecv
         zRgalmh48N6mMEMzAgZsXimqDq4N8cLXFLZP8+bkLg1e3lT7/qP+WeyPCnJv/oCRFcXs
         8ob2jKD4syPLgEME4ECOlYjJ4oDhu0pNilx1ZkJQ2BVzxQusPLNvA3DWC020Eb1vCDGJ
         kKtLcRpQOzgBVCGbHmLTHKzQ+XyQF+d2BPJg5uu/RW5mHdbOIjWnAk2ykn+ISa9PS8fe
         YM3NUSw5yZGTNpZ9zoMfLv8ZIWuPM5FswNnlnwrpFYj3jstzL4EL261C7ZOxXDF+G42U
         tfGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341562; x=1797946362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UsiTJN5GRtxvThdn2/QShrTYQBbHSptkVEDz1ZScnFg=;
        b=x7a+e9W7DZGcxaEhgQxU+Pe7x5OxKwHv6wZQvvO4S6VQXrkNnriXg6SuliE8hKfhDC
         6rID/d5eyzn5Tkg7qpD7NiQI2yLw40GkW1bWefIEex5kraeMkYuvWs/aD/SV9OB9aI10
         vKCA8UTCBKpyt4njFraNWvFRIGBDPAxIrpN1D+jI4S51kD5BvHhxmT9AiGnIO/AoXd0F
         TV2duTIltqCXzarn2eVV9tnPTEydRh6o79cz5E86g/C3j/T9ZYNe+/vcQwtInKhrboF1
         WPLyh8EaoJ12nYfncGX+L43GQyOQ/8reCJ/57hFa0xD6O6KPfwVu2ev29/JnrdpDa3cM
         TyOw==
X-Forwarded-Encrypted: i=1; AL+hErGJNTh8qkE8Bgw8BaDBvAX5ldEWQj9f1ArOxZey52QGzKJBC02C2lJv4ooK3WuEFTliH1+mSrlfcn9O@vger.kernel.org
X-Gm-Message-State: AB4q+uEak2lUitF/PeNrbo5ptysfLfg2aEt01l2Pr77eVywG4eI3lYRN
	WcN7BMxbQ2PswGdGgv4LLsB/hlergY50+iq8Q7dan69QQGXqjyHzI3JBlQ/iEHnlN8mKAT888x5
	mrDyQRYwr3qoBiXqJDCV/4YF8p57vC0svFXx/zH32w+1JGMeRG2dErXV55Rd8hT8g
X-Gm-Gg: AZFdTZfNe3R1um78v0McCHJzzCD1D3QWQ4xrGcsdXtXc61KvPpEKR0CkrhdTibPmCtC
	VGVtWAmmdbGUWJFpoLt9a8wu8wf7qXWrJGBjbFe4mQLqofKcU/q3Wpgpsykm2FV3PYJtP4z1s6H
	cbM/6teprsgmpSOQxI5/7n1kcKW1wq3lPL+8CKsq+yCW8CeE26zOp1Jgj3VjNMBAr3Lvdr0sErs
	4tJDakvMWiz9stLXpdP4/3VfdJuElUw333teqo4CDomf6cb+GJsVVUJ8QKfWthtwIG2bWOlRqo2
	jYmrooKBKrmqIOp54t4a/HoMsqybT2PpR8XwUi9jZCxFbLcc9aSxaYU6UgXinqKMMbfMJyG6urG
	nzfuoj+5FGLSMkb3kJmRok7cSOsAmg2Dc+kaFzx5WoNCOBUgwYiF6sXaUyH4gkeKytrDqTd/wHw
	==
X-Received: by 2002:a05:6a00:a12:b0:8e2:b392:2e49 with SMTP id d2e1a72fcca58-8e9e9047ae5mr7395112b3a.20.1797341561889;
        Tue, 15 Dec 2026 05:32:41 -0800 (PST)
X-Received: by 2002:a05:6a00:a12:b0:8e2:b392:2e49 with SMTP id d2e1a72fcca58-8e9e9047ae5mr7395080b3a.20.1797341561374;
        Tue, 15 Dec 2026 05:32:41 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:32:41 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:26 +0530
Subject: [PATCH v2 01/17] dt-bindings: clock: qcom: Update Hawi GXCLKCTL
 compatible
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
Message-Id: <20261215-hawi-gpu-v2-1-25da554ab8bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=1859;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=wTFwTcUK+IwvXfG8tyUXaWN+xRf88eq1CDO8Zyi/dUA=;
 b=s7Sb/3HZs5cnsU5uX0AL/hO0jbOy4Z1GDlP5fGCkTmid0vl5cYn/K5xo0KzReyTEHux43dTCj
 HFbXRCD7p56A9xj2Be74zduREMF6yNaOLyBCSFeB9YpyW95i3l9nBrL
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b21417a cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=jUc4rl4s7cgFpAEksFcA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/Na4wOOWwINc
 4jNCzPUC+l7r41Pl80hBebXLgOoI52vdkUCDOgyvaj9F1T3epqloMmNP7gcDKumdf8emUUgqCvP
 XjTxd2WivVeQ5/35hc/VqJ75sj4HkLBAB4K/KuEAsUruFLozPwDPvpZe8tuWpodGmBahGtXA727
 SKKgOOVLTLyF30JvunNpGfW/28hIl7GoScVZhCshl7ZOvrjIrDAr+g59aUTI1ihtJ2iwCqhE3So
 c/+rOQBP6CY0B6q7qKS6kiTm6n4f7x7pSGhHc7jgDa7s78gQ1aFEb7BFeZW9zW+ksm/0WZBz0TN
 Dem7ExQc/DROeO8xWNai3hf+j1WzDDAWRjj/nBLi1GsM06JaF7ovgA+bUZ5OCZmgnS3dAC5n1Bw
 GsZQRVLgnjPGfeMzssFZ9lM+8WxUcbdfvUufN0cgsKtd/OOF9/GQq/r5RkXi36r5mQM/Cze37Vc
 dfVI5lBZUTCSZDrHA1g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXxFAK+wCtB5fs
 Ir2upf1sRXcDnkNYuooQixT8Btfnthr9cXKq+bnLFv4Qqz8RhIaxV8s00eoyEAhjSXXZICT+RsW
 q7ZVXGQ3yd4sHzQPlG8CVrpfsryPzkk=
X-Proofpoint-ORIG-GUID: TktSlvAb3V1exr3UJ_VQhGQcNZKnRduM
X-Proofpoint-GUID: TktSlvAb3V1exr3UJ_VQhGQcNZKnRduM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

From: Taniya Das <taniya.das@oss.qualcomm.com>

Hawi GXCLKCTL has a different register layout from Kaanapali and cannot
use qcom,kaanapali-gxclkctl as a fallback compatible. Describe the Hawi
compatible as standalone and add its GX Malu power-domain ID.

Fixes: c25898eb51eb ("dt-bindings: clock: qcom: Add Hawi GPU clock controllers")
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml | 5 ++---
 include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h                  | 1 +
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
index 94f84d5294c6..31294e45dc8b 100644
--- a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
@@ -23,12 +23,11 @@ properties:
     oneOf:
       - enum:
           - qcom,glymur-gxclkctl
+          - qcom,hawi-gxclkctl
           - qcom,kaanapali-gxclkctl
           - qcom,sm8750-gxclkctl
       - items:
-          - enum:
-              - qcom,hawi-gxclkctl
-              - qcom,maili-gxclkctl
+          - const: qcom,maili-gxclkctl
           - const: qcom,kaanapali-gxclkctl
 
   power-domains:
diff --git a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
index f32dade67cf2..1d7de06fa0c5 100644
--- a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
+++ b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
@@ -9,5 +9,6 @@
 /* GX_CLKCTL power domains */
 #define GX_CLKCTL_GX_GDSC				0
 #define GX_CLKCTL_GX_SLICE_GDSC				1
+#define GX_CLKCTL_GX_MALU_GDSC				2
 
 #endif

-- 
2.55.0

