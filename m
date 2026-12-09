Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805639;
	b=NZmEd5dl3UWD6F2ZhNrlKa+ijHxz126/zGpxgOg7cykyusYfp4/9/20PpYc7qUok2SyI
	 DEoPff9zpTcUOtEMR3DMGz3wm2kqy/M5ynV8ScJi2yz+vW+8Svwx02uXWHnuNo3xRHO5R
	 3zOBQ7VxW2mCfYMc4ovz7e0KEfOTqHVKY8W1JiyBBKlyuXsuxSowVt8LDncdpWTzqMc/S
	 Y5XPicYRk+oWa6opeFCSbIfj7F+owBVnQWo0Q2u/MJ+GCxnYAQVx2rGp5PNvm6ccZ2KSB
	 xYm1+NKpk07hJNMWOJ1Vk0xgfKu2mrFndfwhlSyu1XE6bdYiSkYqEuDdTN7fsoAarnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
	b=uEaH4Xx3veTAd1pWseTqVdvAmGEHO9z+E00kFh+IwgQBbbrbX7TAg6kzQAQMgv00rlqh
	 UYZFgQMsyfVrfTVcY3EzmdBuPViB04BpIJF0wjESxSS6xdXBt+6e1grqMX2RhItJUTlFB
	 d1xIeOlkwO8VnWfcXGF11J6m7Z+nvkMn6lYC9UGJZEucZjm7sZSZNcsDUl8m9WyxdaYn5
	 A5mihYUPpq9excOjlqauba8Wl4vcP5J6pg8cjOVLsvoFARBp18fthusGAFhKKzVJ+Cujl
	 pLs0My7HkipNNLwEWA3h2M8KM7/Yq4R2u6MmEWhr+KifdvBXSLkYvw4Ue+Are7o/gyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jXAhr0oa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DOzfLv5l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82161606A336
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82161606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jXAhr0oa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DOzfLv5l
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aHPi1011819
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 08:40:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=k6VnyTbD/yi
	L2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=; b=jXAhr0oaKTjDhcV/jCSb3mpRNQ2
	k5dgBrnVPpO2N73acSr4QxLRx2Dttpj2Ba409vSJtb5YIanr6bpR3qxz4oxZ9T4+
	nufVrN2rbiAEdemr20k5xJZvtPqfl/+WTq5zCHauQJuuWGWbJzz5cebACKzeWo+p
	BP9A2IzOtZZQYmS0MEvltjfVANwDqNXUrJ2npSaCsO4v6wRBQp2lVTqc8eEENzJq
	LQ2TJo54ckRP/40oVjLXtGw7Kq2fW5pytwD0NKfOSYJZm95750pyP5MQYscx37Cd
	IB7nl7hCmf8IglpVY+IaHccpwpX/TmVzlz2/Oyp3UVlvn/xHQSQySyiUIZw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresaft2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:40:38 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f033dc37cfso7498525ad.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805638; x=1797410438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=DOzfLv5loqsGPW9XahitkpRKn+VkjnXW80j/W3SgW8VOq0xtNnlUj6HQITGmGW6z2J
         R0Xjzaly/zpR4fmD++l22FGJRl612W3GDuWXv1+HzWheN57Q4BfNHRMahZD1OV+ulOtO
         Uha9iZxOy3zrtld7P9fyInFIM6ZSxOg+cxNqh/KC+AcJmb+2Xyx3AGhmEqbQDYT/AsAy
         H0sNWWsQlhftV6Ew2OMiNJxCiz0M9kg31Bor97RVrO8xQPiaSPeb0XmD0UxPUATBgfMY
         OB7pk9bHPgOQmVE5ll1vSvswPot+/qdI/gVn6zO2ELrdGf+6kLprNQcMeudzpIbUQqKT
         pQhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805638; x=1797410438;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=BvXlHLrDyiSKOA8BYTFTTCrSTKAmeyWk3n9VPgoSNi/Uku4jl+VIG2wX8BV+TL7TI0
         9YWdMBAlLRejPlWoD1ygOpQxkts8KMWtoT+8knd1X8oxirzlWnCvZTKl5TNUSEgsK/V2
         GSHi0ip3ZqtMJNZChcJ4WawnA4oXbfwcGyG4sDbBKNcKzkZX09XbH7h0BFbCrqNV5jdA
         jHLDCJDk7TTgwX0syL1Wp0xPmrK/6rhgyAk6GMVB5Jetn4Tp+ABmV3ERyc8Q/nNwY6wn
         AiOBXoUGI3sywZpMlvHxV+dBZTUB8Dj9Uq6DsPSd/Z0XlGb6VC98Xsgl8TpI+ewp4u/u
         E8CA==
