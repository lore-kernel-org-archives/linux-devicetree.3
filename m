Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225256;
	b=vWSGm7+tBkivnTItFMb7yJ6XEzo97wWqyHa/BUJ/AN7J4FauxH+LttFd2kRy0Epy2nAU
	 J+jfz8zUXdVKtUZfJbuLADvwgxnuJ/ShThPzgir55UwospUCdqqv3HbA6fHHJsuf142sI
	 LPiXE+5yTVHyfsGPOnCUd+4kzYmS7rsNR9SdZWc/HxgaPJQkD06SYemHLqvbROsfH1oXq
	 nKiagfI0z/sO874ODhxcfTK0UBOnbVxSKO+5h6efrSc2WGcqzM8UwB8fd73R3YIODlsef
	 SCpLO5oqp+UDfWPnv+he+oXkJphjOc2xio4chr1ChVz2IqF+dhwnATHh6u3/7n14raA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=youP5zbjJbsbXOUQ7hfgCUcC2A/sH01B/vESEyjY7j8=;
	b=Uh4kctGJ57xHusCMB2I85l8Z1GlTI5zJcmW0+eFGXegg3zTj9XMblUQ60KxTTqV1T7iZ
	 U96sTRk160PQAgSuHbpDdIyHUdZJCGs6lUeTF0mTqtIN59IpBWoQHoLO/8Lqmd9ZwxxRl
	 xhxbBlwh9RBAMPYkTck9cDZWSZfF6vCBQLD4OageW+FaIAxqF8HHFLl3zzF9wDdYxwJAa
	 pyf0G8znJLUoJ44X+dI74jvDlWapDibG7ZaQqB4JII31H5tKChyCb9B/GLWEqSYy8SNEs
	 6a524f/iPINBXmvkWbEzvYn1UCIZCKcf+b3+ep37N3iB1SW8tZ8/MDOWR2vJRPhArjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTU4N4it;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gyNvs1lP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D63606A32A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D63606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTU4N4it;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gyNvs1lP
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQJqJ1054661
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 15:27:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	youP5zbjJbsbXOUQ7hfgCUcC2A/sH01B/vESEyjY7j8=; b=aTU4N4itGfWRHMht
	NmA8sN5Ya2gVEPy+RBtbKKyvUb9pxzr+VIygpJ5XW3SHBiM6uD/kqsZc6qyD5sz/
	+EUesV6mnqYRq5DFZDrrnUsR4HeAJ5u7YxW+BsceRZ5vOC4ihwUMPkocrv33Q2Z3
	7Q9brEEycA9vHOSEas72OENFXfb9gED6jKJFTGbBX7z8nFXX796EpR/gnAqKIDf0
	ZAVYkdOerhwySmCUu14WAyTT/SOgkBeJMJ4yP8/FloF9utcn4jVxKZkiO/9+0wYf
	FuHeVURRJZzKHHcvJc+aVQT2Lo39MHpKCa0TTzj7zGeVoNJgTzO8YlnAzjIqOokW
	BSmgxA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyrgc9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:27:35 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5ec3e192929so3191254e0c.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796225254; x=1796830054; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=youP5zbjJbsbXOUQ7hfgCUcC2A/sH01B/vESEyjY7j8=;
        b=gyNvs1lPZpuN2Db5pUhOFYXVtCu7mUMLyGmZjSwcM9MD7lBFmiS9KdtV0SFL0RaPT6
         ero+OICqSGymel7OjrAZVOEjvzbBJM4qSof3Fi88paQ0irzlzBojmjsE0gejQGWEgII8
         PLS8H11aL/bYAjyYyKuPbKmDto1XU0BcRNv5uTZrJ6W11VrpibW2wUP5Q4Qd+rVyXiSA
         shqJ7pPhXtB30FX+3X87Z+ujo04p7UUrvbw8Ak9WTIBpZk9/mPmcoWMogyipY3HkTuWV
         EzK0WOWI0AOJU/rFOfKNdLgFKZfZIgfn2Q/FwzyNNgsKy+Uajo3UiyZQfCirl93bb7qZ
         9YsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225254; x=1796830054;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=youP5zbjJbsbXOUQ7hfgCUcC2A/sH01B/vESEyjY7j8=;
        b=EKMfYDnTUmTsgz+gaPUssL6tcNnpW+K+iAa7UcGg32Q5WJRWNZptK5AqA1H8Op2qIj
         puwge5JSWghY8TVc29iblwkC33QsKh+KWR7S4HshkrXHpbTq0YLNA/Cb7NXNYg0xGFhb
         W9V8179WCnXpPQj15fUw7DqXk7RZRJMM6SL3H12C1J0mYxqKT2wScWUWQkXkK37Cy3Jc
         Cp8913u52WwZzLuZ7afUzc3UQ9VaTMUh//k6ij3bqNd8I7qrnO3Ti/tCsTrDAGFKluhW
         2Ft+EgdXc3qxM57CLOF3osP4JadDb6Uzb/uGKTVcriEISGQZAqX45k4Ln/e/eH2RmK+f
         ttsA==
