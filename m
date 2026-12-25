Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164592;
	b=hbgVoVa+toiMk+1XI+7p2R7C37WzmQ4tehHkLv4fLWjrdwYzBSycRiFAFyx9wBKGPsiw
	 XsFBFAQj+N84bnQiLzukaRu5uBYjNYGToYBKK+75buc+krsFqgR48YzZYBDRC2c84jpee
	 3miyrWy+VhxF/piLn8dhkrwkhxAYeC/nxJpQBYYO/vYqRdUaZ/MOBcbG3KFowgVK2pa13
	 EluPHtB80iZc1NdvukJTp8j6fMT8vgYgM58V6cZBA7o7X98D7IzfdQDwTiHqf1JZxPaWZ
	 /kBW34dFwMpdxLMpGWpUR65qvOpblXIPm1NpMBjCvQNqIWPNCe4ZUHNx3tlX1s88B5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wkA47v+hKVQDzeNZEaZS6J/NlDKbGYfOI7oj7aX5JW4=;
	b=nyeb2k7kWGOEOK/yctXem31mWry4xNCrZw9MXRBBM4XM9o91TD4fYgSD3wG3tkbmV/AB
	 Q/foYIRrAAq+m3k5wQRg2n8w87NMmcCUWg8cbUmD9hkdxDICsXBaKDwGdDSZ9D+eORlcV
	 9uTSpFZUbcsPtW5fKl2/oGAeMLXIsRftHbjELpmePmKT7cSaRAV1VgJ9mmX4W0YBT2ZHw
	 5W6Rd15vFTNMiQd/RDviJEZ21hAD1sbYHfzdu5zFQtqD2ndSEUPPvOWAK0eqXG/LdYLDU
	 TA5fwGkqCKdtF9e+EKQfqDPfwtHbFXCI111Orc9pIOPxozvxl/UWZ6+4A4VOLBvD4xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EPaKrwB1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ks8F6Roi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6CA4606A333
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 02:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6CA4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EPaKrwB1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ks8F6Roi
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0RQQH3198061
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 02:09:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wkA47v+hKVQDzeNZEaZS6J/NlDKbGYfOI7oj7aX5JW4=; b=EPaKrwB1vaXFzDq7
	CEp5E3kpnI7t8CFbCHV6sQ2qUrvBEwPgtH4xDP52vmBw66aAkAYNZqDlzhW6nuVO
	Hdxmk3Jzubr7h7fSJJXPSa1RJAXXJ649TJrCBVRRFenjxH7LptEimkafMY01RZ6Y
	EALffQRgtAuS4easQt9Ca2RNbV5HcT1N7XWHqnrw2z2rCfsoK0u7vRVFZe4nKBJr
	YaRFZ7gzFTgt9wBbBdYZOkqWquCC970gxIDuPY8doBL4delu7JZpyIlSm95aP5AN
	W3q1fhWx3Rt6yG78DDIdD4REEc3smFqU/vakICQtbcLLeZnilXCUNP5/Ah9UUSTa
	Dp/X2A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86b8wn1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 02:09:51 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38abcd4209eso5297194eec.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 18:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798164590; x=1798769390; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkA47v+hKVQDzeNZEaZS6J/NlDKbGYfOI7oj7aX5JW4=;
        b=ks8F6Roi0DlK6/GjFT80tOtAbGdAx+C5H9hHkenRoXrv0pR1ftkX+mf0E6L0pRbs6M
         ZDeMFHkIlDPzSaZNRP0p1PXH/1pCiIGBchAAS9n5RsHQdP21+RhiThOBl8d/R/Ne2EoH
         qEZZfJsoEdSqHwaghiBlBD1OtJbQlJzUUmCwaEyRFq2ZPcUOf/Ues2trsJ3n57v4Bz1Y
         yfKNZWlDFTf7vFe25Nln0BHqXlhEXwLa/7faXMnmh7WSm/IuJojltkmUriXm6R3osB2f
         f/HG2MNWSRUZVAA1eNmCWUXWSbGhQd1v/axIGgfz0RDQ9h4+crLBUpbHpYMFZIye46mP
         wrDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798164590; x=1798769390;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wkA47v+hKVQDzeNZEaZS6J/NlDKbGYfOI7oj7aX5JW4=;
        b=BA2TJkdVMLjCUksMdlCwxWDg49tQvkjyOtZUwKAB6RsMiHIbsD0lrTGr5kfPA+eE17
         Eep/DpZGm9UY13r64KHQJfzJYAHDmh6MagK1wjHGACwXs2P3JdLnD0rifcXhRi/kmBrw
         ezBuLxEg/rdaIEABp5xV1c7v36TQhP/4BUBNj1FghJh/AwGt4MIx9gMAWIR3Z61UK6Vd
         zn5hxIILfaxkF27yUCOBwmCwMHhLsPFc8cSBnhBGpIlNy9frU3ORyxcgkt1R7WUzwj3f
         XS9CUJtu6JvJ8LchMof/iFI9SzqBYE7vK1Kvao+1pV73OUTM98zMIJj8xP4KBMQUDwSS
         H+og==
