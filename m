Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016335;
	b=ULPGYQnsnAR+EiX9jUxEvyit8JKT2biujpr9DQCpNRFDXwG4w0t+iT3vV0lvYvH95ePe
	 p5yfXmFR/Fl6PQ/QvLnpmrp6mO/gXEpGNB3p59/SWMvaU4EX4mw0BTHjc0CTU+CNm/VWB
	 cJPnvr4IGGiu30SdexjMFwILG/Z8Bu3vyxw19B2VOPBLdhFIeIDcZFYiPu3+JNSmSRdMq
	 wR4qkZsZxzr4bnDf6OzWZrvBFSRncyNyZ24qC7jYhkD1bdQSR2heWufeHMg5zjuNNIxNi
	 MFtdXRqwpJpfVWRwDrznNVA5hTj5TTFVnNrj4y4gglcOpTanaTZBRDIsIKYq1Otx47Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016335;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=;
	b=LKIreV22IN8LEcDPxtTI6+LBPR+CiuxFJarJRfAjYeG2HexUeXD9LtFbxNSsZAouQcJy
	 i0iGzL8DhMlxYK4E/Y01F10Y3fjwXJwKbfPbbzEpGLyohB1GANgG8/mcr0UR8L0Q34H74
	 ic35aLSGLTv5BXAduUWhaqv8Z6ElgaB1N8D7HWzzUUq9KxvENH9KUBGzT94zwjI2mLAFy
	 oRNgJtDHhVsXwzIgSTYu3rAd4ikMHC8+kyN4RnZeQzp2Z/MfiNMlccUzzXimwqW6rGvn7
	 I4UeIOT1PJ+k+aUtBtj6fR6Znjc1ypdU47rCAp3Yz+90+R0lzsoNv9SND2EkvR7JEYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NhLrq/cN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kA49RlW+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FBE606A33C
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1FBE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NhLrq/cN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kA49RlW+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN8m7xZ3175571
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:58:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=; b=NhLrq/cNvQvT1DVL
	qLiP/Om3AIQQJNm8UyS5brg1cVagyjujyDVffs8DW4fwKhuEfAG5awmRfOT0mdlH
	N4C6otpGFjwdLm45LL2LlQko8yD2rbWv3aS3wi5tJYuw8xnZ+q0izSVBJM0bk0de
	6hUHH11rihtlSL0pORYqtNEIaW3HONzQ1C3btWeT/aW5SzLEYvtYIe8ulfQjSC4h
	aQd9VV3z+qgm/GfXkAYSqkelgTpP8PNNwpzE+Gv7rhdWaiYkq57nVNGI3nhHCDu9
	pbBzIYgjrRwt4EJdR1RYXEsQ0juGaKiJXsRAUoi15kE0Xb2xYEI2mHFKYSEU2lW0
	8iCXFg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yr1ay-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:58:54 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7607efe98so18595615ad.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016334; x=1798621134; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=;
        b=kA49RlW+8EZkGcT+EL2qHzgstcAaTyq3cJndx3s/5InoOFeKB0Y50mjfAa++ydXsZu
         JyPBuGWNDE1F9SP+7ggGCDblOL7KF9mY/gC8Fq0P3UMuP5rYRDKcAcTKR01Ke2XP7lHW
         bO/Y0t1gONLf/tFhBI813U/n3dr95Dg+GjatWg4i8Y5iaNGMwcruTb6b3fEgTcDQJokb
         BCQnWIHyc/UKjWUOajAXcW0S5kzqFk47oyX7Wl6JvqlpDEp+4/46jg/vuxYJBIqTzTfN
         6RIx/uXcTLig2RpuX+/oweSujHb1v/qpBkXpTaKcQ3ovppr4ddUEM/3r4tzYrQD2zr/T
         tf1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016334; x=1798621134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=;
        b=mjvX9kfUIEeEI3OfTzo0pY7mbDYlkHVOCzTey3G87vOLJw4pS5f3ZCqISjflJvqPCs
         qI3yZgEV2MypVZTcDK0CZw6jKBtI3RSxZfuxkEu7oNOD+xpIUpclb9/yxFkgtR6Nkw2V
         SPw8p+PE6JWLMqWeBpUPRzjiHZZIa0v8zEvRqYeXP5HBQlTP/GdZPJgYYAXO4GFz2WN8
         1e65zLNvAvLa7q/2NwhQsPqSDcGMA3rUXrw+tgLZyxXuJRdMWfX1ceG/XkVGRuOougHd
         o7cIYYiImyirrSJiNOYUyVSSb+EVPekPqP5+J0dIeEKlj1e7CKr1WT0YU57FtdWfcW/t
         GFcA==