X-Forwarded-Encrypted: i=1; AL+hErFRMN6lgXLJq0zCVlMPMw5Ka3ST0cAoXW2UDOrck0Jt0zu0fkW8Fbp8+UOTE3peLlgPW0oM04m+USbt@vger.kernel.org
X-Gm-Message-State: APuU4Z+fx/nIZI/IWxWxEfjLcYWpeYx5h1WN6gQHjloN102tN3PhyQ5N
	2wPhBp6EoVU//ZQgoum3XQnepoqWHWypiJ2ydVhMRVlkjc+Wzzw+qGNXQ9PkleKIlcDm8yH/6Ca
	W6IOgVnLno2GJDOVUNkGE3qHIOZZO5ii5KtMg4q5R1z5AJLN6ZuIXJD4KHnPLTy7Z
X-Gm-Gg: AZFdTZeSUD/t13C5KS/XIBQVX32ptIFUqGaQnNBEwxBEvNrkNbD/2rmZNW3GLp5qq87
	bmbnsLbWe7prJxdYbDLh7MYVqloGg+4/Y6uUFYynu+O+UKdiNDTzBCEH/qIHcNF5XBSyXKsz5p8
	s5mFXmmDFx60qDPJ76QPs7FSX3TLIpEBb6gAg93SK6aa0neigFx1HlgcTMLz7VfiXso5uWNfgLN
	Tqo4yToNjLB3SbxEzbGL2eFrYM4Kc6CM5l2d6lUWK5eFryyM3tbhsUHxlQTPz4HP8iKU5//Vx6g
	UVFCl17vDPUEkzeeDh+fc9/0d+DlOAGKkckZz1g0fcZlq2KmorkTsSqZRQQxhpqHGuL0jBcjlXT
	6ueIIZaf28heHiTUnPkowrqBAighppxc7uJguwrSHQ1xesuiCYjS/G/fLR0Hz/025t8E1CZXIjK
	p1vB0t6MmjMZGRnGUWrKmRp/Dy6UAifvyi3S4DRBvmB87/7jWt1xMJGgPrXsCenKE=
X-Received: by 2002:a05:6123:12f:b0:5ea:c51a:37a1 with SMTP id 71dfb90a1353d-5ee8aeaa907mr25399907e0c.8.1796225254563;
        Wed, 02 Dec 2026 07:27:34 -0800 (PST)
X-Received: by 2002:a05:6123:12f:b0:5ea:c51a:37a1 with SMTP id 71dfb90a1353d-5ee8aeaa907mr25399875e0c.8.1796225254096;
        Wed, 02 Dec 2026 07:27:34 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1127158705e9.8.2026.12.02.07.27.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:27:32 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 16:27:23 +0100
