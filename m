Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501881;
	b=x1Egv5AR+gw4q8j0SGmM74hLOsgCgj992U68pYK/YWLM8i256X+eaWxadrSXbreoy1ph
	 iRDkVskwllzCMEkSVqAG+6la4QgnF8VCfbmVmOV2qlI6G7lTLume3Q5TN6Q81q62TKwvX
	 jLIsckZV6BW8JuhGr/jrXH5+7fYtLebpJFbYzGvT0mjNys9EfeYX7cGoy2pSspT+lHYm/
	 /ILFtdNk+qu56xRpwRFPKeFhyVv7LEklyHDccytlsAtByfppRtoehiE7zk0NquQ+zRaju
	 /7NDLjHlUv7HNFV3czx8Y2huos2140BI8bXz34vrc1AACfBEeqOPXJ0ardj93KH/lhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501881;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
	b=ttNrp3muHNH5fWt6aTNalstQ2T+iGxjDUrUuBmTsoBQE/je3Q5b1RG4vae0QzKMjdn3M
	 lZFuZsOaYuzCeS/eUaudjEw25Icxt7LLMBe7ULl2KraSQP/Zrs4nMMd1WCsK49RYL4SP8
	 pY8eeRFcxZL0k3IPqeY2p/EY0hbujM8htSUT9+kXR7u8D56FaCWQzw9Uir8sEbVCQE1m2
	 TOdTI4mbzeHSVU88am4b0MGNaCR1yD/6N+gzJJBDdGiyB/W1kXXvJG+MvK1MZFIkibLy1
	 htgU6ifmIbDGhTXOCCMI0HHevaaFQrp/ocRHQRFW+GDzKPaFdqQl7NU+P1qc0SjPUhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BZN9qFdI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i3VMTkRh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A813606A32F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A813606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BZN9qFdI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i3VMTkRh
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3hF2772772
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=; b=BZN9qFdIGFYfc6pC
	afxclHmGqnqL72JVT8L8oAVXzYhzOB68dmiKZbcdFOHBPEW1JCustDmLOC4yGKb1
	EQqH8ilR+MiYTc7f/dpyUBpqU3HqGChR6GYt4+H/8PYGJmz51ZIE+WKj4zhCdDht
	8vQ2sJQ2UijiMDlK5fxgX3zB2Vi9jU8GtZf8o+VcbNFPTDn/FtzJOsN1YXId7sR+
	d+9CpYN+HyYZlPWwSb9anuC3ibZBbggARgApgwUCVGODNDl9UBpIrcspKxOp7XFn
	ofjZagxtsO0j3b4U4Nt9FRXSUc7+OMaWjp44Vx6G24+Eui5BMn71Ov0TBKTexykC
	CqlSeQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3c37-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:40 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f20dc236b7so5732645ad.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501879; x=1798106679; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=i3VMTkRho9Hd8CNFOcj8w3kaHQt1Q81YWy0UV1Om8fu/A0mS3Vmrd0ffTK9EpjJFLT
         jH9OOd3LtZdKC/Sjh45M61ft7yw2md9KjBeJByNXQcBW65QPSeocb8NBGMncqlbbTT/s
         Cy57u1wsXUmOi13Jlwhi1QqnZOsEnAzHpzsjbMln7SUxGGGngSufxUQT2CDT3pckyggx
         Uvtb+Zjqjy0VxdApq2VIDX1ZSmzffd08lJD/2ln2yLHbFs//exFsUt0a3255KmQfvsvW
         UbaGcClLhF0CllmFM6pS32vWpBFk7VNyNbeMXD3m4u5XH7tVD/sbVn5B6YDRdAylr/Ky
         fmQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501879; x=1798106679;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=KcWcHXtx9HLOUSdwUa7wt2aeZp2zfXKwUzrmpOznxJOmC/HvHuwvq3yEXTYOSwvn0o
         6JmhSw9cH0x11V3Uw9NtR1lhUzLhfdSaFoCrgHHLJcYQFRbWiAt7hqCUaM1jwt8MCBL9
         TWxqxZm07UwjGTvwfDaCoHrjjrgBYBWqf9pA8J4K7UlhfixmJUi3pQEPUeyuyXpE2Qm0
         fIycDGO+6dwFHYrxCLnhujmh4jDO9sf+/cDWAYrLIWMPmfbR8w8r6ySWYR+9blPsjFXP
         ewHRcYAdrmfyYTsRa04tEWzAwPKwvBAo702iUSl8GRSPXFRkiJR7c6NgyuWmNgcnau6z
         NuwQ==
