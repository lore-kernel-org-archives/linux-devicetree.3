Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999615;
	b=Eu0f+FMkZXXZxloRKCXLJ6ZDKjDDEGA5Zk43W+0Ak8E5KchskttFkFaPgHK0e2x6hQNQ
	 UlvTbsW8OkGCiQpU9tAv8vaKB1ZyjrK4i7i5zhP/ZnQKWe3ANgzCifQL2tJ+a7lLaiDfN
	 XdW4R1XLnHEl+kBFseZoU1ButGeXJh4TMrJOVp+y4OBdkAl3KPALeK52eIjgv33MxHVA7
	 8g4iCreQKQG0SVVvLuoYkrE4eRc1K97QMS9JYLVYr5Yy4wSUfmMt2EFpbiCz/ib3zmGTK
	 1bzjNCJ8a4Mc0Zob6K0p+d2KYL1q8NV0hhXFCeElTcU9JfFtuT4QERd/E+BXSxFyGfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999615;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LksZM7Zjw6o7Fes0PeGAu5bEMDuMu7lQg28luDCIjcY=;
	b=Nn8rnfOKP0eZF3il+YudQVvjlZ1M6252o5aiupffI1un3hECKAP2foaYGJgOEJkq+VYA
	 0pvyU5OcrflJMVnJ7pimELUjXO87j9XV+VxGnboVhRWblcInEGCcyLKltxH4nkNCiabAx
	 GODW1CoPJcnuM+83C9LnrmseKCS6j7VTQPDMD8GJPzTFthaw6LxSmkNHQaGj7dr3bNb0d
	 K437uF4qw9c3f31LOLBWy32SGHxMe1fR400QF7hZ5Ko5PL5sTrCTK5/ME44Yow532twnr
	 nBon6lCzTsJyNeToXeM+Q+2uBkXZ5yrTTEZG9rj858lWozwWjHjWMx8jMbWdoXFe7dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bSh/SLBD";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Q/CzEJNn";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EF3606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21EF3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bSh/SLBD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q/CzEJNn
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4Pf130731
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:33:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=LksZM7Zjw6o7Fes0PeGAu5
	bEMDuMu7lQg28luDCIjcY=; b=bSh/SLBDO/pWYEqBGOsEeI2olpy8SeQYNOX7Bo
	s7blKpzYnPxOdyHQf9FZUM1UcXZIzXeuKjG11+AZ/BI46lNhQ6vj4sxukMX0xU9K
	1Irp1dfFYl6IJjcRvzdxlJL5Jkd2aTPIGYTHGdAh8udUk6HQAVoUi7Q9q8jB/n62
	dLbnOT1ixU41RBQMifvRg9x3q/RMbedcEvte9pRjrT/uD4v4XggmBJ1FjN7DL8ep
	E8y9LSC99wVRMVNI0pOaQY7DA4pZu6Uqs8fv9Z9l3DhrdyG7wlP2yjhFguxlUkhk
	7WVd6PSKIKxl9hKUM4uZuaKLDa78A+LaGABQXJi9qbhFzhsg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hn5n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:33:34 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db05866f15so242111137.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999613; x=1797604413; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LksZM7Zjw6o7Fes0PeGAu5bEMDuMu7lQg28luDCIjcY=;
        b=Q/CzEJNndKU8YJZmGcUcWASmEKkXkuLNiDtqR0u4ytnnY+4ElwGBAJkLw3XVyvd3tj
         s+QcFBEaqDCrwYtDSnBuI1fFU4GtvedkPdpPsPUEWEfA97tNTnGt9eFoinMiBU25NsUK
         swF9TsLLjPFBJidBLoU4fDQ9R84UqG0QcSpQdxhqUaeL8gGfZl1f79MSHZ1wtTymPwAH
         tR2U+BUpfrMh5nscgpXhPH8fm1MpRlgfNsfjqeCIQkt1jyv4t+3nT0S8ox1M6CaJ55wW
         +l0Yp0Wm/yaH5Oz+N2IgiJJysICht88Ti4++iQThgVW1n7uU5Ik+qsVcFlFLqmTpPrRd
         RB+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999613; x=1797604413;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LksZM7Zjw6o7Fes0PeGAu5bEMDuMu7lQg28luDCIjcY=;
        b=JYn5vKHGWM8GGS6CV+E5evavKc3y5mJIwy3yLfaPzFb14Xli5JbFfPvTGxxDm/jwBS
         gOAYJ92gLRpSszZmlJH+0z+SUgCT+avxnfJN6yyXxfuLRZ1Rr91PvMH63y+0rMUchfuY
         3+uNupDjnHZopLnusxra90YWsZPfHhHJG7AKp3t5MeGKi+HUemIWNsruN98nTYinsjm9
         ZOk/5M8JhFm4SaLSbVlZa/rTtxqAT+/GKkcd/v9GHRgE39LzSnLY5ZaCT11DgLi5M4m8
         6IqCcjLf71oBpWbPIojEA24uNk9glNeu125c005fXd9gBvuI9OhanvI5+8piVYAOQJNA
         nmlw==