X-Forwarded-Encrypted: i=1; AL+hErH9Asr8lMgoGYuDaMItHEWusaSqJSUuFcWu96kk6sCxM6yWDiewUbcR7480kSgAi+CfUApsMMRMP1SL@vger.kernel.org
X-Gm-Message-State: AB4q+uHbsHgkAyB4BDiOsM2Da7YiNTvH7EvRFgfmI6LX56Wgo69+2YbT
	q/g36v1f97oBAm0eSh4GFZ/5xevZvd0nqMY6scPJY6AC+aPwGZ2BYb0sGIdSRVWfzNcfe8lfeD2
	BgKmS1GULF7Oc+JLj49mILRt8kwpPSOmJgYtqfoSSPl7hoExCznMbh6ictYLArt4X
X-Gm-Gg: AZFdTZf55Lzk6Rhze9wdzU2R/IOCUR+zhrbaH+D0xEjq4yydw7hRPvWdjVuqWqOJ3u3
	UTmFQim3D2gbYMwtrW06+na4YlJU8HH7gweQyvWqpobDnsBEY2T/mzCk8RetE9ACfX8KXzBMLx7
	bvz7r5xK4C70CeuiolHADDly/RJd+g2kO8OvTTMTpMbNoQ5RneKjsi5j7yJckhnHJ+jlSH1+B1e
	hwVoSF6B0wBm9w3FjIl2yCQPjftCzZOEHJZI3/IolO+qUpqPjnrhdmWWmuAdQAOelygxIxM0ali
	gFqvtGLKLDIh0aqWFtfNTHmibxMcokCuPJQfXWsgaDlwasrnp9psrZM5Ak7Tl5/D1Q/hIiFtLYN
	LisFmnMV3JQrwyA/B8NrZykSesSmq0B9+ZBPmKfJ4uTozWh9pUAgHEMjN2+lFTxA5ZZeoN2FZYA
	0WYCzj2aIDakqqlSWDeBk5WIPkgEee73uu
X-Received: by 2002:a17:902:f64d:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f42c3f6da5mr20294435ad.17.1796805638276;
        Wed, 09 Dec 2026 00:40:38 -0800 (PST)
X-Received: by 2002:a17:902:f64d:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f42c3f6da5mr20294195ad.17.1796805637813;
        Wed, 09 Dec 2026 00:40:37 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f0edasm11477205ad.55.2026.12.09.00.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:40:37 -0800 (PST)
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
Subject: [PATCH v5 1/2] dt-bindings: arm: qcom,coresight-ctcu: add Nord
Date: Wed,  9 Dec 2026 16:40:14 +0800
Message-ID: <20261209084023.534529-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209084023.534529-1-shengchao.guo@oss.qualcomm.com>
References: <20261209084023.534529-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfX7ytDDFmbDrfv
 txB6EOR6/n8y2TGwbrYuWzhNduVEpnTPmOGlIzmLalJ17QMs3+V5tqZ1eBb6cPy37o4fShVuFby
 SiA2rQwGB5CkOi86LtPkEV5KZ4NGJ7g=
X-Proofpoint-ORIG-GUID: OLhIpDvLMlBc8sAyQPoBuep1lqJxZ-WG
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b191406 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Pbp3yVwj6iIoPtAh08QA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfX5l77RaWiXP8H
 pZP9Kz5uXvwURXMqpuZeGM4HK/iPJfNGLX6cNGtU6UG5tYSEjeibDV8COx+X6wMP9ELRgz1BptU
 f8y7ImTuXuzgeKWTXV3Z55wQAfsLD8jJCAFzpOXV9UC9nG0K29eDEV4Nph4CNBJVTeCJIupJ0yA
 isN9puwlkbTT0fbHtz3l/MIvuq2zRDvRZFnsQxk0HiYV8Tae6tC51riDE6rQzlP11aNjrP/vK0M
 0x5H+SarswEvYtm3wsD8q8l4XyMc1FozvIfi7FWFmJ6NfggpAsx5Fh+cEJb7y7gZs7AKmHorCya
 Abwzk2cP5ywempkt6C+O464RtfdMRdAbqzezgIR/APRpdeiAi38+JQulSlNi01TT/uG96k4wEWy
 plPjaAg1RucRhMCxr/YQpCKa0c5pfRcbQtLkKmwSFEOiGrzaPF0CldWcCpEOS+TXZ+nyNjHc7lh
 ng1gpIl46MudAenmbXw==
X-Proofpoint-GUID: OLhIpDvLMlBc8sAyQPoBuep1lqJxZ-WG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090031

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

