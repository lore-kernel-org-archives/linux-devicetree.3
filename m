Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129704;
	b=NUcC4oKHazWREw/5jfLoLvaNaoldWX4noL+uY94uLpN536pzy9zq0o8cEvKUiRjhbkmX
	 SnUXyR0CLk2sz2ydKeuFYf41y8vEfQRB8WzWeV0fhsjioPQxP9sTwwrcS0ltPWbw0hR42
	 QCooZafUDSIxk9vSQK1wcQEM+3xyzVQymFvr2G+VpdFDGxpKwFf5Cn01JfLe5LuCRAn3y
	 6Y+Z5WX7u0iESx1aB0fI7qfBmZgDiiMVzoaCABduAt4rcbdHygUbEzVkYhft5FUabsp/I
	 xff3dWumJ0xLKmwkFxz+BAYht7j8tjPft4EnVIm4FFqeoaIrirTaThEG/sO4DbPSzfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
	b=t0ywlr1vHXWRXBWTKt+cCxtN0hSUvyR8P0Zn73t8ns7Ds4K0fYvwwaU1QwHGpjQj53bR
	 W+FzCu4ICuWvA3HucnLBREwQsy/bHK4meu/7WbahGvn0JmvMBKtfyu56scg23h1N5B/JJ
	 TaUjebh2Gg3/qxXG9YwhO4gmGDkUKwN9YMnD743FBs0xPXZfnRNSRj8aeBFj1u3OqXZlp
	 TKpIaqPuw3JKLoU2KL5L67bMi9/UNX2WWwh8prVrx+O4wN6IuGOjue5Fn8nPQxVy2xptV
	 oaYh0ejpmJzhikQPPnrr28ufDI2uJHLB8mMrcl5Ecxr771gcDUfM5LZL8woLPSMwL6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iHmuJw+S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LZMvi5O2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96E0606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C96E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iHmuJw+S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LZMvi5O2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQQ3b959323
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:55:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=; b=iHmuJw+SZZpEvsgj
	404RLOOLNbLdpcw4Lj8l9XFXB84veCgxd+eNwKkCwDHlqso2nv8WF/666z5N4ro9
	wYMqx7d3IcLNmGd4/Ls4CfZSoPBiYtvqSQcMUAx7dsWjq/fdO43I1ozLnYNuAhiZ
	j0xQOG/aqT9lW+nwV0QU/8mzG3tBs2WnqbywLkNa8s1gzkOBC62T8x+rW3/+7q8Y
	VlMpOgykw/l0mTTBaX4OsmfptuQAemPZzRiqUDidy2shP1vwYX7fGnjul9Qcpv4u
	riqNkwNerBT0iAAHBOSWqScu7W/NDzYvk3DIauL+IaFoTPtuhvFVV/U9Z7uiFD2p
	sjk6ow==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa21gan-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:55:02 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so9210334a12.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129702; x=1796734502; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=LZMvi5O2MnPBnKVBjOmt5dhKpcCxbM4UjgG+Nri04XFnS0nIjMxHeyJOJ0NvGY4mpY
         Vl0JMH4F04pb3OYqCmdf2O233iinzybiaLvIjFPwBHas8KMxjo6tpP1YegCTlL99FicD
         1WbnUy4qIzmqX0WRHFypFkr/PNMFE7lOF3nl2bkjPcXb5xNSDkD0gSJATqlpBO/JVgR8
         q6KZnTBLLebihDkPT3E/YF5mjsMzCk9KvKyA23IAv6TlnbSm/Ius2jwaxQpMurWN+++L
         xtAWQjhm+C1EGY/DeR8Fgsj1KYnQX+0BRY0Lgi2Ztt/EgCWFNsuJICdvOdk51B9PSKiq
         +xXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129702; x=1796734502;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=uFbF/lDfhRsR+7wHtPcx5MmaIy4+GYvTtNHgy8Mwjdl8Fzl8Xo0+rai5f4Bho+iFE9
         2VEAPWEbiDw6uMfNtQBRZwHFlH/tBzkOsaBz1XPy6qcq3bFtNkCJg7Sc6Xd9v3LdatAx
         22dy+5XKGMuS95SbRwqsIwyxqA8QBgTQkxS4lny9O/gA0QzDGwNO2jxkjoWczLg3WBzw
         GXorNpZ5B/UyHljj42V5IWSBmidWH2CU2KJun9gI8875i3cCkS5mlj4AF5aXbG0xNaq6
         OJo2Bq+MhDYUvVy6EuMgzp3LSTCgnjcZkR8f14qK8k7PDOqZ2lwofEtA73otfVS5IdOt
         tsCA==
X-Forwarded-Encrypted: i=1; AL+hErE+gZ+k7LidOE8AJhNRbkKYiHJ2ishiXDBeXFuesT+eWIyLFMtXfL49YFZXTnEjxpNyqib35TTbMCTt@vger.kernel.org
X-Gm-Message-State: APuU4Z+X+/hfXRcYZvibRkGz1Vnz+dYnRrJyFFErGFyfGwy0y7+XxiYY
	m1u9iQWlfwh7RRGkEUrgQx9HObYW+Re94jWFzNPlYJ+XrNQU9d18LoD3lCcH3r77XsJ8juJtZcr
	DVL2LmmEK/MSEZJApINT0m53JE2PiC4PZvvSS7dNa5cZA8nndQ4qZbqDmYZCxSmtw
