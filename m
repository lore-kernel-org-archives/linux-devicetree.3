Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655134;
	b=1xfb9E6LEB/OSibCt9xfoYFrYWNb1xA2E18oQJcFKr+Tk5xq5HH1JOyRoRbITz33pXqB
	 e0xseJHTkXpmqfCVeGQvHD7AfaokyzNkz8Ki+WkW+qlUwgfV2/L+va+dOOjC977QuLdNK
	 wMsiT5Ara5fWGe0PI5RqdyWtJstRbxmdaw6pwYgM+tSrRiQ1PYsqiO2BcoZ8ToZoawxkE
	 WqZ7vQP3+KbZih5JRv8fs3zFGPJMCP/bJHFUfYzgWdMts9oxSis0b8muehcPYdr1n6uAh
	 KGDluduR3PF+G7Pp4Il1ALKViW/vs1iLT8zS5U/4POi2nH0O0Nk7GxRga1xOg70SzYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kK1elQNZHZRI48Ll51hI9UoTz5o5+u+eUWn27aEaXgU=;
	b=OlbiEOoscqkzwiq9gVxWBHjl6d9qLiVcyO+gFR+uADCFLCw2Dr3xSeolBx+OuZMvqlj5
	 tg5jg+XCG83z158bwqPKrectCEsKjoGyrshmqLGFsu2PRG/X8YMQHZyEz4xAieTT/KKX2
	 wRRd40fkPiHAhjMWLrEONh9YMwP8CmbVJqOWCEHANo/ASU1COoAowPh71GzM73aVbpbA4
	 I0fSRWfiO3O6+3QXj3Oi4cuhVxv+fd+ALR4bY9XwDMdMU4bQQ+PQbaZGe+29ngf4VFnhe
	 9oMNVYQetdPI7sKag8fTM5kVfWk21WAgxD4izgyTmgP/qVpYhhZq0Kx3zRzNdlaJ0rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cwXT3JOT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SqPCBUWW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B970606A33C
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B970606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cwXT3JOT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SqPCBUWW
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2l8fC443670
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kK1elQNZHZRI48Ll51hI9UoTz5o5+u+eUWn27aEaXgU=; b=cwXT3JOTJcsxX/of
	P4O74y9eb4rLYk9UAQ+uG/kiNlsy4yeczEt8mPGbAMPdNoI5pGa7EsMGArz+ajMw
	UOAR2u3dVZIHe4b5oq+1Nm2pLD96JqkdkwDtbEXdvB/b+mTuryJxzxotIijNB0d5
	WYads8yPs4BjhwYvgdc0iW1ktoA5zdjZkaS0BIuh22EfcpnyVSa9EGKhVjZt6nse
	Q3BWwUj+AD6CCNoSyRAHzZA8aCQPvT+uC2lZY9dILbVAarUSESY2stsllyUsRygg
	FXYMpclmOY/VUVn7VfTpPqqZ45mOatB7qnamYrbdeMjVesPnPCrYWIrmPQuGxE8a
	7+pT1Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hr80n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:52 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3034016eec.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655132; x=1798259932; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kK1elQNZHZRI48Ll51hI9UoTz5o5+u+eUWn27aEaXgU=;
        b=SqPCBUWW3TmrrHHreRSW84+RU3mqrP4vzktQtxQkuxGEEKIJE2H1iIgJMsqHTvqG70
         irXSxr81JXV2mYxNMDugVjwBX1HkR15TB3bF/XfhBE9TQOoxkSyMTdtzlkDMQYK5lQWQ
         MJrLarYYrFi9gN0tjNXu+68sRFJNiwaSv5sejhXLkcvNgLUUJafWWE80bYsu2QtNx20x
         rFLmYGrNQCHA0fS82Rpe3pjDhabW2smzTrtYQDlI7CYBfn3waCBN3M+fs9draEJlv1rb
         7v4lo2fMu8hkOtyIHAgAM8LBYGU6tei6XdHBdSOzpUgT1Du0/Piy3ENkFAT/Zf7j+LSa
         JyPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655132; x=1798259932;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kK1elQNZHZRI48Ll51hI9UoTz5o5+u+eUWn27aEaXgU=;
        b=kJYWRZMWG1g5n3qZVDYwo3vKtUIUfz814vJEI+DvBFShiazcMIUTy201F7T5obzIy1
         kevS6bEE3fjLsgixBU4V2AUN53h+RcQ+OppmvOXWxkIJ5iAYLReDmFqnwCgosW1g8z5Y
         wbxSXy09XbvN+w2kzpplDq37KZCbV2vKkjZvmd6noYBLhzafIwVx57KarIqU+hGBss+f
         TGSRm8edWMi+F/TAUggdHVVEm8LTIgmzrNS5r8QvZ28x+75q0rWO9jzxswBM1qnNBkE1
         jkLjPTc37jjXFDD9YoFXBDvM/Wimcu+p28w88TrYLO6knCWeGo4oI69q8T+zgSLw9LcS
         ikAw==
