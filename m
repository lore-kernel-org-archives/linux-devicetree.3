Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091763;
	b=U9GR3dbP+s0uUzhonzxldbZ21pZOU03qcyWS74AyufjyE6xnVfSbgySLl/n4rWKchKFY
	 qyaCRP6WwG6bquAy9lMDoBpajroR5UhKG5SEdYB0bvS5kw+V27GTnoBXfcnfaVkDoDyUS
	 fRAv2XD1Ry+OB7TSOI35SlvJqhtIYrv3EbMsuVOiyoMbCeoi5lZBplSdxeUHtCb0NKsVQ
	 g/8Yywqw/HQ5vFbQoKwEmy6MF0K70MMCfjo9ikgpA2w0z2PLR2jBsjjw1TnLEkoXIYmRd
	 rr9PFOJc3eeBfMaxtjJ4cZtJscDc1gfTzUSy8jLv+GWSWjcUffaMWcIhOVfO9aQnLuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vOaDSuQP/d3YrLN234gYtTR8oQ1iLKpC57abPn3JY+E=;
	b=kwCiLLHmjN5OzAoRfAZ8GLjo/0OTTvN7daXoNuI+xuHlhxIlgM0TuvwNdc1TkipCself
	 qcGlN1I6jO/o7u+06NDEu3Olb7Flhf6WTBwwLMnpE/jKTJK6Mz9Rg0bcoEqBKkVCu6ZFc
	 vtqpEPNlcWxVPuo+YGciqWbHEu5DOjCuE9hXpSsBEdtyIdtL5INB6CHJKRPhpESGoDej+
	 o3z4qfCrLJPISTpjcccL7O2PAMOQCdJ7ZdEoFX2KW8kYSm4n167GXewbY0MUys5/q0Bwk
	 DhJyyd6bWATYm5zfV7YhMIWtc74c05CTEJbhJipQCyaOHKxKoscdRAa0qyJqQr5JIWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PCtLMe+m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KL+GZINy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22099606A683
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22099606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PCtLMe+m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KL+GZINy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SSvQ3721996
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:56:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vOaDSuQP/d3YrLN234gYtTR8oQ1iLKpC57abPn3JY+E=; b=PCtLMe+mlcN8+Gr8
	BgN6TfEFujV1Ha6LRVI6tG+85MlAD+kkOITGt6Y+CjUaK5aaOfRdCIz8uS6hGCBl
	fSpry09LpsnaF72dMAyRtNsKIRDm7RligLG4tYQagTFNttl5KiHmrFDwdQHWLHIp
	0Jl9XT2n3ksrBj1HtdrDCoJSHZqusNMpT/qZCk9XvPZKxuoo3oYy1exIFj+afyLo
	6e51xup6vNz3F4SZUroLgZbgygvzrZDrGJXeM2nzqkwyRk4hVpbrH0g5N7glia6j
	aQSK3CxBtzUZjk8hiSGX919lA5Dqey2O4G9tSb9Q28IJq0ykYNAT+2TKaSROCIjQ
	9xeMmg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbctg4k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:56:01 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so3571499eec.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 21:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091760; x=1798696560; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vOaDSuQP/d3YrLN234gYtTR8oQ1iLKpC57abPn3JY+E=;
        b=KL+GZINyVAKL+AixLtEf7Tejmgqwp0k25BetGiN36wyihtKwfdav02BvpH4XGv3bnJ
         uUyAFYN0Bz2s1M4dg0kJvvfDgZFruCTRs1Spp1D3wwSR1Hxlx6Yc3bTwUNX7wfZQLQ2U
         t0RlnF2gQFZsNx1gIm0WyQQ69USdqGDeW2GzbUplfwX27qBh0kYg9+qB6sb2Djxa/1LA
         Qz6g0pifKpg13xMRTDGdOGOcvXdd+Lw3z91JF/1KLLKLiqztXK5+I+xiHgvf50URxgPY
         xIgqMUAiafI9Mgp12mMkLMUqiVMZV4WKKvvD9PNQM0i1N/wTW2Q0lLMNKtHgFn4FBecA
         cNpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091760; x=1798696560;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vOaDSuQP/d3YrLN234gYtTR8oQ1iLKpC57abPn3JY+E=;
        b=vFGkepowfhFiFged2nd+PBr3en4t6qVX+OhiVlD/elorje7dWlN0tKOiFrgtvJgILe
         NS28OuTL7S+y2tP4l1neNnxWdMo9jhJiyn9Oo5WTB2oURm1zz4KTK2BPZumcidmzN1ii
         NeXUMN8P8NiVP8U1AR66NkTuLgmrGX6emUk2QQs2VTnZiOHPCAw/frQqsW8ECVAOj8s5
         XWpK+ZV4peuAAqoz6+3yd6zfKk18dZqs/+jEzwxN8oWV1u0aDfPo2M5B5S/OBnxkQfOS
         pkjqskqha0OFkkwc0ureH9q+zcs7Scnnr8S1v1HUUPEV5FSRVi6/dQIQ5kqE+GYN7uBq
         dMuQ==
