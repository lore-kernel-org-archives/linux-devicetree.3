Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808600;
	b=KQhUsn+0BC4xxxMp2IO87Sxp6ixGXc2ZCPQKkW/THPk6mJW++k7A9PsnORdq90XkhUiG
	 eKJaegzlldlsv507Rys9XUiK+xa1v5eh1wZYtc1Qfy2kxqJpf+EI0640Ul/S9jQN9DuCr
	 fCldTf4m4FjSaSN1hj1BpNRzhxpfTd2+GzmDupULYXFuY5rXZ/I4KaBtS1ik/Ik8NDxvo
	 lrXUJo5L3NSURh9oUX5whDG9xP+6DnfT6w2rNhkqHcc6V6i7QfQgNng6UucyATC6+82AA
	 KpUa/8IS2O4GhuX2vFEwTJTrTG288tMXYvMW6KevIDx9mFRMY+izOqEc3PEI4I6nmfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gSIDAMQV5nrTf5mPsqV3eApiEfL+NUHm2F/sktA98NY=;
	b=s06DuqUbHjzRBXt7PV5pF8Z/n0T7qXoK9Tc/P/hH07tI3OGVTpvdFP7bx1sua0XXflnk
	 SO7c9uxFAlGKe37LvMN+uHZR8cjNvP2VKywwvkFwXwyNyp1nmVxeG2+Mx/s+Qcd6vS/mU
	 HuCw1pXmejfXczMZdiS8qPYqZSIWKbYE4DNO0gA2CfN/l4ZBGHgn5KB8gbNCiAkQTZnzE
	 NXff0hutqnM99bP0arOTSyBvx0ulOMdaW5RoWTdhEFB99imOUCbPjChqKSm8faSN38xBl
	 mVKRcBGHsnrZQGqKhd9KWILPn8gct1Ap72tIoY91VrDd8REK0OhrzZx4FtcL8fqeczQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fQwgmlMP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=blUppKun;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF5E606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF5E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fQwgmlMP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=blUppKun
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aAMm031057
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 09:29:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gSIDAMQV5nrTf5mPsqV3eApiEfL+NUHm2F/sktA98NY=; b=fQwgmlMPHEk2bKGn
	GGhEACyKMCnJqmcCH0u/dWRJAieKJraUxensDvwUN/sy+N28VS4A2nyiXJbzSW03
	0DpZ/W7AMxoUaRXQ+PNa9VbJevFERwxOFigXv+BNYoO4Y5g7028W6o7x6XRiQ0nd
	E+942T+rREDIxvNTGRrAAs9xbDZeCHtzLTeoA/CHw9w/niA1542N+u34SoOejCnC
	xQzG2HtGd2p0ata60/tfF2hvYF1D0Mkk0fSrhOq/Vyg+nyCw9lSgZpylLT+n48gc
	yZ/ydJWAqS/9P++M8c61AJ77UMMvrL1dPm5Uq0N0XV6LJs/e197H274jzh5G3Hc/
	vkL+VQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv2xaw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 09:29:58 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f398eed127so8384105ad.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 01:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808598; x=1797413398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gSIDAMQV5nrTf5mPsqV3eApiEfL+NUHm2F/sktA98NY=;
        b=blUppKunIfJovyMVw4OR9gevQkRp6wSso6rDYppwL4kJ/pkFvz95QDabu4RFrT66cP
         82xEnHkhFL5SzEbEXiZR4gcDaSgy/Wm2UNXf9MZHuSmdG+6OJqQTE/oai4kzY6DSZF7W
         DkZ9Qc/lcwy0Mua0F5/ffrVnILQTy20R6HTJN1FCS3NL0jafRYlYT31Q65Uiu8d6h4Yc
         H3JftJZ2B9QpkFKtCpuJ3TkHBiomvpBPjgmMWugAYTYQnFjn80gxCWrg4oF2hUkszBUw
         AX6DOX6I/uqEVZJSao0nt+jzrMknGnFigeM4oCmeMm+KRChUZKNoFn4BZ8od3Z/btvIC
         glKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808598; x=1797413398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gSIDAMQV5nrTf5mPsqV3eApiEfL+NUHm2F/sktA98NY=;
        b=erxf3Z/m0zT1+ir9erdYVbsJvnO58oIuMcqmBEKRbQTTRP2srV5Yppci00KaimW9RN
         /fovMOCw8WcNKYpgOCR/O+YsEd/G7hJybK61B8Bx6OVx/SisIe6sqwnPo/CzpEhn2kNd
         gr0w27kt8UzOSkQWqJOowrNGuZYl884jLgVimiPFI2qkx9u1kN0hSkZhC2N/zc3t7hgo
         NFpJOCFCK8ltPQKLaoO6zvN9nIi5UYTf9dwhs+UoXHBXYPKjQLMfgPTUdX3paqJpLy6R
         07bghKXf2VrRwSn00xJw06iTqt9oOyk4OfzhWsQz+MODUhgbQ7zu/vPqmTpLwyNq94Eu
         5RKA==