Subject: [PATCH v2 2/6] dt-bindings: arm: qcom: document Seca Ride boards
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
Message-Id: <20261202-seca-base-dts-v2-2-43d1951f68e7@oss.qualcomm.com>
References: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
In-Reply-To: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1401;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=85dL9joOPvox5BPvK0T09DwSiFlA+b3akGl+tkGA0ns=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEDjfnCHYftSj1bAlIfWB48V3dc/nldTVcCp1b
 T0dzgvpO6uJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxA43wAKCRAFnS7L/zaE
 w1czD/9cW7SPqUlpWV+ADwHqFocoIx7uD+pQA/a7AWhQJxK2Tc8AHluypEWK/bqo49Vb2Vdy//S
 +A48xKuprB0jklGEZYwSof2S7oDZrzQOmwBIgVn+HKR8gLtJxzYpfgX6ZF01kUNAQpLKNGxLu04
 2wHbywb4mQW+tE0vaWeSL6sMlAFh+vN6a69kraZNyDvqoi/2VJEqN2g3utlWQNmKQ248bnbIJkM
 FV2ny+HtUejZv8zf2DdkDakGAhi5JjZqgcRjjGNlbvGBGX3lKI9wKkf8W+Bznr3X0ziz3eNAVed
 VU2xyIc4aCXcRB9GjPWlLipeakEChqfHoB9k2rkfcAmqh7NH8POM8zjRETF4HswmJ1IeXSiAk96
 bmWtuiPKDD7A1bQ6PLrBoaL+xP622nBlpeDgUBeILpjzhYkcog6Ia2ZBlncRxGQvEPK7Elc9upt
 IZbiLCVTeIAI4t1M7BtxRmCxbmW6PyHJ3MqIgr+qmGkA3VEfpYf4dmA6mtRZgvo4j1L0k/tlKNI
 Uj4rw4eIVF5jCEfFg5abYVSLrkNpMvwZiIBvV4KiZa5yGsH1geAZ0Hb8xHKpmUg6nI9uS5LKSXB
 1M7zrsGWnCYL9B0Hg25pS8u4g2nQikUmFMjHmHQ2aCgbMO5YYpWc9wEzm5H2sfh7rlXJSFu9/zT
 BunuHFZt6qnrYhA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: Z5HM1O5AjIjdpC05AAJtixo1y9hvpMq0
X-Proofpoint-ORIG-GUID: Z5HM1O5AjIjdpC05AAJtixo1y9hvpMq0
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b1038e7 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=6rEN0lm8o5hhoSTNVrsA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX+GO87QzJJ7Vb
 hyga3te1ocD1cxhDs60DPv0+XHMjaAtGPsrwAWzYuHveFkKQW4ncZLiyc2JizQ9Wef+zZlCZJX3
 MeVg5m8kjP6yzva3IKzK6xmxHFXX8Wc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX47rH8LbESHPk
 SR08bgRaQRIi/ui5MmpoW1Z2OQu98nJHcw11L5+xxwvMzcq8Zz2oMfnNnU0aqI+2ygkFKjfCnKU
 AFxJZ5fAva3XwWb8VJO4Qk5zwOfy7yHYzQC+5sRqe2xGFbi6mS8mHljp+0CO6NvjKBhOauUen+e
 AfqeJFgb24PIuVZDyQpojlrwv+IMFj5gu8FKeKv6erg+8Y9l4QOonyYU/BPoNLIK/QuFYBrmx2e
 GYl8h4wt0MwwJgGMdCvqX0nwXJosExUo8Qb473Zksrh17BOHsVNGwj2rzjH1lM6Lx1NKihNd7tU
 2yG63Vg9AZ3+VXriURfvRa242kYXS9oD6KsXOIVQMPcu50FUBFx99jW0L2lnhYFD6hLflnYMsvK
 IZyF/ytYz3EApM692WLxyVOH1LvqN5uvfCbJ7gYqjKNpaL1DxQawsRgaKdS+Q2sLV80wj5eFw/D
 8N+Af4KWqpXjJigfimg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020061

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Seca is a Qualcomm automotive SoC and a less powerful cousin of Nord.
Document its two Ride reference boards:

 - Seca Ride, built on the SecaAU GearVM variant of the SoC, where
   platform resources are managed by firmware through SCMI. Its
   compatible therefore uses the "secaau" prefix.
 - Seca Ride Embedded, where the operating system controls the same
   resources directly.

Both use "qcom,seca" as the SoC fallback.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a7157795870cd949e988d21c22769414f1e90c8b..ba83779814e08dc0292e0f4de014b19df1bf85a9 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1091,6 +1091,12 @@ properties:
               - qcom,sdx75-idp
           - const: qcom,sdx75
 
+      - items:
+          - enum:
+              - qcom,seca-ride-embedded
+              - qcom,secaau-ride
+          - const: qcom,seca
+
       - items:
           - enum:
               - oneplus,billie2

-- 
2.47.3

