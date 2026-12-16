Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398401;
	b=gvQyolOBq80WJD9VbswYTk8rV3ukM3Jwnpf4h3why91rfCjhibphlllh9Sg2YWs3+hom
	 e5UnME3TEI9bK5/Ig5g/8M3LasW/JCir25fqzXfD9qW10B7uCgn9VA6oL7323Mq0R+GHz
	 oq8TodkKprTcEdlFZ07aTbLAQEeFrvax8j1CzDgvXrrC5385ldnxG1et54LaH9DFhO+9n
	 zEZpB9nVJMXKbdmkkfcaKcvwe/+LsiIpecwtX93rUyBJNFYeTG+3YEf5sYrOF38MPIwrt
	 k7EBZteGXS7YETRaya5xmXeuxkgk7ma99CFH8Z+JChJR98xBKEnXFbyI52UHtvPV1fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398401;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
	b=b6KU60SHVbsZosRgCOay6amWu5DtQsc+MjV0Cv8pn59mp/kG8kSrG05Q9aKyNS0wS5BZ
	 CAZ/Uz5XRLjH6tPvZVx8YN9d0v2TGydWWHt6QcS+xQ67n7kQX25qhmeCVcvhHKTRsG+j7
	 flksQ3krpkpNdVY5A5CbzbEPWmIcLTh02F+T06NbjU4GXFqj4BYxCsi6v2Z+oFDw1Dxot
	 r6RlBdSRIJehv7O7CKbIRm2iKoFsIHWnelgWpvi8iPKbqpdVe0b3CPYLq4zY1PjargaMW
	 2jRQ4MpAWbdjWBwxYj/U3OZsbqR7W/9ECYEasda5Jxd4NqBabBetV3oLRGMnYpSJidg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mDcD6zn5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GKRw5Tnc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A046B606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A046B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mDcD6zn5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GKRw5Tnc
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bXw1056594
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:20:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=; b=mDcD6zn5B1B4Lw0T
	RHzdI0cEccp6KECYDwYirIZ/IoSsztURolOHocGdnge2o6xdsSR15a2gjjw7iTAX
	rSEiXCQxPmVhn4ffKK+7M47dAx2Z/cm6O+HlsTTkyNZhp+bccyYaXV1biVzBPOUo
	8s6pD+HMV5P4DqUBnEV39Z+NcTnkuGjKVb2fVidt5H37o/ij67GMRJKWKFdrWF/6
	fjy3vllJeAGqc8HWOkyuU64ufk/egrkFUFZCOVsu+c0RL0h2mpdJ3MIVCMohvLx+
	sd7OXt24nOKCWJY9e4qHhQdJPiE2rQ2OQxTHLZOjNotJAH+AMYImupRmQVxBu8dQ
	0Ex0Ew==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp59v1d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:19:59 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9511fb4efso216974a91.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 21:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398399; x=1798003199; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=GKRw5TncYkXlLiLmZ1cZEnJ2JltbwGph+8Hc5PEdYR0xLrgbvaUcfHB4Zpy6HpmMt0
         OVL2MLYtx2bj6dTjGkKJEay99cZN72KO6yA33AqdMc838wnz9nsA7CVzl6xuGBgUqIyF
         W8ZhCmW7I6za8tGunvxFajY1QXxDIWSjDcskHx65JakSSFz6MV2O8Rw21Tauw/4sAmcA
         eA4p7DSdLku81H7+Epqg/GrodN5qH5KhseO11R1gCUbi0fX0ve6Oh+P8XVO5zfmtM15f
         sl7g1f8gcbdWLpdY5wtTHxiVzmyWKWkl7R+J/GLwbivTSQO3HPazdy0JWhyNaaF3lZD/
         uuyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398399; x=1798003199;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=glReXhvUoU8Vj9UwCT6V7mI330Cy9jKpYZmv6RoNtY9blocUJaGt8ZEiCSmB8WRlMf
         JuN1D6v4TJPTkRR/3FPOlGxmU9n+ictBB6ZJD0/O2KgF39aZSUuOsX7HfwaNaYPYiEdm
         t/tM1wvaiI/+uTGLUSpcLvGImLrOMm3A06Twgq5qyBD2Fy7bSw3plbcJf2cD23yYiQQT
         71dPOe/sb1Ne1FSRCKPKCtORwdxwzJ9mtoIY/teTbjocFRNk6u60+H8IMVGO4btZ7SWY
         YiO1VqCU7TArE9AZN5/UemAp4vGmM6/IVgNycA2zjaedibGrq16gzYkHfRZ3QjykbyJh
         e/Kw==
X-Forwarded-Encrypted: i=1; AL+hErEL2hWdp0lGZQo1aelXt0tdod9HoWqRKR4APdUY235QjFBqanNaWu4HFaefT+qn2Llmuz/QAak+Avxk@vger.kernel.org
X-Gm-Message-State: AB4q+uHaln+SJli9TO4G3R0aqD2krE6hCiFyCcuepWP1KE0CT/CuPSWH
	FQkFa3JctCVwO57P1EXYM4jjQnRzd84YSCbYrR8gxXACOAoSzxVGcK7I1LhFgNFzWYL3/AOK6/s
	P/ud9bKAijbd37NnAnjw1u+I0WMNX2ExPsMFWqCuf3bsyE7bVq5o2eSCpKUmko4uZ