X-Forwarded-Encrypted: i=1; AL+hErFFZ7ySvDn9e4abiB45ISS7W4PJ5RWJvLY1AT6rMlZ5ANyoAg09mds+2+vNnsWEeaGxlnJ1r6FhsTRH@vger.kernel.org
X-Gm-Message-State: AB4q+uFIolXWl3vq9fVu2mKwcT2gJ+dm+uvnCGOPnYafo0Mdn9hs+07k
	dTzWe20QekciS50I1Z8RJeBJSoPniPXgzxddk8f1bNvEG9+MpR9GGViRYMdlltTPhsdUtX2CZSt
	tMO5oC4SoFM5tI9xyEg1ORn97SzjFAxVFG/rCnq7sNuUtyQmk+wZtVkmUOk2PG44X
X-Gm-Gg: AZFdTZdrlJ7gVGDx1BrvD4C/aP1e0Fs+345cdmkkluV3PjqE041VI0Bbmvs92noaAMy
	R8zx64KvUAs+Jd82KzpdWv1J5oW1SgkGR/p/ow2k8u7r87hPPpgLIx+3PFBPdtIFzevzvNb/9/4
	C5FSUgkhcr+h/jCamS+GgnVuZ3Bmnq5Kbj14d/nVyz3ZLW8Zlnn+aa71rtf9dFfOwVxhlg9PgIO
	SPidMokuB1bu0QxuRP7ZO72PL+MxdB4UdE4iVzTJwBeidLx+635xAYSiT2L9Hj7MeqeOo5+zqA6
	YPfE6K1Wfgme79sSpOwynaanl/prrWrn41Rm/7l07JsObTX+oc0otlNpnn98mpQY1Y8z+F3paG/
	PGszhxOyQQ409SsX0/NQ2jdTQHzy+lHCOJ80d20X9BOAGN3FqUsI8mmo4s82ZkOivV8ci/q/uw3
	Zqa+/GfJlP6Qdi2U2o/V6piog1bDM/9ayz2IlwaPpc/iO0xep95A==
X-Received: by 2002:a17:903:1a4e:b0:2f7:5ef3:ea5b with SMTP id d9443c01a7336-2f7722ff9d7mr41301505ad.16.1798016333682;
        Wed, 23 Dec 2026 00:58:53 -0800 (PST)
X-Received: by 2002:a17:903:1a4e:b0:2f7:5ef3:ea5b with SMTP id d9443c01a7336-2f7722ff9d7mr41301325ad.16.1798016333213;
        Wed, 23 Dec 2026 00:58:53 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:58:52 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:03 +0800
