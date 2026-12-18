Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589787;
	b=j+mqvcO0TNiQCw0xbna923KFLjbcpTTqhWWR7yJvklgAI4rtXsnES0jGyyfA6vZhBVA9
	 kFftOGwwHNbvRrduLGG8egzPIQaFhaC/PA8mRl9adfE+psAVAifPV/NtPHNOu8IJnmygJ
	 78Kqw2CyKfngdW6t7j6n5lmcPgjaRAgFkXbKIv2jzQcfMuqQXFWZ3vbAY8bSiEPLUBo4X
	 DAl4KSzLbz47JDqSVH3SKV50FW3HgaFVxFzGekk/740M9L+Y4ERzrkkcmXgQci9KRT1Ya
	 ZzFawj37/cd6WN5lalz/3M+fDEa6aOZ5gG6fxgdFgGn4LQdFOVugR/lZu9bLQ0yCKNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=;
	b=41kJPldKyDuHppHcWOh8+lsODbqyGFt9Y3U/vAgxTurfVLFtXjdHFKH0Th7lWwNxPw/h
	 jVbC0u6bMoTFZWhvg6zBw8jV3Ph9eU0vsG7+mrOPgLuLyGFQB1mKrUmaCb+kE7Ew2Rgb0
	 Tn4WYXPg1auDqlPhbeViT7M4pNRmSVpTUwvvleBT1yrOUHPlubcwP8nUhNKQGvvopeVmI
	 AV5h9BlIMTwga6JY6RomN4sCKXinDJh6lN5Vkqib1k+wd0+EBKme7153eeyI/lbfe//92
	 bMTmFrQGK28JFCSeNhM4piMwqOaXqIdazRJ+4dnOZV9WWTqPd7lOE+eT1zSO6o4PyGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pnoi2s68;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cut0qX+X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05256606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05256606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pnoi2s68;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cut0qX+X
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QAWt2015587
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:29:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=; b=Pnoi2s68jYC19aj1
	uzhw52t4t2CdR/mJsKAs/N88g0IHMghl26oLg1AN4Va+9IxUqpQAoOm0jPGk6bqo
	DFs94HD7JsTy5iS9fVXmu3w9mXu984IQAAGQkZC3ENFLsyQFni1bpJRiaOcZadhS
	cT8f+ZpbKDQlQ6y37YFvGNMllkzsHDBavrXVuHSBjyBim6LH5xqoHHTQRsNOFq3k
	3o49UpK2yVgfLyVksm3lpLuq+g5Z6tZJnvMZGd+P1oAV447NGAa+hvvq4vPlDZZg
	fyGwJrnxEHfA276cnA7z2UVKxTEoxZeYxswDTa12RIggbnlhvPcIM6Q54H9CdoAI
	8DsPsw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab79g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:29:44 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d3232fso305753285a.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589784; x=1798194584; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=;
        b=cut0qX+Xt7afw7qjV0XKgmDHQe2HTPgNw+IEfe5jzbRn+aoGYpZnynNoI3ufbyL/LJ
         mbet7DP8vgaSVMBhTjjBlQ02jpEfDnn1My0dm2EdqEnOsK27LMmT8WptfrFfBoHmZbOS
         JpBEj6fXuVzVcmPKDBhIAFrclOP1gl6PWL37j5yEPik/vdwJJZDvOGej33jD46BDcRSk
         eHhAlyZKGgpnzZK3vfS/8YIj/w9Nn7hChrc8X/M0DSRmA0hWqkM+eLB/tYF67KmH6jje
         n2vNYkl4UlH6S/MW9A9LSrzGYnY86HUdJRGLkixjGv7vvjiCfJeD6J4muMCFw/5AKDkx
         R37Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589784; x=1798194584;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=;
        b=zDHIaPSgyCxepb/bmuRm6A2IeZZ9t9XJtT067wahQIKNTRA+0bfFvnEVFrQrJACGUM
         t6pj+l0z4kvIDXjd9D0rqJsokPtZE6CSgjuVrfyDMBXOGfeCFMAaW+HYhF1wXRAL8YIL
         /Ssb2ZYrcJ3AXeaNI68y2MN37jOQPUEUPq++oe916MYRlBJhz8PjxWAkUgFz/ycrDrwe
         P/Dap3rxH8QxINRiVMO2lvd+YY/+wccMdWknATwMXWe79HFnuEBjiJaht9165WboT306
         GtFlKq+wGkmo2mKldKqqDQPI2v4jdS3+9YeL2q6tpC9neKxDMmv2ZnhNVexABji0tkRd
         X4Iw==