X-Gm-Gg: AZFdTZdSF5obo68tyZHq06FcT8mL58Vx6xTP7NVZ5nU93yThJOK4ART0HDRlGoKfARm
	sEmNxRvqxhKiKGY0F1cDp3J4FHS0MDmzSbGa5m1SBqck1GSG//y6/n5z5vPnmKGF89v37TrWjNN
	HBXgF2bd4pN+N4VviahwBJsnlZ2Ji1arOJNEbF3yvVyNbuxSASg/nA+moaYDQPNPAzon4jp7Kks
	uiwpo6gqzznUYlwZBSbbdlv1boVje96TfVF4vA6fa30giPopIKD0jf3Z0zm6tWmnWar84UztUZ5
	mexGpLSqc6lEm3ivxHbrz+FeG7/J+h3Q99w3/KKBb9LRS/KPDXdXuVwhWjWNOLuICGQGp9Wg6pS
	75HcUMZc6e2LQIIwUboYp5uYWun3jetsXby/CiC+joh1uamIbHiQtUkNEP+vu1RABdsKAW4snuU
	gbNLeK2tPCZAWhwZhCm2PZki59QY7lWZksRZYeC7RuZqLv+iQiHA==
X-Received: by 2002:a17:90a:ec87:b0:3b5:e0e9:21d2 with SMTP id 98e67ed59e1d1-3b94c96dde1mr845967a91.22.1797398399104;
        Tue, 15 Dec 2026 21:19:59 -0800 (PST)
X-Received: by 2002:a17:90a:ec87:b0:3b5:e0e9:21d2 with SMTP id 98e67ed59e1d1-3b94c96dde1mr845957a91.22.1797398398634;
        Tue, 15 Dec 2026 21:19:58 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:58 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:56 +0800
Subject: [PATCH v26 6/8] dt-bindings: arm: add an interrupt property for
 Coresight CTCU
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-6-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398355; l=1772;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=8YhXJV9nqrtrF/m+xABRa57C6bLZu92kznk5KECYykA=;
 b=Bx/nGHr0cZcIKz8MNRVEsqmGOnucTCBROGR/CkLuUHiMUJLVGR5/sUUBEfqRAVnWkQv3ZYWij
 y6HiWKAz5EYAPZInKvoWY4w3LUoW2tZg1Mfd5WF1m4KpHft/8vELeMr
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX93osGE/umBD2
 BHEcnF5KOxB3xq38esa1IBcnAV3rwRAoA24VbYLDitSfmMzYB978wxyjdtyOYAFfrrfpmGzJCem
 7ltBhlEt8bOmeaSaHDghRy0qCRwWPkw=
X-Proofpoint-GUID: k1K9sqFxjxP2yq9R5aqRX6yRX4FeW36n
X-Proofpoint-ORIG-GUID: k1K9sqFxjxP2yq9R5aqRX6yRX4FeW36n
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b221f7f cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=gSyxy6DGYGa4b6s9XCEA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX0fVOgkObC46x
 o49v2ca3I+k84Fe3sPWCXHlmf2DObW6dLN3+uecI4rHfvmbEnTuS3n57mwEPzPBsHrXT+HOT1uf
 GUPMUxUNoPPqrlHencoJHfBEfEMJndePVj4Y6cf7o+eCuzPW3DedYwIthBdZLe1zOTThiVPqokp
 8IbPwnJmhwwpDKrJpXKUJ5OPCujo8ZfUvKc6WteeNYwdjFnBNgBForgH0TfVtZAxzvOqeXDYNfI
 37sV1cNTn1XUge1OBcL0FWePm6SK5AtCvCvAvoY2Jna37ykiZqfJwEes5doqHyDkAeimagFQiPS
 +VPszmmTm2b4qfNWJFYfivS8VlSvdV0xX7h09f7204iQMOSw/51U/CcgjDYXUGbIElpaRxYtOvT
 3jjH4Em4N+jlmOStH0dkki3goqySeQ/1kv2iENM6Y+jAFeq9KtkWFQnFy0jwQmG47IhUfcpK5MD
 NHrIsVbRFF05bkXB/4A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

Add an interrupt property to CTCU device. The interrupt will be triggered
when the data size in the ETR buffer exceeds the threshold of the
BYTECNTRVAL register. Programming a threshold in the BYTECNTRVAL register
of CTCU device will enable the interrupt.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/qcom,coresight-ctcu.yaml          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..91fc195c94af 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -49,6 +49,12 @@ properties:
     items:
       - const: apb
 
+  interrupts:
+    minItems: 1
+    items:
+      - description: Interrupt for the ETR device connected to in-port0.
+      - description: Interrupt for the ETR device connected to in-port1.
+
   label:
     description:
       Description of a coresight device.
@@ -70,6 +76,8 @@ additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
     ctcu@1001000 {
         compatible = "qcom,sa8775p-ctcu";
         reg = <0x1001000 0x1000>;
@@ -77,6 +85,9 @@ examples:
         clocks = <&aoss_qmp>;
         clock-names = "apb";
 
+        interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
         in-ports {
             #address-cells = <1>;
             #size-cells = <0>;

-- 
2.34.1

