Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725479;
	b=yxngbXxy0nYjsYxhsgQDvXKpmqySfqaFpblUvwxLqK9aII59b2oWhlY96SDzWsKLm2hi
	 GeuCMabCsxNniAPFsmJa5IVrhzMKkgtSSEzb3UI9tIR30IyeRu0oHxfAV/0pBJF/OKXrd
	 VxOmCxOSOLKGUOV15/7qr1N6OTLZ1fsfi0ZnomWtTjSTXvH8DDdzrEYdrhNWcRtHG3VCg
	 +L22ne/u3Rgn0Be3Ay8CHe5snDaKq3NJlMfU9fOto+PcroACULdzF0wB6kqQA6U8cTwGT
	 F012f/FOo+jdKeuqb1tangoXwAN1uQZdjMHE+C4S2RAYWIOlxnzPIxvDBBvKZDg3+gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BZsrPty8giT7/0Gb8tbWOOhkc4CiXvAVBAX9sPU/7xU=;
	b=5lUKkceiP4ezH/U9IxMmVzMYLVFMyB+4jWyglw0K2tdORWs4tpystb52cfL6mz+EWESa
	 I4wXDiQkin2TpMw5V0Qb3MS4GXfm/Ed9c57bhPH/mMSQEPi8CZlwNrF1QaqzcQvUgEcR0
	 9aATPDEDUk8nV81NNZXwq7P5Y/e4qzvH9X6CtGq4Z08EYFOz0KoRcniW5LOnE4I2Gx2be
	 qkYl6RSDyS5rpB0UEnehjTMvOPrffgNk+RF3xrfEUJJ/EqU16Pj+DjpKLgl0p0g8TqKUz
	 ICClq22lmxGZux/ATNyBS878pAdLeF5FPIv/276cEsEWMoM7bdqxdYA2nBRy3B6vgSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H6a6nnS+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bg08FuAs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F42606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F42606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H6a6nnS+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bg08FuAs
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OEae1432282
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:24:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BZsrPty8giT7/0Gb8tbWOOhkc4CiXvAVBAX9sPU/7xU=; b=H6a6nnS+n+nLftD3
	zVyjaQT5CEpEyYE/7QYTr7O45DXQ1QbRHh1S/Qq6TFJj2kObNiemyxCGe4hBtYg2
	S0t0MqE9K3vWiBZq2qXTztxIcISlXoJTXO8S1Pf5xyq7eJK/dvfhKlju6CScfy6m
	eXtEXYnDUxJAcgaWiNy44vZTFlmCPO174HpPzuXzdGy3OiGFxJa53W90BxYR5Utm
	gYbVzYiHaHA8YJAeC1tWbl947n029CBtI3xABEZItlkgWzSeYSZWVApW7Dfx0VIu
	clvX6ZUr2J+XHWqDo4MKGghgQeRLYk1naVrKrQAasBh27ObuzGkmhsHYIzFgGVpA
	/GIzMQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8ne2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:24:37 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92179251e32so80691596d6.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725477; x=1797330277; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BZsrPty8giT7/0Gb8tbWOOhkc4CiXvAVBAX9sPU/7xU=;
        b=bg08FuAsPxKwVkmp1hP+FUZ0BrkPz4pIARC5xbvO8EyoUpL4L3r9zwBUcFhWxGAP8O
         b/etTjLdpqlGoRxMrdqYYTfSRrLwjdiFHi9fphXYt807m0P7/kmfWNJnsS4wiw3cria+
         3s6vRMWzNjSScrGwJeo9F1O8MGYb8JEzCLij3cd/X5X1uaMkcMQm4NcT9QwuOoOre+9c
         30b9s+D6RZgLEL+/TbvSGQozGdURocZylvJ634HmWix6KXbzKh17uEebloIldeDhgKC3
         zSxRk3oFemTGHHi9CTdXJu/vJmlGjG3tc8uudXB0Y73i4/56xDZ+ez+VJR64f7fB4bMc
         lUTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725477; x=1797330277;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BZsrPty8giT7/0Gb8tbWOOhkc4CiXvAVBAX9sPU/7xU=;
        b=CkvKSC2pMv9G6hFBSBhyEutX3geTL7ZbtICFyowZrBlslbccHZhlNfPZAjAQG0sZ9o
         m/O9sVjN3+7ip7M393TMwNwwY9bVO30aW9thmLt3Vhr/KmKLF1PkFA8i1EfRiU5zmV4G
         H2ZQMZCMMhwbL/6KEyoZ1gxkwIvVYINpdrQ04UTp67D9R1e17NeJCaw7tRghQex+AJ1G
         SY7iQ61DqSFL5fkWjjqlnBHVwfT4ajUl4rcR5L3IRjY39HyU6Rw/kiqYUvpx6rsne6s5
         A127dkmpzukc9Fll+bVKGM4WBCEO9fuK07RpPm0VgZdagHT7MMsnYwdFngPpIr8xCZWL
         hV2w==
