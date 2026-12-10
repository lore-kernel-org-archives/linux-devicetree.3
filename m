Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877851;
	b=1Qik4vd+qRXiLK99a3iEyZmexwZR5IjkbYyIf+6ikTOuftzbgwGROKaMhfYi+KYmXLbg
	 kUNWPcNXj8uVGe69eMsvcBKPRWsx6ddp7GqNO9EQdOsEsUjrXIYmyPpa9Yc8U31Uc0z2X
	 jMoK3JBo9FD02nDAA4wplQTQsLuTrYNKYPN4/3ITUDMvbPGAAU1lGjwlns5XEdIJ/OKnt
	 EyjaDxxYJs5Jrs/aTYCPgzyEnlnozj6K7Vk4VqDDcGL0GoqvwEc13rizRMFRO6+ov9NBh
	 6mN6mmR3vf+bZwpYMTjco6p8mrZu0+qMw2lY8mtl7JlRx10XMbzxQUHsGtEpdYKGJFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877851;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Sx2NOvBAbxNTr1/5yFyAem8hni9zVBm9+wr57eLjMZg=;
	b=vNp13PbDQWvhvqjZ6FpwJs1hhh0CWzV9Sj39QXSmx2HdamOybmlqpTGv7WUUqMy05D7/
	 EneCKKCj2RUEMMOiUCXWSp8Dh9Gh8hqqxglP6Pjj+JHcrxv4N+fcZ+aIPPp4xRf4XY02V
	 r15FN/pbFl1vDYpDj7IAaSdim3hRtkpXW5MQXZQouvw/yKWBpaZLfRnYQZQCtfQivp/9G
	 ZH4DRtmHek8eLYXon7Ymf1G7mac+JIHBsm7NKtLaJscFq2z77RzOT6jRhgIc2XI8BPlXq
	 5CzoKqDOpj8dG2ac2un7HiVAsgiOg4NOcN7KMGbBx4bwDf1GqzkiPxoBuQXo4/ufAEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHYkDwhF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MGbPmHOM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A61606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A61606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHYkDwhF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MGbPmHOM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2DTrH513244
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:44:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Sx2NOvBAbxNTr1/5yFyAem8hni9zVBm9+wr57eLjMZg=; b=FHYkDwhFlJRcqoS7
	Nn3eEwM2oito6h5Yx4wJyRMIEVz3o/YnVbfh72IELk8p5YY4AoZnTDsCho/ckMth
	V592lKaqGj8VbRBNCuEwq4dp8kvw3ADQ58p3QgQyeFryymcpUtGWPZZ9glrgMhv0
	g+fGEXeOwqFc6ZRQTK205GlSDLeneiAOSw/rwJRJYYFi2tzuPBhI12DxcxRJgaZN
	QQUeTawXTWnvs+Fft5LwynR1B2e2chGhT8hM8BAdb0T3uXF7yKRTX28TBrFNo0+4
	RgVatvThEED/8oEsmxVhYRvBKY6NgrKfLzY3JBc8UKq+ZM6LIDJKqfPro1OyURAb
	oYz1Og==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k22ae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:44:09 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso2589233eec.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 20:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796877849; x=1797482649; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sx2NOvBAbxNTr1/5yFyAem8hni9zVBm9+wr57eLjMZg=;
        b=MGbPmHOMFvkJNYbnuE8DyPJg+h6olezb4kG7qeuxWhuyRSubGq3/4DEtPDpr1/n3//
         nlZk7VPSjLU5Log6xTA7OVXcC1/bkMpF6sLTpSlJ7cRjl+twDzxUwn3pNRzKKTXtVZHS
         +pcwTVPugCrWiLcJgYBXzIKzMmf7F8yG89dwmik0370mnca4U/Oa3f4gN7uvM+ou+t5w
         kHgCaL5XGBHC8kHnMHyjryaxUOD6ZhwxrSo1DBssFwRc4dp+7jXkqgmflc6QiRqkgZVR
         4rqQYQ+4EoAESTXxzZuYxVotGrY2NmpT3g2zwZSj8KyntzDvTg1QLzYDEK9JeJz1Zrzv
         eEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877849; x=1797482649;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sx2NOvBAbxNTr1/5yFyAem8hni9zVBm9+wr57eLjMZg=;
        b=BBLY50tZh7yVmIqvrn/Gu2kK7zk0jYSr/t2vsBSrx//3hujpguIsZDZZrfMoneT6LQ
         GwkawG5beLyhN+bWMbEpgfK1rDIOFub9XZGc3i5ZPtsfCeBLex0GvsUMWXE81E4XJkCK
         PWg7RohbvIu1eV/kwfPaZje9u1RJKYLdKRx9s2hwUwvPFh0AagCUJWlayF6K3RaldXFB
         +mrvTzTKlrUl9bIG0mh1PhlJb5T2iegLfpxFkav1PBksS1PWuMG5anYMol/SL9FYhWai
         oQB9VqTgyMNv8SrBtbbI8RvDPHAssuGaKVpLFt71oXzWnugKd/8Y9+k3ELsWQRrViSnJ
         6NpA==
