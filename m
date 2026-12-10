Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929339;
	b=C3NVQSLMWfSOps9iYFspb5KakZtJiKtlS+mmB+0dU9hmJiVOTYFxrmEA/w1k1ovYGkv1
	 eIcE1oK3XsJ8vRxJuMFVWe/v/HNOWE5M7FVsyP8XNn7vUwKHkf+wSyIXEJ705iByzYT6O
	 IPAO0mHJOpH7EazOgMUUgMHBsRdt2mf6OMMH/8jHQdHZVd/us5fdz0UlbMYkNELh2eovj
	 POP+3pXbylOYgb7TZ2JDIkUYKstpZh7ciP4jkubgCv5rSrwiQFKOUcJ3ECHprt/vLyGJ6
	 +eMkr772KVyK7qPc+Mubl60U9/esjBYNh2aapMJgTyRJHEPBdxFqZlYz0iewc/Tgr4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IKezRA64NXV1oKwQdv7Hg5Lf93ZCFKxRi3Dpz+mTpCI=;
	b=zL1+/6lnbvVTVZY5oVJ1u0vax9yTKXDePHSDdC/6K+WEP4LlGKYLsWtS5d4UKrM5AwjQ
	 ngYh86BjWY8bH+SlD3+r2q+I8bsABrimDotAtjNAVPq/jF/0C9AcDYDNLrfcfOpxE4Xs1
	 Om5Z+Rx04m2F8q2U6VcSaeqpnH6Hevfk3mEtC89aktkIGKAAwMxs3iKBl1FGp6jn03JEo
	 K0nSmO2KqKCaYLjDM0dbcmYHhE6FMRKbAcmyA7+6Jsl6b1qszt3B54zm4VG3wil3JaaTN
	 gdI5syR5fTAo94W1O5pl8gHhIMqqPjA+dbgwLSx5aSz6+NyYgCsZJ/rneZbMVQZHlBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JA6xlBRk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iw3tDWOD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F161606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F161606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JA6xlBRk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iw3tDWOD
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUBe31282595
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:02:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IKezRA64NXV1oKwQdv7Hg5Lf93ZCFKxRi3Dpz+mTpCI=; b=JA6xlBRkpiPcppWa
	dRyvzQdzRpBtLbhFyofYweEWcU62azvVavC7FytzFgqeJ2w/h0nEv1SVcTDq1OPz
	w+6sVJvwo6U+AglB/sMvUv3J68xFZPwBbP/GhsJhd+IQ54yt0R59jqpAxbat5SX9
	90URj7sd1eLnhelQiiyKhROdfwB1bqLS4gClRJvoN/FUBfj8+oiHzQlJfIXoiKMw
	TeA7/1b4aJyrOqict7DyCK4cvtIM3TLqff181Jp8EIpVeibGZQi1SmzGLDFHTg8i
	a93MAM+a3s/dx2isk2h6SiaUwTfM2cz6BF8Rv1B6okc0bunxpxwPMPUAtW5PTtDx
	f0NbdA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw169s7v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:02:18 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e052d513b9so790409b3a.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796929338; x=1797534138; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IKezRA64NXV1oKwQdv7Hg5Lf93ZCFKxRi3Dpz+mTpCI=;
        b=iw3tDWODXyB/tP3LckvfbKp+fPEm3H+9fTCPEl54AzLEBkT3TAppai3DJCvWjpdr+D
         1NAwoSe2ucPiD/lDepf86Y7VW6RuK7VPaFnKuW+iXo7Zx6YRCWsjloVHPBahhzbDgZZK
         U0aBZrhZhFp9iqunzThgRAotuig6chxLbbjDy4ybjD33h2jamIE3CVwKNrOBKNJGFBZa
         aaG/09WaYgtQxFUH5hnLPmoveVQFJxk7f5CcG5xVCvmL/siq2ye0FF54EMo5Il+434bf
         uiNTZ79OBBAPJfCvKevUIEL/LeKBO6eUbijep8UOiHojaYHUiqoqP3oPNkXDbwE1ZEVL
         VhUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929338; x=1797534138;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IKezRA64NXV1oKwQdv7Hg5Lf93ZCFKxRi3Dpz+mTpCI=;
        b=jfOblBqyZdWByTIKzu21P+bEl5zha5mE2cT8j7StBT3JnZM9XK8Me2TUCO8KzbSQFy
         Llas/klJa6QR+FnV5Ny2A+Wk/1rQGaqNILvQkS19w5+nqej4vgCsSEMzD+QyFgNblARK
         vCWut4Dhr0ODXhWkVhqNhjKRum2fVlJHh3+zu5gDvKRNXpr42x/XkUMzS0GNcJXofOlf
         FJjbVWspu3VHuF0mw6ExkSJHlQ6cNiAEZhZXhuBJuciifZPHa9V8VLjTvnKEHXsmX4iE
         yCpqMfrRRrAU+jmYoRl1JuXNd3tYJjBrM/EbJyoUQZQ6dMS3ntYwv7RopZaX9+ewlqCz
         u0tQ==
