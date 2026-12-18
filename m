Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574189;
	b=O8ojnxoNtJYzmDWDW0oH+enA0M3DcvEdZPug5IfVJiKbNDSqy90+66cumZdoXrejb/GT
	 YNpo9qNPkgMZh5BoqaK4vdit+YKklUbAhyhoO3okPD7WYHSjrL3uk6RawCm1/nJtVMiXT
	 OIIJ24/vHw7IRGICJWNYnzEVqnRW4Idcp8vT5xCGkQDNaF/seaX3tqZAxW8So8XuIQh+B
	 vptjaX19BhBDOB8CehjY9lb7l4U4QD86mbml5Std1LU9WDd6YyrKEy+a4jM8Vq3my4XPA
	 Oenqo9HbppjTRNSNVtAYDVSCoNEvVKy9BA5UiECcd856uTQ3ABYCrFCi7nM2k2gHBPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N2mJ/9w9NvlI5AeqYSi3n4Lmx5neS4pDkySrvkRioWA=;
	b=vqjIoZ2FRI3gGgEsUDwcIJthB60svuqGxURKNabdslS8csjQc+D0LwBO4QzPwiGJwZTX
	 0eEMnXIjs9QXru8Pi4/b1ifh2XSqpYEBUApdv0JIrTwmr+E3cxdfSwkXSHfFi52kPIck7
	 9E1bbzkI2MhnsD3W3V1e5lkJLN6cLrBLy96kiSSlCCPrK5peYpKi/ArxQL1mZI7rsV3Wc
	 usUa+EoXJpYeI2u9UuVBOCk5DYJSXrdz7MwRhIkodPq0cE/xBorRd/eoGbm2zHWSddVej
	 5LBTlJVv+xxd7l0TAiB5q01PCMuTyE9sxuuBU+Sh7qs6GJ1dZuqqs1ghAhi3dsMHFrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qy9PCEmE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QcdK/q6p";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635CA606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 635CA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qy9PCEmE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QcdK/q6p
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bVsE3234032
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N2mJ/9w9NvlI5AeqYSi3n4Lmx5neS4pDkySrvkRioWA=; b=Qy9PCEmEaHxwKVlq
	OXZ4eEKEG4fRbiGfmJ8dFPY3zNBXXv31jFqFPkoHTAU+CAakhL3I2iW44JtvOrOy
	OMIKTwWTly4B0I5Dg9ML9uSlEdb9bq8cQO0LzVn2G3XAuqsTezWUp6zh5LQNf1IR
	MvSf0pXEfoSGDWrOyP9I7Ljwbsntk/fA5aSqiqYTX5iBmbTuooplDkZ1PUvAn2lz
	N7GaGODlmXxLPUpuDSKDjBP+Pndgn9StY74h4J/qLNPyGG9UeKu93uRZaECBHs9f
	SqCo5PA7md8tN6C5M0CrRcGVqHGtS0jjdApZTG4To7Y7xgOA2+jaTyHBnaZeOVno
	YLNRBg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90u93q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:48 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93cb7f9bb86so344798885a.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574187; x=1798178987; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2mJ/9w9NvlI5AeqYSi3n4Lmx5neS4pDkySrvkRioWA=;
        b=QcdK/q6pj4WFbmtgBHf1LRRzW6jB2VcseVNIkgKM8m235HDvLP//sYX+D5jlqEtGWG
         MR7VYb0+IsBx+vS6byO7Bgl6QRa7Z9avBjVNI1oy46zNrGd42BB3JC+0kYTBC09tLyx9
         FNx0XzGBAjqCbuNYHR6vkrsG1ZCaxkx7KPbUvz0INwa02xFLy0d78zMoaqpZ0nqPMIu7
         zfZzPktEEVvVEqg0EIAo+okllSScYgkjDDm4uAEPhl3FQapP/2A3eNwzDnJ4O5v0UA2K
         KGgwaF44oDEFtyWhl8BRv6+LMmeLNqXEawZOTaGq0Kwzv5FkZykvrsEJyy3dOJxc5FGx
         o05g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574187; x=1798178987;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2mJ/9w9NvlI5AeqYSi3n4Lmx5neS4pDkySrvkRioWA=;
        b=Gse07Lvf1sk24uX0ZIUEw7fdcsm0HyicE/9ypJ1Arr2pINs1YqFEf81gB6SmgDgdkT
         UEP+j7+Qo3JMCcwfuQwBRgbQqpgmo9hrff71Na/5eRBFaI6gJzx/lm5CvGpUxs6X1OGQ
         9jS9kTtxiPMnERMASTOhaIJKVu+XYrFHwuVSlXb5BFN4KJUqvPfEtabUCbwYepIfW9A1
         hNGFqBQrxDbY6lhy9vHvDI/y+VGg80WmI3gKObupu3zpsLnwL7s7WCIdwtX43uHMSehJ
         ljkhLuyMeyaetQv9sKwz8N0WmX6uccGtlOwSw7yvlblZf4MoH9E52YtM5aj+ZBui8tUN
         S/Og==
