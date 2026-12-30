Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649574;
	b=J60aTQCh+dP0o9zH9/Q2uXH+8qQpzTL5DUaGWpAxVVexAvJKW+VGCfv82SM0UEYZih3g
	 LtWSfkkejRDZeWeLmjkSoNlo6Nps8HTTxbRE/cd0zfxsrR9r3iVrj/dtZlOdbhQRSOzS4
	 NBj18yrQKnktkHpuUjzEClCT6zcSQcDZkrwK/SNCGh/F2PDf3SpXVINkR2iDIFZQf1vfE
	 297F+CKc/pHuwEBJr/MS78aGmhcby3kBWJ3tv46bFBvbJrjvaO+9ppwjWcveINICA/fqD
	 xLRYMdO+htkz8ZuYdIcSgyVknvMErJgYLcD5QEjJaC0vGcMA2i3k31RNCcLJygdQD6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649574;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rKhuZUmhKPQBA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=;
	b=B5pAbeXNIOWmXU0UIEmXiCfTekJydvG8fRpCNlkEsnjlisN0Ec1PmJFV2x03/mPUzM0t
	 ZsFDghNYJL7BcCfoM0vWCNAqKwc3gX0r8+vrKXy0122WTM9YqqsvnICv5WMQP3jzNJ4EH
	 xWk6xr8whJQvL7IaDFTsb//bEaOu9GzOcwIizI7R0GKwc/QXenhgHTQT3XXnODWE0VCq+
	 GqjAd0zCyHHs/sswKFNmBOhA5v1iYWFqF6CDx7+G3SYMviHoSND2bvvOfXINpLg6kF/DM
	 bfACZJTfu9eGck8zMjdvtOiPIfIY3fbB8JuHi12ck6ubf44x5+1clkzOtHiFa31ytZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TOQkA3pH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ix5CxXtI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A09F606A69A
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A09F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TOQkA3pH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ix5CxXtI
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqNha2333081
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:52:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rKhuZUmhKPQ
	BA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=; b=TOQkA3pHPibfEYdWF9wC2j1d3H5
	eA3cyKTT655tgbcLQFfK7BszrINDSiN3RvTdHVqSaN6DzIKhBVD1SKrLxavkmZHA
	KMbYawkp2HiEDWfZGaYqKPBzXnQwNlUXmGTbHoi6/3FL78LSO5vM9RUwu0c9JknX
	JQnbcTtV0fcn0DyvrUeVOu3dvu3iPBSW299yrxLTGm3u1b9Yl2Mlyz+HyRXdybpg
	3zeEtSyhBRCI+MLCBVNWZlACH9LkAStWI+DRqx+Irq/1ABSbW1Yfxa9y5mMc/qm2
	/LDt0bFHa4d645gQ5jljIWPys5AIbT0EVyOKGmwsm/4O8eBSuBY4P/7I79A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuaysywr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:52:53 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f4d184de76so65255065ad.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649573; x=1799254373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKhuZUmhKPQBA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=;
        b=Ix5CxXtI8tvJZdkH4xCTpnaBx7c9jfTKZ/d60GAf5vnh5+MT3JR5IMtI+e9YwFM+Ew
         eeL39tKz8dB263hUa9gCowIU03OcrmC4XvX4ZRxotY/lYSo0usz2z8ZGOg+kKhSrV/GU
         aeC+sx/vIEJ+zJtDGKGHqjJuKfzoK1VTwMV52u5N5UqamX3p4Wp+9LOcq1DKJVsET+cx
         d+epSl1sSjXZVbeCUcJDoTFVXWmwZCIZ0lTRPh/mg8tA5/h/s0+0uIv16L+TpkktCq7S
         7B43/Xbo5W9by43HoEWNVnArs4O+1rET2DhJt6VqHtdXs3zn3Nc7/Rs5qAJ9Y79unutq
         rfeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649573; x=1799254373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rKhuZUmhKPQBA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=;
        b=tgtVk6KVJvowiupWuinvZPL8T2MNjxoIZzTGcAYuXLaTP7ZyRAw1X7GvXaZbPjcfVB
         ZHC4H43BzKbh7051IoCjwgFEsIBaq4PIHFd6dZdb/jC06v/LJ3/0pq3A0QsQ/MjbkgTI
         N2wbBTW11b0TE95EL6XgeaxRdr/e9M/SI8lrcRPk3K8LFdM1xqE4E57QjLUmkhW66cVs
         aT755KTeFQl3SXYV2d0nlABHLhBWvKkNV0POQCLN4R09iI/CDqtyzIPKKfaqKkjnHsJk
         o9rY50wCP9HL/U3WsXkj+tirVYRHJwIIaVI+bwOxpTeouqOvt3gko+lhqtuWxeqDGp3q
         74ow==
X-Gm-Message-State: AB4q+uGHfz4UBHk9AaFIc8LVixI7zl5vIPZPB0wOr1/ewePGtmYWFn3n
	khn+OMXDSHo/TVFryfYCUyiWJGyTAronyNWhFv8JqGEz4sGqagkXsnmd0Jh+/2rataCZpSmHr3I
	FTeOxcfqvQjPuBN6UX/i1YRanJWEKnhgz/hHI/fE9Ho4ACm7yW6Yv7XmtFgQvSVDVRe+OeUGsab
	o=