X-Forwarded-Encrypted: i=1; AL+hErF3kC9q4qpdILZr3tXGAXa6J5gzBsFHUQF3y28qmZ7pGBbxJJ9zWGhyUd6ndlJ9yjxkR3/8JMlc8Ryl@vger.kernel.org
X-Gm-Message-State: AB4q+uHBRKJcMbnS2Vl0O0yrsCehUvqBVhZfL6wz6sHyNSV6HF0ZmsA5
	iEVG0MY0N8eaIcjwCF/AW9Ug5VyTsHgvu8+WJ8dFCQwK3KbpG+ptzedmACxDjHfthBAp3pQCt+b
	E6JWaGwRgqf3g+Bnqgn+1bnEcBjWVNF3GZRMELy5VpWLvQ/f55GV/qrxIsr2pdz4/
X-Gm-Gg: AZFdTZe4NPa8U2s1wHIyHXMLXTbhsasjPoftB+l+WAnG54Dg2xZdshxX44s91YSrQSX
	RoeVcXBBBPSXIoZ6jOJu2zXxgPYPkGoyYg2+g0KXn8bnKdykzqZVWpwHcOxt113/7nGehVM4tEg
	63evxLlJrq+ruJjcJ3RoFL0wwQTG4D0ys598D49s6wt8Fh3wdKcnSIHjBxz7dfbuz7BT41BNI+7
	m6dHkY1bygvTqRbxVEp4GJhtIdeZ0LS5sRSCuumUWoYxZS6Lu/QjQWuun1Ml8ItlnCcy5PKoFph
	u9Gc4GdNTFxr+N8fbCuj19R+FlymRo6zrkan6ZFYoDyHgqtigSnZoqF7RcabN36RQ5vZWBod2FT
	W8d1tAfBXrZa0R6e9L+PhNwJpXtxfnlp32jl+QrO+qeKvQse9VfcajF13ce/khFfoTwOOsLXfxD
	nofCIwTwtS0g==
X-Received: by 2002:a17:90b:5404:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b8ba8299ccmr19324a91.38.1796929337655;
        Thu, 10 Dec 2026 11:02:17 -0800 (PST)
X-Received: by 2002:a17:90b:5404:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b8ba8299ccmr19293a91.38.1796929337042;
        Thu, 10 Dec 2026 11:02:17 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b99ef49esm161497a91.13.2026.12.10.11.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:02:16 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 00:31:46 +0530
