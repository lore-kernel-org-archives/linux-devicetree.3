Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048836;
	b=kLUD+MDFyKchU//obuQa+MbEXMJCqeHMTrbAOMyLMh6Gyi9eyhWVWNB8AYo2S9i3KrD0
	 zkAc2ttT3YeMr5hRzyFC4KEd5OaszN4DimQ1wm8bCU+3rse+t3F/EwaK3Y+R8J3gzo0fc
	 OCyuHmq+2Sc9k7RdoYQF6xIC552y6DAwLkfyvl7Ek1JL2TeXnCfXoZQcBpuD176IKRo2q
	 SpPPxebD7xh/nX/7Q/Nm1T3o7Qeyx1Z83RnkVbKoE/NDfFnAVZmB3kWugF3eHzBn0lD3w
	 U0/qlUnrsGuTygCPP0WvQheCiey9jGlnY7AvXBwN/DzZyuECA0YHaHD+Ec+ehZFmspA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
	b=KXEjxMJXTih2m9e+5e2HrAI+bkRCs01AT+zUHdCxIWmMFoSB/lJQGRvaQsf0S/BVokiU
	 Z1RYs+bwmMs0sJn/zK7AUSjsqhc1P5pvg97mHyD3itaoH08wxzue9xFba9znKxKtxz0r2
	 Ybay9m6GzN67xjOscDgNASJE/AFkTOhkwyt2Is9m6Eg1ML49RUzAKUQBDfUQUWKHUSOMr
	 51Dw0aWMc7tlNa7p1Wfq4e07/oRKpemY2O9b4B6TpumQtZOiF4LqXWJ8hB3o4ZtdJNBbc
	 h3LgGiBALyKN8BZA2G8xrtLTq9GbZzaQqZC8y+ReJ1x+JCS0FSoL+3wlqAdQbC1sHKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Kp/qrnTN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ql8gys+R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83AD6606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83AD6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kp/qrnTN;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ql8gys+R
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8C3k1056830
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:27:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=k6VnyTbD/yi
	L2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=; b=Kp/qrnTNbTOtYpCdF7aPyuzXtu7
	6329uPJwxpDOsDtA3GzKCBq91Hz3kKEayUp9Yj4TUgp15ST1IbWOdN8+iYRCJ3PS
	GyQF5k2nzf+Qq6U3MSys7oPvHdpAJvxR3c2H4tacKPrQGUowOkbJiNqJ0C4wnmCB
	m588wNiIW1kckPPALfzVxeB1SQDeRYXOQimNg94rvaDR5KLBDbwrUCVvYMYmbgAf
	UNo11n6slIeOLPsnTtDJVHntP+nQr9UIW2ei8L0AnSdgYIBc1IaNgV2tKpKLy/GV
	2bxAuH6UhJlaRDp73acnxlbUsYsWmjR4HkpogMaDtu3d1fqUaHX+ED8a0/A==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhpa7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:27:15 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9210a12765eso178220456d6.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796048834; x=1796653634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=Ql8gys+Rr785z9Zpk5KNJT13B/mnDeGe3lFox1YVHu2TYvgLHTYTyGAufE/HiWx1JG
         QKS9ViqqQn4uEwYV+FvvHy8QIVNG9KBvsTsv+JQ9duVyTTO9ZPTkbt6OT6PLqmf0G7DH
         dBMs0psFD2r+EFr2r+1Uqc/2QfBVX9gxkLoar58o1LfIXmm1rjl0LmDwIY18cp8XJW+S
         QKtQW9F3JhVwkozyp3//udelU7HUi56p3ipK6MOwN3u7pxXliLWzCIeO331SfBLG2JZ3
         mw+0uLhXbiS3je1p73wCB+WJDzKPBr0XE+ot2jtBcr+e41h61uyGB3dV4ajkvraJmzcb
         tCFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048834; x=1796653634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=zMTapgOpvsAuNcWgS5Lh5pz3Y++0/gJxhQSKDN9IKZEBJsOSN3IWHUx0AHP2Rici8M
         QDxJ/hICTfQ12Dm7HUQbuSwgP4UxL/8EEhdizxinJABlh2d7T7CxuY+/DC8R49l/Aivp
         A93wwk9RcbfVG9fpTEYqcwa1zKACr9vV/IGLAChRHRP8tvs3WugeZYUpSz5SCM6T0JAf
         tCF2E7p1hVTXMN7rZiCVWCIVPqAbiQshzmuLVPk99JyazkfkUNQOxSj1by0SvXwaJBAr
         FOLpR2yG7IpFdZ3xKoPyD6XpLDnugk5xfDCoNRdRiELSHoGYI+0lHKjxsr3Dckv88xLa
         yfEw==
