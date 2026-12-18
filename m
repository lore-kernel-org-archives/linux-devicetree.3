Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576062;
	b=q80/fdNFye9MpHZARVsl2y/xFaPIr0usDJa8addrjDuMFXs4l96/tR6XPBV+fF8cuMVN
	 q8LXdfc6In4RYISbzRLNOtKQpRW8TmKw1YL8jHXd55E95iGaWHPIh98GjFAqOiiWRFI0B
	 9DzvUmE77XDGTxMDO86jP/qmvphftnN4ODtUfJ1PWi1bAV5VLQRluGoC7R4LZ6lW2+R5m
	 0Lsf0vtWkMoLNnkNiJvdrC2ZuB16UB8QXel2QTkdOIdPhhayw7RHJnP2QQr2RGLo06HMQ
	 hWXa9dGRL1ehwb0Q9sJ1Ci5IbuohiaUpFwY0+zJILd9010QTQJup85S3lByx6Aq4A6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=;
	b=Ip0RdEb6AYbGcguC6xjyyZY8NTxNAj6BtDnFDo5lLjnkpVKDnZORezP3iFAnljoQ8ZpX
	 ITOY0XlcQAwnY6porWQ4+/ITbLutZK6bSGd9Bop4m9EY0oHQhu4QWgWyCgqJJq/EX3PSF
	 /UHFoXRArkI9ilASaFg3lYrrXai8FX3bdiLaHSI+USQh64icYryFA0vSgY1UBYuNG3KCx
	 5xqJ+sul+bCGEMe44OoYOgn1YJHDCBsqAgORfGmyStaem6uL1VBRh7mkn6bi5RAcLXi7s
	 Q9YcbSLEh009B2jGDpUBj/xyk7WjfNB4MTcUMnh3JD2buygR3zMgGvVU59Zp7FvsEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTNumcX8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXptzZzB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD82606A333
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD82606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTNumcX8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXptzZzB
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6JTE42698075
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:41:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=; b=jTNumcX8VpyQmTUt
	18GI0SKP1gMTBHt8LTImJdy1MBjkLD5d7RnHKHt6wfDhNih/AMiMYnwyICK2oj6S
	e+dFEX8rDMx69KEbSaF1k6/7yhDnZ+t4/SJ0l1YIOvo82hhI8sbH6Z9Sg8puH3s0
	sJk4iW1qkXalsh+f0OFyQBO/PWGLjvFkrlqV4gC+tAzA77gIlY92RV1aCo5xQjTW
	ZO2jAXRHoKa8m+g04KIUe6woDiIyk48oWp8SF7eNQ6/b0g8eP9oeSpEUKv9cY4xv
	fME8zMrZHbeqWQnnLTtCNGV/VXtdXUiSqxEITxVAi7U5+odQdUqvBIrinGC8OhMy
	0tELlg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb82cy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:41:01 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e119cacab1so1161810b3a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576060; x=1798180860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=;
        b=PXptzZzBTgj9nQrCtzUDuEVCuPIj15V4i0kwiwC2rKa6HpYaUyw/IMG2srZ4fKuTM6
         s9lJyAIaS6XlrSKGdmyAgn1iW1TAOU/mfCpSaRukCRhP324csLhLBp4cfitzVN050HiL
         bJ8T3qpoWGB2ykPnWhv+ewKvy7F7n2WIbTUEInpBkyJVhy/uYQL4dzrSqjOZndmMU6c+
         peN/keZCfebWUyNCfKb5EhE70bYnFo9e44rZDXOrW9kNh5l9NOL1YmWteSk4Qny4uF0J
         Xr7JDNCrNDKOVCepxe0RgcBCZUhuxeKbqvGM5PzA/3qUPZFNfk4H16GISMuqFI1D5ciF
         ytJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576060; x=1798180860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=;
        b=K5GB6F8NbziXOautRR8BPGLmev6/K0WnhTksm1kNXeHd/+qknhB9Io1F3yOzaKQGuv
         mxrWvG5RNzjckyeqCrfnWkQvM/uMKxOueSIn6ta6m90uiqQrgOIrRaFMYr+e4UxbbXJy
         Y0edn0pHiaXnvJO8mjeDIMXZwvZ5mZrjulNl93/4oR2MkhGSZ6t5dXLER+fr3BLOO4Fr
         j6ur84psUzvxBQbAJESF3yC0eg0oucB7OXAmIFGy91mhe/kqkBm/gqooiAesX+LBaMz0
         XzuVQrRsjEsrpc1a1qUxAeAF40NlElX+wCDgXYTNZaL1gt6t/lpuzPi1JRoe7vh/fmCQ
         CNXg==
