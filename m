Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345493;
	b=sJlIvP6VgtNrRDXeR3YJPxzdczP8jKoZ7FkAfu+ETWLiHbc4QABjxBYf7vEwwsr/IolD
	 EBMagF3VN3FnzEVUNFJTAXGLef2CvGQ1QhWNagzQ3AGscRTTCEiEMS1XjwbsuouL16XnW
	 1JE+EXW6yThZvCO6wOu1FmfkQTG6ikNQkJ/OesEM7i6wqxfCRy+SfbJNtRVzGQkUGEWby
	 MfL1XizJ8pt+KdoByQwN71hCv23uCZZGP6AIS7t1qvSdLGiefIEsfEYmwWYZMhFv+boYh
	 loFCSC9Tno3jWnedq5CBzy26gP5IChpHzMCjhhLCJAbGXuk3fmL+kKP0QHCMNMRsEFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345493;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=oAhyfEtE7ZPE5RWRdRwsV/wTEEglfD/hi6xJ+dLlgn4eiBbVrtSqHPcVWNsiUpK0dUR1
	 Lbd7F/oD93yDdlACUmmwLQhIs0k3lh61Edif1kNzoQtC2T9nW/VIBBgepwiEeMIQ/DIhy
	 dTorp5Yz6J+zxD7zV7HVCC97dUhLjsb4K+mAbouKB1rwmnuyct/BgsFcHY/rfypS+4QgT
	 Jz6KEQvhZprrMwyE3ew34QwzEEqCxGQ6q6OxLEtpu/uxm+jQlOHC1VP0/GJb0u7Kf8U4D
	 DnqKwTHtCmw6zrAhThyPCDLEgUvZJjKvxtjOe0bcqjeWPL3zHnkkWcVYdKum3Q/13qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E0GgZbhF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0Y7kpI8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B229606A689
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B229606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E0GgZbhF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0Y7kpI8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Uwn065263
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:38:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=E0GgZbhFHbp4jKOg
	65UI0x/fJboI/a9sXTs7f7kDNYH/MMTL1YCEv1ld0uT4MzmJog61tE2AaEDAofgu
	0hICW38SA/xwhukZvIF83GcN9o3ET/TYFyePRAloSow+lG5nAuGg7esIhOyUtVsL
	i2ZvK99PhyGn77SdWOu/lnmFLvof6S5uawA54Ksb+iHlohty6Or9xAIQJb8vvxrY
	MhaMilK5lS0BAA3JqwvRLAkG2p+plMhJhiMFe6z1gemHvyeLMAqg/hBSZ+eYh7ao
	2Z5xKBEjD2whn6n3w5rtrgn+D5v8/tNGl/ZzDuUx/x6RLhg+YYQpUFgegxCKf1HB
	ID+byw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52s6u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:38:10 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41b099809so783568a91.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345490; x=1797950290; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=i0Y7kpI8Ri5UZmcaGFEoVk0lYQE12MOuyIk/a7J3xtJw1zAoJGoyCyLvJ6ZqkcNfCH
         7+wvAz83KTDmaFtDq3vdCZzyV3o9d/Q0s9Zvl3FMdgzHovrMxP+SLFjotJ39YdY4dCd4
         7QEvWuo1IRjitQMmYcEtpF8TBzJmfij4o/BrrN5ek2r/uV89Z8v0KNxWKbDJse+eff4y
         jnegLNQWtTZVjx4kOScBZa1eIqWPz+OXj/zAR3LjF47moyovdfIcjUCM1Ng9oqzJDObJ
         K6EyNlpr2ptjF9nFnCLPDgScTLV/DALdhNJ0N8o1pgJ4vdRXS8RVAiKY3+7TQnCFc7I/
         j/PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345490; x=1797950290;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=EwAevPKsZYOa2ei6cPvPDRRysGQz+XOnOwEL5LQTj4i4yKCiZsQprGh/A/Wn/YrSCm
         rtyOaaXPnRsWk3ee7OIuoqkbusOaNFqFg2EHNiEToLjtEVoNW98kyPyu+a8mrcBkb5Sd
         il/HZ/9C/gnqldeCsyvIXGa1b8xdIxl0fOXT+cYlB669gMICTNM+12Nq+UKYvl7oenfF
         BvhtZTsctNS6J3l7fyIkw3b2aGWcU2QvjXBQ5/top+BbfLACXLJsatbp0RhMANZY6FXK
         LzlO7dRLS2tXtCSIwVpEOKMhDaVyzpl1TJGYHwye5k0b0YOhWi82HeoGxPoy/GDwlUSN
         VmAg==