X-Forwarded-Encrypted: i=1; AL+hErFb3IcX4y+RTjdWqQ2Oh/sFBzyMEXdK674KItRDNV0anIRIEFJGno0LUz7Lka4jvTotQpYh8ECKLDBS@vger.kernel.org
X-Gm-Message-State: APuU4Z9atN8FOZYRHE7V4sR8C8bwGsb7H9NIuF2dG6BMHNunQXwDK6lT
	J2n69yzfqa/a5vjOFc6HaTOBKVcBLs8BN2dLutglnMpDuAJ+mv05NPQY2BFxi5bOphrSg7ggZAq
	pk6ftdZnJytiVBIdRQ1WIkfNkZ8oJGYRH4q3vjztdmgZQnnXjZQhvWX/nvVIkX4DAOCYpLvQlZg
	xAHQ==
X-Gm-Gg: AZFdTZcJ3XwSXhE0prsUdomcjtkYKh44sB0bdTQS3onNU1oKoC0RIP0yRE6ZVz4jg1D
	bVpFALPgfGuOGaWvCLmBQKuWWxagLs4upa2L2w1o3gozmKU2x+ZLp2SrHMkLGUcYD88tO8XP9bR
	HsBwa/IAn5MB1xTTsyTK3VzRHp57pwAGh7QqzR21JZZd4RhAphLvFqH4Bb5OhGwciPvySQNxctA
	bogGNMx1pq96Q1OcapKRO4Cyu82ctfWhav3jZXACarsdXZ+u7VS6PYwe5Wat/IEfby4ndOqxqQU
	SEkA0rN6Cj+UoxZZ+bArTL0guY3CjlI7pFpgA+pOkv3r1OX8eVmpbPp0A0oUC0tKVQQGt9YQjR/
	Zf1pbEo1xul/T9XUG7my3LiTUal+UPtu7weCkYizAqDzsn7yN5tQTsp9CcvtCCIruqzQ5jg5c0F
	f2yUryZq7wKYFkLRnZcjcxpTflnLgCyAsU
X-Received: by 2002:a05:6214:509a:b0:921:394f:72af with SMTP id 6a1803df08f44-921394f72c6mr604538916d6.22.1796048833480;
        Mon, 30 Nov 2026 06:27:13 -0800 (PST)
X-Received: by 2002:a05:7301:2419:b0:367:185e:867a with SMTP id 5a478bee46e88-38571027a5dmr36176007eec.38.1796048381657;
        Mon, 30 Nov 2026 06:19:41 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm100235157eec.23.2026.11.30.06.19.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:41 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v4 1/2] dt-bindings: arm: qcom,coresight-ctcu: add Nord
Date: Mon, 30 Nov 2026 22:19:15 +0800
Message-ID: <20261130141919.105669-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130141919.105669-1-shengchao.guo@oss.qualcomm.com>
References: <20261130141919.105669-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NyBTYWx0ZWRfX3QJTCr/dmkxF
 tlNpGczZGUqHI4s0jsBvnMuVSre/7fGAc33nfaaasgOQ/q7AxzTpLElyMtfYnxDe2KQnJOq6YTk
 kAhIgy7JJUgwr5ZGbFRd2rsEbQzwGTiD2JBW9Od3y1D1BbFtYKskGLjc7NIDpX+3Wg602EK6mno
 VhCgqdPn8H8UhL3S5qJSOfPIb3xC7PONchOUlik31Ws2MtmdZxv/MbrcWTQyjFnlZ9qvFm98+To
 oV+624igSSkEhYbvyByz7UBsboUfACM6HEL080tybClc+WIGrX9wzjmBCLtnp3nDvKSqZdD75Xj
 IsV73q4jRcB03vnAZcC+2Pv3KoaujKjo0b0EffkeKzZzRUSXQCQlpGugvMtpArdsle8uB7QElnx
 iEHv5CRlFt84KVhBqpAyrcBHNLwtOzCTJyr7Yhp2OHaBYO/5zndd9GsvQs9zIUiSWab0a9dRdh9
 9eAjBeZrZTxPumBULnA==
X-Proofpoint-ORIG-GUID: zjjMs9cYR7_EqM4MTkSRE31QpyRhT-8Q
X-Proofpoint-GUID: zjjMs9cYR7_EqM4MTkSRE31QpyRhT-8Q
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d87c3 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=Pbp3yVwj6iIoPtAh08QA:9 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NyBTYWx0ZWRfX8aVz6un08nK4
 TkvWU2RRPPZk06tfmPUUSLOE9hUxRszirUoVqOvUUBnOiVJCSuQu4GGpYK+xsRhLtOLeXiIYI4T
 whLSX+JXFdE8DHJMRmlC259ut8jnKJ8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300057

From: Jie Gan <jie.gan@oss.qualcomm.com>

The CTCU device for nord shares the same configurations as SA8775p. Add
a fallback to enable the CTCU for nord to utilize the compatible of the
SA8775p.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..1d5bf79f4984 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -31,6 +31,7 @@ properties:
           - enum:
               - qcom,glymur-ctcu
               - qcom,kaanapali-ctcu
+              - qcom,nord-ctcu
               - qcom,qcs8300-ctcu
               - qcom,shikra-ctcu
               - qcom,sm8750-ctcu
-- 
2.43.0

