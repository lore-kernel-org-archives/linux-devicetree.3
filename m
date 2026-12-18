Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597371;
	b=Vsh2F3QPESlIvI0vo6PTKT62qb5O1jgpBIo6XhXV3enhe/XHur78uWi7UxpOYgl2LYSO
	 5Q/u9xLPFoX2v7mJL4eM0Z9p2IdyQQHURuf8mrYdGMpSEFGJE0M05v+c5NPjTCI0+kJ6F
	 QizlfBClHn9373bLRbj2DnYLPyVunSsI5PBIk06/zTlpVdCfSSJ3Rhe5s02hd5QKX+SDR
	 W5NagQl9o8OrRQt+fPmIYDo4kOaZlqdWJjCCxwIY6sD9Qp03/WQ3TN5eP3x02LAJTA/L/
	 0pKhP1HRb+u0JQGcQo0HFL0PKKpCtfQd1+PoopApKSW1DiWLc5/cOtdCDGBgVQwSi5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597371;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
	b=lkgVkepLCW9TnPD1YnXin5V9Wogyv9VugmfOUY7z/UkWbH0R9juLUuuYmf97X2mA85MJ
	 iHuL0+7X4+VCk7jkBrse8kCLKTPX3eY8rz3eqvCtNjdxVZwICt5LgnNIXZRLJUReZWXrM
	 5KDjn06E/O/IWKKjIGkSYkHZD4xpLw/7qXHxPf5gZospBBTT5HEwwOPPt0gebbro65bVD
	 al7cJrIRtmt4UmKJ7mchrCsHnZkkzoKCLa7vFj71wT6LwWA3cIMLpxzINZ/7Ca6grUv/B
	 Hvicofm5akjHEDGnnFJPqqffiuIIhaMY33+3M7LlNovQLYiVLIpaF4QOHIl9jMTcqBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dw6ggDvz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L3beuDMr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3174606A683
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3174606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dw6ggDvz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L3beuDMr
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfs6D2075079
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:36:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=; b=Dw6ggDvzJcg4uuL5
	YjelwxGiHOa3g4Lfmc6+MaERGxQTwvB2DLShPtL109kjXELiHh7++JNcLzKd3H3b
	Y9zVaA9ivDoKlHCf7as0MWdi9SP66Z50fS4iLHwAcYOgMW5zSdryhvhGjr3BJ2qN
	hUy/DmQKquR/TCERfDknmYeM4EbToWGk9Mm8xvOl6wS/2vS3li6PlDkJV9+nqGI0
	CwZOqEy/UFs6xD/3QfW7IaXW79TP30nC19rF6BT1oToIlLcOQb6hv8lLYp3J62et
	MvNhtdrdIFUBXQqMXz9TJFEcHPwdTVJ6JzgwK0Q7mcPASdX2LPdEOAQqPglO5yLC
	xsV1lA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5absy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:36:09 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso1776239a91.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597368; x=1798202168; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
        b=L3beuDMryb0GHISV7AM5f9/duMYarPmgL+UVnoyAHAUo3M/iCqgqF+wKN54I4clN4y
         QzA8nzSxxSKWrukcFcKgkQIAIBrik+PVZE3qQdmwbe8SkDjgpPtOjhsteNTjQMHQuyzd
         sLbMMfxIvMrsdxT9gsBPQEtRQIOwPhLgmRprQ5DttEqLTTx2k42ObEEP1rSgrW9hJlm6
         eu0+/5HWDmd8toifTEWcBKvmC7AkaoN2kbhNoBBBB+uZ+eTPcxlaFHWU/Gz/k36FkLdJ
         5TGf2nioyCFEr3BwxPOb+3bv+w+YvZTvVmBTkjpWFOwrtJUXHsx4OAwUSi1teSCA09Vl
         BLKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597368; x=1798202168;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
        b=NkCPZbWAtI/X9qCLQz72ZqZdv9/A1JlcjxoW14k/MLWX0agNkTIcQfS3wQ7B+RBUh1
         fW86ix7Ju81Ze2lAQI90PT+uZo0KP+6SIDWG6nAW+we9RtcKRybTCLL4PSN1a8YpptV4
         AUIyjgw89jAgUDnZOjf1ia3juDvcp2QyfIcHKf1AH8UFweZZcq+jnz1g4lnhpwIt6BWx
         atEDVeiYiMwGOJbPu/SYp/VZG4dZ/cvfxzag6YCwyubrcCRvZ1gBs31ZyP/Cq6HIypuv
         O13MItqVeIYu/5FxICdwJf9m8EOL49DRYOOCdo54JwsKO7FinO6E6P9rmNCPtnOVls9p
         4llQ==
