Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502160;
	b=h0LIkNsETVf3wi3N8GjSkcX5PBcdLR87YBRy2IrYx6MtvBD9MkJL8ZcBl1Q7AKPN8QoU
	 4Q1t3PmdNB2BJGQmf/OTJ0WfNPkhhV1RHuAROvz+IJI4cLoq8Yqg8cb5YMFLsYpHRYp52
	 xJrklRT5LWpO4vL0xhGKDjylnSMrh4HbtGcBEh+DUQcz5kQ+Y86bL1s6I3eRtlPN3myTK
	 amODayl4lWrAl4KdGGO6IwUL30xLnreJNS8pWlNv6e8k3hVpwOXD00l8Nwx/QF4DC6Hcr
	 +VnZAli8Ay7BRbC0qHj+bQL0+fnm7KgHA7s1DnznYOum9idivI7OlVMxSG2tHWt7CuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
	b=EDtktTD/G19zhl84MDOU4zMpqEEQDzYl5Mkru0abS1lOw8POJwpzde9WmXPM2o7Ni3zD
	 jtRypu6jDBAvUQtzqdqg1zPd5oN7V0TvOIpKC33/nR/Md99/aa9WdeX/VI0KlSWqac7Sw
	 PCEz4Y3ZUqcOO39YjZPMyeQoMzBNlL7zIL4nuEK+/diM7bdS7EvThafYj0mpwOjUgqkmw
	 FnJPkBrlHUK4zdmnpGf1wVf8q1S1P+UdSJG3vX0jJ0VYY18fyX9a/43PMiPJ+mXCPYX9L
	 uMRp6+ot6Z5tQdkJEvMx7fmTXEX6rcbnvRgM8n5UG10mvA4A15++YAvtw0UemoX6Mkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqp58MMF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6L0XuUa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157FD606A6AA
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 157FD606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqp58MMF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6L0XuUa
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cU9t508773
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=; b=oqp58MMFZUKWqSJU
	UFwOTXC0BzqS9xBabBVLKDKc8GptUMsyEELs4v0LbRWZfzRz24+ThR6U9YnKfolY
	uxjfcWEB4qrdx2MVmKGPEWtrAn7ZbxAPC3M5PhiTQppIvvDPzH4qciLFstTnqFBO
	JFbvyGX1tTqj/Et4G5a7+01zmgQvqPN0rj2tPsLzT65fxcO6/njEnqauYLSplydf
	x66elJyZiMsR/Oikx6kQ440FQeWT9InYcwngulpJ1DiP8BAmLt5iHkrgDHqeYsS6
	8h1FGCCd9Ub3vKQFmyWADrQ2fLB/LFe8Sm0JZ+XGRMoESCgFCRR3j0TWgXZwX+lO
	O1KnSg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn33d5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:19 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2373e9b4so69384485a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502158; x=1798106958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=H6L0XuUaGTIX8WgbfUAvFaVZXE9TQn4yQsXFzsABbY78WpEJzpKXJbfpC8XzcbRWvt
         Dojpr7xpaYXFChjui83QjB3MXllsfJTVwvIWmcojVnlGa2vLyXe6MvzAqkv/nAdFlxul
         K4r/V7LJXz0DjmJP9KH6J95aO3qDgLK6E/YzQK5T0djxq3G/YYx4ktqJvNFZWs1WvOqx
         k80KYyrmW7VrKl69jkZ6dT4rGibfKm7QpB5hcvv/KZmsyRC53fhWMOKSw5Q04Rt3NSvt
         y6X80HEtVF6zgUv6RvmvH49hLnlKBlA1r4fYpAVdR77cNgkQ4RRqbz0UsdkAE0KaqQ5d
         vRag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502158; x=1798106958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=jUIAdxdfJ5EL7NpMsNVJzOg81+16Kg3hFvS94MmtjWzmxgxkn9qedIlPc6zLl5X5gM
         /BxDFkVYQKp6dD23EAqKjOlmrIUSRNtocBaR+mJVMxexWBWhRGnucYLI6tuNNCRGGLPZ
         AHQpol0POxE229hb8s1Ke9sMRsxv8CeW0LKIEuyf/9dmIrRys6mxHilrPy63hli0FNla
         k41CisoStzawns1E5/mQktFMlUrHmUUDE6Y1lPRw8K0Dm7VyAzbgHlhrD4G0HrdoRnKH
         hFu2q4pnKmoE0QBWa9xdjyKOvVZyttA55h76RvNEsSELeM/uhJ3AVg3F3zlU1WTTXudo
         xD8g==
X-Forwarded-Encrypted: i=1; AL+hErElPcXKnO/ljZhOK9XMC1CNGoDCV1eEp41dw7HUEccCNEkgpFuG9w1q1HfOUQ8oDOMkd9bZGpzeS0n+@vger.kernel.org
X-Gm-Message-State: AB4q+uF9Anggy7/1Bp1VlEzB2hJkCyxO8aNYWfrgHj8+cMW6YuJaGaBo
	SpnktsA8RKQQnmI1owbQ4CQlmoudSLtUamPHy+nqmNVNL7wcqKSYqPT7UXQdUTNBb2D037Z1N8y
	DEAP6MIE12fy0s9b2vCzf0yr2Ug2stizBfsu7cyLAwfQpwtdwSheKLtHSBHWg6Qg8
