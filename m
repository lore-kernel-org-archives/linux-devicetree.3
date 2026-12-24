Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097853;
	b=ZnntAUamn/i9B7O0RGh0zyUQT1FH6pqq0bzlD2mnNVMRxYufhUc+RoUdp7EfBJEVXh5O
	 Iq07MNAdKUY4OctLszfT8z4OJ75P8lU0HrMP0djjeM7+65xR6x+OEkGKS7tgz9UbJS0/g
	 rqFq22kbzDwt7pEZAf0BNoRbcYruEcl8oGlMp6/8zTQtYFIoe+VQpDaVjbV1lOByDTRGf
	 UNtNljeypKoa5lPRO14vR1SJ+z41llF75ycx4Kd7UUzcWwZr7rcRopnUpdmUSDn0YN+JH
	 CJF5NyQXsr93DTbCyinqeeNViqEI8F23o5wswhboATVHpZxUnM7wLWUf2tU1Tjiw24Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
	b=SV+L76C3eZ/b9ZMoAhLxfSomqZo+AsfZO0/5hSAokOHK3jPX9rGirJZDj2BJvcTjouiF
	 uQAh8IaVON9N4XJR9xy2x/YIsq7Sy4PXwwxLxz3LqC/dVhEfDuAiYLiKQZnfBdRWKz8r8
	 Q9DSWrlJBlw45opevW0m6MD9RFo4IGmlLtu4/liRxBMNSyOaWuuXGazI2Tua5Y8zRCOvo
	 Wa3YEE2QwMQDetYsNtCAdzYL26buUUdMZmBGi5ITaJEZrrYp/T7uA5Uy9bQM5G0C3+aYj
	 VurC2yIEWOY9hMAtclQBTXvD4gtn+G1x2kRxMPW4sHOkB9+j0VGEijnkcwixbVLjbUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Or89KMWl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pi5oJAGT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FD6606A322
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6FD6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Or89KMWl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pi5oJAGT
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SEMM1695755
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:37:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=; b=Or89KMWlqd7Bltlr
	cyrh0iz+zlQQMQ22n6/YUFG+VQwk6Nm6n0dkgW/TIRRry7Qdds9g5PpyJPkOQosX
	vMouaRO3eT9DebNxRQALoBgDVJBnVIaxqyrVndXLUcJFl8gWBihwAZoqiahD8I3M
	hU/MTJKiq+/CyM7YRoJu0KQmkcEBMzjUBViVeM4gLaazzblMzsrl4YOWfn8/PVK6
	AxzCsRulyDt26OQx7cf/QnIpBnQ19cGXgSde4aSoonOx/HMqtdiWUFRV8OhrHqUD
	hwx3UvztltjhgAQc/FgP9yJF2BLDVY+DXJp/u6atoplmR1UAsIoh6HPqiH4D4bJ3
	Rr16qA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yus2x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:37:32 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f229e13935so2776689b3a.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 23:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798097851; x=1798702651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=Pi5oJAGThkQUC0IwbZXFrMiBk3pAytJo8qrMF+BQFY1MHkhKwFXZkxG7ll5fW0DI9R
         aND1dkjECLrsO4pWUG/AOFjUTHX7H4d3ht0EVm0+SQ9tWW5CSsZ7Uu2j5J79rwV0xy5U
         YOgnzOK6s339kSUATotNlEFOisVbYTp7hlOMsG9VOPCWdjpbzPDTwMsQSNNUZ4b95k4e
         U81X0/LyQ2Io6LlXTOiyFx/NMFZ/p4fc1HHxZrbB7XY2dpg0MvjQOOyva9ddtlvFuu1t
         71QOLjN7SFKxQKf+7EF2ylCXNxBooE01D+pXT8WrP+cOjQp6XGTmMiQrASTIqkoeWJLi
         3/Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097851; x=1798702651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=MY3kFjp3dnZ+pxsjxv9zcj4HoNnCoDlXai1Dp4b9O64o5o/FQSUhRAwLrnzvlS58ik
         O7wIUoQRtxWHgh40KZPiR7MsXuXT7ncZKHZkJaP5Hj+97/a2rV3MXC+bDN+2xAcZmaBh
         nb5qyIzZN0aWZNZbnJht/NpQDBVgXz+ucPM143deunWFQ9aYonjNdl8WAo4AjovBesr6
         IYzZ+ml6BrBpzaNfVmMTafcB2Mcs0QMOmkD6zZgTj1WOTDEpirQ4Z5eRvd9kl9QHUYRM
         1FXaIDBMjd8o/5u8Lee4OZPs6QeJ4hvyLzOBj3m/AE65AnZDA5g2tzf/TuOcBrPKTt4W
         50VQ==
