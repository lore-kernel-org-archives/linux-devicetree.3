Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548141;
	b=suNFrgYV2UcOn7rlk0ODLze5gKSKdWftVvBnERJEBx20xtsnw0zCVsd1AhKBJ4B8oo18
	 9JWA/eaWC0g4wXANz2ia21rMR33Qy2uLQv0monzaTor6bZwVuI3zWyJXEny2p3TcSAfnr
	 danjwTDxFYij43qpdkrgfvQTIAH4cBaO11VBnra8Qo+2KHmJANcEYgphEaO6sdo7B6YSt
	 +LAspCRtFyUKrQfSRsl++S7EOU9ZGROD8+xNhSm319e512u8bImNwOEmR0OxS7TWbDCO7
	 DGT9ph7wNpxLbFg44BrkAaSVtyYR59caGsmGDM8BOa92VkGLQh+PSnN5aqxtxh80IbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=;
	b=01PdNMajrhswbosANAs1RFUSYS7OwDWqTdcqnT2aTzNGsMhZueSGtXIbfaVdmFd6GpMB
	 /UdNLfbvAESfP22JQOtatvzz4/WrLu6K33v+iBQ/Nh0o4g9ebzxT/aYkBLb957Yoj84Rn
	 Dv1mU/UGg08JiT8wscOSjGIc+XYozOkp1Aa9CYkxjDZPG6fhiot++WMRm7Am/ySSXmp8f
	 Zr5EKAAw/5dO5KqGyIgBDp+8p2eCdpkRMPLCs0B3g0tIW1luVv7xuOwd52+subbrWEL1a
	 jHPdOX0nZgspUyU1BNPOkKBCu5cNxy3rwf4Z2jCLIpJFlM8Sd/hRErlTC2EaH1VArHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S57TOqsq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YeQSzbLC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D36606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36D36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S57TOqsq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YeQSzbLC
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkimW2066488
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:42:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=; b=S57TOqsqz4ZitrQi
	sZt4rCb6xC7EB2fU7fAgnrxCuKih2v3NQ/GWqEXiBt4wWJ9NQotGTe5sDAfEEtDn
	mdWOmldNYHQ8UYt9BgyVS6rwmfatz7MoczXIi/B0w6duhHz0gZg92z+v8YNzUNac
	RsXZ3qy2C1UIrbAi1iqCoUQN+LuVSaM8Bnkn0LDNBCgEYbhi7boRRnRqWNBDR7P9
	ymKWUapmcNxbohMJga1Z51wbzQ7/4rjVgzJP3NX+V14sKomywc3SkUAQct8pqTDt
	TbU8Mgnb54xSvJXIKIsROhStU5J/NuXXRrEC25C4P+2WaRbMGG6rXHqepq8G21Po
	V+jdKw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd2xa9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:42:20 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbdf41fc50so6345087a91.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548140; x=1799152940; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=;
        b=YeQSzbLCpY/tNMe0wH4r7+aQVTvUyXqe+Cg8MVPMdh0/O+tXjtGXejjuvNh2JBbZBb
         4w+k3lW2GTUPnqohveRvWMxlumFjUvUsDba6bhDgBuwfyjQ79HV+dyVJWtc9o7nNxhQO
         47PnqxmVcco34J9t0dLifpL0ffCAUpHzT5HG2+wDA5Sv2oaXxb2QewKZcNa2fdm4Gk0I
         r8QrAvIPaB+D2g9d6kkhxBSDwkoQEmyjUKu/vjQv43lRHWSbBwV61wCE80ryIWNIMT0i
         wCRyniYcYNFqkY+oNrsEccKGscBGavcqWAkxeGjlKOUaG2o8g/PvNlF4DvjTgsydGepg
         qZBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548140; x=1799152940;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=;
        b=ChHcn8R77xujZz41iyI0hWHtCznNDAAtacplgVurGEe1NfeGi79FMnrUNJkzOWyA1G
         eySOGR+0IHEoV5ZU+bwFVakDjvb96fYOmgXnAnGSKQP06KijvNfOnWUB2Dplgl6WT3vz
         m70eJXI9PTEGT37Bpsb09JQgqojRVed/hCLmWuh2Ye2zl5zpalB/f+WHSaEKCcJlFrkG
         95LrY0GA1DHiPXyW/Af2XZm4N5q1364NFxrhDpZ2GCzaqWZMlOzRXxg5r2pUeRyWn7bI
         6nAjMYWRUixokMo2E+H5t7mE5bYbermEAig6p7/aKy16AfdlifXh7KYgdE2LP8zapsNY
         MQJg==
X-Forwarded-Encrypted: i=1; AL+hErF1tMJhX3ZOsQgOYf719A4X0fjcN6TvI2HEvD9o8iCBw8dTjXpqUJ70lZq96VuvwdZ/aqJJyI5IpUbg@vger.kernel.org
X-Gm-Message-State: AB4q+uHJkAaYk46We96chR1EenHjJQguuMQMZcKJTaJvwZZktNTMrYJP
	oQttr9tLQ6jT7vtmapi0trY5uE1qNO73WxTgKRkHDWcsHD+mveeoygHV4kodezJP8qpqN2lm3vY
	Gd5nNpLu2uSg33A6hz/Jorv/booWFfvMX1qmwA70SuTWml7CkCEIAnaRXVEDny/d9