Subject: [PATCH 2/9] dt-bindings: sram: Allow dump-table subnode in
 mmio-sram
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
Message-Id: <20261223-memory_dump-v1-2-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=2305;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=QAHqdj1aTquMZITrwxW5ahiZm8pnWiTnFn6ruK0qK00=;
 b=YlVXEPmwubjfno+tYWbTItb7TMDnFDpk2S4q+/BmcxE2BWhHIZYiWQdN2fE4sZ245YSa3dPOb
 GcSOK0Hnn/sBdAE5yxivdQNS7OLfZTgJtDEMnC30csBSx1eEK8mp51C
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-GUID: MuTjlMRQlZjbLh_HKvn0MTyiLkSFMCNq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfXwL5RSPD+C6Zq
 iLcGAetc/xDXv8DH7S0rEwn8kn4dInmOlYE8f7406U8UnuDmHqb9OdTUImEIoyJNxEKx5GYyC19
 zW8jq86yTiLMTCqaNLRIz418YaAzFqqH8O1VuU/R05jXJrj2NDhd/duQKpE79HpR4mNLlftOFht
 rfM3Lo+Ob5A673zorCjqVrBzLyKedTFQs45q6p3gxKSPUi0VNMUg/nFnV4uyjxGqHU11haH3xlV
 v4yoqKXIhVqBdPDyEgOZwRUa7Cx8qopB1JmKI6OymYyUo5et/qZH1LA80mk+ywgayXMpmUT/+Xx
 p3n3EO4jU0D6l7YVyar5GdawZ7UmmJDfo0z/0rHrONyqUPO/oi5UxAdBV+IxvdUGC9TtaHYBULR
 oYsrk/lDLSQYyGmVgyvqffV7wEozqv2AxCLo5qBTt+8cGpVUM5nOBSJfucH+oQOja9B7PAO+OTI
 YVrtDcRT2iCm+e5rchA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX6LhLsVGOvZbR
 n+Z4wNAHOtntxJdmWfzcDlaXxT5GGLOK+QQ/9TS3+WXuwNvPas2JwrJkPMdtoumLvesg4nMeUCT
 INNCzo5eleo894PBP9Ziz2qiFvDToCc=
X-Proofpoint-ORIG-GUID: MuTjlMRQlZjbLh_HKvn0MTyiLkSFMCNq
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2b8d4e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=fSIXLigcwU7_OGwIagAA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1011 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032

The generic mmio-sram child node schema only accepts a fixed
list of compatibles and a single reg range. The Qualcomm dump
table node introduced in qcom,dump-table.yaml needs two reg
entries, one for the table base address and one for its total
size.

Add the qcom,dump-table-48 and qcom,dump-table-56 fallback
compatibles to the list of allowed child compatibles, and allow
up to two reg entries. When one of these compatibles is present,
validate the node against qcom,dump-table.yaml, which constrains
reg to exactly the two entries. All other child nodes keep the
existing limit of one reg entry.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sram/sram.yaml | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sram/sram.yaml b/Documentation/devicetree/bindings/sram/sram.yaml
index b09a70b3d576..416156c9c1fc 100644
--- a/Documentation/devicetree/bindings/sram/sram.yaml
+++ b/Documentation/devicetree/bindings/sram/sram.yaml
@@ -101,6 +101,8 @@ patternProperties:
             - arm,juno-scp-shmem
             - arm,scmi-shmem
             - arm,scp-shmem
+            - qcom,dump-table-48
+            - qcom,dump-table-56
             - qcom,pil-reloc-info
             - renesas,smp-sram
             - rockchip,rk3066-smp-sram
@@ -112,7 +114,8 @@ patternProperties:
       reg:
         description:
           IO mem address range, relative to the SRAM range.
-        maxItems: 1
+        minItems: 1
+        maxItems: 2
 
       reg-io-width:
         description:
@@ -149,6 +152,23 @@ patternProperties:
     required:
       - reg
 
+    allOf:
+      - if:
+          properties:
+            compatible:
+              contains:
+                enum:
+                  - qcom,dump-table-48
+                  - qcom,dump-table-56
+          required:
+            - compatible
+        then:
+          $ref: /schemas/soc/qcom/qcom,dump-table.yaml#
+        else:
+          properties:
+            reg:
+              maxItems: 1
+
     additionalProperties: false
 
 required:

-- 
2.43.0