X-Forwarded-Encrypted: i=1; AL+hErH4yTEoNYpptTzU45tePjRdvfCODiuukfaYqPpBFVBf1fyyzK/eG6botvKFKuKktJ8zip8lyreBA+dn@vger.kernel.org
X-Gm-Message-State: AB4q+uEzrrSYizYRpCQHCdmZJmeLnSyu/sIte2YBNqtyuDcyNJq7o6nI
	GoV8A3xHJxXf+J21aHuYQFY161mRRnfG8ILj8xD5SjDGG//KJGxOYN69gCEcbKQs/a4Qnvgwpkd
	AAHRP+Bymca6nrio91oOhCHzCngBvFFWpnkV3gTsaBUr24dvkqP1KwDpC+t/JghWB
X-Gm-Gg: AZFdTZeoWQ+Q4nCxBt1OQeld6GXUv6QMhBFvjcHLm9fUrEozw2r8k8/b3wZtcEqqtl1
	g/Yw/lXmrEZ05u1ljyVUFYVmNt41VWphJOHleeSXgV3uxVg9hyr9u2n28fFGfFzJwo5/xfRkCC+
	tGQ3hphIXluAj8yXR+bJLJ2ndfQd4Xp/C6KHldGbv49ExTNr2XYeWXcvWxvY0MV2Rj9Vl8hhDw4
	zJJzMfVWoK9ukWGaFKYe8UfmTivnyMHkCpjzO6sLicpY542x0a2bVY933HlIO5jxg3XubyEzIon
	D83QMU6UARh4Sw3uqZzFO3cwzQrC8kWDvOmr1DsiSWK8k9I+2Yc6djJhDB6WMFaZmvSCBXkVlCH
	e3r3QaLdGK4Sd3URwg9Bdmzwh5Jzm8iC1qpvht8M4+cKitfv1/hUIFQUECwBX8jQJm+wnB3c6Ti
	afh+t2zn/S8Tiojh0=
X-Received: by 2002:a05:7300:6da4:b0:386:959c:11ac with SMTP id 5a478bee46e88-38b2787c0edmr13114003eec.6.1798164590347;
        Thu, 24 Dec 2026 18:09:50 -0800 (PST)
X-Received: by 2002:a05:7300:6da4:b0:386:959c:11ac with SMTP id 5a478bee46e88-38b2787c0edmr13113961eec.6.1798164589820;
        Thu, 24 Dec 2026 18:09:49 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm32218520eec.15.2026.12.24.18.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:09:49 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 10:09:39 +0800
Subject: [PATCH v5 1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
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
Message-Id: <20261225-qca6595-bt-support-v5-1-e46f548b0d61@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
In-Reply-To: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798164582; l=3295;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=cjBncan6Rmn8E3GQVIEHhE0aqy2Zm0TgGIIXzcQveO0=;
 b=7v/c3v78alwZ8fOv9tnof0cMe82kiN/Lg26FCkFOAtzwuRsqsqW7Xugp+ljAHRNBj1ELwEbYd
 HsCCh6tTVCdCxY06m1CZ3gLUx/suaiLtJl+Hiwz5vKLNCJkFo40Vj0x
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfX6rN4A2RtwA71
 6pjonsXLIzUvsSLXqEgo4u8KZKOwd/6atq+DVzw4UJWHH3YHEu2j4SFSYLS+jfQYIfzpVN1NEVY
 GnWLQsw+GIlUu8jXBkeGvIle6PnkW3E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfX39xukz4st/wy
 L8udSmok1znbP5+RPoKiLOGP0QySYXApA0i6QEh+iNjOQ7Nm7MM9qb8ccIgw/9Eyi5TiO6Fyhop
 W8YkSY//6NtCf9GL80aJw5Q11MqZpO60ichysKUvYHH/IhkcveR9wk6GxSbF5Idv2xcfcOmnn0t
 WDDAAycgVO2JHgzqX2EQxiJtHc/xZ73+QV7zBe7gnS9Za418Ed3ZIsKlV8008Cq0kLi/JSH6UQZ
 RNEWSpugCN3Fc9+Z/mQFiNjnKxncNrI6E4qMkuWzUnxCfYWegA+DvIZmC5/V5dixGZfEueZrP78
 GHm2rdddiOxBfOLZ9S/LKryV0qUGPTahqAT7fVo3t6WJTKPOxZ6LMBkbjbpT0qe3HAzU/OJYmC8
 fhM6RrTJUcGWaM2pMf1/Jc3V2iga2I0FBpbMWgRaTDOPYMYd1sLn4CRSU/DBj1jxSgV2w+UeLqY
 9l7+x6Dfanbs/iVtrdQ==
X-Proofpoint-ORIG-GUID: BgWPqMtw51PBVzjhkbCXFqK8RzLe-Mh4
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2dd06f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=Tc3qbz3iXjX6gwzfbYIA:9
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: BgWPqMtw51PBVzjhkbCXFqK8RzLe-Mh4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250008

Add device tree binding documentation for the Qualcomm QCA6595
(Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
controller in M.2 Key-E form factor. When the PCIe device
(0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
automatically creates a serdev child node; no regulator supplies
or enable GPIOs are needed in the Device Tree.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..67b0f247a7ab
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,40 @@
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
+        };
+    };
---
 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..67b0f247a7ab
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,40 @@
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
+        };
+    };

-- 
2.43.0

