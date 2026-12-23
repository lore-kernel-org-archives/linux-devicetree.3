Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023630;
	b=38wXgea+LHJ6W2m2Q7jI49jJc3XY//usMeE8amrk6ElU/U9wFcXgwJdL51vPbH/rcSGx
	 ut31Snq9h8O/pZYLp/exDLizz+2GHQJqG6omQXjeKGeOG7iNsyxoNCSdIBOOMWVhVGlJ3
	 YTgLP+wSi27IUFcOujTnv13dGEpdQr6QPtMoWzCCzldB5jqC43PIN3e4krAT0+Am1rAe1
	 uyjJD33qBhmvjg75Xi6v+x0WHMoN6XoxdmRI0e8WJ7MDAIN8OLULI5eOO7hHhLa/NJHSL
	 2JQJ0DvEZOLxOH5nFrIgQzJuUwAOZJk8GvSRGHwzKIrL+eZQuw+k1Vi/o9fsVfdZDpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023630;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=;
	b=lEJ8D2Lz5Zjcj+x+kZUU6etWo/g+jS+M9Ibo82AMCnNyQzRti6EA3sIaT8FnCE8O16Gh
	 hoao3ikzb6jNA3bORqTsoE5UjvzAu2eUSLXHFruqoNCLrkggb4pbU9PjxZAoiqVSqeyrF
	 0jIiw6US1QhWM2T6aYM8B7jf7mes4Q8fOae9ePin1giePu6Ka9yuEENV7bc0xZjm/An+k
	 AEhL74DsJ7BX5byFbv/KmXUTelOSGdnMZNRCbxlslKO06Zd9v2OvFghS60XqvSeZ32QXa
	 MN1T/RNxnTqx0mWDxkOIPaVHDhvO4ZsJvfuRvw9I9lw4CyS98TxY626y88hUiA6beRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RQ3e8BUk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ieHAx1ms;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00CC3606A338
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00CC3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RQ3e8BUk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ieHAx1ms
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pNUs3637727
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:00:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=; b=RQ3e8BUkM8QmuQut
	spzOT50HVXVs6oaxD9wp4D5yqT+hiDu53Ycne+U0F8equCD+l8tHvSevOYt3xYtc
	vUPLn4zkYW6sAvQvE9/K0CseMYk5vN7UG6WkJYQ2sUxvmFcrhMr6bTq9xMz/Sd6t
	EhaaIhODTPmlX2jSiaG22hLbx+WXOPsMXLYyF8fLozA4+ZuSG4OLlTVNjED2dBfs
	zsQ1gqx9Pza/35HgZCMmh45Nu6xW4MsfwJPvrthtNdoxbkNORaAKtCjijeRPQwru
	nP/zhwaP84CjQ/Lln11LxU9oSj/QsDwkHTGtpczfMvMEdn1LcxjU9/C51MOmMS6+
	GiP1xg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp21ah-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:00:28 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce13e2bc8efso986126a12.3
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 03:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023628; x=1798628428; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=;
        b=ieHAx1msx0bCNP4mTyLmKEibH+TzksqbybuJOKZb+QxFCL5HuxYaBBbKrC4LhtwoFz
         AiKbUBupgPgY3jl/xK1p12/rq1TBA1ofcYe8xJfeQIweUQdfT7VLEJd/rlN/Zbe0Sxpp
         xcpPkUd9sITWVTsemb+eJ2h9cihJ6rG626/aDOnrZ+nMNRz4XlTPfgXbgCM1vxOPeRfg
         8ka/ixX695f7zZ9QqC5aDDfJ66xwA30V60CWjU7HvT00T5g9FWcMybI8Jl3OruEC+i/Q
         D3pnKj36HmZY8TTGMmc++iWb36Wycc6vju057sfyaATBky5aSlWMxkB2aSlR/wjlboNc
         crpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023628; x=1798628428;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=;
        b=D5hRw9IE2s3F5kKp7xY3kzGkp1DkGn6sxrdqZRVMD9WnqeeM6A/f14iIevioFfrnFw
         /OjcNdWv0HZTXxHV11x7oqtgkqguXL0qfBkJjtkOMSs0mM16r6ZaOfJ4ikNGS2HvcsJ5
         HzsWAJWfA8Wo8jTMq7NJ/xz/Lskh+3T2mL6eSiwZaRYcpcUrmXLQwyScduJ+kdBx/DbP
         ybml0v/QZQ+xcOMeouHI+UpdXiYPXAl/jPBcWgZUv63Wh0kA8D14dWURhxANPGJ/8wHb
         AP9g8N1cB+b/2206d9Gq3+zLCGjllPOFbeUGQVgKCp6UYnSFY+XwFAQCstn5fS/sxBWA
         8OWw==
X-Forwarded-Encrypted: i=1; AL+hErHJih367cxSwrt1dkq59O0c2Juew26FoE0soaLTvJeMQR2QXMclfNDIlPpRvR9Ap3KAWKaM1/XvVoEA@vger.kernel.org
X-Gm-Message-State: AB4q+uHtekOmtnynJChozGHTYhaCQF92NhL411kobiz4f5ywo4ZEXEhz
	MYvrXiCLJG3FePxjQuEKVP9GEp/W54ARGaOCplUUSxFJdGqDeNuuXRvfHk3XVm+4yZvTOlBCiAX
	LLt7szzB/45i0Q2xoqzEl4wHbTcDgjQNYpp3NrFg2cu4jlBra9ovgsrY4vMz+eVap