X-Forwarded-Encrypted: i=1; AL+hErHRaYrSPT/WIMiC1evHBHYYdVx9QHcIds0qDy8pJx2+TXAokA6JgwpFcdg+RrK9IpjCCZERJQbCgRpr@vger.kernel.org
X-Gm-Message-State: AB4q+uHk21A0Gr8o5dxTWrd0UBUU7jaV/kPNqcHU15/tixO4wc+Rsfrj
	lWHOftR6QNkCnWrYjFLHS9D7mPgZ3qeB6JiH0OCOWEDJvK/7JkHOar+/EJDIKakrrp84QtpZBzw
	k3StvB//5wotF3lw4tMtuIWQlAFmDh3TrcEMz8GNk2Wb1/9iiGH5acHd2zpnmLoxb
X-Gm-Gg: AZFdTZcCpmzu+NMUFeGW+nUByNAPIfawZLR5wJnO3U/6LtdIAKSunarUUI6VwrhtAfn
	ftjNFlbG7Fpy6YtMB7uweQ+RjKzT+ODM159J+oeEpmeA6eUYfcvd4w3s4dliKYSlVVLseRtCich
	GCqNHo1A3X8Zv77h2P+VJxj0+FaiyfD0zWSXulODOMOR1m3bmdquZ9ajuSGCUEdRPS4Ns3vWkuj
	EfDKnjqdljzPNeK7gtE3TBcdD13Mqb4iiMr2+tgLtP0FJ2e9eNeoS/y12BasJFmUfF1OpXceUJu
	I/QR6nJvPwqvxjo6xsM3LaKv6IvruNNlXqsuWZjy3tOUyfjTZ8N/vC7KPzFJ73TgC+teDSjKs+m
	0k6r0PWbyytVJJXtxhlTC/H/jHWkPHye3d+MUW4uGZDMs7xjJJWkYaomAUvshK0eajDgugvvKAo
	LZsZ0=
X-Received: by 2002:a17:903:1986:b0:2f1:950d:f7de with SMTP id d9443c01a7336-2f42c34f117mr24204255ad.3.1796808598239;
        Wed, 09 Dec 2026 01:29:58 -0800 (PST)
X-Received: by 2002:a17:903:1986:b0:2f1:950d:f7de with SMTP id d9443c01a7336-2f42c34f117mr24203985ad.3.1796808597763;
        Wed, 09 Dec 2026 01:29:57 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6d84sm12161715ad.58.2026.12.09.01.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:29:57 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:57:35 +0530
Subject: [PATCH v4 6/6] arm64: dts: qcom: hamoa: add thermal hw-bin support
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
Message-Id: <20261209-thermal_bin-v4-6-5edbbcddbca1@oss.qualcomm.com>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
In-Reply-To: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796808553; l=9277;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=f6efmIxf8DYbcQ7eUBZLr8x5shspsUmZ5PlUWEkmACA=;
 b=1hMinD+0bTL12mFYBIw3BUPWBDwcPTWyeNzPYxAOPRNj9Ou9ddUzPKFh9otfUsweGhA9a/WEu
 TM685O6d942AFTpRk5yAc6FtwyKyk7dPfOUuBv8BVmaM6G5tLloVrkY
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-GUID: L2bWqiqhrNNyKjYMWl2vYKllwws1BO3Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX5OO53Jqu0zbz
 MeX/4i14uLMhfvE4MSulbFQj5RTO7anviWiYjQOIRXQjij3AHjWK3dWUa/sHMoOYRn86EOYs0wB
 YIB2zUa/8GnUSRMC9AA96RAaKPfEscbGP0VEQpME83F/iC8LJ/F7KJVtpOzIejcLPqiWROAWj6E
 3dcErPBO27aKmnK8hZTYWD1P/FIOZK4nJxubmdR/4oTK3FwWAqScrjWmpHw/iF8cWgq5kI2Xe+O
 UagkNvkeNI0b1ey5CE1oMXhulyUEtO6Lzzjwhuv6i57es5Y+u3bfk2DmUuKOqysjzXRz5/DLsI3
 e0UOLp7M41leUtumvw5QYUvB0vgj39Z+LdZ/18vvZaApXKxmko0K7f2XcCIQtQtVfsyQy8y8FSM
 chQshu4sBDondPfa1TE8veLuVIYhljRa5uFb1KVB3it+q+PVNK0pK0RV4G/2+7yvhL+NHzIXn8a
 iOZwif3On0SLxUWuDdA==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b191f97 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=UVWJ4RdeRN2yxVP6ZJ4A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: L2bWqiqhrNNyKjYMWl2vYKllwws1BO3Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX1YUqOmbqbMcu
 /oD6RuHJIGxaT6wURuOJgcqrm0qUNAeI7DzK6WIit+T3QMbt/hXcHeDRh/QdXFNTL/rB8DcXSv2
 gChbwIeV5HT0+Ui/51guj+ekC7NeHfs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

hamoa-based SoCs expose their manufacturing bin in a single i-temp bit
of a qfprom fuse. Add the i-temp nvmem cell to the qfprom node
and wire the tsens controllers to it so the tsens driver can feed
the bin to the thermal core.

