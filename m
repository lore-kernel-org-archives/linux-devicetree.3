Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725474;
	b=QXdo0s6bl7O12/D2f3n3cSppI1foxJ2ghdWJgn2m2QBEZ93ElWRjQQirdJmSkWnsdqtt
	 P9OV+W7pTyIMJjDCFHdolVg7T/ihVyE/Kfowh6nJ3kMH87qVVoq6wZwoPwB6vMtRJHuIk
	 QCEHMK44C94NktrOZk22kbJjz/9aegMMfX+JVVJUvC1aQZs7CurOQu1haEr6AGTROuGFC
	 pvHisYOHmHJyPnJ/EZw275c1uKK4MssML15EcNwQaWptDd8XoI8XyHyN3Y6jbBQ6s+vU1
	 csyaCHX585knJalmKmi4Pg3pjg8J+k/7uSJicEGVp1wqpvcNyoNaW6pHPH3gGWUPgyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D2dxhEzbzU+tDHdI34IMNRn1aGoJxQtThd9nXJhmP/w=;
	b=3gGzN25X7hTUr7jZhJf8BQS6gX3QKLmZNz5M9Z8LSVhCeNiYf/GkkiBD090Pcn16q7v/
	 tgLEankv+Y/3Kmk/usHQRh/LjP0W1y3nyqJ/n+VPKxgPMlWqXTS/NAOEyjeWsx79D4KPY
	 JuiMQd8lPbyJG+MNRePFg/s3jnP3CnQ6Db8FoyxfiZyRSGUf8bo6hNHFdNmhKfgZ1yLT+
	 dHjbF2edUSmf5KZHyU8NcYPzkgWRYCD1EvE9zy1k0znVcpkK8/GqNynpoCAlZL+3mwInP
	 P32U7X/MfqOFinUxvm+t8OqBLDckQiP7bxxPhPN0L36SzZ83YfmLhxjcPdaunP8J5dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AwM63NhQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FI97cExW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328A4606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 328A4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AwM63NhQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FI97cExW
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G57k226238
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:24:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D2dxhEzbzU+tDHdI34IMNRn1aGoJxQtThd9nXJhmP/w=; b=AwM63NhQ2QVk1v/y
	ctxQ+GMXOT0NWi+o9UF0uCEsWl6yhU1gW0suiBG17Ns137yI3nwgCbpDvSht2//U
	/2hMjCyzWvnC0adZtUJBr0hG5yon/ObcbqLjebd3CuavD+Z0mKPysqJhw0Pf/X9S
	JLQk72vihMgMFZwHQRjUeMm3C6U2hruny7WYAEZJ3WZ8OdGZu0wzYE5DAp2cmKrT
	pd3jNnmfzXFhkF7jD72+L32m1lEZDOgtmRabjqiUuEdWeMbOc0jWZd8qAp+gCrue
	Kojh3VJ+vF1xQz9nQfceaqSnQgAMKheGcqOO+9XblUD4yXB/vQUYAw1AbL6FbECa
	e3rUZQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygex3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:24:33 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e66b88b31so16786041cf.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725472; x=1797330272; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D2dxhEzbzU+tDHdI34IMNRn1aGoJxQtThd9nXJhmP/w=;
        b=FI97cExWJ8lROeHR8opl8opK9tgd2dJ+smDru+JeWw+Y9QnzzH3Wrkt7xbca5fncP+
         qxtyVGQBt7mKPYBy3mrOvXGVMEwSwrSbggNlHSiQ4cj2DiqJsjrDIdqmzfWXGYX78Xh/
         tIFip0jTNmYGAasLXLhA34Fs/P7LXIilR+EI9rU6fRcPIH+rKS2064GYZ+knYb/DJ/BE
         F9A0fcL4NSO376+fYSnK3TlzyCQ0tYSFMiLlillGpdVbm/aUIoyIFpqBVTsE57Wy6uYk
         vg3V8lJCJqhCxuS036yjEFj5z00HK33jtWAuYkCME03u6/YsbwLV1KAxdji+073tjtYS
         7fVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725472; x=1797330272;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2dxhEzbzU+tDHdI34IMNRn1aGoJxQtThd9nXJhmP/w=;
        b=kOizvm3sxkpUFalTKI6ZIcLXvq0t2FkzdDdmbpEXLq8L4nYKAEHjPWItVu5uDUsqNS
         /Uwlj1aNIEtcrxGFi32IvtxJyW9Zdki5DMqBZUk+tlbVmOlEp5QosJIe47DMAyhoqSaZ
         PUxzHdtBY89gHkjQTPw0Q/xRxW92yK7fYLO5mEnRqWyxofgtNeXH6tBYyFDm02t0zAwl
         svrKfeVTxc6ARsVHV0oF3GaDJxxd7CwhNSSIa+P+URgn4PX42d81iGZ7KBzLmicNxSaG
         Hiuf8OJ7hRmRc6Pd+lKauf6Hs4MSV/5JC+Byj9L4q2uLoh/w3iugGcNuPCHJFxUh+pFS
         X7FQ==
X-Forwarded-Encrypted: i=1; AL+hErEZgZb599RXtwYPSraGzDtDki5TnpakfCn9pA9xJ7bXtyqbrs3x9aDTFmaMLgqajIeLNBTtUz7af31V@vger.kernel.org
X-Gm-Message-State: APuU4Z9y8VMv2/KKLuTXzQrkG/bbIbtauzKM7lWLmxsgqA5BNW+yp9lI
	+J7oCBHz4wx4G9Z1dkRyqxiwKtwIxVCxP0epiKyQO8a/nBRpr+8fIlK3m9SpWY3PVHgFHiyUhmz
	xlYT2qdKwzr+/CusbH7Kg2ODHCcuXxOS2g40jXPTZKKAopqBszSYg7e3a8Cq7oUyb
