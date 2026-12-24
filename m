Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100196;
	b=tbiOcNAkL78nKHSeOwGq6RfiGUmZivBzToVbFI58SBgjiQZyXDwAwQm78pG/nKLn6dJG
	 qnz+VGigSr7CD4SCEkLswsF8/XWshelnpn96cUMrH90sS3+9gsHaJsZJBljl1b4ugELYH
	 qiVhWVniq8lsM+cS8tg/8quggcNy42lXyaptzMCUSL/jfy5ARz58B0o/523sqEKKsrBMM
	 H9s6xcZ6/dmbH2Lo8PXzTaUNbSB0t7PcktJEMm966QuEtUF4SzWXbcFuBONotBu7jOWG9
	 wDLEow2ob12ETpO+MkjWqsyAX4kOdnj6ns+hv6NQ1znszt0x72wc8K2YMjd0fKWnZVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
	b=HVfX+dNxqUxZReWiqi0GZPDQRlhvv9W0TdAI24btq8992cEwk9aMfcinm2OtTrIASbA0
	 PGRxK2DV46YpToQLA7NycMUlLOIwWv01tQ/A/hzxX/nkucZXKWHGw7stK0fEVupOytZDA
	 XVRGdzf3D7iPL2/wGCFNLejcePGaGP3kidh11B4X0UpCVvLluGIFq42UoII/Zh2r7pBuX
	 rUXLbkYDZKrR0yZ0DxeFYdkJyNtgMVXJm4sgzM2oQFqb5BK3WBANcVc/1/gzP5CIE1csA
	 BQHCcrXB6470Jo1bqrMkpEBFpMHEkmGg1Rx01Wz6+NIQDXLakYjNebjyNlXkiCGYrLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aV/11yOA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BU6OT0KC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B187606A33A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B187606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aV/11yOA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BU6OT0KC
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SYKa274586
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:16:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=; b=aV/11yOALGPbphrl
	mS6q/jGJtGmTfnIzd4RIYjOtEB8nFQ8GG9V1SMolJ6Exy8kzN03l465G9SSOtVNb
	Xd22msk5+o487BNwEppdqzpv5BGX2jZf1btvbz/8Ni3GaAl9TMjJF+Tl0/0ecRlV
	VtrZN/24GvYXzSkSVUS2d4Q7lytVFQe15H8s2OXGSAjyDmhCgmZmUZiqXijidLl/
	uGnRt2KmRhwWoZfuvn0Bdop3p5Z1AvGhz2AbPEIduxglg1a4RRtG4zohZxZ20baC
	NgWrwZs507YnFRD2Vu/eH4UXdeX67MeLKZuqnvnAtFoEloD3pWjlhZQYdGJPEWHN
	2zIouw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxbtxd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:16:35 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so3697903eec.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 00:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798100194; x=1798704994; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=BU6OT0KCf2NI205DMmtgOfR5HCpInL8GyMw9odML3CW54p6aDUR6iFbtNE/UzNXeYS
         maNWs4WBIl7xCqAYnolTX4Hzgj4J36WYB9maO3OAFw0GfoPU/J3oE6sPygeiT7RwwxCl
         y37PX4idx7d10rNk4RCrWJTac2Ez2p2auzGWhXe4/A+b3WqANKHFf7CAgzmY8qjZGPkS
         YMK/5oGl/GF9ot/bxxwdN3DXipZt8XKLi/6FfPV8xX4aKMZpCcUiRoirIG57H6KBdAtN
         6XXO8gr5eP3M2xgataNQPQyjCJzNXAyopUULNtDtw5QuIw5pkQlSBrLcrbhYlSOcRusk
         SJWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100194; x=1798704994;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=TgVQmwUHX9NnTgQMO3k29DkSiIcSkiOa6kWcKCwaJkmuLesKfFXg5EhLD1GqWwZKa6
         iOxpCQjDIFpcXSy2LLGrx9YUDDhLHzb/bES0kHZyHvpCs4DLiWfBtxBfWOHTJOEC2wGb
         1GI/pYglpHPASJossvVGVBFinCbT+JUGGCsNUxAnojA+aF9oc+xSdA+Gkvb0sQmT+8F+
         xUwEAiigBmNkJG1FH4QMJ+Zgu3i1O46fz6y4v5+HeGnTr7Fjfn39gZ6WcptyK5cnHTzn
         piSZebm81Ms67cNTQ1cKwSgtAvt9WiJgIlT643FjsVAG/QwVP77C1q3pS3mrUxTgeTDq
         02uA==
