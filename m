Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479835;
	b=kIg/QKkucXE1zl9+unMjpgcpQ3PWstj8K/oQsLA3MRnHz4ggvdzXxISXe3dKNzh4pkwn
	 li0nj8DAskhlIYEy9jb4Fs0XM3gdhtYtK5azNcEGPNdPYIOOaqJxN9ryuna23DUkiVglf
	 xhv2HHG5tAt0knQ+jpH5UClH8tN7svANKLf07nyz+BLh45NhLTepuwYx93+5EyMU3teMD
	 MrN5b7tVrqXspCnDZewZ+vC7BhimLEnx+XLCAFSE2agxG16dRezf1R0U53IOmZiKS7jcw
	 hs5iONjJIrCT1BwHRhUpiJZOY61mkV7cMJXYaqwE47+T5blQ2vZYiiBBOEkDbARtvQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UWyXv7gtcCnpbR2k8YrqCTDTz6tChghXPqdbq+JNqpo=;
	b=HpTUNBaNw0F9mTdK/8MAuygFxICl3zcs+qf47f5wttIbVUCm5KaHgu4OkAjqqb4X78oZ
	 ZEnL11PLUxPTyrKdFVo+oEugyltX7ha7TFy1+jWGZ77W7kgDOq8orKUpegSwn5JfUFGd4
	 Wv7IAVHuCuNsZCpLMxrGvzgKXCN5vy+Y79pr2Vbo1Xv/gfSv8vY2BrlAoJLYVSC7BmlbD
	 Jwfahl4MGIiP2PXEXaNMVJFVs/ThNeaChyLyf+vE+0qThpXXdJN9PvQwK+J+/Lo8d/omr
	 Q4SNKNXd6Ds5y8Z7m2ypaw30QVFJB9zD6J7CyJAiBpwA1NNstCBYyFti3JU4siQjHtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULgnS2XJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WafD4D2C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F7A3606A322
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F7A3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULgnS2XJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WafD4D2C
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bCUx1849594
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:57:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWyXv7gtcCnpbR2k8YrqCTDTz6tChghXPqdbq+JNqpo=; b=ULgnS2XJODhwQAhk
	d8d7nBUmZxCfZrdO2k+IDJiE1ExRUH9aNDX5qJVUGKk5rTAIZv0B10SZT3BdfqAr
	81h0aT+Ub07fRRgZPtflbHgNevNEhGE4tCUs9dIKk8jaf3LDnhlA2Ul0wf01ZD+a
	fqAmAcz0nokvsl4F3bpErAeg55+FJxJYtLwj6ON9asnty2c33mEkqNHD10fmGBQ4
	Vyh0f7v27/G3APG0kqP/TTKjnQB44ic0mvqMfe4zKLFQnQq51xp9qtSPovs5FTNA
	SWsGSpwzaHuKmKlJwfT/6Ba3RpkmTgPvyCju/ihFnn0apKIgxpY+7LcYiVV9v8Uz
	OesglA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxjbk4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:57:14 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so198357b3a.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:57:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479834; x=1798084634; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWyXv7gtcCnpbR2k8YrqCTDTz6tChghXPqdbq+JNqpo=;
        b=WafD4D2CRfdGh63xdFHWsJ5KEAvIyLVmRxHrBYCPv8KVBx5McA7hSEMXwN65zn8CYy
         0Yq+2he0vMpOGTwBuAmmr3f2woKQ8e3MWAGRxyiFiG0989W6Ahkos0HX4BZ1XPL0rVdZ
         9oNxjczbyz4hEhNZe6ygj67A04OVSvOROj73MplLcDgCK01+ON+7AtiSJfGEhoO7AnvO
         lQbELXSsIUymTvU1jYcONqjbUzmeUM1wBLIL0EDQexrp0ODWj/VmNcdMCbaQzFGEZDU6
         VnbfoVR+y+KhA1HJhgABCE8Oktg5WazRyjByVUgllYLEPyI50jqoibWuryAcqiF9hFFa
         zVBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479834; x=1798084634;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWyXv7gtcCnpbR2k8YrqCTDTz6tChghXPqdbq+JNqpo=;
        b=19XoJmXaSKQUWCPY3VNtMuHtXE4dz7rcGo4HGKz9kyHb6gmmqx3q8adXYQhFfSt1OQ
         7HzD8vNjMLxo3iNkYe3Tmv+vD1+DpndI0brV4sHaY9APKIebKYrvmRjMllIV9V/vXtR9
         9nx57jrrkeHIqGqSx6hjm8knKFNSooHcHCVsAKoB2KlPPrGNrTNuh7ZsDWJtbq91razx
         EKoP5obbAcjltRZfo2ogdLTwG+3tLfudZjeR5NhS6KUgQoVWeFzZhOXT5pKavn7PH+OF
         zD4E4OrD66cDjR2SwVXMiyONpWxBGUcXYnTuo8SxKbGH0ZhldsJR2yfbguLB3mpAMBc3
         qvKQ==
X-Forwarded-Encrypted: i=1; AL+hErHSK77S+tNPuT5aguPBultvbVb8SWE6CPwj8jD0B5r13LdQhlqxZTN8LKdiFRK8fqVh/XNaot+AQ43c@vger.kernel.org
X-Gm-Message-State: AB4q+uE59hN4TvHZYKtGR9kXD4LoaBpoH2Xihhhv1gkE6tLQQbuIzQfM
	pUl/EGuoeW0yDMENii253+QNkOwMXitFzoCHnOrd4tyNdT2KunezlLnb0r7GsBg2/gnBgzuDdbT
	aXj3mf8kopkRTgLI8zMpkMwwn345OhEcrA0lBLPmHFKcNIFv5k3p7iVzAfbAhhrup
