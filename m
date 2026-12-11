Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986462;
	b=QisgH12hQZ9nWdirn/nECgSY7SxkYxxCCJIOeNLSGYjOI7qkwQJg8SL/JpGVlO0OfWEz
	 AkluaUF/3OoxM1qIug6hvJ2Xpi3nAQ53YvNHxBFlDz5QdD2wMmIls0egwoE4IqAf4/U2m
	 VrPWJJ1CT/TwYUs/pCX0Rvbh6EWxiUV08yYFrLk33AwPlEp62DiXXzoekikOV2xKxyybT
	 d9ttTrUbTTcXTuV3JNpNkGM4Vb9KUAebOUz1XLzWK24PsSV3zuXSz+atCbmFMEReKsE6y
	 ngE3olj+XjxI+KqwCi/NtUza6QIWsz4LMQg86f2JpEuQaWOS5Mj2TVwLtReTtsJE1Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986462;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=;
	b=3c+YR6/GgR5P794J6dYZVqhLSpmHe0gGDhaLIoj4YqpTx9fQjimUVLCG471SrjWZxU0l
	 LIQ7Em+SJem69md1IAFXsB0Q1Udm9ZKwbSeuj0r3/yllOVDouUK6UJN2vh1sTc/5Lq7Zq
	 JcrCTq9duUXmVHQwg2Syo+D/+VA/7sRhHvirelRH1Q8MsTp+977KPgq/wcBfOcBvGctnh
	 XSXkojPXj36fLtbw2bBbI6KjFVWI2z0Ng1TN9ZPzksvVbJ9B7wHOX8Xnvk1FvPPtWv/D3
	 MMcc1TbMB2diuIDN+B44v/FsBIxzmWd/SysZDGI+pLNe60alIfOSIW3RZznDZG0K5Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvBUZDR6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G+wyULMq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8460A606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8460A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvBUZDR6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G+wyULMq
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSVG2956576
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:54:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=; b=lvBUZDR6BsABdDcz
	J1SyYvX/PLvzVltTbMWPdQ9HX12Ksb5deQjC+f7iKi1vm+7k8ERKxycDlM8yZEws
	6hyssXkJjf0nuRhg2Ss5uVRYTyemhaJI0UlAfknp3w9ZMfaPbMJ78qxiMXamT8tQ
	nO1kzKsQDtB6BSjMdMZiwyreFn8R02Dnm0Ye1uDWVtEgFYDEFhTq+HkKRAhoCen0
	kv7pdeM0Sm7Wab1sFkNVQREdLB7u/h7anIW5pQWYBpaeSvqUz8P91zp9KZ1GUYDV
	3Jqq2kGBv+KqtiSsz9+WH9LlAXnbo/XqgVcDzvt1QiF/WVdMiU56DAQAi+UHCYdB
	D0Y2Fg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2nry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:54:20 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so1192863a91.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986459; x=1797591259; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=;
        b=G+wyULMqcdQvjkxVjnAZkxdV1fHUMqeqdncnxyTexf8QPK0p3Zuq4lI0pgVJEAD+rV
         TLRpk9PGyXxRSg0inG/LBfU+ZokgQmbeIEosC65gvQy16oixNr30o8O0xYg1YZ91Nx8/
         Cprmis1b+j50iPuo28NAPs3eP8/Ra7fJ69sjqEY90l3HTCqsItFbE5dKrxYwrmXktOi4
         FidNebsw2dAOSm2bq2HbPhTPc9oZhkANlSS7Ue/fJu/n4MCwkYFwGvzTjAampuh6UpQG
         p5r4uN2GzLeSzYMTcClZoxct06vkx6a4EAhYc41rGOpGfcpf6m5bcVxHzNvO9dPsGACg
         e1SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986459; x=1797591259;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=;
        b=Fcmp+oSKFBNYQMLLmXH2dnYmvhDDmIs2oS07mZ3gGxU04oNqCE4WRLKggncuRQ9hUp
         phyX+9l3ocQ/00y+cfm4SUHCgMN1/mKTx+QnRNuTeEEWC/NN62X2HOdY9TY4aj3X9LZN
         9JSXHzW+dOrFkpf2kBucrXtuzJ7azjSrh9Ef1/3k6+96NTWyIuhl8xNg0rlCnVz2Dc46
         GxX4wK80ST07CO5J+awSM1Jm3SoHqIEKdYGbpevUBg27EYwIUZtvRuFhE1CdQ+uyyz2T
         NvGMv3qlYcbVdCFFRajh0fQ8SEAVbKr4f9VRJd65VpjoQw2ajQtTbvkRc5OCKnflNpRq
         d6KA==