X-Forwarded-Encrypted: i=1; AL+hErFm8hVktd1NfThj1H/SqjV5WhCmEOnjk0Ger+lxRE70wqNWCbIpeumZZYMPIM6UfD7Boy+FwSeETGWb@vger.kernel.org
X-Gm-Message-State: AB4q+uElKDFNtJdcPswXUOyBKQCTMLGPRmLe19jTJCh45o64CXyPk9Sj
	4geX4oth1ledn7nuV8bgj8rc7Njq5szsHfE25dKllpmBSPOtEd0phLSUK3uTZp37XV9MFo/41i5
	QjLHq6sovx7Tv9FD+ojg94//cZyWIAsYfTZOhd6jaoiK8nyX17xXd1vB9AtfgO0t0
X-Gm-Gg: AZFdTZenmHlenegG5fbLrMbvF/dPBOYXTGPPeuaQXeWrG2w83nen9FpLakX+D+ACwfB
	484tTXN7EZwGKK3EFwOH4tpRp4BKNUTxCKKMgfrdeC2w0zp4FP771f2ljfpofC2EfjK68vBS3Ry
	GjakBdlTL3WUdSGiQUYIEl06tgYiUBVyL2P9IFswUNHFqAqv3m+nLSJgJxZtioS4tFG4Jcteuuv
	WvoJXCgav76Nehf0yzKHlpApnTYfDjQrP2Eww6GaPIsOLDd+QAD76UfazlrlKVqPioWahJr6FOn
	6KOvvxAcXy4N+lZPjK/FMNGNvvDXDO8l8w4s89fIEzedEDA5MgSAVGGMoW4+Ts3vRSPUUhBg84r
	qWEzgPEFOlUsUjT1iFHIo2GQFiuVvAhjkzAWa1DkxZSjom2XzPtKi7745Kh+7ckL7N9Lsb5usK0
	k+DQN/TYYzK1c=
X-Received: by 2002:a17:90b:2709:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b970215f32mr3859481a91.64.1797597368402;
        Fri, 18 Dec 2026 04:36:08 -0800 (PST)
X-Received: by 2002:a17:90b:2709:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b970215f32mr3859444a91.64.1797597367894;
        Fri, 18 Dec 2026 04:36:07 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:07 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:37 +0530
Subject: [PATCH v6 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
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
Message-Id: <20261218-nord-drv-dt-v6-2-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=966;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=p4iAYVe7hv0KJJ/wEFjbBj3b17PpFfeA1PMXLtaW6qk=;
 b=iVCRQjtxsgOW95TaPI2sxo7qCiKgHHzrKNvN9vexSBZNVHbGzdECRETDDMzcJlvqgn348wOOd
 X2ww2YB+EeHB5NEJQTPyLVHa1ep6GhA03RziD/IjV5/NlOjtMBUS06X
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX7nach5KGvuC/
 DKYuhgCnXncSY0hetBCVYCfLfSsdKEDQXWCpJ1X0F48ZC4syoL1wDJ07IPeAAFvbfNOYjElyV7H
 uRNgnJrwloB6iYhE090o9u5XZq0q92TnXfcW7JxQo0e3Q7BERFo4kDAgMznyESoXRHxUkjmCBJ7
 x41AEvDlU3ZeQWS0ZUaZJ+5Tm/X/TlXRricEeLt+A6uHROpk9If8d1QKnzH6FoJzDVZ/nj9a9WV
 VRs9/T4aBR3W5L16ojG6WdaqPaBoPgYPNxAnkKmMU9Di3I9irqJ0A8LzGeJETpgKGlnKdHropGh
 73ZwStpZNkdbbfUEIEQTkNeu8o4USs4sWzMxYustDEdWVEXE0z7eN4ohIJN+bDH5kXK9UsPCRtS
 DPzkcy5D8x9dQgof+8uxTYeJeBPOOkF5O7tpJgFbBw3b1IcNTfjyxARo7sXpA4Sdr2ZtTH4+wI3
 ovyJ2D3pcAefKYwGasA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX9lQXFxXo/XfB
 t6lYYR9XWB1h4yAYcWeGAronwAtKY9U7oUGUQjwFSO7SFKfy1LN0jBXK9sG567MsoXaEsBZ+kzH
 e6MMQ+Mqlh9UjRJHP9WQuwA12x27ITQ=
X-Proofpoint-ORIG-GUID: IwX6d3ChkPfMUE7ehwYg7PVZcAEeXlfh
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b2528b9 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: IwX6d3ChkPfMUE7ehwYg7PVZcAEeXlfh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord's DP controller is compatible with SA8775P in terms of register
layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/dp-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
index 51956b1691cb..8fc4f34dd310 100644
--- a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
@@ -34,6 +34,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,nord-dp
               - qcom,qcs8300-dp
           - const: qcom,sa8775p-dp
 

-- 
2.34.1