X-Forwarded-Encrypted: i=1; AL+hErEtljYEc5svPP39OD63UGWUFagGaEWm5XqdbMPNrTCAwI22pJMlnnXoFNxPPa3xhnaDY9XFizAGRx2r@vger.kernel.org
X-Gm-Message-State: AB4q+uFOnaUFGfwFnVIXKNjx9+OCMoVX7D0nJWRYdENXYG8aQhkFvpga
	SRUnwDtwpnIOYmMKsNsOarlojCH4RqOIHl1p0qIF0+b0Ky20o14rdyWOvLZpWw8BoqWuXFlgio+
	PDPdh1SAP+2PVsmKVRLzqi1iBVJvNs0IZqAXcDWg/eHAyJhH2/mQaxLlf1KV8UyG3
X-Gm-Gg: AZFdTZfXv0ozGWHymsbg4iru3AZOBll0grwZpVfu74SJiscalBVp/CK013H1x/3KUuE
	i6QcHh1+RcF0eQ5nbWg7HlRV246fmxwC0zR4tdocnar8RPAL1Ra8+L2OCQIkbU7SFXJbtHxhIT5
	/xoRaWDz4uIyqSXIqkLamqQHBFDPvM1d5c9av09+e6QZRZGOLbGUERYjlZnSQ4X44ttwHWpWCpc
	ceWInq93w2f4UUMDDm+bPKE1iIB+5LYYh2JaSthhaeCKMtoZTtN07BH6Y6kWXf0BQSfkluArFw+
	dSnueaxRlX60kjpyTHHjUKeIV2tlbekbc7BLCWLyFJIZ1VS9bn0AYkWG3ak+86Ke0J/QbhcX9aN
	HzC7Bbj5jY0IbwRN2YSjPsVHYtL4FU4l47d3qfX3hYmQ5+4qg/C18gwmTKOs/0BcMAUv9LRwm9o
	OvCzdrBvZMJKjjZ74/R0wiepoeLt9TJG7ulk6r9ubagA==
X-Received: by 2002:a05:6214:5090:b0:921:200f:c7e with SMTP id 6a1803df08f44-921e244f3d3mr192704496d6.12.1796725476996;
        Tue, 08 Dec 2026 02:24:36 -0800 (PST)
X-Received: by 2002:a05:6214:5090:b0:921:200f:c7e with SMTP id 6a1803df08f44-921e244f3d3mr192704136d6.12.1796725476553;
        Tue, 08 Dec 2026 02:24:36 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:36 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:54 +0800
Subject: [PATCH v4 04/10] arm64: dts: qcom: hamoa-iot-som: Add pm8010
 camera PMIC regulators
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
Message-Id: <20261208-hamoa_evk-v4-4-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=2922;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=OqFRAj+bpMxzZ9IaNWDpXoHbctTFaVe9wTgWH/HvX6k=;
 b=9GOBFXOxq24AkAz9Iv/RFB8QAOCB/UhKvlayHXvLyNNrrJduVrApFPTFEWSegU8+Lj3glADRa
 g7ei9yjTQVgDeHIUPVmtC0gQIcjFTWXzs1w+b/h8Pcrx8Eb6czalnXB
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX4zzsb2LCUC94
 LYuGpgFyiTuOfIjOB9sVZD8+tpWowoNQct/uMAdRBA0BjV3SYcGCjEEn964BslM308NORadVeak
 Q7DjxCIVhRHSTIi4RvMn7Yv5+3oXyDY=