X-Forwarded-Encrypted: i=1; AL+hErEsL5P9cSYslkQpbGqBEsK8meI7Rcuah7U3V5la0wW+o2wtzCs5n1PoUlBNBHr/yeEwrA4WftWimG1X@vger.kernel.org
X-Gm-Message-State: AB4q+uFau1+e00SV9Z0Ue4C55NEJX29AkDR5403kAM1+QFgg/bSNc5Yx
	ie9aIYX2TGvbT4DcIOG9+XiLM1oes3DWleaYv0dErWGpiS51ikseCU7PhW0VVGYKca9epJUVyDx
	B6pNfoDWnmjlWDnFXMfmsGjaeYIIdgqFF0PqXJQVf5nC0L35Ol3sxRWf7ykGrgWua
X-Gm-Gg: AZFdTZeZkzeFcIWlY0wTWgxOHRGjVUpJXcBxDoF1d0X6eTrZCncHjypWKANfO0Pqb1c
	ECx4udtAL6xHWtayNebONlYApgiJmk+FBBvzBWKbL29dBiL9LIAcgTxhRnRteDFpzTkV7cS4VJz
	mUPw4MJKl2NeaxcRU+ihwzLC3LiFasXFbcrOxWvCDEnlsTK6zH3H2HyUDxGRTyZZ8uu0A1m5Yhs
	9q5ScSpFxkJCr5E94aXPts+aQCZ1YL0czyA75mtrHPDDEhaxQSHFn2cxAOpw4VC5Sp16XNrRA5j
	ZKOB2Z2nqdQ/gW/CVtCSjTjgnPPXUQuT9C/9/gs6O/Tym0QSHQDDo0+04Qp3jx+OJ02s05NfnO5
	hbYHcKqFX81vdRV0XKZx/bVeXa9iN22q+OTEWrQd863mfePpK4coQ4LJ+FqCpSQ9NrGim2Hj2Pp
	KroNQb0lIJAlB9dnU=
X-Received: by 2002:a05:6a00:a21e:b0:8e1:b5e7:a95a with SMTP id d2e1a72fcca58-8f274e26536mr7095116b3a.35.1798097851325;
        Wed, 23 Dec 2026 23:37:31 -0800 (PST)
X-Received: by 2002:a05:6a00:a21e:b0:8e1:b5e7:a95a with SMTP id d2e1a72fcca58-8f274e26536mr7095091b3a.35.1798097850852;
        Wed, 23 Dec 2026 23:37:30 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm12603126b3a.34.2026.12.23.23.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:37:30 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:37:19 +0800
Subject: [PATCH v2 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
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
Message-Id: <20261224-qca6595-bt-support-v2-1-7c2117cba675@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798097842; l=1971;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=VdhkJlp0Y7g0jTLAdIgrqHSKiUffnyg54gpo9s5CTnE=;
 b=w+Toab4nVwr0RpBq/abRXdQoZSCpPyk4UAwb+ZVr8PN5l93bYu94Qc9hNDux6CdLlWiMvUKxZ
 CTHjII3GYTqA0Hk4K6+nRmOp9YdEB7si+pWStnvkHvCAhIuWIk2CrC8
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-GUID: fGkUCCi8QmsV-cwEzG3_SHEyivKmB379
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX2yVSPX8Jez+J
 QaA+zApiLOryimHrbnzvuIvkGQuj7kkc9JB81bb0v2e93x9/kBr8JbEZiWtFbvNtRID7ipei2K8
 tv9uJ67Wt8Ez3NLlZfCUKksYBaZ4LltlS02mpv7dR+aBk2Xyv8UnLXuyMKbnh+cD0QfZRDODM+Q
 qGXdvzjssClFXNvZF5xA1htOLSGevX1/1iOBJfxwoW8jDFZeM+FfIfxC8d3LPGQqKi7YgLpH8PZ
 ENI2TTKY3PDo2bix9G2gKgBNaqNw9YwrNS5t7F6CEm10AGJ/IowgGe/a81MkEYAvpwnoCNQtVTQ
 Faz1HtIWTnV2BwLs7x+hVZ3KrMvyVCmR3E8xlmHcC/2WchJEKzG5N1sijs4zbhPnxICnE+rIuSl
 lk5+PIjMs2ag2MEKIx6tEU5r3fcteTbxxDUB/qYjXZQYNJLXL6vdh98AZThyJCuMsaqLgcpC3Io
 4rQPxR8KzHusuRurELA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX0EHTKk0QlVXC
 G/f8dbih1rXxTl0fH2yhzYBDBKb9qWaWhdDoMS+RN7NUZNOB1p8gHlOH+LJgqlvFcsq+BGfFWBj
 ntm02Y98e40U/gYg1+/Co+b2aYeZQcM=
X-Proofpoint-ORIG-GUID: fGkUCCi8QmsV-cwEzG3_SHEyivKmB379
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2ccbbc cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=GJwfwH6uDBmCNSumD5EA:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240029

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