X-Forwarded-Encrypted: i=1; AL+hErFqzlqzvS/ANLzgB9g16cFSMNdViJnkwggN2/l+k1vVacdHu4w7naGxec+iW7c8J8HYd++ipZfoMxPL@vger.kernel.org
X-Gm-Message-State: AB4q+uHh+Tu7n7lp8W5yfhXESgKc4DHzabXs6ja1C4TpEROuaU69fPIf
	djsk1tBjpNHifSEfcjX0VoPbfAEVRLJabLHZ80J7O90p6y4+VCOtPP/K4D934wMrWLH1sLS4BF9
	FNQO30J3lctCwL6Rfnsf1TZnXGwbHkV3ekPMidBTz1qqQfM2d9xaexUeFhMnXqo/c
X-Gm-Gg: AZFdTZfeaNtYG52yKITIHNXsQE2EzugeCzCjzU5wfdxh/6gB35g83Y2zuMhiNyTzCHw
	KU20rbOthwlTi8/x3jcdpFpbhJ+8Wgd1+JPMQEAAT3p7xjTuDlVyRboLRUvF1TGo5y1vvSA7xfk
	03aTEzTTr3f4SVRuAqvUqoIo88h1SlB/HRwOeopYP74JWZKh6xuVXW0twUoBQth5N5Pi1ruUsMw
	Y7fp8ntd6btegftxnacsjrN4FZAZLpRnmS7/lHBYFEwo1DpAVEyGcgTrz/C96IqAOZt/h1soz1V
	zwfpvq6vItEsUgKGYb9BGG9TD3fY+ybw2C5wwNh57fe/tQLPqqt85atd9qZS12cvqRjLJNHGwYG
	EhtBJREYKFBR49vra1wEBvHaQ2n8P8Q/1wzKZZXObxLYgsh0EtubiDJc9nCF6+3JsgiAwHVDTCC
	y6ry11IoInUG5h2yJoRl0USQ/nmgjlpHdgrEFuIfYB/eANYIefbw3/kwxrRAZn6r90ygk8AWjz
X-Received: by 2002:a05:620a:298c:b0:94c:b4e5:a911 with SMTP id af79cd13be357-94f0e97917cmr746522185a.8.1797574187400;
        Thu, 17 Dec 2026 22:09:47 -0800 (PST)
X-Received: by 2002:a05:620a:298c:b0:94c:b4e5:a911 with SMTP id af79cd13be357-94f0e97917cmr746519685a.8.1797574186996;
        Thu, 17 Dec 2026 22:09:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:23 +0200