X-Forwarded-Encrypted: i=1; AL+hErEqRlpbH0hOWv+wMb4iyMVqfcSETiqMvqPtot7qWZwBdfcbevg4HdtiXHPkrRYLgtuwHxC37GpyBZx5@vger.kernel.org
X-Gm-Message-State: AB4q+uE7BIJyHifiYtuzqJkZrz4MACm3tEFdtpavVqr4uKjyl1u9g58g
	GHdfTLpNIJNb6fURYnQWcjQTxxEj4NFafccGzmc2U5B+6POhV09Turcft7HmtHQfA+MbPHZE1rL
	iv3z5AeIs5io+p9T5Bmm5uFlJcU6UpP5ibcrLR5ebWQDNsK/HW6kUQlmBobnN/CEV
X-Gm-Gg: AZFdTZc1ds7MTW67ICKcE8j1BW68hedzwAH9nJ/BAgFRIRk/LzDgLMqx86VnmYt1GsA
	orAyRF/7zJu1Gvf9wvEurTp/jaIPM3YqezsSn6kjMx/mzHe4BUxcNgL6julj3hYgdwM6Annm4PX
	RVtVCc14ekeX2ceGga2q9EXlBHv6L2xhchhS9/CHJYtv87rFEZV+rMSHhgOMCPpWIc/7VYkDx7Z
	mgAp2EveL2GG+ZCRfoZV2Ek5BTS13q6vWbfpPaisQEZP21PRtxNCHtGC+nJNQVvMPkVxp3B/c7d
	WXtwtTolT1IUMFJx2i1ZxkzmBa6eW8uZiy70IuThthv36t6O+1qkxclY/RmEI8hEqhoWI51rhAs
	RfrBNJY9gAriC2OMgU52vOl9yhLGaQQwNrhbFuPVDe54g9Iu6LtBHJmbUm1Rla0zJPWkSXD7C6j
	pji96G7CGc/gBMurA=
X-Received: by 2002:a05:7300:8c2a:b0:38a:7bc2:f802 with SMTP id 5a478bee46e88-38b182e1c50mr10207601eec.21.1798091759973;
        Wed, 23 Dec 2026 21:55:59 -0800 (PST)
X-Received: by 2002:a05:7300:8c2a:b0:38a:7bc2:f802 with SMTP id 5a478bee46e88-38b182e1c50mr10207584eec.21.1798091759576;
        Wed, 23 Dec 2026 21:55:59 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm51160905eec.9.2026.12.23.21.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:55:59 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 13:55:49 +0800
Subject: [PATCH 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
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
Message-Id: <20261224-qca6595-bt-support-v1-1-a03ed9e00cf6@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091752; l=2162;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=//I9r4G3/EBjXq2OpCRnjyTXPlqjpE4HCEHyqJCRSrY=;
 b=EclPFvNjTis2PLCJRb9A1GJAL39wm73geWgs/IlqEc6d1TFUBdISRSqvKN+nzVlosRB2H8DjS
 5siyd6MIZbwBPrLVyf0Kg8d70mNtAOS6x04Duc9i9M8dt8eECTouKYh
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXwB3uVFeRb9+N
 InGjqIZ5Ttu8WSAYlTEhRa0DTfHyeNkYqDXR3t1FKk9nTnG7YxFlJbuVgegnXQLsSalrJxfA/LI
 NXR9brBwcuhGa6rSvnCElltCB6qoI2E=
X-Proofpoint-ORIG-GUID: PIHfiftYRcJdwIsuTVddywlx-LGUaHgF
X-Proofpoint-GUID: PIHfiftYRcJdwIsuTVddywlx-LGUaHgF
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cb3f1 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=7hAoJUSlNsUySIfc23sA:9
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXxemyf9dGNMrU
 M4PHyk+J1vvzx+7I4rGQuUn2Yjxy/siEZlxhbslYPxi1xPjaunMKhcx5awJZ1p36crhnlS0UkAr
 jA+tlgkLaWrHyYZ1iVeykPGQqxt56YP/sXKzi6VT5WwjWnWzzHAo5S9Jh0mT4V+0mWkxy6nSsDC
 nAFjaSKq+/QbotS+bvDz7EGQAZeImu+nDnboVnm3tOg3cKeq4QPGBSLgBmpYyWU+oc9hK8xM5OP
 5zuR7TdZ+GuvssZgdB1iCDFVV+pUSlFrSbVTGOROkkcvnrHmEb2CLktcZYg4ovfwsw9nlI9PgXH
 6NYlkim82CuRePai4HlODQ3Kjv17+Sxns6b1Zs/3SDRV77KZFFpScC7g0ekoJ0WptAdNPujmGT8
 7dXv62AzQnu5T8mnnwOyoXeHWPYmAttpniko5vort+Gv+V3cqknDZkJ2hsat0W8bDKmj9STAsHI
 9jOqmh+W6H2/9uzs2aQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023

Add device tree binding documentation for the Qualcomm QCA6595
(Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
controller in M.2 Key-E form factor. When the PCIe device
(0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
automatically creates a serdev child node; no regulator supplies
or enable GPIOs are needed in the Device Tree.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 44 ++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..a2db04ca91ea
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,44 @@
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
+  Key-E form factor. When the PCIe device (0x17CB:0x1102) is enumerated,
+  the pwrseq-pcie-m2 driver automatically creates a serdev child node with
+  compatible "qcom,qca6595-bt". Power sequencing is managed by the M.2
+  connector; no regulator supplies or enable GPIOs are needed in the
+  Device Tree.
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
+            max-speed = <3200000>;
+            firmware-name = "qca/gnbtfw20.tlv", "qca/gnnv20.bin";
+        };
+    };

-- 
2.43.0