X-Forwarded-Encrypted: i=1; AL+hErF9dV7GeuL0z8sP98Vfn2roRGBr+Ek90L/NGFxK0NtCWk90i9EK3dmOTgmtbo0wjZ97mMacbkeamwIw@vger.kernel.org
X-Gm-Message-State: AB4q+uH8m8cs49soX+RcFVdEZiEPf1p/No2exA4OGuCvKz2EXIZgL1kB
	/p9b2W2a3gG1arHIg9xhs+UBwYKcPosczeSHH5+E7Afu3QRl7OzAdRWShqRQzTUigGdRvoSWYRE
	ImZ0k4WNK7LibvdY9kmz/VQeYu33dPWSYo5CQkS2a5A+TXXZlFbZqrYveDHbT0hNN
X-Gm-Gg: AZFdTZdzr5aRXoTb9zIPd2D3cNJvHUnMdW7cPDiVpobJR+v2o4OpoP2gI+MnB1EgrAb
	MYo/dIb/VphfKIjUqOFpb5fySKbfVK7RG7ixlFhvXXV2rpib6mti7R+/eSNyYJ9+CIrmgnxppZD
	+vrUIRjwlGAXIwfBRAkthgSJTsFIRQ5wacLFO8fXJ4+dvlpZCQ39vSfYrRyU6zRmCt6h5PzRDgb
	4wT8NrXT1nDpfrNjozy7IpAe4O4BkL0VAS0iK3T9OtTngUg9YOPp6ZdbZwQxGq867MrG2X1F5q4
	H3r5e0fn2wcX19WXPKqIc0TJxr9V6c9yRyBUTmlFVe8YXGQyjij4ZPvC81YRo/mwL/Fd1SOBptT
	KjbGzjggRp3uFMta+yCPtEf0neDQDl9OOB27ovswYL5b5akZLYwb6TahO2SE2PnYe1wgyrsMDLV
	6a5SlNng8XhjE+9gJQTEOWnwooaecQqyUKJWp5bl+pEMuDuFKIJA==
X-Received: by 2002:a17:902:f548:b0:2ef:f392:38b7 with SMTP id d9443c01a7336-2f548fe73camr13485815ad.24.1797501879326;
        Thu, 17 Dec 2026 02:04:39 -0800 (PST)
X-Received: by 2002:a17:902:f548:b0:2ef:f392:38b7 with SMTP id d9443c01a7336-2f548fe73camr13485625ad.24.1797501878865;
        Thu, 17 Dec 2026 02:04:38 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:38 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:29 +0800
Subject: [PATCH v27 6/8] dt-bindings: arm: add an interrupt property for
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
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-6-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501832; l=1772;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=8YhXJV9nqrtrF/m+xABRa57C6bLZu92kznk5KECYykA=;
 b=GKmFRkTneFs7jAzIKr6neH+mCR0S6Rh499adbv+4m8rqi/+Ioo9vENFl7ZVyjpDwUM910lSQK
 XBWP5dPBR2yArbNJlgr9Aj+6Xu/shZ/478hIf8b7OEp6gm6bCM7csVr
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23b3b8 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=gSyxy6DGYGa4b6s9XCEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: f2Gzky9Ew7wTmTIeXuWBaQASC0hac9YT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXwzfqOWiJjO8Y
 kHWatGDCzr2s0Cwiteka5EX3Os4nFpchESx7xGEZSgAUM7fthu7qY03xcpNOoS1/lZCIW/znS6P
 MrOQmam1GqgH1S/7Ch9zLPR+QWRz/GQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX4oMOnU8Cca9l
 tncTYiMdUSvJnOaItyEks/oypl7bPb4oEVa9s+iv2KKW1YwaD1QcbqsKRVlr/NsIlKRbHviGNW+
 kZ//E+QoRL3bGJ8fY5c1CHBvdMyU/oXDc44O8NF4RhHeevdOTPGeZiCIeAmIdUTHHq4+01LNRhT
 +cAD3RZK0ohvqQRxoLG58sTjA5Ld9WKt4Sg2wVfkTIPRQn0qCN1JLH/dnNFbk9KvT0i4X8LDfOm
 C7HEfWEWoKlM1DnhqAdYGqLrGsfDf3aMCM5ZgXGsEWySoRiRFWMhcGAhS/jfdMd5a8O33ebi1kJ
 tVqCP7R+6LrND0c6l5pjY8eHs+nGaX57LCXCgduPebTfgIHDhR1PfSIMX2SHb7w4PZGB4g4ofow
 wepIxabFEcTyBI72fmyRtujsPdugaLRlw5Fu9AUnCeOU+YQZLirY76p7ddRe5HeWT+qdFhnccWM
 3D2VC3Tm9Rgp+JY2F6g==
X-Proofpoint-ORIG-GUID: f2Gzky9Ew7wTmTIeXuWBaQASC0hac9YT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039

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

