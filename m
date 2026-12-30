Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649601;
	b=wu5Ia4ZZTnCDwMU8jc6ps8+uxAz3UIzNrIq9xqCgHQnT87yB+DWAcxQjLUpTZxewXq3L
	 oA+0FehuPHt0X/b7thD+ibCn3krBgaDbji8T+UMp2dpshJGh3yrgZPvmSw93iaYKBr+lD
	 3d/ObFYSK+x8wVDnNKeC+PY+lEvIH8HpSSyjyAhEoZEjdVsE6k5QOP2wrP6nYWC8myz6o
	 j8ARb14L9ePglW67yaKPyOITm/0inwNPT+9cGMITnkEaT54inElCmvbbnlQSMcFQGiJz2
	 cNUg3aAzDhrNKcQTulz45rP+CbXkWM4xjubSyOIrDR4e52l4RjgFHBAd2iA+4RUrjPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ACG7v7EddVMNyo4H6W87ql48C+AS+G2PVbrIrKZacHU=;
	b=Llf6Q6+RL/ubBuZJqbBZzVzxAw9c3CjBSa7KSdd/V6W2wnPCxdEzzNPEnPZMk5zBhy3h
	 GUuZ56UBQOgkBFXx43lVrnlwjzxdCRONtvzj5Y+QItllmkzdtRc1nnya3sPnhjv/v4ET0
	 93xFMCX7h6gUaqfw0a14dYQj8q6NjOME1h9Hw/3dH6pStjNacucbgBeqdEZ9TcYzvbmTi
	 WLneYFBrH1fxCa8Mt9fqC8bLaIWLP0XTStKBcDVS3LKpecfqibYKVykM319CbI5a6Zi2k
	 68LMuoXVbf3lUOUeVrJ+XEf/qGFEzFHOVzCOkS7BEkHucQY+D6g6U6LEo5kLlO1cQow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EaMywJtV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dLWKOGI8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01DF606A689
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01DF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EaMywJtV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dLWKOGI8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqNto3648222
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ACG7v7EddVM
	Nyo4H6W87ql48C+AS+G2PVbrIrKZacHU=; b=EaMywJtVHPYkfnApat/H9I1+VGZ
	1kIMv9OoU5oiNilyjOJB8xdaCXzAuWQI70BKeB57v5lalvxGzCUEsSURJLx9EDdU
	nbQD3/4NtNjwEG4j+BExSz+EKu2Rrx+jPq/u2txmpU/L9w6vMcYuOV10E+JO1a9e
	/hKtm1cQZ9lK53lDT4wCKr4Zp1oAlybYiIgY3dUhXpVAvaxmA6Nh1PRqIQq4zuHx
	2Xzzc5/qwOn1aDCZjenU5YofeLTW9uBLbYm39Ln+1QhYRRukt6d+jeRkHrV5IFuS
	clStB+6FMnuAoNw0h3dR/tb0KeiuG0uqFBgQ6YFXhuNhUl8MwMYr7snf96w==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m38d44-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:19 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f238eedbceso6109786b3a.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649599; x=1799254399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ACG7v7EddVMNyo4H6W87ql48C+AS+G2PVbrIrKZacHU=;
        b=dLWKOGI8dsffbRTF0a8JhpqZ044I2RFUf64JrhNcYsnO3VVovg3EcWQcxzAtYkmRdJ
         L2RmWQ5VDTbiIMYfFpaZZVM2JDcAkm2FPNAS6y8R1R5GUqFvM5S2sYt1ikDGzDpXdv/9
         XxK0c+gWzIxJtitlvBNJXUATFg6U7BmOYB2uNpLbc1RggB0v08kznIlkUR6oufANzKdP
         wF6etxrng4uOEJryn0m+eQv/5wLrZVBrzSfybk+uqXzCuF3Fuf5ZI8/3uIBPuaIbe5qF
         d/VM2lQPiyETWMMLZZqMKeNSdP0mp8+6IMTmEupYToHsNYZnecfV7OVA0k5j1mzk0Jwl
         JBGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649599; x=1799254399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ACG7v7EddVMNyo4H6W87ql48C+AS+G2PVbrIrKZacHU=;
        b=tjnFAdAGQ+NtOk+TbkiU220FCd4BWnFgW+e2SWLx5rNn0KFck0LhyflFV1v3Ah7Xfo
         9rDFT49Kxi/tz+/aHVLHYMcUTZoRkygX4J6uEYIBo/GyULhouYgWIBUhzz1XeTmui4PW
         g69LV7qzOMwnlSbaDShm+7c85Rx+Z9AKwb9a1Ht/r8wnZ9onRT2qyQL8zBinE8G1ZhKy
         xvSNkP/ZnzoUD0znxNky11XOQ/Ihf85ODU9kJE+xkYrdANaeCl+GZykHddFYmzqAN+4S
         6C3uez06P1hPmp6SrU0RDtOm+TXJq+JAWVb+DeAL2Ow8csDp9HeUcQpsMY0QTYDLszQk
         1MSg==