X-Proofpoint-GUID: 99kn4vXLbQ22ZpGYjRI7yiM3yo9TTdNC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX+3rJ3KDylsbI
 XN5Fvrt9id9JeLoLPumNw69K4smRFuCc11WpecmhnKVOp9oO70sySdm2TmCnPJFYqMv/rBzFX4i
 S6SCRZBVJVJ7NkSHEr/zr8Dxt1xOwV1EAYXBfLtc5l6g1v522i1grto9KHWHOsW9c0E9rhmFD1A
 BVHBa/r6X+eI5IJTuAEoQcmIIyrD1pAKBLCEv7e20BYvukrY8C11WsL/+z5oOYmZx8EiCK0M+aD
 iU47LMf9d3OMhlocD67dlf07e8NgG0Ykx58ZfP1ouC0TLeesbcH8A1+pKGd36vsS7oAF7Mlged0
 fuX+zW3a2LkqjXjhR1rc7Hd4auGjCt9RSBKik52zEdtWTkTpQ9WmgnMlJSHWd8qiTftQYAE8p2r
 XX9ure9Zmtf1Xtlos+SEUNsBmr9aiKlowPFHQtRIOWLAMfXcVbPS8XgTTxUUX6W/NXSOHdjaBIc
 RZ/jN4bbiSkwiMaPdBw==
X-Proofpoint-ORIG-GUID: 99kn4vXLbQ22ZpGYjRI7yiM3yo9TTdNC
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17dae5 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=0QavHmtauwf8lE8xQ9IA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

From: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>

Add the PM8010 PMIC providing the following voltage rails:

- vreg_l1m_1p1 @ 1v1 camera core (DVDD)
- vreg_l2m_1p15 @ 1v15 camera core (DVDD)
- vreg_l3m_1p8 @ 1v8 camera analog/IO (AVDD2, DOVDD)
- vreg_l4m_1p8 @ 1v8 camera IO (DOVDD)
- vreg_l5m_3p0 @ 3v0 camera VCM
- vreg_l6m_1p8 @ 1v8 camera analog (AVDD2)
- vreg_l7m_2p9 @ 2v9 camera analog (AVDD)

Signed-off-by: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi b/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi
index f139f3adb93353ebf99e65d8bdda4e9209e2ef00..8b557455defa745bf5dab94bf5086001ec4bfab0 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi
@@ -376,6 +376,67 @@ vreg_l3j_0p8: ldo3 {
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
 		};
 	};
+
+	/* PM8010_M */
+	regulators-8 {
+		compatible = "qcom,pm8010-rpmh-regulators";
+		qcom,pmic-id = "m";
+
+		vdd-l1-l2-supply = <&vreg_s5j_1p2>;
+		vdd-l3-l4-supply = <&vreg_s4c_1p8>;
+		vdd-l5-supply = <&vreg_bob1>;
+		vdd-l6-supply = <&vreg_s4c_1p8>;
+		vdd-l7-supply = <&vreg_bob1>;
+
+		vreg_l1m_1p1: ldo1 {
+			regulator-name = "vreg_l1m_1p1";
+			regulator-min-microvolt = <1056000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2m_1p15: ldo2 {
+			regulator-name = "vreg_l2m_1p15";
+			regulator-min-microvolt = <1152000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3m_1p8: ldo3 {
+			regulator-name = "vreg_l3m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l4m_1p8: ldo4 {
+			regulator-name = "vreg_l4m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l5m_3p0: ldo5 {
+			regulator-name = "vreg_l5m_3p0";
+			regulator-min-microvolt = <2960000>;
+			regulator-max-microvolt = <2960000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l6m_1p8: ldo6 {
+			regulator-name = "vreg_l6m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l7m_2p9: ldo7 {
+			regulator-name = "vreg_l7m_2p9";
+			regulator-min-microvolt = <2912000>;
+			regulator-max-microvolt = <2912000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
 };
 
 &iris {

-- 
2.34.1