Subject: [PATCH 1/2] arm64: dts: qcom: eliza: Add LPASS RX and TX macro
 with SoundWire support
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
Message-Id: <20261211-eliza-mtp-audio-v1-1-6e7cea6ce035@oss.qualcomm.com>
References: <20261211-eliza-mtp-audio-v1-0-6e7cea6ce035@oss.qualcomm.com>
In-Reply-To: <20261211-eliza-mtp-audio-v1-0-6e7cea6ce035@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796929330; l=6255;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=TkM4FyJfc6LuxfpZBD25g5qDXg7+nlZCssl0XBdDCxY=;
 b=jqtxJ58b4AcSos8wMabBeqh+i8ipJmd4DHvELOq7xsCsHj8vzZnWQOjkAxnZox53r3OY1ncRn
 NjJOq8jG4MTDy9l8WM5V5rICKOktoPHPPXh0e6CbZaJzXVRWOIZ2xZZ
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NSBTYWx0ZWRfX0HH3FYgHoOTJ
 9o1Pna1MvJTLwmyFtl4Jzm/Z5NYhKqLkEWq2/ve/rqwTUCK+KuattBkF/BAy52KxBe89v4Je41e
 pjW9iPxvebcXR+OwUrhmTHUQ7PvPb5g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NSBTYWx0ZWRfX10Rj9fli/25X
 xnQ72eFnnPKtn//MsPxUW5JdbEwnIrk+8dwmoep+48BZCgi5TJgvjbzc2BuDHMgSEI++PdKqZJe
 yke7+R9YCjk4f4vSY5aQS4KM88lss03lkxG9OD+fyf19j2jugFSxWrw6sMmL6XMi/Vm9PPRk6co
 hHqjtdY1pY+od6uQrM6xUxPs2fBhQp1mVFX1QEeVPfRJjb9HksrKPWUZrv4s+7ZYFXEQN79INkF
 K5fW14R5xIeQWZjEIFgAWTVWuZ6sL+efzWb+FZcKDZW3Y+mN7+ul3jVodLn51Z7pZfdKtiS8ENl
 hfUsopUb8riMKHcmvA20ToHcMxP8xA3zEyzCDRD8QtbDCAsV8UOLesF5olqCau/pGUocx1zGCQQ
 QfSe95jW0Lc66iVEluytntJ7T8e27zGtIQ9fPC/JcOcpsOD1ESbBBDH/UWdVC6R4SdGbfCbEeTT
 ddmLXepdoEyiIRT8vtg==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1af73a cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=xYfeDkFehIm4E4crD8IA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: nCavhKbuVLAfQ00O8Rd_dImvOFrS3BeK
X-Proofpoint-ORIG-GUID: nCavhKbuVLAfQ00O8Rd_dImvOFrS3BeK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100075

Add SoC-level LPASS RX and TX macro with SoundWire controller and LPASS
LPI pin controller nodes. The hardware is similar to the SM8750 platform.

The SoundWire controller is kept disabled so board DTS files can
selectively enable and configure it.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 158 ++++++++++++++++++++++++++++++++++++
 1 file changed, 158 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..48bb1144e99c 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -2546,6 +2546,93 @@ q6prmcc: clock-controller {
 			};
 		};
 