X-Gm-Message-State: AB4q+uE23MjMBZfJ0oi56wOnIp5iCPEWaVs+5siaqmrUEh2/n7Zn+9P0
	0gdGsy7991dtJg0HZVSj850TyBNu7Pl/XGzbxwUCikbaEjjw2fogpuJLWwNTa8iklSv++e6cd4V
	/cDh7XNW6OuwP45NQ8yFAu8ACy3DWBzdZuEjDzEjdbMGk9bGNMNK8b3MJyrNSWMHmzhGYExqPsB
	4=
X-Gm-Gg: AZFdTZe767P0SY1XmwQObXcofxjn4HnV9gZk25QTIMV+ImvGoSTA+31Z7B2HQr8q/Q1
	HaVqtmEPDd3OlGWCS85KIgFxP5RvykKh7j11WlxzhAZRDkaMilVWZI05zJVQY7I5TgAwniv3W89
	gLGt8P/7jkP0SjebeIdsA1bHhTE5wJoX9Jtz/Nhg7yh9McZk2oTqCTjDCuff6nYenFDmrxnQ9Gn
	3264qiVRpWlaPXOIfFxz+9e06M5ZcVBJrc4O9gwTLomCdIDCYfqh4iJdz9/iedPonGB16yJLP1u
	3UdCqLixqTkGuWqRPqTyQyKNMT4EZXLRgZB9Gs1fJjLYvZEzLrY9y48CLIcPoMtSnOR1u5r4FRV
	CLUncQy8B8eYVCgfQH0NcLwqLfq1EsT+wys/OebmEE65CzlvN6HIdUlk8cWo5Wxg+S/g5oQh5TY
	+lZYySWBTRp8iWwe9xJet/Mmr7NvRPZiCvkoScLDjKbpvGjXlROxnRzO38dcIWB9u1e7Arqfu+E
	t8=
X-Received: by 2002:a05:6a00:4f8c:b0:8f2:453b:5b4c with SMTP id d2e1a72fcca58-8f274ba7503mr21419667b3a.7.1798649598805;
        Wed, 30 Dec 2026 08:53:18 -0800 (PST)
X-Received: by 2002:a05:6a00:4f8c:b0:8f2:453b:5b4c with SMTP id d2e1a72fcca58-8f274ba7503mr21419641b3a.7.1798649598280;
        Wed, 30 Dec 2026 08:53:18 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:18 -0800 (PST)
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
Subject: [PATCH 6/8] arm64: dts: qcom: monaco: Add ipcc1-ipcc4 mailbox instances
Date: Wed, 30 Dec 2026 22:22:37 +0530
Message-Id: <20261230165239.3626774-7-ram.sargar@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b3536ff cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=ZrHD1dmZhezOraXbfL8A:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX29aiPhfrMJHh
 erVRCGogxBOvP9NxHdMiDEw5Ql6AK4Nzekbso5azoO7YaDZFqV1CbfK0sMqbKQJHDMHRfehhGh0
 aHsfJPqJN/OZydSPww3/LVfl6d/QSec=
X-Proofpoint-ORIG-GUID: rCuQ7M3tGHGvfclAvPV_jR0IyCLVHyo3
X-Proofpoint-GUID: rCuQ7M3tGHGvfclAvPV_jR0IyCLVHyo3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXySsy2snliTdl
 sYiMw9vfyOlxn6zSqwUcoH8NN58wkCNPBAp6uhq/FwwtRiqqgQJMxhrrKCqbR82EUqziCOPIUZB
 kIPqX9SbW+sifU1AyfD9KkpgOx39e9bYpnByIexuSkl8zGQN8VCc8lz1obkIm0P9HX/PNUFnWjW
 j5enqFLrL+4j11GR2w9E8lQ6nfVfAJF4KExd0AmA6XybCWtPpxiHtSsYXOrPMxSxlcnb9zzCAv8
 GGSsY7aOJTMLmL6O2ArddjdJbGqq8N/puXRDLHzOY7DRM7UB8FM03om04GAwcAApx80660ACAB1
 cJ9NOOgXQzt8m0fNtPdgMftOb5miyhTjDBLAb4M9QRuBFofac8aVAsbu/yOTzEsDcp4JX8N/gVO
 zfnxxSgKWaNY6ryCgblQeuZHrsyAi2CGqnDGcEPW5L1ap4XX0sVMZmjAwrEoXO42Mao1ADkwLod
 pFlhSEMGAUi5osWMI5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300065

The monaco SoC provides subsystem-specific IPCC hardware
instances for inter-processor communication.

Describe the IPCC instances (ipcc1-ipcc4) associated
with the RTSS IPCC interface.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c..074915ed2dc6 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -975,6 +975,42 @@ ipcc: mailbox@408000 {
 			#mbox-cells = <2>;
 		};
 
+		ipcc1: mailbox@488000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x00488000 0x0 0x1000>;
+			interrupts = <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc2: mailbox@4a1000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a1000 0x0 0x1000>;
+			interrupts = <GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc3: mailbox@4a2000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a2000 0x0 0x1000>;
+			interrupts = <GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc4: mailbox@4a3000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a3000 0x0 0x1000>;
+			interrupts = <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
 		qfprom: efuse@784000 {
 			compatible = "qcom,qcs8300-qfprom", "qcom,qfprom";
 			reg = <0x0 0x00784000 0x0 0x2410>;
-- 
2.34.1

