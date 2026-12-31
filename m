Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720525;
	b=PCYzByFDjuC9Zjp28a+77UaZfkopbqVsW4EWQsjkDvVrEaK79l50+L7pSOqiwES+odE5
	 DHSejkdmJEKQwJekwsFXSwrurY7/B32E2f3HqM3FJc1ny0MRYDZ/h0x4kdnaWqxgyswiU
	 jTnKBX8KW1Nm4icRD3MSRvzgXYvV2UsKkJxYYICsgFdzawZv0XAIJ8VbCXEwiW5cnJc25
	 nzs0HLSGZzEMXXDYYeHwJiwGvn1xg/Pu5VjODRBklYaa8hVZfQzxwUHaE1LU1AfecbCDo
	 dW4eSyQjh0Ou8x1hx698qCfAHQyQfB8+N5aXBzcqVpsiZiT+EGcNMJJRJmumTXDpRGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=;
	b=CH3E0jkEV2XWKWj7W+kiSUHEMNET9LSOOxecjWumpxo85en4YCLtmXNJ3SQFociq4mQ+
	 HSZgyG+Rxd9ShtnikfYAQiZ9UdE5tWaVc8NsP7zJoKwBMv+hQ41HB249a8otEqVE3qzsh
	 cphtifoE7HoR1B+LoG7MYuWuaQcqkLlRU14HChtgdWSbmghZKYk4ndy8iDDqu8e89+gLD
	 40CrvAZo/apji4+EtRNMYVomDzcEfx4/6WRif3pR5vTXhbgmrq9a4J9UDL8qxmMgoQ2Na
	 ACX+v2Wh9TVbKU+b7x5WkZf6RrYWYkWg5bdRjiKZ/IKm/QqGXrnxsuzLQ1XVBVtMuYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VQF3GN3S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAyc8Opz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338E5606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VQF3GN3S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAyc8Opz
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtDHO2915736
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:35:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=; b=VQF3GN3SEQ/uDvAX
	cgf8pBqJ4gRSpruw2wtmvlkXcQDRQ3voDFga9vYhjaGBVRTb4PKOKCCDF4YBfeal
	nmY3rSwvOtyQVCFYZbFwo5YNLySKEoGqMxp7QkWNJhukfWV3AjKokKxWeGkMezMk
	yBsbbeQzCowQsvS8M7oG2qQKlzI6oz3VyMA7jG+eDIrz/mWlqDA51ibT2PuGv+X1
	OiIIV+BO8WrqEfyAIjoSisgBiIp6g2/fwCI3ssaBKwJMaO40Si3ziRkCUfOAfNK0
	7hEGycH5zJI7FEada6UYZUmvER+4ELX6bRFh14B+MZZR10XnA+0YPL//vTFKLmFQ
	TQ4dLg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6tu7t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:35:23 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so8739961b3a.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798720523; x=1799325323; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=;
        b=KAyc8OpznkaBuPh0uESjwh75XN2ljoRUqcvBKI0JL1OeTntYcHyJufYgE7uQJp6Jc9
         Hh9OTPDew6lVoMjrc+xR8/J+YUboMLx+495MrHfZ7IHgWpwyea6nb15qom3Is5xRvyHu
         GxJw5f9tMRQ7ORifqLyzTAxbzCGLfAFGfd3UsLiKZ1YclMpa8WhzfBe0WH14goI12eug
         BHHCxDsKzx64nZMNGJPeZMXHouaHrMhYm6p1VYR0G+2UwSHgHQyRea+7g+SgPWIOudmu
         hlxswYr1oz62DFXgkRBlSvnP/SeAgqSUuEKo/f3MStv75PiIym0io8sdcEkw9k4JIRY6
         yS2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720523; x=1799325323;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=;
        b=UGYrSef0QHIw3t56Xx3+jrYEVJiUBboNbgLRGtPQUN60J8Fch/uPODvUfkMIB0wsBE
         w2zatPjXlbf5sZ3GJLrxLyFRffext/3QqroE3tc3I2VYdoHtxCN0iHzkS9bKLQr6WuvU
         UW68GhPfDD1EUwKon1hPjKczsX68MqJyZWmJGXWjbVQ5WPunX1/N3VxUyzQZDZ2nbPbv
         C1fRWw/Xi9i5EeoOezKcQlBL4+BdhysGe4OJHaVSF+JWj7UR8/xnWodyTF5UIeH7TGwn
         XydXEawfk1uQGq2+/FJdLrSUo+HpS8XkXcJpIBM6F7cdMhfJXvwajP5HmF9e3TM8ecs7
         38iQ==
X-Forwarded-Encrypted: i=1; AL+hErERD9ZYBhfGtrol6V4sebgWmLVZ0vjOcPJBGigdjsLvxdqJLl/Shg4X0mfq8tPbtOB1SQ/JwpJwlEwE@vger.kernel.org
X-Gm-Message-State: AB4q+uEfCiWkNV5clYO/iZtitIU1oB6TgK0SUV+TtGh+ujdCro68+jj8
	zo7y5c58bL4f0UW1ZCMUxZ0Pnw5+i1/OKCovuBonHkQVCwqTFNh1HulR25pdyMCPycLw1FENU84
	/00CXBudE6Y7KNtSAs7ryq2Y76k8sXiu0O4NjkFO1St+u7gLLqc0ponpyoyKrISTVFTmtZ69w