X-Gm-Gg: AZFdTZe9vpOH60cTzJj/WSfnpCMg//0fRDbGoLEHzAOLaQysJc7yKpmOhfK3l2LB/kP
	DIlYMe+Nrn6ZJO5P+s88Oe6zrefD5eE3H8+VmMqizcRV/6E5txgv9+rToteSlLQtxzSjuv9SI4h
	nmx2N3jlm1AuBBgo8XoXab2X0Pc3/iaLuxesaEX9fnJIEN59NGFodIbLB3FMnQkHZFYH3iTXBjj
	sw4jxGR3X2n4M9tdilj8kfV5F/2PC3R3/P529y7U23GAEp3Txc80sGl49yARiXjskGfYvNDE8HL
	2T+Cr/tfimMQqzyCOSm5wdzoDm2eMFpPb2Xb1d+rEr7mhgxQ4Xsz1EU5nt/KzJS0SPApOTm+tSY
	zO8aa6K/ePBIaA8pr60qRc1d0ZPOktrpH5Jzhn9c4g59mFegaYqjroyDa1M3lbkFMGLinFzK9t9
	2XmgcJS1U=
X-Received: by 2002:a17:90b:4d10:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b41c852d1dmr38322583a91.5.1796129701547;
        Tue, 01 Dec 2026 04:55:01 -0800 (PST)
X-Received: by 2002:a17:90b:4d10:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b41c852d1dmr38322551a91.5.1796129701075;
        Tue, 01 Dec 2026 04:55:01 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb1b66sm59601135a91.1.2026.12.01.04.54.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:55:00 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 18:24:47 +0530
Subject: [PATCH v2 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord
 firmware-managed PCIe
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
Message-Id: <20261201-nord-pcie-fw-dt-v2-1-fde9a08b1385@oss.qualcomm.com>
References: <20261201-nord-pcie-fw-dt-v2-0-fde9a08b1385@oss.qualcomm.com>
In-Reply-To: <20261201-nord-pcie-fw-dt-v2-0-fde9a08b1385@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796129690; l=2086;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=HYZfgnFBQ7sFyZySO4GNSwqcTzN9S72HF9RGut6wuHQ=;
 b=lqEYQtry4rAODNzTWqAm/F/1yDYLHKF9lDnDXVsuf9kuOZ8WaDcnTGk8oArlfY0MoU+SRKU7Q
 DgiHp/kWiL+DLcEitnHLWmx1G5vVx16jBiGX0s/SawDdlW8U/5CKJEF
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ec3a6 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=32A4OutYTLkuvZnKZToA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: ph16T5r1qlBvswfZTX2knxiDf_Q3LaAL
X-Proofpoint-ORIG-GUID: ph16T5r1qlBvswfZTX2knxiDf_Q3LaAL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX7Jm/rsyKZ6tn
 3kRe2fkdrtsKNc2hhFftdSqdwUAselxB5DAhB4+mR0GfA+eyvbVCWCV6o4BXFq2zPVNB2h/fdph
 guBX/fqJ8fjj/b5ZirauqvWjbrpvmKE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX9OIhoP3GiJPP
 DWVKM6RndDvAzE8qjEgtrD0P5TbpgpJtirlh6RNJr66n1s5aU+KkvR5llWVPJeCHNoRXQ9oowP9
 3b4CESt+T0U5dHwpOnyVDkm2xzN+X6Z4qb9PCax20n/Fsv3iNt1QUOGgJxFp5O7nxLQgbUoAyGz
 0BUblSKtkGzz+V0wTKCTLU6TiCK+qs978RAp+0VizBo1e9tjRvqOfIx05PO88seP9m0c9xiBNEK
 D9tCu0RfGUNJXZ4MMcQgVQkSSyEeaE/65V/YkVUyPMLY17RjaaJE5lVgpywpoNyvkoEcZ83T0jv
 1AAypbqq7e7McS1tn74HXbrTtQnnvMKj/SC8lKPSK/Rv9uTBqH+lUAZD8oCzKjkspevok/OW+iS
 BTgQwr9XFyf+s6/7+tymlwFjPt9c4MTHHkjHe9K/syzZ4XZ+HkF8juaJqh56Cw0+lnlg0ljsMYQ
 WVvbGBY5w0eAL1+YiBw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

Document the PCIe root complex on the Qualcomm Nord SoC when the
controller is managed by firmware and accessed through an ECAM region.

Nord's firmware-managed PCIe controller is compatible with the SA8255P
controller, so add "qcom,nord-pcie-fw" with "qcom,pcie-sa8255p" as a
fallback compatible and reuse the existing binding.

Nord exposes an I/O window in addition to the non-prefetchable and
prefetchable memory windows, so allow up to three "ranges" entries.
The controller also provides a "global" interrupt, so allow it as an
optional ninth interrupt after the MSI interrupts.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index 1f2d098b8638..349099e300da 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
@@ -16,7 +16,12 @@ description:
 
 properties:
   compatible:
-    const: qcom,pcie-sa8255p
+    oneOf:
+      - const: qcom,pcie-sa8255p
+      - items:
+          - enum:
+              - qcom,nord-pcie-fw
+          - const: qcom,pcie-sa8255p
 
   reg:
     description:
@@ -30,15 +35,16 @@ properties:
     description:
       As described in IEEE Std 1275-1994, but must provide at least a
       definition of non-prefetchable memory. One or both of prefetchable Memory
-      may also be provided.
+      and IO Space may also be provided.
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   interrupts:
     minItems: 8
-    maxItems: 8
+    maxItems: 9
 
   interrupt-names:
+    minItems: 8
     items:
       - const: msi0
       - const: msi1
@@ -48,6 +54,7 @@ properties:
       - const: msi5
       - const: msi6
       - const: msi7
+      - const: global
 
   power-domains:
     maxItems: 1

-- 
2.43.0