X-Gm-Gg: AZFdTZd3cdw1k3kYFRJNXmLbfFaGb8oFbNjLW8hunMH5Brlx6RE6+mgsiCvSyd3bf+K
	I2cBq+mQ10YMwEL/HtQbB+eyg8yh7yZzGuiYTsMdwojC03doFJ63mh5D/WUUwaHXNBVjv4IxmCa
	eNJRXNeJOVQftO9xeCyScWOHjmnM/uSa/eMHlbJ+Dkn6FKY5FsDuooiIUlyLKUJ4hXib+bvy9Bm
	iuwqtswx9tXkzwfmqvhK5qrSmHIzmB+sf+yHpzGu1mUVylU/wjJ7GKTjj1cmD1iFl/0BdyTv7mb
	G9XSypEHLNkIgORzdc22AUNj5E/jmlbzrj5jnUzTw3zXq8SD3p0LJjkbs7EfWZeZFEhZmt5evzr
	Oe+pgUITCiqv+KquGOMYtedZfjLPQNSktldXXwxBkHE6hYYmYaF3THGflQ1GX+LorjNmKB2SUBn
	h/FUZ4yTJ3
X-Received: by 2002:a05:6a00:1991:b0:8dc:b7d9:5f30 with SMTP id d2e1a72fcca58-8f2106261f0mr367142b3a.36.1797479834051;
        Wed, 16 Dec 2026 19:57:14 -0800 (PST)
X-Received: by 2002:a05:6a00:1991:b0:8dc:b7d9:5f30 with SMTP id d2e1a72fcca58-8f2106261f0mr367102b3a.36.1797479833501;
        Wed, 16 Dec 2026 19:57:13 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.57.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:57:13 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:11 +0530
Subject: [PATCH 09/12] dt-bindings: clock: qcom: Add Seca video clock
 controller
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
Message-Id: <20261217-seca_clocks-v1-9-9ecfc2684fc9@oss.qualcomm.com>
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
X-Proofpoint-GUID: Xn7oRwNWpED7wJ7EaPmUjyL_2TLo6PuX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfXzNMXtOtgNVke
 sy2gM5EF1I792CtE+fhMsWp9+gI/bPZ8wI77GVAVgF6DvuZ5wK42J0QfFm4uaR7V4zteGqDYchw
 WT2Nhj4qpHCnrto3wGYkmN5vRCFLyj4=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b235d9a cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=GJGMotV0f8UMwZIcXioA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX0GwD0BZWpQGd
 a9sxOeE8yQETaFDADZnhHZMu+bqFlaU4Cgg5xOgX+my30EZGLg32+pP0VlEZre0ZhJjC/6/ZUlI
 Zp8QgHZQ/Nshvz+SK5NMFvYGqCz80FjH25kqeiw3xfUC1uOY4qAKXRS8/scQKNHgosE5ScqStbD
 WQHl8ei7PnAHPu4ubCT02JS62rAJL6xmqA0GWfBvvJu3v+eNP1xhr4qCdpJ6HOiqe5LHMOWtYlz
 DoRCv7D//cr7w3vR0fd9GImwqGy2mwXTFrMiChu6w7648mOCz3hmWPyh5FJh7WVRlcvu3kRzBJS
 MBw1BPE4RN9ioNF2AYurfK0/awYpfr01h54Oua2aFPNBGFDBNqQVyKJNJvF5AnLcChSEQkEn2KA
 r3vzNWxpFBSRmSLtpTjENNcjsVxtbliWZF4ZicaaTAQrT/3XhknJ2rdhVJdn99PYUAiJu0+r3fZ
 3vef0bddeh8jOp/C9pA==
X-Proofpoint-ORIG-GUID: Xn7oRwNWpED7wJ7EaPmUjyL_2TLo6PuX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

Add the compatible for the Qualcomm video clock controller on the Seca
platform. Seca reuses the Glymur video clock controller bindings and
headers, and adds the reset for the MVS0C clock.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,sm8450-videocc.yaml | 2 ++
 include/dt-bindings/clock/qcom,glymur-videocc.h                  | 1 +
 2 files changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8450-videocc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8450-videocc.yaml
index 02d0a39ccb3d051c38446243547524290cd1d1e6..6f19801e2b761ebb416ac411baf600fb035bc5ba 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8450-videocc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8450-videocc.yaml
@@ -35,6 +35,7 @@ properties:
       - qcom,kaanapali-videocc
       - qcom,maili-videocc
       - qcom,nord-videocc
+      - qcom,seca-videocc
       - qcom,sm8450-videocc
       - qcom,sm8475-videocc
       - qcom,sm8550-videocc
@@ -87,6 +88,7 @@ allOf:
             enum:
               - qcom,glymur-videocc
               - qcom,nord-videocc
+              - qcom,seca-videocc
               - qcom,sm8750-videocc
     then:
       properties:
diff --git a/include/dt-bindings/clock/qcom,glymur-videocc.h b/include/dt-bindings/clock/qcom,glymur-videocc.h
index 98c0debef8fa9d67a2fb86a0e42d6e207ad89c09..8a57222bd5859b48b03a8eb2adb49bee4c64e659 100644
--- a/include/dt-bindings/clock/qcom,glymur-videocc.h
+++ b/include/dt-bindings/clock/qcom,glymur-videocc.h
@@ -42,4 +42,5 @@
 #define VIDEO_CC_MVS1_FREERUN_CLK_ARES				5
 #define VIDEO_CC_XO_CLK_ARES					6
 #define VIDEO_CC_MVS1_BCR					7
+#define VIDEO_CC_MVS0C_CLK_ARES					8
 #endif

-- 
2.34.1