X-Gm-Gg: AZFdTZf+64LClnOACne60+CJGzyrEsysqP43Q5nu+wMZUTTkMqJZRkdEmhNpjRVCGVl
	cnwGh69dfMAyIxpvSS/hB+sEH1lPLDsUEQ7rAWpW8N7HEGrdTxtIOEMAkNqlNvIEIU0CbVqqIM6
	9GzlskQGhm+poxd4zoZKSCQyLTKsSa5/xsGpl/mjwGooGQOcObqnf9PkE8cdMu5ShLsVafQBG9r
	MGRmPsufWE4tWfbPUlAXMiSC7AutYQTvrBb2GOV493K49PxemDyMUSZC7LPUfT3OL9SniPTRJEk
	J8KTT/KQqSq4zOcm50uPuDyUBb2ayUFd/m4n5/ZJIKL4TI9etC6ObMkSt5AV8778qUVuEYOeLie
	Bl6pKpS+JwBd2UkfdmNwcDC1s5sNxOirn1uxA/oCF0SQHgdsQbSqBmLwQ7pGUXwCVlX+YvSMfgF
	FvXWzB2R46sQZ50n2KfU6MfS01KaMxGwTEnCK3uTbKEQ==
X-Received: by 2002:a05:622a:4208:b0:535:70b4:3f83 with SMTP id d75a77b69052e-55e38d82d42mr185228391cf.73.1796725472289;
        Tue, 08 Dec 2026 02:24:32 -0800 (PST)
X-Received: by 2002:a05:622a:4208:b0:535:70b4:3f83 with SMTP id d75a77b69052e-55e38d82d42mr185228321cf.73.1796725471919;
        Tue, 08 Dec 2026 02:24:31 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:31 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:53 +0800
Subject: [PATCH v4 03/10] arm64: dts: qcom: x1e80100: Add camera MCLK
 pinctrl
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
Message-Id: <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=1649;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=O9hYJcoXxRWSNXG9ozqMhO5JvPaOhKd/bxrEW3u2X4M=;
 b=Zx3IelzLARCO2lYKSX2TWzdi3Ac93Qicrqjii8Qlqoi8yYb3AG1yHIHg4RrJ4GjSWC5oKISDN
 6+J7y1a1v4hActO4pozEFeK7IE6PFecM0GicapIJIiJBPAqjAhQzg2p
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXwKpbMslr6e00
 mvMzU1t5ojB+gyJsjEAZH8lInnHHfynPKcVSR+Y16gyv2NtDhsChQ8lLybJ+8zes2MdsbWpLXKF
 HbSK4aK/uDPHSZbhG4yHOICwWbhZqTJGvgZ8c3sGpwGAhYXSyO0oRiiIjugXMjOM1G3jaNfXGTP
 eOu0vHqUXGoHqkUpY/ioK1NPky1g8jACe3nUJ4jTxD6S6OiYm9Rtl15wlk7VT72rP8y78Zb7xAb
 ZoHhNPnwSemVxF4sG8iqgM93AXnjBVxod7dcPl9uirOkam9I28JiNFH1n//ut8uniMk0fJf8yBW
 H4SNHmShdvZHrkCNPjx1brYxtcgAkirZxRssps+J69Dk3s41iRJXrRpswnnC+ICPVPOztxcyKnc
 rReMvglOW/HBOIrNPR2ta2lPz/2Aezdtn46Pv6m1ytAtmmsa4wue/CQ4uN3aCZVbECuqOGf20K9
 d56aX3Mhz7htMJ0vVHA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXxdgl9Jn70/yj
 fDpBWFP+jwIz0BUh7LGnH2vL3p+B6naPBxyLw1w7rchj/kN44AYhDVibATPvgdkuEvmYJ8X1EHi
 N7cdBisU2GBC6sQhngQy4PYWn7RUYg0=
X-Proofpoint-GUID: 9JRHtX5gzAHA22vee4QNvamWCxtBNlMH
X-Proofpoint-ORIG-GUID: 9JRHtX5gzAHA22vee4QNvamWCxtBNlMH
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17dae1 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=CJxunnG-4Gw_g_nGjhgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

Add TLMM pinctrl states for the camera master clock GPIOs so camera
sensor nodes can select the proper MCLK pin functions.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index d941c1086c47b209dd87da1c16a61f0e676c2ea6..b8028318a7479df4fbe4f797cced9f7a63fd8d89 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -6790,6 +6790,41 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 239>;
 			wakeup-parent = <&pdc>;
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio96";
+				function = "cam_mclk";
+				drive-strength = <16>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio97";
+				function = "cam_mclk";
+				drive-strength = <16>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio98";
+				function = "cam_mclk";
+				drive-strength = <16>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio99";
+				function = "cam_mclk";
+				drive-strength = <16>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio100";
+				function = "cam_aon";
+				drive-strength = <16>;
+				bias-disable;
+			};
+
 			cci0_default: cci0-default-state {
 				cci0_i2c0_default: cci0-i2c0-default-pins {
 					/* cci_i2c_sda0, cci_i2c_scl0 */

-- 
2.34.1