X-Forwarded-Encrypted: i=1; AL+hErFEoKKdK+jY8v8P5zUWIkNZ+ba/uFvIFLFRx0KcAQgO/FnPA70Gxr/WAU2eUav1uEYVi1jg8XDnBWN5@vger.kernel.org
X-Gm-Message-State: AB4q+uGD5H3UVyCOtH0UhqW7rFo+C7LYuLRLrOhW4A+N/CUDohxJ8Ajr
	vc8KY660l/XK4Bn+gLHNt9i9hk2JQYzxaXCpIvl90+Wy4lkHfRMJgZXw8hJDHun/3BorIf4m/9J
	bk6+nUkyk4yBf0rKFu9950g+ydnJn6XHFtCOKwhivD/s6YTWPBwkdXz+1pP6P2k2X
X-Gm-Gg: AZFdTZcwXKxWbJiWqIkVr0El6EYvtuO2+j3hEMi1mmci9nHbKKPYY1R4WWjy8V7g+uu
	oyU72jZNR0Gd/2cRp6rPy3zKsKLSU29bU2jhm+EodvT0/oHimD8YN3kd3PTyGKtTPSXmJlSD5mZ
	b7zVQLhYgWGDrwBMDf0dD2f6qAAAr2ZjcNUnim046JZYYmzaj8+ABHKo1dMdwp4q3CHMz2LUH/9
	eu0KdOBnJyvULVM62e5KsW49lE3twEM5MxRZ3eP8ho0JxRzceXUlNEsDJc7eysdttK5iEfqAwl5
	zswVDyRpwDdagkSBRzVBkxXyCWnFKWz69RY91CWa+rfew7vayC9Ioo875YBf2I3r7snP5fgIrmo
	PXTgJJ3PAkShPjs8YIIGlokrhzOQrnBFmWRDzv9j+Jp1nH9b/G2Mq5GOMITIJe7dmfdCuyOi/6y
	i5jlREa5B/7yrkU7rPO+4CD3UYBA8884S2nxZjZ/v0stVfxIP2Xp3bSHAMC+U8ATCerMT9suzvW
	A==
X-Received: by 2002:a05:620a:414a:b0:93f:228c:5301 with SMTP id af79cd13be357-94f13843501mr976160985a.64.1797589784134;
        Fri, 18 Dec 2026 02:29:44 -0800 (PST)
X-Received: by 2002:a05:620a:414a:b0:93f:228c:5301 with SMTP id af79cd13be357-94f13843501mr976156285a.64.1797589783485;
        Fri, 18 Dec 2026 02:29:43 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm20585215e9.2.2026.12.18.02.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:29:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:29:35 +0100
Subject: [PATCH v2 1/3] dt-bindings: clock: qcom: rename the Seca TCSR
 clock controller compatible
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
Message-Id: <20261218-seca-tcsrcc-fix-name-v2-1-b2c23a755b4d@oss.qualcomm.com>
References: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
In-Reply-To: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>, Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2159;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=MZiCXxCTxRupwbtZY7y7c4Wa5EF5nCTpMFviuO3V56c=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQsR1JXWrO4j0Z0W0UAkRvVik756uOIWYaTX5
 1iYwHvjK7+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayULEQAKCRAFnS7L/zaE
 w6AkD/4tyrRH9lSfR5XkmSqqZNHC/tU2UedMSIbcYWTPICWxAimwmWjV/HpjfL/RF6E7VPUoRNY
 I2Lj05heOUoWKqpljXO1uiD2Q7MlUqRLTtcYZ/kfN7sk+oXUVsUbmfg2MtFIbVdxQ0Z/J88LA6g
 hZUrJQheaIu0Kua5eE+nLuvlbLFtpcjF/HThXtJqSNLYWUTTPwp3xgg1PSgaGJjBawhDtuLio9J
 nGX68ocEFmmNjRXxONKjO4P2hMIfIXQEC8H1SAmXNCEvDtL2bpozcM3OfuGWx0fh5vmUOHdgQyU
 9ib1bnrkG9HXZNIengU/cSWRA1jSb9k9HOKH2G+Og8wN3dgFT9pOyqz7WotRJGNQ2ZlclotPvQg
 kCGoKvJ+zgqpGk15anKLjyB+CImkQ0NAmiSks9LUiQs/VDHitBpnpeUwweor5nGUeCuktMRWkUy
 CKCZJLUEz4po4ebT92UaCOsTAstZs72WuIukxzKLeaKYBd+vJ7NInn5miSL/7NnMFo+rXNt6jg3
 TVzKTzuEvUkFnjugWoKjw/YxjgAClWpSZmUXxopIxvSwUdUzDdhekpQADY/GcBtQ42qzpXdL1wa
 v7i0N3+9V03Ce62kOZeeHe+T2sO4qCzRfSFuK6fP2ErzlkL7h2Q4TaIkSGoE6Tsla0vocAIG1bJ
 TfazcBDUvNM7sgQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b250b18 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=0T0GSI-QCUeNIzyyRBoA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX9Oxi2ojQsmAK
 MWiHu4viZ3NceItfT83FOs87UBA1ctfij0vo3N3h39RvMwwSJP440qywS2eGGMlO8NbdMuSzsDg
 3PIL71OBYImzuQkIXnU0/CxROE+I6iE=