Subject: [PATCH v4 02/17] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 MSM8974 SS PHY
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
Message-Id: <20261218-msm8974-usb3-v4-2-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3016;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=P4RwsvnP5sjtQQ1OHiAZVKhqTZItC50NhIXNG2OKhGE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4cY+H8LQ5rQccweKDaNOcpuykVpmhVHeEX9
 NxRnElwEhOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHAAKCRCLPIo+Aiko
 1blFCACEuj2Z1qSTWTsdGirU7KjBzs+XAQ4nc+dpc1i18p8nVZMjNc0aPnyKjUDsuM4g9b6svD2
 LaRY7HuotH0CLXJSMdPAfny0EYtR50v01kmQ/gTlDXoUHfDTi47LDiFl1CoAwEsziJu1WQGs9+P
 rDHh5Qo4ibXyUYvdldW8RL6ff37v+SdlUypLY6c+N3m4AHm8YnOQVJuIHk3ujNsuIvKckZQFf0A
 tWfp/7qIK5/liJpOHkRW0gEOt5RkwsJbvU6e6BaZN2g7IIjBHXn47PVUiR7dpLKPx5miwDLlpDm
 k58vHfOGFBOSxCUY3DVxVIeQoWzcvu3JXpXFH+OU2+udwhc2
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: tZnpwFoc4KI9fjjoPHIpiovs5nIeI4y3
X-Proofpoint-GUID: tZnpwFoc4KI9fjjoPHIpiovs5nIeI4y3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX73ZXqZcl+odo
 RC0jCActGaR2GT9fBa/qZyGLSmyPiHfKfyTFLlb+fMACPQzs1Qj2du4sMZsx3ENGtHr9Qg0MBQY
 kzQJkUWuFrXECA0RNbVSu5IEBWDW/mG3WqWq9TvVoW9vlpIipXry6tTtDm/SbJQCHMuS9YqOc4k
 3oIL5SWo3AtOLk1Sig6kOGi1DI7EssjrZKyAxi17fxM2WvpiSFot71BOAxVDCSWH1JTWMQwCUao
 ouycYOdyV+jY7uOwQYjbkN1UZ9vKCr6LgHkFOqoKSTtBDmX3GMqcPXkHSWOvQ4tLswsPqINY7sS
 DHGJMCbSJ5UGaxCUs3GAlS9hdNPn5/1IAobCjByuulQSu2UyQvWCqAXLLoheo0kyYcX1azrWZ9L
 9fi7wF/Goz+UggEKpXFp619cVhxn3jNTwvCRQhjuzlJmyB5jH9NFkYEpkpp0ZiRt669owRGSaok
 HQfzF85bNDkSqFVozpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX56tocQtMGMZg
 L8gwvhMb/DCLrf9Oov7SmnvH0ARoIR0mlT2sCGVwGDJCMk+PEflcu/Vy6oI0M2LThf6ASuziKtT
 SNNq7XQM3HeWWsltju9OTZHTR1zMbgA=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24ce2c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=imSposixiD4wQLy4gMwA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180024

The MSM8974 DWC3 wrapper contains the same QSCRATCH-controlled
SuperSpeed PHY as IPQ806x (SS_PHY_CTRL at qscratch + 0x30 with an
identical bit layout, CR protocol port for the lane registers), but the
binding only covers IPQ806x.

The analog parameters programmed into the PHY differ between the SoCs,
so add a separate qcom,msm8974-usb-phy-ss compatible. On MSM8974 the
PHY has its own block reset in the GCC (GCC_USB3_PHY_BCR) and is
powered from the 1.8 V analog rail supplied by the PMIC and from
VDD_CX, which has to stay at the nominal corner while the PHY is in
use, so require the reset, the supply, the power domain and its
performance state there. The IPQ806x PHY rails are not
software-controlled, so do not allow them for that SoC, but keep the
reset optional, as the IPQ806x GCC has USB30 PHY resets too. The
MSM8974 PHY takes the USB30 master clock, which clocks its QSCRATCH
registers, and its reference, fed to the pads by the PMIC differential
XO buffer.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml      | 51 ++++++++++++++++++++--
 1 file changed, 47 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
index 6cf5c6c06072..969c59fb2790 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: qcom,ipq806x-usb-phy-ss
+    enum:
+      - qcom,ipq806x-usb-phy-ss
+      - qcom,msm8974-usb-phy-ss
 
   "#phy-cells":
     const: 0
@@ -30,9 +32,19 @@ properties:
 
   clock-names:
     minItems: 1
-    items:
-      - const: ref
-      - const: xo
+    maxItems: 2
+
+  resets:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  required-opps:
+    maxItems: 1
+
+  vdda1p8-supply:
+    description: 1.8 V analog supply
 
   qcom,rx-eq:
     $ref: /schemas/types.yaml#/definitions/uint32
@@ -59,6 +71,37 @@ required:
   - clocks
   - clock-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8974-usb-phy-ss
+    then:
+      properties:
+        clocks:
+          items:
+            - description: QSCRATCH register clock
+            - description: Reference clock fed to the pads
+        clock-names:
+          items:
+            - const: core
+            - const: ref
+      required:
+        - power-domains
+        - required-opps
+        - resets
+        - vdda1p8-supply
+    else:
+      properties:
+        clock-names:
+          minItems: 1
+          items:
+            - const: ref
+            - const: xo
+        power-domains: false
+        required-opps: false
+        vdda1p8-supply: false
+
 additionalProperties: false
 
 examples:

-- 
2.47.3