+		lpass_rxmacro: codec@6ac0000 {
+			compatible = "qcom,eliza-lpass-rx-macro",
+				     "qcom,sm8550-lpass-rx-macro";
+			reg = <0x0 0x06ac0000 0x0 0x1000>;
+			clocks = <&q6prmcc LPASS_CLK_ID_RX_CORE_TX_MCLK
+					   LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_MACRO_VOTE
+					   LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_DCODEC_VOTE
+					   LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&lpass_vamacro>;
+			clock-names = "mclk",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
+
+			#clock-cells = <0>;
+			clock-output-names = "mclk";
+			#sound-dai-cells = <1>;
+		};
+
+		swr1: soundwire@6ad0000 {
+			compatible = "qcom,soundwire-v2.1.0", "qcom,soundwire-v2.0.0";
+			reg = <0x0 0x06ad0000 0x0 0x10000>;
+			interrupts = <GIC_SPI 155 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&lpass_rxmacro>;
+			clock-names = "iface";
+			label = "RX";
+
+			pinctrl-0 = <&rx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,din-ports = <1>;
+			qcom,dout-ports = <11>;
+
+			qcom,ports-sinterval =
+				/bits/ 16 <0x03 0x3f 0x1f 0x07 0x00 0x18f
+					   0xff 0xff 0x31 0xff 0xff 0xff>;
+			qcom,ports-offset1 =
+				/bits/ 8 <0x00 0x00 0x0b 0x01 0x00 0x00
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-offset2 =
+				/bits/ 8 <0x00 0x00 0x0b 0x00 0x00 0x00
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-hstart =
+				/bits/ 8 <0xff 0x03 0xff 0xff 0xff 0x08
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-hstop =
+				/bits/ 8 <0xff 0x06 0xff 0xff 0xff 0x08
+					  0xff 0xff 0x0f 0xff 0xff 0xff>;
+			qcom,ports-word-length =
+				/bits/ 8 <0x01 0x07 0x04 0xff 0xff 0x0f
+					  0xff 0xff 0x18 0xff 0xff 0xff>;
+			qcom,ports-block-pack-mode =
+				/bits/ 8 <0xff 0x00 0x01 0xff 0xff 0x00
+					  0xff 0xff 0x01 0xff 0xff 0xff>;
+			qcom,ports-block-group-count =
+				/bits/ 8 <0xff 0xff 0xff 0xff 0x00 0x00
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-lane-control =
+				/bits/ 8 <0x01 0x00 0x00 0x00 0x00 0x00
+					  0xff 0xff 0x01 0xff 0xff 0xff>;
+
+			#address-cells = <2>;
+			#size-cells = <0>;
+			#sound-dai-cells = <1>;
+			status = "disabled";
+		};
+
+		lpass_txmacro: codec@6ae0000 {
+			compatible = "qcom,eliza-lpass-tx-macro",
+				     "qcom,sm8550-lpass-tx-macro";
+			reg = <0x0 0x06ae0000 0x0 0x1000>;
+			clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&lpass_vamacro>;
+			clock-names = "mclk",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
+
+			#clock-cells = <0>;
+			clock-output-names = "mclk";
+			#sound-dai-cells = <1>;
+		};
+
 		lpass_wsamacro: codec@6b00000 {
 			compatible = "qcom,eliza-lpass-wsa-macro",
 				     "qcom,sm8550-lpass-wsa-macro";
@@ -2579,6 +2666,9 @@ swr0: soundwire@6b10000 {
 
 			label = "WSA";
 
+			pinctrl-0 = <&wsa_swr_active>;
+			pinctrl-names = "default";
+
 			qcom,din-ports = <4>;
 			qcom,dout-ports = <9>;
 
@@ -2631,6 +2721,38 @@ lpass_lpicx_noc: interconnect@7420000 {
 			#interconnect-cells = <2>;
 		};
 
+		swr2: soundwire@7630000 {
+			compatible = "qcom,soundwire-v2.1.0", "qcom,soundwire-v2.0.0";
+			reg = <0x0 0x07630000 0x0 0x10000>;
+			interrupts = <GIC_SPI 721 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 520 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "core", "wakeup";
+			clocks = <&lpass_txmacro>;
+			clock-names = "iface";
+			label = "TX";
+
+			pinctrl-0 = <&tx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,din-ports = <4>;
+			qcom,dout-ports = <0>;
+
+			qcom,ports-sinterval-low =	/bits/ 8 <0x01 0x01 0x03 0x03>;
+			qcom,ports-offset1 =		/bits/ 8 <0x00 0x00 0x01 0x01>;
+			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x00 0x00>;
+			qcom,ports-hstart =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-hstop =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-word-length =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-lane-control =	/bits/ 8 <0x01 0x02 0x00 0x00>;
+
+			#address-cells = <2>;
+			#size-cells = <0>;
+			#sound-dai-cells = <1>;
+			status = "disabled";
+		};
+
 		lpass_vamacro: codec@7660000 {
 			compatible = "qcom,eliza-lpass-va-macro",
 				     "qcom,sm8550-lpass-va-macro";
@@ -2665,6 +2787,42 @@ LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 			#gpio-cells = <2>;
 			gpio-ranges = <&lpass_tlmm 0 0 23>;
 
+			tx_swr_active: tx-swr-active-state {
+				clk-pins {
+					pins = "gpio0";
+					function = "swr_tx_clk";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio1", "gpio2", "gpio14";
+					function = "swr_tx_data";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-bus-hold;
+				};
+			};
+
+			rx_swr_active: rx-swr-active-state {
+				clk-pins {
+					pins = "gpio3";
+					function = "swr_rx_clk";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio4", "gpio5";
+					function = "swr_rx_data";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-bus-hold;
+				};
+			};
+
 			dmic01_default: dmic01-default-state {
 				clk-pins {
 					pins = "gpio6";

-- 
2.34.1