X-Gm-Gg: AZFdTZfqig9ckUKuQuUuYT8i1g9rXOAR2vtv4jnKV1tTL3Sf4p3gfYcOfkTHLZAIyRJ
	AmsMrhckRE4sMKmUBTk7KjKHdwH08kGxjZVOIEQUXyD3DpLOSAi2ZOshbZdbHs8CDIcW3oR+J3F
	v7GBGbJkxRNQB7YdP/t7XauEkvuKghpVoDJHBUG9rNFkO0KUysltO8dBV/ltAzui+JpUZZCwya5
	l/wJzP+GBBgnh0k0tuLB1iSPV3NMVw27No7Kj4Sap5bTaHiLJLaKhL23AiJG1GMtaDLPDY9znJj
	QXtTwlrebxXd8XFa+/AR/rB72dSpznH2W2i4ZKL9+Czr+xKlJjRpL3+fQ/PjCn2TzF3ExwPMzKT
	HzPA5B0gLWwQqjDvH1CmiO6+GWAgmN+ARDfw0PxwBFmZqFnEuBzX0jFLkMPM4OFI+plaUHb4PeV
	ggNnuN5ZovPNTxiWU+kYs=
X-Received: by 2002:a05:6a00:b48:b0:8e1:6df7:662 with SMTP id d2e1a72fcca58-8f274da3fbbmr25536261b3a.11.1798720522874;
        Thu, 31 Dec 2026 04:35:22 -0800 (PST)
X-Received: by 2002:a05:6a00:b48:b0:8e1:6df7:662 with SMTP id d2e1a72fcca58-8f274da3fbbmr25536235b3a.11.1798720522333;
        Thu, 31 Dec 2026 04:35:22 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm27129217b3a.22.2026.12.31.04.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:35:22 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:05:08 +0530
Subject: [PATCH v8 1/4] dt-bindings: mmc: Add dll-presets values for HS400
 and HS200 modes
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
Message-Id: <20261231-sdhci_dll_presets-v8-1-e74ed06bbc97@oss.qualcomm.com>
References: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
In-Reply-To: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798720512; l=2139;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=I8qHxzXbpWTJNc8PoDL46ncZYfMGt5XQbPeb6miIrHY=;
 b=AOf5uZe9zFgTF2geRRG3E8ilTbmA73Hdf8FfrwNVPHGz9+OyCVN+L/AVEMlE838pFZz4myjOT
 sTD614jRHHACp9pLM71P0P6ez/0bZCcPROW/+w4J3SG6pkULAWSQCIr
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-ORIG-GUID: tgtHrdqKqloaBgVUR4OOOCj4trru29uR
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b364c0b cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=swFlU4AFZD9iDPeCbEIA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfX7FluStGeFFlp
 wAF+YzBsquJZ1nCUhCvFRI10PF/lPS1ZKwDb5g1NI7JGEQKJhnIIrc7I9KpnRCLuaos03/WrdCI
 ib6jb6cNykLwHdMbCIAozHxRYDWNJk0=
X-Proofpoint-GUID: tgtHrdqKqloaBgVUR4OOOCj4trru29uR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfX4JyCN+/3NCxZ
 mR2Inl2PDWo3wmaTNgRaxNtQUx5szc0JD3h1EDQ47I244aLFX1M0h611tdNcH1hitKnfeIES45k
 cmsE/Cw0Fzy4t5BMhwrIlcOCb8IodKA1ChMGqGZJchlbua1RCed+wVTtCCv84HQN6ftlMDTHM3J
 8zDQhlZc9wgtleK0jxMAT187csWBBFJGRnnjiNQPNPs2FTKiFSBMugPVFs2ys1FT966rVzDERIn
 NyVkhBYakaoDfv9Zfnwc0OFHTy8ZfArW0lAkD4SYE6kebmtOcBAH4E4GdHCSKn1MqV7+o14NxHH
 +EGMQCbgizP0wzJlboJb5FV/uamGE7/nouf9igQ8+QQMG21w02Txt6dfmLcjY6DeB+z6XOto06w
 XgdzVm+Bq1TaLiwqFupYW8zdTyiOW6f83M0hXNVsCWe2g7p9+bD8DSwuuqbeT//t9XPE27Svxfv
 HKKpaPhyL5wdbf/0Etw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310049

Document the 'dll-presets' property for MMC device tree bindings.
The 'dll-presets' property defines the DLL configurations for HS400
and HS200 modes.

QC SoCs can have 0 to 4 SDHCI instances, and each one may need
different tuning.

Co-developed-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Co-developed-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 .../devicetree/bindings/mmc/qcom,sdhci-msm.yaml    | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
index cc43a3ea1d41..798c2ea4582c 100644
--- a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
+++ b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
@@ -153,6 +153,28 @@ properties:
     description:
       phandle to the Inline Crypto Engine (ICE) hardware block for this controller.
 
+  qcom,dll-presets:
+    $ref: /schemas/types.yaml#/definitions/uint32-matrix
+    description:
+      Per bus speed mode DLL register presets for SDHC instances with the
+      artanis DLL. When present, these are used instead of
+      qcom,dll-config and qcom,ddr-config.
+    items:
+      - description: HS400 mode presets
+        items:
+          - description: DLL_CONFIG register value
+          - description: DLL_CONFIG_2 register value
+          - description: DLL_CONFIG_3 register value
+          - description: DLL_USER_CTRL register value
+          - description: DDR_CONFIG register value
+      - description: HS200 mode presets
+        items:
+          - description: DLL_CONFIG register value
+          - description: DLL_CONFIG_2 register value
+          - description: DLL_CONFIG_3 register value
+          - description: DLL_USER_CTRL register value
+          - description: DDR_CONFIG register value
+
   iommus:
     minItems: 1
     maxItems: 8

-- 
2.34.1