X-Forwarded-Encrypted: i=1; AL+hErGvmR1m0AJ/3Qkz5hzG5PVhW4eY+z5XMZ+8fiUECtnNG0y4OwqrCCVOWjwTLK7FEd6cXTv6EsZIUaHd@vger.kernel.org
X-Gm-Message-State: AB4q+uFSqmdeDcNWsAI+oux7/soKcHs2WtTkhscSEWwVgZ7JKKM4rxn1
	Do+/IGdHQlHal5Bhn+ZFX2+3B9QtMPUKW775fRoqScu3lvyP/B1+cwGsxfeC3GV17bm/eBvsEb8
	JUmYhWNqiSa6Mp+uqXqpoy6BTHLcf1xhdHmfI0EPAlk68mUx+7J0afG9GMBOR/U9N
X-Gm-Gg: AZFdTZeZ4604kgEjZIY8V5vMg7CNbGD+UfDXTLaFF8kMlGwZ61crLxPIy/RT8+DKwXL
	RwtXUi8mQR7Reb4otmzbtSipE1e9BTtMFEHqKBZReIXvAulG11DGL75omrvOfGu5+RhhEQ1R8Jd
	w19//xlc7FQoBYM35YMjovAWwL/nDfvC8gNiIBHmXmw5pA7VTKNF8M7TGdcQKDIeWflZc8/00a4
	9lWoGYHJbA7/hLNugWcLHqLUSZAPhQIJJb6ND0qMl26j7L8qC7ma746ZPGuXWRl4zR6ScJ0oTPP
	RMmF1JeTiUtyC9Vmy3+jzrUpP0ar10xXselFZhkwa2vwhKTv/mG9sSxEwsVzzQh9Qnt39HpCFfb
	wfoiRxY0AKIaJabszzL5LfZ/qHbIHW5sA8FCehVwqIUlLtBqNunnpecPCGcVPUqaPPesqVhSc+e
	6YP9BMHzT2CauwGg==
X-Received: by 2002:a17:90b:39a5:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b8e9fef2e1mr7873780a91.32.1797345489500;
        Tue, 15 Dec 2026 06:38:09 -0800 (PST)
X-Received: by 2002:a17:90b:39a5:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b8e9fef2e1mr7873738a91.32.1797345488994;
        Tue, 15 Dec 2026 06:38:08 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:08 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:07:49 +0530
Subject: [PATCH v8 1/7] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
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
Message-Id: <20261215-pm8010_i2c_support-v8-1-bcc15d4e5c75@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=vzzEtWm2K1J/1VYTlW69rkmItQXpXD09BCT0TRgjzvl2JZbPyr75oUZuyYdCi/EwyKiAXbpfe
 Cd990wpHwI0BCoOCAkzFflxeXBOgd4/ErXOTFq9sZ4pCl1dkQA2jwz3
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2150d2 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX110pCZ0A7S0o
 yc09F7gypv/BfwWGd33u9t/w/MtA/Rx7Gir3CgFhqGoYQBpZqOaqjVlBzwygnAUGdOrygngJGQo
 jQ7hu31Zek9lgzteCYCOcqtSVBWBsomAC8f8/oGVg+T16uOVdyOcWOWrr+EEK22qmdVETsZTahV
 A2an3W/p4YaDJXjxliZHnh1opEm2JC5IVK6/YdAbFLnPVVHwXtRIoL9F3A6KX9YcQ46JmjVmS+k
 2AgS/TvuV8BzOz7KJ8jW6QrT9u2STNv+rdjuL9F6FiVpKHEiOyTqIc8NmHFFFEvTPfn6CbfTbNd
 WUvCXjW/8FOKlwdgD1Xp1Gid/g91BYUX4pXEZmzPLkse+8M0WTqH5vOCFI5BGRRxkY/9k48DOAZ
 etCSS07FI19nkPUf5v6G2aJLsOwXrg6dMAphcx0Qw2TLnnmXj+dpHGk/6W05StKrrwfX87bF8W4
 BxALYvfuJiZGinbZ6Ww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfXyXhxSiSy4y1/
 nD8vPS5vxbf6b6qhYd+GswZk71zzdGFXFH9avAJNcLG3DcfycA6dQDDKIMMt07oTBfrHyNB8Xkg
 25l5ag4rxdo8m5FyZ+xmce2Pg3jk4bs=
X-Proofpoint-ORIG-GUID: NCm0wxhIY5jdfs5ljp2uYLkibUPpz7NO
X-Proofpoint-GUID: NCm0wxhIY5jdfs5ljp2uYLkibUPpz7NO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150058

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