X-Forwarded-Encrypted: i=1; AL+hErHQ55ZsX9114r4i6FBbOZS//WCPHiUvldUbdNkZzHWleO8hjABjWgqmNAZTDW4tUmZT2JMdT4Y/+2ib@vger.kernel.org
X-Gm-Message-State: AB4q+uHFo+8zY0DW6Ow/n6tr2eJMnBYAkP3+CRxjWe0OUAa5ufOUzmJF
	nCIR3gJUJ6mhDbQppRPRONBoaePb5Emrj6lUEeVaxAh8YyvcT+/33JwYtse48NUEQVJQBrnPyay
	MPTO6ErlI+CirR011SlT0Bjj99WvuBPC81spEJlVtbSjfqq8Gl7ge3vCw5/1OMJcEsfmJ9i1q
X-Gm-Gg: AZFdTZdfIPNjOmp/Q+AA2E4zPMYsa+Slzk1BAI6xXxO8eO+9WbYccQZ9GoikaKODwlN
	ZeDZvaLgxt373jtSx2hcaH8Awn2Ve+ylJ1lFULad+LkxOkxH7TeL4AWLxoE6gQvxkj20WfxwjEH
	8yDavMCR6vGU67C5s4lcTP+Bb59TnIeN910nA2fEHZBGc1EhyQGXXXrSJuthn00dr6EDMAndTQZ
	L4okEpWTpR/rnXU4eYT7g0M4oLISPNH26KEm/DrUMyDU8RsdcI3LW7IgJ53ZWMXe0mvzGYTwgwI
	otaarnue45A/VYenozdWgSw3pdQWf8hQXcHe4sgRPfMeiztjEtPZ9i9LIR1Ixgok85ytjX7FrC0
	kBRdAZEI6eAYdHOukxPXPEUw5/fj/53d2wLLH1lS78IFsZjVVWHYvBkbeVVIciz+Umq38qQ4pqG
	4HZf0Dr7TQJg2zQx4WaXyV6GMUynPrp0n78cod0KH2gYVuN3RquYpXGJJQDYICBMNLIQzHnCjq4
	Q==
X-Received: by 2002:a05:6102:80a4:b0:7a5:7282:1994 with SMTP id ada2fe7eead31-7db730ff85cmr2182601137.7.1796999613243;
        Fri, 11 Dec 2026 06:33:33 -0800 (PST)
X-Received: by 2002:a05:6102:80a4:b0:7a5:7282:1994 with SMTP id ada2fe7eead31-7db730ff85cmr2182574137.7.1796999612689;
        Fri, 11 Dec 2026 06:33:32 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bf1a3asm47532135e9.1.2026.12.11.06.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:33:31 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:33:28 +0100
Subject: [PATCH] dt-bindings: crypto: qcom,inline-crypto-engine: document
 the Seca ICE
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
Message-Id: <20261211-seca-ice-v1-1-e33514f059cc@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIALcJHGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3eLU5ETdzORUXfOk1ERLE6MkSxPzRCWg8oKi1LTMCrBR0bG1tQD
 uOBQOWgAAAA==