X-Gm-Gg: AZFdTZcpptjFDPl7YfHdbUjMWTsuJW/6B7GM3t3tvw42MFpGf9hq4/tfSDZJYvrvGTG
	WthX8Ls+86lDSwpk30leYNa2rXD1kpLKu9Gjl+fp+/ETvL6+Exr5s33SLBqZXNMOEAcFXeRhor6
	snTti29Zn5TLM9Umi6hFwYSayqKqFb4AVvd09m/JkgG9zh9qBTEEEasS1cTtEvpp+mMpbfehb3R
	AQuKUtrBjXYUni/e83UodCXPAj1A+kYVA2NiN4NnASoMtTQ4ZiHThHoVDyguVL3eeCqcE0YyV/H
	xEFttvw+WwF+5iCZXBz623G35PUUmEpgPPCn5E/FsaSReFtzjVoIkodN/fRqEdsuD+Ph/VVpZMN
	A6Uc44gFkAGjIRE9MnDHjo1G1X/oE72N3v2+qAGdre1EVi1NVHbpuFE12OYImk17JueyP43/KGT
	EgaRBaqeE7yp7+XMKZzjZRJUs6phdHkOqbu3vNVTEyUPPfrrXyt8xqAbf3fbcvS/UWHgfwD/sNn
	Kc=
X-Received: by 2002:a17:903:2f8d:b0:2f7:3c82:7510 with SMTP id d9443c01a7336-2f772395c9cmr193945055ad.37.1798649572641;
        Wed, 30 Dec 2026 08:52:52 -0800 (PST)
X-Received: by 2002:a17:903:2f8d:b0:2f7:3c82:7510 with SMTP id d9443c01a7336-2f772395c9cmr193944745ad.37.1798649571925;
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 1/8] dt-bindings: mfd: Add qcom,apsshm-shared-intu binding
Date: Wed, 30 Dec 2026 22:22:32 +0530
Message-Id: <20261230165239.3626774-2-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX6ceiwCxHxjag
 7DeryQnobC2uPtrUwhDMuVLWKqcMJMGsk77gus53EUQss5xCcJtzzLZ52at4kXGRkWlQzpYpxM5
 zp/HWSNDP6vXeXBNiBQGVBqNkwnscdo=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b3536e5 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=BXX-Tzz-VvpSXZCyi5EA:9 a=uG9DUKGECoFWVXl0Dc02:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: DaSxJ65N2GQIxbutPZHKc8987xPvh84Q
X-Proofpoint-ORIG-GUID: DaSxJ65N2GQIxbutPZHKc8987xPvh84Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX+XY2T0B7tSH1
 32QbT23q2Ko4oZw9ZfAmpfi3UvNeolwqa7AYFUbQFfj4y4N0+uWWrjY0E8NW9RhYZMDyLIP9Rp5
 lrlyIQaAAPXeYYmvEArutTXL+egFYQUOkvCIIUGrpVVF3EoJDNL1mBtLGFHA23iBXFBKv8E7vWL
 6Emt9Mgb31X6v8PR28bwezn6RWgPY7yyT0VYUqGN0h62y/jGvuG3mHJaW5NXnjrFuTs5ohP4xu6
 v346foRtVJSyuuIp87XZfc7jZGmoREHKV+BWAzclVqFGS4nIMyU9TxXV+flp7bXOWC1Ozjw0wzA
 QCgvAQEZAOLNbFnBuMfoe9yNs2vZRAZbiS3iZxLfeVufy4EYW7+nnx2jwadOO1E68vbovaf0Jhw
 GGSklipyRmxV5luJK7eyGjNXjsAQ5o28F/JQ4gqC2gEkY+qicv7w/pl5FyAt70Ilgi6gxxXngGx
 FjOpaOA7meDnKjK92nQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

Add a binding for the Qualcomm APSS Shared Memory Interrupt
Notification Unit, a SoC-level hardware block providing
interrupt notification registers for communication between
the application processor and other subsystems.

The unit provides doorbell notification mechanisms through
the APSS HM CSR register interface.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 .../bindings/mfd/qcom,apsshm-shared-intu.yaml | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml

diff --git a/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml b/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml
new file mode 100644
index 000000000000..0b3bc48cb217
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml
@@ -0,0 +1,38 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/qcom,apsshm-shared-intu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm APSS Shared Memory Interrupt Notification Unit registers
+
+maintainers:
+  - Ram Sargar <ram.sargar@oss.qualcomm.com>
+
+description:
+  A block of SoC-level APSS HM CSR registers used to trigger doorbells that
+  notify special event notifications to one or more subsystems within SOC.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - qcom,sa8775p-apsshm-shared-intu
+          - qcom,qcs8300-apsshm-shared-intu
+      - const: syscon
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    apsshm_shared_intu: syscon@17c00000 {
+        compatible = "qcom,sa8775p-apsshm-shared-intu", "syscon";
+        reg = <0x17c00000 0x38>;
+    };
-- 
2.34.1