X-Proofpoint-GUID: venal-jFrlK_xQ4QO59MOT0Ithcs8g_l
X-Proofpoint-ORIG-GUID: venal-jFrlK_xQ4QO59MOT0Ithcs8g_l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX7pPrLg0MKe6K
 6ej4vIpH/lByQH3+LEyc8sGI13swlJcp0r2Sd4n43zjwucWNNvvmqvXPZeQQS1IWbCmNLzNZyzH
 lSR1uCXoHvUBglVlf6kgtE7RLn9NBnEswir5TDUABUE2saJ69/RW5NnZ+KibRgLbYaaPyFJYmBc
 LhBI9Y3MLnm/I+vUFJdPkEADPW7DPoXFooAh9IvJT7NIiu4L/xV3ztJcWjrsft2tvn56Bx+hDE3
 6lBDS4lh9Rp/I2dqUm8i+sEchAkRBGaA2R0g/bdJSPy7PgwOt1pUu0Y8Ep4B0Qc4gTDKF++vDOJ
 e8GfYI78chv4sXX/s3YaQWA8iRVRDVqzUySdHIvMKYmXQmhsRoAfBYzTqR9mpIp4F+yEDVyBd8Q
 shVWTV4lZjLx/GvfUkye6vxaVyMWee3SWAXP+yKB3T7ExocIPC7MpCrTqmwOwfnNRh2f4CQ/5VD
 WniIdWyyYTb9tj/WpTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041

The GCC clock changes for Seca used the "qcom,seca-tcsr" compatible to
refer to the TCSR *clock controller*. However, on its cousin platform
Nord, we use "qcom,nord-tcsrcc" to that end while "qcom,nord-tcsr" refers
to the register block modelled as syscon and provided to the SCM driver.

In order to avoid confusion and free up "qcom,seca-tcsr" for the syscon
device on Seca, align the naming convention between Nord and Seca by
changing the compatible to "qcom,seca-tcsrcc".

Fixes: 2606a05944a6 ("dt-bindings: clock: qcom: document the Seca TCSR Clock Controller")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../bindings/clock/{qcom,seca-tcsr.yaml => qcom,seca-tcsrcc.yaml}   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml b/Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
similarity index 90%
rename from Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
rename to Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
index c1ba7827cb83c26fb99a3905c287426cba30a4af..55d3db131bee7acc030fa68343862d1ac599b98b 100644
--- a/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
 %YAML 1.2
 ---
-$id: http://devicetree.org/schemas/clock/qcom,seca-tcsr.yaml#
+$id: http://devicetree.org/schemas/clock/qcom,seca-tcsrcc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
 title: Top Control and Status Register Clock Controller on Qualcomm Seca SoC
@@ -17,7 +17,7 @@ description: |
 
 properties:
   compatible:
-    const: qcom,seca-tcsr
+    const: qcom,seca-tcsrcc
 
   reg:
     maxItems: 1
@@ -51,7 +51,7 @@ examples:
     #include <dt-bindings/clock/qcom,rpmh.h>
 
     clock-controller@f1d7000 {
-      compatible = "qcom,seca-tcsr";
+      compatible = "qcom,seca-tcsrcc";
       reg = <0xf1d7000 0xf00c>;
       clocks = <&rpmhcc RPMH_CXO_CLK>;
       #clock-cells = <1>;

-- 
2.47.3