X-Change-ID: 20261211-seca-ice-7bea942b947a
To: Abel Vesa <abelvesa@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1252;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=dMYRquq4lEiILWslik7cDcg105LPVP7+z54QaMTcMYY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrHAm76OjOU2B9/UgxT/zcF5S7Pf8Tnw3jN0Ho1
 0LvUaEFFdGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxwJuwAKCRAFnS7L/zaE
 wz6iD/0VVJz8nP9QYwmnHilcO4srdB/l7aaBycRFYDHe2m9+rswTj9wn+c1AF8nOUsHbmHnBSbY
 qGbAmIkFS8rYv9zH8QyWrj1if0G/ks/+SOxKMO5nBhLumbiigQ3Ok+Mu629wleAr+Fi2nwYGygJ
 kiuhdRklI6nYOw4nLMpOvNz2IiejZdS8xKRXysQYHhJ0GWvtAGq8eKae1IZSxEqFU1OLDzO70ul
 Ob+A2SuAEJzRI/nFdtj/YTqhVWbxKb5dd/nRFOjTfwHCtW3NUmNaowC4cfZQ1udTELR887m3Gee
 I+XF+VSNJzgz1+sTimtZexAvi3xjUj5HWHR3T2AWqZ1b3OB0Z5aFI6Agf/xNWmKXY+mLV0x/n71
 CRQeDctRKQ2yBmJcG6Jbt/pZgJnJqikQ4uEUEzB9VgoZhQXK2HQIAIeMNGt9ugCguZeYB9bxxcO
 dPg9LSyQpI4CgXiJZeWB7WL9KITCCnmIiS6/g10M5RN8dfSGWPP02u1UkiE6QDCjX/UgoNPdcy/
 +U6YmGQxCu+RukgeOajAIZzW2F+T9whCFtfW8I08LonAkddCOiFmw9+UCBqqe+0Koj6888Puv4u
 kVeZ6giNAVxw1A+siP1JqpQ/hmkYTO1Wopx88Z84qLo1/V7yncp03i/+rSRsr24B5t7BuE28s97
 mqUlvRy7MSWPDBw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX3b1v9QGNigHI
 cr9/7D98wH98qy3NUkeXlZ1jtu+im8mzzEXA4ljM+S9nrxb86xkr8mr7Zpts3UrqIsGGOLEhzKJ
 U/aOZ6/9mu5Feqqd3I2fcbH2RblBBichCv57xMF3f0deR5FtKxeFAOx1qQ5PorY9de6aQz42JWk
 K9XbgnfpgqsybUjLxq0JBrC5Bwq9HjSyu4GrYz41AoQZZqGh7D2Sx1gY0vYJEZlAlLq/lv22FSx
 9XEa3HhMauupfrgnUieuobopm7VKN3Nr8g2uXKjZtaRqECGZU9s3FhDU2qJHTuHaxQ7vUKx7B9a
 FFl4GyeYPbAe9135WsgPu251UBL06k2h2Xa0AYR/38KG1eBKV/TTtnBpiWslgOmSVsbtTVT3GSR
 M5rihB2tFGojmvYaubOAqVadxw8mkrfaXgHogjfCNfa37PMjQ2rz6mkMX4AesOztnKouizURYre
 YQTEwHisL5bQ7v3TKlA==
X-Proofpoint-ORIG-GUID: 8biknSxgtFnWTxdwa74KCGHtKldu1dS7
X-Proofpoint-GUID: 8biknSxgtFnWTxdwa74KCGHtKldu1dS7
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c09be cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=pHbiUuwpOsPiXc960EIA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXy6i341Fe7TH/
 xXkwNIqzFC4CnBk0Tfl1aq0N+Kkr/suR0HJ+LlrZEOTrgZBliuTSqtxG0LS8r/KPKe5mOykYjLK
 JrlGi1UxMxtqS+3NdaRxTpvfTpqIe1Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110057

Document the inline crypto engine used by the UFS controller on the
Qualcomm Seca platform.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 51068bfc7af61b699576737f93817b80574f12bf..b1f2b9c9d06318dfb4eb9ebe5870840e1c55f962 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -27,6 +27,7 @@ properties:
           - qcom,sa8775p-inline-crypto-engine
           - qcom,sc7180-inline-crypto-engine
           - qcom,sc7280-inline-crypto-engine
+          - qcom,seca-inline-crypto-engine
           - qcom,shikra-inline-crypto-engine
           - qcom,sm8150-inline-crypto-engine
           - qcom,sm8350-inline-crypto-engine

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-seca-ice-7bea942b947a

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