X-Gm-Gg: AZFdTZfbM0rpopwHgZbiEi/lNmxj9KK7bBPRs/GA6y6gRD59+vZeF8hX6vhX2ITYQSc
	rFVY93izyy4qtACo+WEvaJmBo72ziIeQ+W0mMIxLMPbtx7AsNDCD3uqo11OyTL0qdVogw71itpZ
	96E3K/KwqSfpusdMwsvhn+asxj+SAvVTRs8WbCXky39g3XyMFel5lTxXGZZjjUQ0Ye94bY0N1PW
	WjZ1S1IkC3owCUL+iuqQGA1Al1lH005Cwt6Gv/g+H43749Z0zP/MNXPAbaXwspgdccRcKxo3+OO
	dkZ/2WO4OqG/RTQ5KDZ3ekHz83pM/k1GJa2+9Okj7HPbXNa9+3EynKu4uenzUbhKfu/IgipDSI/
	8gg68vyu3CJOpgTvvRiAs9jspuL9Zni2QwP3mFD+XkpgFKGoMHI7Qn+k7Nb/FWnidDvYKfRxKxR
	+BAmOR6cHV3z59bC0=
X-Received: by 2002:a17:90b:268a:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3bbbb7c6913mr4730498a91.62.1798023627569;
        Wed, 23 Dec 2026 03:00:27 -0800 (PST)
X-Received: by 2002:a17:90b:268a:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3bbbb7c6913mr4730445a91.62.1798023626761;
        Wed, 23 Dec 2026 03:00:26 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:26 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:30:04 +0530
Subject: [PATCH v2 2/3] arm64: dts: qcom: monaco-arduino-monza: Add camera
 reset pinctrl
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
Message-Id: <20261223-monza_sensor-v2-2-b1abc59269db@oss.qualcomm.com>
References: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
In-Reply-To: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=1557;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=a1cp8dwXc4aQuVQkH9jR5AAqHV3DEtVG2DRZbT6vaYo=;
 b=O5vsTVZ4Ek2i4ZY2HsUVXmc5wNlp5dhXXGwfyTm2zOJybL1BFTgABPLBOw08RihMRHmSJmuz0
 J/bg//NZDGFDWH8ObKlddBcWFshl2AwYF50/s0D01xS3QDG9fJYyenl
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2ba9cc cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=eIGfae2yBcxxGB5RXN8A:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: 9YSGQ4HyTD8zcmvLyxDcFA2StMdqC23C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfXzl5YB6Fo/AeU
 xpPOWesjrz8MP1gtlOZYnf+epZU9+un/jHSXXOcBjy1WUM39/2R2S43uuKPa5do20uG+gI7vbls
 gDBngnVG6qiBFUDfrs+562U4T2+P8Do=
X-Proofpoint-ORIG-GUID: 9YSGQ4HyTD8zcmvLyxDcFA2StMdqC23C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfXxxLWmfU0+hIb
 XwFTrvoe2hcXIsyPc7N1dt6NddvLprbCc5N/n8SIkIz7Jh1BU24AFe/xrOESWTHXbgKMBJNk6hq
 lz65YnIF4RkxFyEpfKpktZOPNcH3LAzU62uWEwr1rfQBblAEludpOeFxGX9BUM7vSNf2hfFK7HI
 UHBHpJ/pZWWEwt04i+gIC8rCxGlmSBrkGuGcmxlHDjTgOfy7i2vFsmsTv7xrCswyyfR3nJf1OeQ
 UrcxzRf9D+CaH11Q1hKL9J3Li8U3HLPCielERuchrfuJwOlZx4/4HMokLeLEA6TCh9+4AXKXFeH
 Gw86h+48UZHuVsD6A+b018L0uKQmwD0tGBuCtDPHU9EBnsXOuneL8kQ8d0n5n1uO1K57a2fSz9G
 WWkFBqkCWC+2/7HmrZQLhltLMhst5pVs34qQFGCZDz2y6B1GNCfoDZRRXKnXcuOrbpvtDcMslq4
 wM/h+6mYBdoSqjBqLeg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230041

Monaco Arduino Monza exposes three flat camera connectors, each with a
dedicated camera reset line.

Add pinctrl states for the three camera reset GPIOs so camera sensor
overlays can reference the board-level reset pins.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 70df8f9e66129574c62ec7060742733898d26ad9..94c85b60115e84ea1d9f7e8473e791c38567fefd 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -729,6 +729,13 @@ perst-pins {
 		};
 	};
 
+	cam0_reset_default: cam0-reset-default-state {
+		pins = "gpio64";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	gpio_keys_default: gpio-keys-default-state {
 		horizontal-button-pins {
 			pins = "gpio69";
@@ -743,6 +750,20 @@ vertical-button-pins {
 		};
 	};
 
+	cam1_reset_default: cam1-reset-default-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	cam2_reset_default: cam2-reset-default-state {
+		pins = "gpio82";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	adv7535_default: adv7535-default-state {
 		pins = "gpio93";
 		function = "gpio";

-- 
2.34.1