X-Gm-Gg: AZFdTZcpGMKPIS1chXdb1IitO3iDdzHSKMbg7UtZWtmLpxTmhH2eBDcuJT0xGdspH4f
	EcqbkfS0JIUGAUEcAz2egr6JP2CnGCSw90bwbLop/KjHyOnbt7vvUPgfYaiOpxYFZLAkNJyBpkC
	YfFOi+SPSlmj28V6YSRZ/eIG+HOt75NxuhSr8PRR12iSI/S9QwDnd3ifVnoPEXO6b2sCMSo6eWp
	Kbuo34uxvE+Ws383POUu7Xqm6HcY4W09qDcv511hQVZgl9oZCcJ6ZMRXo/cR9PFfJGcPjGzYAo5
	7/GqrEEwe7lkWM+/1ZJ/y4+/s0v10ctdds8E00YoeK7JURW1Sf5KfISPJa1tWBhDQJpyyrLV9pS
	mJbyNeAt67V0DDXT4e11YRBLq2DMmfCV/FNKAWGdtAP76U56yADiFh9Ww2wmPS3tTtVmWSYjCJh
	J5JmuX0pJMMeMtiCautJPM3NEfKcDy+G4RpetQ42ligSjTeUTadxR9/Mc3lw9I3UQlMdvg0btP
X-Received: by 2002:a05:620a:4002:b0:94c:8d50:b8ba with SMTP id af79cd13be357-94f12ba497fmr183620385a.71.1797502157879;
        Thu, 17 Dec 2026 02:09:17 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:94c:8d50:b8ba with SMTP id af79cd13be357-94f12ba497fmr183616385a.71.1797502157263;
        Thu, 17 Dec 2026 02:09:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:59 +0200
Subject: [PATCH v3 3/7] dt-bindings: mfd: qcom,spmi-pmic: add LCDB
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
Message-Id: <20261217-sm8150-display-card-v3-3-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bClCjUANdgTExybxvSVk38LxhiHJvTBw2gZJfaKrJQI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TBiI0H7+DOjTjsUr8/NO2YcrTzT9fDa67pE
 kHBsmIE/VaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wQAKCRCLPIo+Aiko
 1c9vB/9NgeE+ygFpxfPOO6ua+DIsN822lnRq/jeTL5/u/hFcsqrrn45MLiZUqAEr2rpB+JOsuuX
 JQ9uQEHsz04WO9kmSgOLgWYq3z91D2rutLqk/xRygCBHkspoogV7TlF8KIz9dcseorfpHwC0qSy
 6O4eNitd+6KsXh7iz+/XeHF+BrEvwKDTd7J46yyS9fD7ekUJpxcSFfAEpDutJLxYF51BnZNuUwC
 1MuAKRSjU/aJXBOh0LiK2xFgcHkq2Y8txnwhVWQ+3StgE03heIaKmfKtKUb5C+ycSes7rmi6Sdl
 aEHTvYfmmWJRBdBNQ14CGzGTvm0rxoOKER1E3fzydP3v33F0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: sLw1fm1-pJegrlR4KW5YkudGixO1Xzzm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXzYRub2JAEoJG
 BECYXatIfloCiLYoop3FDXyWwmj5bivKZO+CxSmxLgR6oerTdBNFYAeXkdK6K3mGTRZ37Ekh4px
 TR3yJSzHrDJTyTYDQxMsnskzqsIhoFufWb8iRFkrGHI6UJ/6RTeh31162DTWRe+RxPaKdZ1CfGm
 mWXQJa84AoPW8gXKAnUmn2DZELMuKvZGOe+E1bCRzrneYwYHcDZbtpVPR+XjdYYcm6UfLwV+8sa
 VVl2OuLQwqHJSSHhige970ltwaTC7Q2pIv1QHfV9HRDHbH3FLmjCZjIPed1JEKn3JRC0aPTEPQV
 rHiWmJ17kTVncIEMImqDFLtAHskQZqYSiMCJO8W/7vfMXBSjzFNOHUnpWabgbg+YkBWbF3294Zt
 SsmsGALWUhXePhLbjo6C7oXohl+9ZU6PEthh07K4VyEdtFjxD0hnS5/nhEaWxWP6yMLQ2YjjtGa
 R+swhDen7G0l2VmhgDw==
X-Proofpoint-GUID: sLw1fm1-pJegrlR4KW5YkudGixO1Xzzm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX99OwYpKxSTBb
 5b17mPG4sQD6xjM+IjerZIUrfGD7MZB69OHRhx4nXj+URcJ79X/tTCqCiywcKhLexxWroVbCTD3
 6tf3+F4rI0yJWhMA3aazRBBm3xfNn5E=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23b4cf cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=h4akJDAI8n_uXVjRi4cA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

Allow the LCDB regulator block as a child of the SPMI PMIC node.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..8f9beb283012 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -193,6 +193,10 @@ patternProperties:
     type: object
     $ref: /schemas/power/reset/qcom,pon.yaml#
 
+  "^regulator@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/regulator/qcom,pm8150l-lcdb.yaml#
+
   "^rtc@[0-9a-f]+$":
     type: object
     $ref: /schemas/rtc/qcom-pm8xxx-rtc.yaml#

-- 
2.47.3