X-Forwarded-Encrypted: i=1; AL+hErEYI9Y1eEHGDa+Q9kaEP+Z97zZAKgrR1CB6pC7v8cfxNW6SMDIYsTSEXby/yw5QUjUk33zPxMN9XIs0@vger.kernel.org
X-Gm-Message-State: AB4q+uFM0955g36y3kvjPhZZlHDzL/YgPCRAdLlS/k84k5mjem1+ViuI
	tzvYhAKfy+me9CuTMxLlqH9ch3Xpf4Ck2DPYt764fdFTEEAvnUrdLc/C18O411xIXnY7d9VIuyd
	RrWRl7zO0EKek2MkI9SZQ8d4R6pNR4Yi5mbFQzfgalOadlVNFCjOAQw9w/n/Y5lkb
X-Gm-Gg: AZFdTZdYd3B1TWtnkQQWigkeGEXETDxihNlDkAZBkfxEK10RDFA7tygjkxGyxK40a68
	JdqdXeZgyXY8Gb2mycd4o/mdds0cttbsR21ysrjGOF6kYRAKSInw7FmnJ6+ahUOq3fPxi+ZocHw
	ejYWVu+tM/+B4cdOchR6OBRhUoTqZEjT9nWx9MZv8SetmYo4ZRE0PVbAAm7aWo2nCpXrIy7MyEY
	VNKuJM/ykGStbxmeBKQHVbAMfCm74PUurUftpxk+6uaqpCGYZYsOriZ4pkUusrpQJbelFBkQbWE
	HBAH8HgLF1ZRICsj64SGziGSd4jcVIy2M2UxTkmR8cr5ZtitGn7by/nWo+e2FLXdm5jHaSImf+V
	sQ8vLZTxSOKUwG0RUFnkgm5lJEZ/13H8TarJb3N3HC5fZR6ErEDCyo7NZ64bLceyK5b76nCGErh
	os0wWO0t+JFj29bTKSbE/WZOiGR5usvabM1lH+4hYRfLT+mYVmEzClfFsoO3OVsxyGey4jqxUdc
	pWyIyokI5MQ
X-Received: by 2002:a05:7301:470e:b0:387:7161:6326 with SMTP id 5a478bee46e88-389bc5d2ec1mr4074133eec.18.1796877848563;
        Wed, 09 Dec 2026 20:44:08 -0800 (PST)
X-Received: by 2002:a05:7301:470e:b0:387:7161:6326 with SMTP id 5a478bee46e88-389bc5d2ec1mr4074112eec.18.1796877847888;
        Wed, 09 Dec 2026 20:44:07 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm13243617eec.24.2026.12.09.20.44.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:44:07 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:13:58 +0530
Subject: [PATCH 1/2] dt-bindings: pwm: qcom,ipq6018-pwm: Add IPQ9650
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
Message-Id: <20261210-ipq9650_pwm-v1-1-0641124dc69b@oss.qualcomm.com>
References: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
In-Reply-To: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        George Moussalem <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: YFRACs84lHNanagfJSMdAbqIjgzqYJNO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfX/+QO5KsmxFE3
 zM54CKn9/u3Qx8wTsIr64mdqUOfT5rkjpdSd5w6bRrAsmd4pnTK0w3oqzgB0EWjJnGMgivaAE0A
 5C27rRvgXPbZhOLvJkHSMwPSGfbrnes=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfX4GL00olbvWP0
 n89euNkbNVtB6tKeIf9BZzhhB5wMvv2+FcpkFqQrjU0WF7kUe6Quhv1F8C8EH2hYB4e5NDt6UoC
 guZ4x7DPZLFcwC1AR4poKhnkvZ/NopabLNml50qDNOTQ6lRdQfSvHd+KjIcIS93Jv3c1HFhT2i9
 2Ta5jrvvgkQ/ETdFAXTRWNaMcXkENQaK6QpK2NNFNetvbijNDE64qY2k5crgVfHQ+UWm7FJDO7j
 WtH9Ns54rfAfJa99FE2sf0ylZ/uJ6F0HSVC2dIcqE5TkbmBOow4D+94BmFT6viKIOqLXK93emcZ
 NFVxOvwtWsYRsWRTMhwO+TepWYs490z5NG2g/stWxE5xMO6BuYfLkwaywIHCrX7g078z9P5NLHZ
 TnlWrvZOIRB2CI1ws6RMTJkmDco+0QKTMMDCaa+fNuSswFn2ZWvaeP/P+uohxpe03Yrlulco0hZ
 /rN50OyXXqUQPyuvn/w==
X-Proofpoint-ORIG-GUID: YFRACs84lHNanagfJSMdAbqIjgzqYJNO
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a2e19 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=QOcQ6_y9bndPR1DPzJUA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100018

Document the IPQ9650 PWM, which is compatible with IPQ6018 but has six
channels instead of four.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml b/Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml
index c6b9004dd30e..9bc569446538 100644
--- a/Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml
+++ b/Documentation/devicetree/bindings/pwm/qcom,ipq6018-pwm.yaml
@@ -18,6 +18,7 @@ properties:
               - qcom,ipq5210-pwm
               - qcom,ipq5332-pwm
               - qcom,ipq9574-pwm
+              - qcom,ipq9650-pwm
           - const: qcom,ipq6018-pwm
       - const: qcom,ipq6018-pwm
 

-- 
2.34.1