X-Forwarded-Encrypted: i=1; AL+hErH/PnxvXpxEwx5ojg1gogaP/0iaLIaZB4DCb0K/TYAABCOrVDCQd4nNN3zj3YVo2xgcU/OmqnQL7OZN@vger.kernel.org
X-Gm-Message-State: AB4q+uGh1aUCt07ky8KWs2Urq+MQRCwjXPG8r+88M6eA0408BCoio+v9
	TSaN9ZDepnhLPaGVQPQhmDDU3N7eVPwaiZOvUQ5S5hFIXrk/OUgcH/0CkKPZFDixOWrCokMPIoh
	3PmbxU7r7F9m8M+ehE4h4aYhOd6Nv9l9yJqeSKWh3RYlwRC++rJnx678Xb8/BmF5c
X-Gm-Gg: AZFdTZdwAuWlCvY/HGpIkZwVIFydQhM+YyYo0TJNHD/7AkYAcv4uFz53nmhaoWhDo41
	dauia6d6Y3eMfA0iNcLq88pogiMM6tDXdZsOi5yTtISvrwcKHh6iY6a3GZZ/nEYXix/W4oiey9Q
	0qUI3oYOgdLd0OO5jK+6DPCzjPF8EJrGsyl8eYL8kovcpTZHG96xkFNbfMWWC6jF3/8+9YO679P
	KSlMO+D0Zen/qNXED22SB9wLNaGmlRF2IFiiN0CPsCBpyVUIhQr9iV64U63jaTffklH+suPRBF0
	3qA/ITNptCdt0oaFZv64gnabvNlBfeC1L14/oi/yJp4BWGFkqMs8INw8+1IgxlFtADgnVvoaQXk
	PAeUku85P/bszlBJ3LppuEKRQvU6tzMVl2k57cCiT8rGqhpUNJvNVotK0W6UXRrma5cPwbYx4lI
	KvXapRXJFZ/fTM8y0=
X-Received: by 2002:a05:6a00:448d:b0:8ef:10cf:da85 with SMTP id d2e1a72fcca58-8f210f10bccmr3312847b3a.58.1797576060306;
        Thu, 17 Dec 2026 22:41:00 -0800 (PST)
X-Received: by 2002:a05:6a00:448d:b0:8ef:10cf:da85 with SMTP id d2e1a72fcca58-8f210f10bccmr3312834b3a.58.1797576059785;
        Thu, 17 Dec 2026 22:40:59 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm9779152b3a.34.2026.12.17.22.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:40:59 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:10:31 +0530
Subject: [PATCH 1/2] arm64: dts: qcom: monaco-arduino-monza: Add camera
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
Message-Id: <20261218-monza_sensor-v1-1-b2bc4891c1fc@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797576047; l=1496;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=/EYCccsJEw4D6H9LNK0if3lO/i+GZiw0za8DN/eXfQU=;
 b=hLVDf07EYQjGgDOFqHaoFq4Ww7YwoFY2vXVykYAlzpaTpbZhDlU4CRmL7Mdj2iy9GXLYuJjq5
 gc/VfJSv9mhAxkvVPLy3eCZAyDm+LTrfJ4aSvLooDTAOw5YIHkryAQZ
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: InwN8t2PPsmpymhVud4ebHnNbdG6Q_b8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX1cUZEyMobLbD
 GGwUAY4V13kVoAqTzEOV3MKlS3RijF4zAJNZdHb641b/ffUJH7JB/jGNMZ+1cj620t+0s2fkM0P
 IA1ovRFnWwLjHWrFfF/e7VSjBrCRxBA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfXw6iM9FknIewk
 +sWAsR4Gztgv50qaMmEQI1PRSJzpzbHmIYHn0QHHl3m2ILVgVDtwQoRpEJV3TFd3tZpg4eFGMRr
 A1zAbk92FtBx/bZnx5NTFUp5wp5k4jTWZQKtqbszzG7O7YOfZH0bAm+c2pUpqrfmfQS7tkJ73oL
 O2xv85RgAnTY1d40woiPgexoUVIa7cQwGQVyBUuFSt3vjJvA+8FAGt8LURnPW21kfrqwAFlDup4
 jsrKpaq8jJUD5DXup0UqnsaTLLPCIoxfP1yHzHvhyK40Qyc5ojERa2Uul/ODwDmaAeeLEYje9t4
 1/m/27VArOnhyBJKptvNdOre6pZmwfAIHPt6+M+76pKl06lY/kK0j0P0wIv1fZaXFF/U9P7Wyig
 mqAkAeZzpC0cRpa+MU5cfFXG4b3fXcuomN9W4OfvCIdFY+saoW+xkrSNdqk2d1ZKlJVDvlEV8wi
 ZWUUvZr5rrk7tt1X+ng==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b24d57d cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=eIGfae2yBcxxGB5RXN8A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: InwN8t2PPsmpymhVud4ebHnNbdG6Q_b8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180026

Monaco Arduino Monza exposes three flat camera connectors, each with a
dedicated camera reset line.

Add pinctrl states for the three camera reset GPIOs so camera sensor
overlays can reference the board-level reset pins.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 51e536b6839fced4c0281b2d90e751f21e56e0dc..4315cb8f9eceec980263d867904e7b559f09127f 100644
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