X-Forwarded-Encrypted: i=1; AL+hErHCuym/gdgIBKHd/2X8ahTsIQc/d36zsy1pIPfOIYoPoszMVUsGwhn2IdjW7gGvmhqqhMZxSViRImcN@vger.kernel.org
X-Gm-Message-State: AB4q+uHG8G2PDI5y6Ikqec9/bCe32vQ+bX4KaovebpgnBV1rT5QJ2ct8
	QXiEO7RUVmcO13IgamQzOcrVu8qAfh4ygSeHSWeu2bnTPB4HI3/vj3OeXWvHNAfbpm78qxiC3we
	fbegIU9dPJYLJnEcqoxWo2V+i0KytiDG2QrCPUl0r34amnaSaTmtbfoDYLfnvuuMR
X-Gm-Gg: AZFdTZdAtjjdfZNm2Cl4qSjTldK+rQv8mJYxzrKE7JqAd4znvQq6K9IQcutJtOdwXi4
	e6/5zi50E1vLyGu4oNCQ8ycbDuhnXTfrqKIa84SEPj87bSkGS+cFg4ZsgmfG+E/t9dxZtGkJJGP
	mealzcpcp8vLaLtgy0p4QUTLFcbSB3mg/G1DTXdVQgAe1mmLBbpkzJWrFHOLO6tJFQ87N3dNwM/
	Tn95i5FeZLi5+A2kDKq+Sa2hB5VP4ZGrlOT5IvYX/zrGfjXLvhOjT7YxnW0SIRVVUk5ajx4FhhQ
	F4GtF45klhsi1LZFhptCk6V8yZpTOIW93/qRWj12fqtEeMZEe018/13IKPyhBgORNa5go2sXLZs
	/2W2dTdet1z40uSi02z8C4/o/S73520obaO9V9HhWYkbaZs9/NFUtX5SZEZ8DdvrTLU29G+djzy
	p7gTk9voAClzlEdEA=
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr11302766eec.8.1798100194185;
        Thu, 24 Dec 2026 00:16:34 -0800 (PST)
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr11302734eec.8.1798100193559;
        Thu, 24 Dec 2026 00:16:33 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm60862913eec.24.2026.12.24.00.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:16:33 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 16:16:24 +0800
Subject: [PATCH v3 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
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
Message-Id: <20261224-qca6595-bt-support-v3-1-49834b21deec@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-GUID: uY1h5YA5PCy6BOJQ_ljanZnY4FMcKyq6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfXxOv0k+E4LVRI
 WMYB9NWEhugord/38+HDrAoEalYgaK3nIy6T/qIVq0u41iGPCr0AbHoDjzpfH7pV3VPBzR3XjGM
 V7mJ83glbSfHvhBjA1WWXrE98Js3c80=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2cd4e3 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=GJwfwH6uDBmCNSumD5EA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: uY1h5YA5PCy6BOJQ_ljanZnY4FMcKyq6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX1wApKDBYghuP
 1ZagHpHZ/K3ly6YdfOqEGkCBGZ+9ruvqIqX6YF3Qe2kOoGzVQVeQFRozaot5ADi+ZBglJbLGY4V
 RHsRArzouAOx4ScPz8Q8POqG8p4JHlAAqeh6m9UttFuNa8rWdePMF8Y1vnIvJcMwFh8Zd+V7XYE
 mQNeQfe+r5ZS8QupjCJu34fMv/JMp1MNGOC/ctGI9KQ9MstP/GcTvG5AsnYrZ/tyPM4lsY3jPjt
 WQovapGExDTjBeeKO3PeRM7t4V6Llm81xTPch0c9tRl7BFf7MI8pGUGkmsKJpULxycSnfpUD/VR
 zfXeRJeN4IP3pehcepDvxbHBA11VXqtnYgb84JXfLOmePMCvoN4NtrICKR4mhkTLBK0cjfg4q7M
 QkOXQzkh7tK8Z0QW5NAsFy7OMVtcTw7BzDxmZzOzp1Jemtf5xK1TDZLQjzCigsKcx78Dw+2QmtA
 0ajkwKk98Nysymy41lQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240032

Add device tree binding documentation for the Qualcomm QCA6595
(Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
controller in M.2 Key-E form factor. When the PCIe device
(0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
automatically creates a serdev child node; no regulator supplies
or enable GPIOs are needed in the Device Tree.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..ee06a53ea26e
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,41 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/bluetooth/qcom,qca6595-bt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm QCA6595 Bluetooth
+
+maintainers:
+  - Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
+  - Rocky Liao <quic_rjliao@quicinc.com>
+
+description:
+  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
+  Key-E form factor. Power sequencing is managed by the M.2 connector;
+  no regulator supplies or enable GPIOs are needed in the Device Tree.
+
+properties:
+  compatible:
+    enum:
+      - qcom,qca6595-bt
+
+required:
+  - compatible
+
+allOf:
+  - $ref: bluetooth-controller.yaml#
+  - $ref: qcom,bluetooth-common.yaml
+  - $ref: /schemas/serial/serial-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    serial {
+        bluetooth {
+            compatible = "qcom,qca6595-bt";
+            max-speed = <3000000>;
+            firmware-name = "gnnv20.bin";
+        };
+    };

-- 
2.43.0