X-Gm-Gg: AZFdTZf5ehnfMQ8tbniE8k3TxHWX8/p9HE3QppE1P1k9eB6Ng/FEhej5yWrnFkWPv6X
	sBtO/pIWOxme/7TaenH6D8fTzcTOCxu9vuYvKfww8yvOMxPRBVARjhIQs0C/rI9AHshAzIfm2vY
	EaEuyusGViFBA6wqKdE2yL3y4WxLvM5repLAVWnks04/0b9Xct7+zR8t8Qe+4WF4h7+8Y/E/Q1E
	Kkfvirny7I/5d/5m5RBUZR7+v9nvy3qs1uNf1Oy8SWzqwNq5fU2gBNC3WAuFM7eAA4Ic26zPFl8
	r4gvC5gQ9bqY6nXcO+3Umfig3D0TW9Gkx5zeU6DkggrXE1ObUSAR/JN8LBRVN0bS+g4ubmc9GCI
	kV/SSgptnRhrLYltXmzUIwqlYCuJGHJsD0y4V8Qd2e39LMv7vwcGr/2N4/ImPIGyigHTCcx5R1P
	eY0oBhgjj3UjAMvA==
X-Received: by 2002:a17:90b:578b:b0:3bc:2859:d807 with SMTP id 98e67ed59e1d1-3bc2859db53mr11508245a91.30.1798548139780;
        Tue, 29 Dec 2026 04:42:19 -0800 (PST)
X-Received: by 2002:a17:90b:578b:b0:3bc:2859:d807 with SMTP id 98e67ed59e1d1-3bc2859db53mr11508235a91.30.1798548139265;
        Tue, 29 Dec 2026 04:42:19 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:42:18 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:32 +0530
Subject: [PATCH v10 8/8] dt-bindings: mfd: pm8008: Make vdd-l1-l2-supply
 conditional on LDO1/LDO2 use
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-pm8010_i2c_support-v10-8-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=1690;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=zujWA82LHDgkrMUIUJ+m0ROglEeTr4CJ0fdz/qw5QVU=;
 b=vBdXkNOXNshsZFdbebpOXs+1xIMcYmb2V8Fl/xgryvD5w8mKFVgSKV9AB7t07e3taB1+TT+9i
 by0m0yJyDKaDB8cm1r9lGF5/O6tSNZfFqEJSEDKvLYssNijw1EASblR
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-ORIG-GUID: hYp8L_87csW3iXms4WCVMN49N63hpfyw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX8qcM4LM51CTj
 cyKkpnoFK91xZ1QCQ3/Pg4sE6GtTYEc4upqK8V6pkJ/OG4QHUd2WgEGMS5KjB4MOlblj6GLMv72
 VZeLQNW0gAT5t4cRZgR5kCBmSmS65Ng=
X-Proofpoint-GUID: hYp8L_87csW3iXms4WCVMN49N63hpfyw
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b33aaac cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Ob_ApYZQ64-Ihhx3Js4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX0+y+W4cN6wrn
 cRti31UCdeESv9ccQo06DXWArxrI73ghuEbM8d2g3f4jqUQGozys2fYL1CThUuvQtRHMGSuX6we
 Q8+jqgUOnCNiBmqSo//UQe6QQSoNXYawmZ30oIVTJYOSGJdHzNGeIIMmkQFnKBcy6364CMikj/L
 geeYwNHT2bgVoL1S8pjRAEWdXYEWlTOWFjH0NXGedS5/LUEwdMfBMWS4SWA17gqrLpg2nShcjjZ
 15uw4jZUAz4XKK0KV1FRz3egraMh94PdZRf4t8tOyfkpitpf50GIFKujcesqow067KRZoAkMzje
 u3ezyljbclSTAccRbiyXkhR4KLMDqStmWT1qsN3TJGcaD9nvXVzf/GgqbivMFhRqg4x4g0HZiov
 VT79Tsh2uHbOE4aRq3snTUUOVXsThrzR/3pXtdfIkAqC3wbx7wIhDdWDfvytwnW6qaxYK3Tf9uR
 C55SjHSPyyM0Ap0Z8iw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

Some PM8010 designs don't use LDO1/LDO2 at all and tie VIN_1_2 to
ground instead of to a real rail, so there's nothing sensible to put
in vdd-l1-l2-supply. Right now it's in the top-level required: list
unconditionally, so dtbs_check rejects a node that correctly leaves
it out.

Only require vdd-l1-l2-supply when the regulators node actually
declares ldo1 or ldo2. Boards that use neither can now omit both the
LDO nodes and the supply; boards that use either still have to supply
it, so all existing in-tree users keep passing dtbs_check unchanged.

Cc: Loïc Minier <loic.minier@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 4354cf8843ed..4d424784e2b3 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
   - vdd-l6-supply
@@ -149,6 +148,20 @@ allOf:
         interrupts: false
         "#interrupt-cells": false
 
+  - if:
+      properties:
+        regulators:
+          anyOf:
+            - required:
+                - ldo1
+            - required:
+                - ldo2
+      required:
+        - regulators
+    then:
+      required:
+        - vdd-l1-l2-supply
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