X-Forwarded-Encrypted: i=1; AL+hErG/44eT4CQcRpBMKECza5VyhqYCwpkMisahZr0LqUbdvZwlCtbUg8Umg14Rx5aYZ3t7EkVoS9rIqEpJ@vger.kernel.org
X-Gm-Message-State: AB4q+uE1OqBMJ+7l2kItfiq1R/XzUWcm0JNAGr/0ntEi9fDrPzZWDCiG
	b134JNNEqtkHrG66fxu8FONi81U/4Hs3EabsqZ39j0uuXYROi6OnCrAfsGk40o9RseWUh1oQfqY
	P6ZAJoyMBFONkTPhwaKEcVCnndwpPlGs+AdfPXyGZUKjV0JnSj5SDZFLXW8NiH0wd
X-Gm-Gg: AZFdTZdADG5QFIr0jc2OHQUhCxWwASFg6vOZ3uEQZu36ToDrNt+eCnip6v9dXXNMbch
	wa4zF+qhpLWwq0CS3nLUTtpP3M98RG2CzwnmngWBw4N6NckH5AVbqfh6pHj16uJxie+YZrMuDnh
	c2ssW2Wf967OFvNQksV5VgBw4DUZUVK+Lb9YKjP7iSHCTOCMLoPHQ09SgwzlQnlKS1tXx3lyc7x
	D3Ouz1T9Q+EVYqO85Jz6bWfgCigU2MJpsy7W2JiawDDSlWwYFvuFS3ijPb8CoK5e2Bor9sSc86t
	evytEKhvjGYfSPMCwZYomSnvgsUlFLo1p+okAYpcpIoZYfWeKZrMrLWN5q4XAXUXBR8ocUZZ6Q+
	NOJSK3TY4uhgSuvoohBhj0t+QfZnDBa4JYYxU6ZIUAgsz5c6OtBp8Em7TMGKGgW/wu8BZm9EyIl
	c=
X-Received: by 2002:a17:90a:e7c2:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b8ba856d17mr2094654a91.49.1796986459485;
        Fri, 11 Dec 2026 02:54:19 -0800 (PST)
X-Received: by 2002:a17:90a:e7c2:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b8ba856d17mr2094614a91.49.1796986459035;
        Fri, 11 Dec 2026 02:54:19 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:18 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:46 +0530
Subject: [PATCH v5 02/10] dt-bindings: display: msm: dp-controller:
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
Message-Id: <20261211-nord-drv-dt-v5-2-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=966;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=rP3NUFIqjFeO+Gf4WIzn9Gx0TXF3uLkB3pDS6a52/FY=;
 b=/Pz18z1Ea+nXMf2jrW3Wp5hKTP7yrTQLci6kgcPzmYpIm8Wa+t3c5Rfgcg1gZ2lJZiw+8NXyh
 sOeU2EZ8DVSDyAOmx4vzJisCOmjdbw/AlIZTGm4GMUrA0fRisThwNH+
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX17O3P4ULINAZ
 sgjc7xzDpzCAHdX93wAlBQxcOehw1UVdohw8L1ANhxT016iN+7Q1jzntwMxlOU/M0AClFyrSeD+
 ESRiKlk8N/wQLTu1MQFDiDT/Iw2ERZ+ASAA/uX5+DVskmSkyc8AEF87DOeRzUzTfUhK3aIiCrcO
 up8zTGOWMbX2Xh0SBtsLvDKHLCcNGZcULy2l/GaaJhelsBb54+afGmHWElLf33CzuwRMCXD9xlv
 abSn0r/OD3tPaOVy0tNQDp0ro6vxtmIiMe4sXT2T8hXiTrnXu8R9BbN5KnXpiSDp69EsxmvJF9W
 R4vEZHpGN2pcHAIWqpj4DyAuNlZSGGOvEH8O+iq3koq3nm94mj9kHAZasAwG/z/orhgrhXWBQQH
 xntWMZY4VEtUgjSbcsMpJxm1vJBii1b/VfZxbNQP4JXInxZdFwjqFeakVWoYUW6VG7Jg9/WoJOY
 BN3g0prlghRL1l8AuQA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bd65c cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: 0n-AtjxzNxk2gOB6gOsiHS3E3W4ahKDI
X-Proofpoint-GUID: 0n-AtjxzNxk2gOB6gOsiHS3E3W4ahKDI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX9Jvfn8RJssYp
 Gk4kBUrTGqKCdJtW+hMUp5N++ObeAtcVFBpMGDUiMY2Ja5VFbDBhgzg0EhqyqgaVb5m4oPc/JeO
 6Fz4SKbnZjoujNYxKxvvyRQBfYO1Tq0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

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
index 094a6383bb77..703971a506be 100644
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