X-Forwarded-Encrypted: i=1; AL+hErF72yegWB2NMPDDatQ3P/KLVUuqN8nSoaBGLthrfVPMKASPyDJvQxUYhnNm31Nvge7do2hzl2zMbAc8@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ4dY2wp4qUxFdElNFx7NN79qIWHf5zwh5/VpCvrwKc3H2x0iz
	BQBWUQjieZtTj2ymkGBiNOUYR0ezw5niJIcy4iQsT1APp/CmQQJdMO0GI0KvaVH1Ahk0eu0Yxoh
	CPIypjCCbd/56LxLaCfvhsWRZfkmIRpdsDZuaUMjLXX/4GGOugX3hqCbPpEabtWm4
X-Gm-Gg: AZFdTZcyAT8qMeFOBtEDF5/MBIi3sN2G5zNByVSOxdrHAipGd+G0QiDWPF6+Ldrc4sq
	8tzl+p1s41sOvWqwNOG6IxBMuvi4DIIGlfbn7nBRioXK2kWXRutfCXZzWIyAiu5Sy1yDLgEgQXr
	SHimWfbJ8Ipdc8fnpCCvJXGFprhIRdlRFqI9qUIv4d5NGWMpBdhCg4i4whNEBVWoNa+g91BlnPf
	8qcsXGz21MVNG9rPec0LG0VKsJylglfOzlESIVdNN8uVHdtKLnja3VQZBtPbJ7ZfoUabpwLgMVI
	RIZJnl+YXcRLU0Au555GdF0tzNXoV6Uibt9vJ+r9GqI5A+3gFNObzdzFvDCfyeloOMj1lJr4Jw5
	fV4PEGsKEKQDzdzIBIPHCCUaa2ULiY3im+dwLdDbRDC84GD7mgIk9j0YeLaoVSrADPEAyQO2Y1b
	D6whU914P21skkWt7IRAdGw8ioQLkx+GQheI5DE9rL+JgjrRVO1mJ1shubhxKNbmeSlCjoTFxFI
	IsCgNmLQieANi5v
X-Received: by 2002:a05:7301:2f8a:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38a9a024e3amr1064965eec.2.1797655131607;
        Fri, 18 Dec 2026 20:38:51 -0800 (PST)
X-Received: by 2002:a05:7301:2f8a:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38a9a024e3amr1064922eec.2.1797655130859;
        Fri, 18 Dec 2026 20:38:50 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:50 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:15 +0530
Subject: [PATCH v10 05/12] arm64: dts: qcom: ipq5210: Add support for WPS
 button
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
Message-Id: <20261219-08-dts-v10-5-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: NWrFj-L5713r6x6e0KnNI83xH_b2tx1V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX2tmsxxPOv8V1
 teofJzBSmfZgvoqJni6j57ummlo9hA6bv/+GiU84neIPiqrttNXd8/J3EOg6OW6oUXWihScaKq1
 9Q9N9oMI6qOcobqUn4ETBeyRg3Qux0o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX5DLF7Iar7d/L
 Wv6TJW83I9uRWnArK94ikVLNCp3/wW+4RM5/QbcEeS6WIOgWTAzjvKLzypswVPvimUrCUsOZRUK
 dN3haNV3/Gj4kh7m/4owTC5oVwgTw9u0TE/CxYbnk/WXLvg/53L0GIX+SbonNgVBfyiYCC8n+Ur
 OhNdcYsSAMSg/Iaqn0ch2e9uuyupfDbInl8BLWk9y/tVbJFWy7L7/Xp9g37aJ1XrgvG9nrhUK/6
 KYEAUsUxxCOFn6/cTup2JAIdy2usBMrTCahbgyhFZKG+mFbU1qzDgGSh636oP8dWkv9HujZXJc+
 LO/brGAbKvM3Jsg9um8jyPU9RrkLrKcEMuLciEC63ZHzB35znkdUqmd6Df22V1F5Y18yDk37cmw
 OI1hwmAxsrJ/3YzQX7EOjL+4w1Tqx2Qvs8o8bJRpczzwmIGEPaYpvSPkMDH4iubB10yZSHxa/vT
 bVvZsIisy7YguQBusjA==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b260a5c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=nVy4eOtUigsjo0hPaBgA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: NWrFj-L5713r6x6e0KnNI83xH_b2tx1V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Add GPIO related nodes to enable WPS (Wi-Fi Protected Setup) in IPQ5210
based RDPs.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
index c7db3ad5016e..72db2886b3fa 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
@@ -6,6 +6,7 @@
 /dts-v1/;
 
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
 #include "ipq5210.dtsi"
 
 / {
@@ -17,6 +18,19 @@ chosen {
 		stdout-path = "serial0";
 	};
 
+	gpio-keys {
+		compatible = "gpio-keys";
+		pinctrl-0 = <&gpio_keys_default>;
+		pinctrl-names = "default";
+
+		button-wps {
+			label = "WPS";
+			linux,code = <KEY_WPS_BUTTON>;
+			gpios = <&tlmm 25 GPIO_ACTIVE_LOW>;
+			debounce-interval = <60>;
+		};
+	};
+
 	vreg_misc_0p925: regulator-usb-0p925 {
 		compatible = "regulator-fixed";
 
@@ -138,6 +152,13 @@ &ssphy_0 {
 };
 
 &tlmm {
+	gpio_keys_default: gpio-keys-default-state {
+		pins = "gpio25";
+		function = "gpio";
+		drive-strength = <6>;
+		bias-pull-up;
+	};
+
 	pcie1_default_state: pcie1-default-state {
 		pins = "gpio29";
 		function = "gpio";

-- 
2.34.1