Use that bin for the GPU passive trip points so industrial-temp
parts keep the higher 105C threshold without a board-specific
override.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Co-developed-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 .../boot/dts/qcom/hamoa-advantech-som-db5830.dts   | 66 ----------------------
 arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts         | 66 ----------------------
 arch/arm64/boot/dts/qcom/hamoa-som-db5830.dts      | 66 ----------------------
 arch/arm64/boot/dts/qcom/hamoa.dtsi                | 42 +++++++++++---
 arch/arm64/boot/dts/qcom/purwa-iot-evk.dts         | 32 -----------
 5 files changed, 34 insertions(+), 238 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts b/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
index e2c2a162c999..ea29ccbcb0df 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
@@ -95,72 +95,6 @@ &pcie6a_port0 {
 	wake-gpios = <&tlmm 154 GPIO_ACTIVE_LOW>;
 };
 
-&thermal_zones {
-	gpuss-0-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-1-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-2-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-3-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-4-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-5-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-6-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-7-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-};
-
 &tlmm {
 	usb0_dp_hpd_default: usb0-dp-hpd-default-state {
 		pins = "gpio122";
diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
index 561d16b64213..7cb30861b5c0 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
@@ -1482,72 +1482,6 @@ &usb_mp_hsphy1 {
 	phys = <&eusb6_repeater>;
 };
 
-&thermal_zones {
-	gpuss-0-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-1-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-2-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-3-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-4-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-5-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-6-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-7-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-};
-
 &nsp0_alert0 {
 	temperature = <105000>;
 };
diff --git a/arch/arm64/boot/dts/qcom/hamoa-som-db5830.dts b/arch/arm64/boot/dts/qcom/hamoa-som-db5830.dts
index 1697e908fc39..9e018ee0e503 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-som-db5830.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-som-db5830.dts
@@ -46,72 +46,6 @@ &pcie6a_port0 {
 	wake-gpios = <&tlmm 154 GPIO_ACTIVE_LOW>;
 };
 
-&thermal_zones {
-	gpuss-0-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-1-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-2-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-3-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-4-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-5-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-6-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-7-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-};
-
 &uart21 {
 	compatible = "qcom,geni-debug-uart";
 
diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e839452..1d01f8edc701 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -2762,6 +2762,9 @@ tsens0: thermal-sensor@c271000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -2777,6 +2780,9 @@ tsens1: thermal-sensor@c272000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -2792,6 +2798,9 @@ tsens2: thermal-sensor@c273000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -2807,6 +2816,9 @@ tsens3: thermal-sensor@c274000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -9026,6 +9038,12 @@ gpu_speed_bin: gpu-speed-bin@119 {
 				reg = <0x119 0x2>;
 				bits = <7 8>;
 			};
+
+			i_temp: i-temp@180 {
+				reg = <0x180 0x4>;
+				/* bits = <offset width>: 1 bit at offset 0 */
+				bits = <0 1>;
+			};
 		};
 
 		pmu@24091000 {
@@ -9948,7 +9966,8 @@ map0 {
 
 			trips {
 				gpuss0_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -9975,7 +9994,8 @@ map0 {
 
 			trips {
 				gpuss1_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10002,7 +10022,8 @@ map0 {
 
 			trips {
 				gpuss2_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10029,7 +10050,8 @@ map0 {
 
 			trips {
 				gpuss3_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10056,7 +10078,8 @@ map0 {
 
 			trips {
 				gpuss4_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10083,7 +10106,8 @@ map0 {
 
 			trips {
 				gpuss5_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10110,7 +10134,8 @@ map0 {
 
 			trips {
 				gpuss6_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10137,7 +10162,8 @@ map0 {
 
 			trips {
 				gpuss7_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
diff --git a/arch/arm64/boot/dts/qcom/purwa-iot-evk.dts b/arch/arm64/boot/dts/qcom/purwa-iot-evk.dts
index 2465d35f1b17..8ca8187b36e0 100644
--- a/arch/arm64/boot/dts/qcom/purwa-iot-evk.dts
+++ b/arch/arm64/boot/dts/qcom/purwa-iot-evk.dts
@@ -1236,38 +1236,6 @@ right_tweeter: speaker@0,1 {
 	};
 };
 
-&thermal_gpuss_0 {
-	trips {
-		trip-point0 {
-			temperature = <105000>;
-		};
-	};
-};
-
-&thermal_gpuss_1 {
-	trips {
-		trip-point0 {
-			temperature = <105000>;
-		};
-	};
-};
-
-&thermal_gpuss_2 {
-	trips {
-		trip-point0 {
-			temperature = <105000>;
-		};
-	};
-};
-
-&thermal_gpuss_3 {
-	trips {
-		trip-point0 {
-			temperature = <105000>;
-		};
-	};
-};
-
 &tlmm {
 	eusb3_reset_n: eusb3-reset-n-state {
 		pins = "gpio6";

-- 
2.34.1

