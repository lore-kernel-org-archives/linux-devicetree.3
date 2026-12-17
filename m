Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525216;
	b=eANre7VYFm084iAAXeSSdbLXY417Xvna/iN8V+p+WcQDwX5Z7PnHFYdoQK2hV7/jjrSl
	 ZZjP+G1WgCDDAG7B2f6YiZV0WNoQciuxD5IfTlDmNJNEFslpojlmZPwBsu8/VI2vAHLds
	 PoxvVVo5ue6iNTp7Etu/aw9qXTtW2eMaw/qilR0cqk24Bwl6uxvCO7l+xLfa0IX5ck8DC
	 U0LnPYypzR4xTrPSELsnBIo5kC4/KPWSNJPKhP/afos2o/dV/Q4T1/RDeOikwo52tXInE
	 RMIbeHhft2vGM7RtDKMeKtZk/AYq9lkhABJ3SLnoIJSonn6SLK8rJ2ddsEikIONHy6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4DWaivb5R1MktimTTyCSbwqHxGguFoCECWh2utnbxzM=;
	b=C6El+cp7GYYY6Xzi9/plYKsTnOjbzfSUf48O4v2OEEPdz3mEl6r74iwImqaEAN0bzmlP
	 tvOQlMANwx1Ke2IVZ7/KQx/4YdXsKOKvp5wH4TxYYc+n3T09g60GhCLhWZkUztgULKFlo
	 10/a85ll11JpXTSV0SE83oO3eyCXtior1aRUgnyJGC4DAg5k7tp7jLmq+H2Q7VemDD0Rg
	 chjw079HK6+1uEVWvhKNv8pFnwqS/NcBfP4DlHERl6p47iY31kq/Qnwqd+YbM3i7L7WuU
	 9lRPsk3AZRfuwI8qaZ+wKERJ9VMtOLMysueJM00WTLl/RKJH0MtK/CwgJCEsHMq4rjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J5KNsS80;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpcrrSmq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AC0606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13AC0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J5KNsS80;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpcrrSmq
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcdFR4027880
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:33:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4DWaivb5R1MktimTTyCSbwqHxGguFoCECWh2utnbxzM=; b=J5KNsS80oW6sb19H
	rHqzeVRREev5hUIJftwhbUhp8re0mpmvutVIx1t6ONOy2aX5YhNmULPhK8M/acq5
	4jq7zaiWEw9V9klUr+vL3ovruFOJCCWpFb+E6ZAm0dDzHHN1HHNFmtGtCFGiJi/X
	QhI0n5iISCciJj23pyh9JCQeNpTIEm8SpoVOzvRSxs8pJL8T7e4mBYXxT/LttfzQ
	G5/smspQ02qhrK9UA7IjJNwXrPFV628zNtc4VRt//vv2K/rVw/k0fNlWo6SF/1f3
	wpUGatS8a55WH/SiKirLOVlxZSW0kgwT547TlVYyCycIK3Zabv+PVPS2ul/rzoEG
	9oMZqg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgk2hj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:33:34 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so874197a91.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797525214; x=1798130014; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4DWaivb5R1MktimTTyCSbwqHxGguFoCECWh2utnbxzM=;
        b=OpcrrSmqLtowzP/VV+2pD5p8GVvXFnvXZQjtIsOPXhWqqSSu3TdekL/neGi/G6oZ7d
         L9cOwI+jBA1wNlvb6zjFiuA07k5xhPov6Dfq6o+sT8+enDPd+4QTVe4k47luT3dUcs1M
         aYhKmk5yVYs9S56sQ5CMOBzMNnTxr15425B2k9vjWD1SfzAL86gkDKEIZSehkcCdQheR
         N1WtB4FWhJ8iv6wclVj0EqUT4Vj975EXxtbSU+9HoOwgbRUQRxDFb+g6A4USZIXzO1tP
         e840hQzjRDOQCyNMI0HaGsG6nUsxMUEsNbIheaLws2i9M8LCj8jtRMhG9uGYmjsfbYfo
         Lgug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525214; x=1798130014;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4DWaivb5R1MktimTTyCSbwqHxGguFoCECWh2utnbxzM=;
        b=sDtQ3Hl6AMjiLQkcU5MHFxNsd2HrjXoPMF4wHW45X6orQxi6YYdvuOwXMbD44kJVfi
         Wr/oCZvC0hwdGGUwSLboftxtxllM3Kr5V280c/pdh+uFvWjqGGYZcw0cMeTOMHMRJMiS
         +9PYS8ruNHXDTn3arQ7E0iFIA8Fiy9hJ9GvBgaNA7TrH4Bvu8Rvj+cVMESpAGBt7EpMd
         9Sy1Evju4Ac04L54s8m3o1xYWvnizFoF8R5zNCcgDAOS26OLAE9LmqMYJxanbaSBx7/O
         AhJr4d7hB5vanZevu6BdG38Q0zZrwnfmXIT+dRwGFLX1onLRLpAzIJvGNZiXayfI3F3N
         7huw==
X-Forwarded-Encrypted: i=1; AL+hErGuCL0pAFOruff34RgU/jHIbCsSLHRqmfskfOX6nndTBX8uon3h0QHDWvPYgwvuLhhibOkuyq+PYOXM@vger.kernel.org
X-Gm-Message-State: AB4q+uGYdx6k7Uqj0Ti6/VP68sV7vsjvfZXMO9mLGGZzXH9hDtlUJ0RY
	9qrrM7TMLPjsFALub2LphTKRGVj0m2+4kL0+Deh7GvVe0dNRI2gukE4azjuUBOz5f8Tr3BLcCsP
	sK4cS9Wu6PA0XIN+bxSYDPyaWIzTaTplJgOH2oL5WQ5EJ8dz1jemy2rsSPSXd2XUo
X-Gm-Gg: AZFdTZcwyuDPqOv7Pxe2xcSpnbP6w9SryB42UNqpPlcl1xRQR2iqiFi6c0rGwgMXwNB
	t/aoZeD6TNuGEyaLfdupHVe4jE3iFPeUDoUIjBi4LfKZmx1SPh5IBfrJXxfgmTy4A57H76voKfS
	KjiQjm3ynMEYvjVEXA4QftWzL5V5RMkfGbCo85eI1GbFelJ4Bh5pxdvLDaLOGxIaiHvhdHJH3IK
	5zxVF7GnJM+RHdq8pLa6vtg+MTaT2653Z4AopH/YjESN5gWK4/uEAcgkZLPDzaRoTB+VAuxVfoR
	riq8jjodtiBTlsgTCBVHd4sDOGOKizvN/XrAAGjighQg2MFFjDTpLR0FRuscwtdMnPueWG9+LZE
	93AGnzAO4t7jfozmh6EX70Io1tPrMXbHcoteLuK9vnBygM3vM0/d+jIpQRQUntPRuzPksnmJOYI
	p4RwJWNGqO0h0afet50/BX
X-Received: by 2002:a17:90a:910:b0:3b9:7033:7df1 with SMTP id 98e67ed59e1d1-3b970337f84mr1329246a91.57.1797525213690;
        Thu, 17 Dec 2026 08:33:33 -0800 (PST)
X-Received: by 2002:a17:90a:910:b0:3b9:7033:7df1 with SMTP id 98e67ed59e1d1-3b970337f84mr1329215a91.57.1797525213066;
        Thu, 17 Dec 2026 08:33:33 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm8976692b3a.29.2026.12.17.08.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:33:32 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 22:02:53 +0530
Subject: [PATCH v6 2/5] arm64: dts: qcom: shikra-cqm-evk: Enable sound card
 support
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
Message-Id: <20261217-shikra_audio_dts-v6-2-d316a60a2e4e@oss.qualcomm.com>
References: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
In-Reply-To: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797525201; l=6460;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=pab2kyL5gkgro0RsS+TytGE0fzyAd5vV6yhxPnlOu/c=;
 b=mG+E8PAHPBZxBny4RLOTpjh9TOkIAplqL4wnNBDSEAuWTg1z3miSLY3g8fovjTfNblNMH6UJa
 u9qvD3L5PeLDkuZCYi9ge5orV2adrgcM714QfCR+3p5exCJflNYXZUz
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-GUID: w18xt5IUJwBi3nVssSgzXcfvGuqLLnGs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX3szz3xGVWSr+
 CGLdsdZjfssMC+Wpidwd4ZVFSRpM79uyhUU9RSCAXDOhVZrKJ6UygIrqyC999Z726hfL6gy+tdF
 1ew5ArA3rnP5oCMSnFCEIVDnPHO5BEhGssOqe2jOE+lAd+jfBSDuN3N6URo18yH48i+yYSRC1bn
 1ci175AKTWlMCRWnN48qDqgIgQSOjl03/vJhhRrBtxyYMyG1JBBC07gElk4h3f2s13DpgIAb5o5
 FSagOME9FDHoBTtZ0sf5KQnircHwS46t5457NsrUGYtL2o85tmdjbqvrBf0M9RD3L2ItJQhWLer
 W0hfrLXFHzqBzly+44iItVdW5EXlnkfK9lMzCSjmAJDM8lUfuUTxKJMLW1JtVXR9fcFcrfV5IE0
 lMMY0c64KJ3A5kwQsBXqLCLiGER1lzeeWpFaOB45aNX+7V8RQQLnqy0GdNz3Y27Ya5ncmG5H+PL
 x1kdbTPFEX3liLGMIAA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXycNxbJsY02pz
 MrdiqsGA514GT8DJ9bNMtN2pw9kojTRKLLy1f+Jzu06TPJSEvtCLINyXYkMeaghKkYWCaGlv33Q
 0kYCIDo3d4yZpcvBznzxWerjG8wic6E=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b240ede cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=n6i4yWad4xoEpaPAKHgA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: w18xt5IUJwBi3nVssSgzXcfvGuqLLnGs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170065

Enable the sound card on the shikra-cqm-evk platform, including
the PM4125 (Rouleur) headset codec, WSA885x external speaker path,
and QAIF backend links.

Also enable the required LPASS macro and SoundWire nodes, along with
the necessary pinctrl configurations for DMIC and I2S interfaces.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts  | 206 +++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi |   5 +
 2 files changed, 211 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
index bde3b7d81ace..b76f4283e89b 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
@@ -23,12 +23,125 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	dmic_eldo: regulator-dmic-eldo {
+		compatible = "regulator-fixed";
+		regulator-name = "dmic-eldo";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpio = <&tlmm 71 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&dmic_eldo_en_default>;
+		pinctrl-names = "default";
+	};
+
+	sound: sound {
+		compatible = "qcom,shikra-cqm-sndcard";
+		model = "shikra-cqm-evk";
+
+		audio-routing = "IN1_HPHL", "HPHL_OUT",
+				"IN2_HPHR", "HPHR_OUT",
+				"AMIC1", "MIC BIAS1",
+				"AMIC2", "MIC BIAS2",
+				"AMIC3", "MIC BIAS3",
+				"VA SWR_ADC0", "ADC1_OUTPUT",
+				"VA SWR_ADC1", "ADC2_OUTPUT",
+				"VA DMIC0", "vdd-micb",
+				"VA DMIC1", "vdd-micb",
+				"VA DMIC2", "vdd-micb",
+				"VA DMIC3", "vdd-micb";
+
+		pinctrl-0 = <&i2s2_default>;
+		pinctrl-names = "default";
+
+		headset-capture-dai-link {
+			link-name = "Headphones Capture";
+
+			codec {
+				sound-dai = <&pmic4125_codec 1>,
+					    <&swr1 0>,
+					    <&vamacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&qaif_cpu VA_CODEC_DMA_TX_1>;
+			};
+		};
+
+		headset-playback-dai-link {
+			link-name = "Headphones Playback";
+
+			codec {
+				sound-dai = <&pmic4125_codec 0>,
+					    <&swr0 0>,
+					    <&rxmacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&qaif_cpu RX_CODEC_DMA_RX_1>;
+			};
+		};
+
+		wsa-speaker-dai-link {
+			link-name = "WSA Speaker Playback";
+
+			codec {
+				sound-dai = <&wsa8855>;
+				dai-tdm-slot-num = <2>;
+				dai-tdm-slot-width = <32>;
+				dai-tdm-slot-rx-mask = <1 1>;
+			};
+
+			cpu {
+				sound-dai = <&qaif_cpu AIF_TDM_RX_2>;
+				dai-tdm-slot-num = <2>;
+				dai-tdm-slot-width = <32>;
+				dai-tdm-slot-rx-mask = <1 1>;
+				dai-tdm-slot-tx-mask = <1 1>;
+			};
+		};
+
+		va-dmic-dai-link {
+			link-name = "VA DMIC Capture";
+
+			codec {
+				sound-dai = <&vamacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&qaif_cpu VA_CODEC_DMA_TX_0>;
+			};
+		};
+	};
 };
 
 &audiocorecc {
 	status = "okay";
 };
 
+&i2c3 {
+	status = "okay";
+
+	wsa8855: speaker@c {
+		compatible = "qcom,wsa8855";
+		reg = <0x0c>;
+
+		pinctrl-0 = <&wsa8855_spkr_sd_n>;
+		pinctrl-names = "default";
+
+		powerdown-gpios = <&tlmm 2 GPIO_ACTIVE_LOW>;
+		interrupt-parent = <&tlmm>;
+		interrupts = <77 IRQ_TYPE_EDGE_FALLING>;
+		vdd-1p8-supply = <&pm4125_l15>;
+		vdd-io-supply = <&pm4125_l15>;
+		qcom,battery-config = "1s";
+
+		#sound-dai-cells = <0>;
+	};
+};
+
 &pm4125_hs_in {
 	remote-endpoint = <&usb_1_dwc3_hs>;
 };
@@ -37,6 +150,36 @@ &pm4125_ss_in {
 	remote-endpoint = <&usb_qmpphy_out>;
 };
 
+&pmic4125_codec {
+	vdd-io-supply = <&pm4125_l15>;
+	vdd-cp-supply = <&pm4125_s1>;
+	vdd-pa-vpos-supply = <&pm4125_s1>;
+
+	vdd-mic-bias-supply = <&pm4125_l22>;
+	qcom,micbias1-microvolt = <1800000>;
+	qcom,micbias2-microvolt = <1800000>;
+	qcom,micbias3-microvolt = <1800000>;
+
+	qcom,rx-device = <&pm4125_rx>;
+	qcom,tx-device = <&pm4125_tx>;
+
+	status = "okay";
+};
+
+&qaif_cpu {
+	status = "okay";
+
+	aif@b7 {
+		reg = <AIF_TDM_RX_2>;
+		dai-format = "dsp_a";
+		dai-tdm-slot-width = <32>;
+		dai-tdm-slot-num = <2>;
+		dai-tdm-slot-rx-mask = <1 1>;
+		dai-tdm-slot-tx-mask = <1 1>;
+		qcom,qaif-aif-lane-map = <1 0>;
+	};
+};
+
 &remoteproc_cdsp {
 	firmware-name = "qcom/shikra/cdsp.mbn";
 
@@ -56,6 +199,10 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&rxmacro {
+	status = "okay";
+};
+
 &sdhc_1 {
 	vmmc-supply = <&pm4125_l20>;
 	vqmmc-supply = <&pm4125_l14>;
@@ -79,6 +226,55 @@ &sdhc_2 {
 	status = "okay";
 };
 
+&swr0 {
+	status = "okay";
+
+	/*
+	 * PM4125 RX Port 1 (HPH_L/R)    <=> SWR0 Port 1 (HPH_L/R)
+	 * PM4125 RX Port 2 (COMP_L/R)   <=> SWR0 Port 3 (COMP_L/R)
+	 */
+	pm4125_rx: codec@0,4 {
+		compatible = "sdw20217010c00";
+		reg = <0 4>;
+		qcom,rx-port-mapping = <1 3>;
+	};
+};
+
+&swr1 {
+	status = "okay";
+
+	pm4125_tx: codec@0,3 {
+		compatible = "sdw20217010c00";
+		reg = <0 3>;
+		qcom,tx-port-mapping = <2 3>;
+	};
+};
+
+&tlmm {
+	dmic_eldo_en_default: dmic-eldo-en-state {
+		pins = "gpio71";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	i2s2_default: i2s2-default-active-state {
+		pins = "gpio100", "gpio101", "gpio102", "gpio103";
+		function = "i2s2";
+		drive-strength = <8>;
+		output-high;
+		bias-disable;
+	};
+
+	wsa8855_spkr_sd_n: wsa8855-spkr-sd-n-active-state {
+		pins = "gpio2";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-enable;
+	};
+};
+
 &usb_1 {
 	dr_mode = "otg";
 };
@@ -113,3 +309,13 @@ &usb_2_hsphy {
 
 	status = "okay";
 };
+
+&vamacro {
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
+	pinctrl-names = "default";
+
+	vdd-micb-supply = <&dmic_eldo>;
+	qcom,dmic-sample-rate = <4800000>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi b/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi
index 5668018c9312..0123aa88c901 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi
@@ -256,6 +256,11 @@ &rpm_requests {
 	regulators {
 		compatible = "qcom,rpm-pm2250-regulators";
 
+		pm4125_s1: s1 {
+			regulator-min-microvolt = <1396000>;
+			regulator-max-microvolt = <1396000>;
+		};
+
 		pm4125_s2: s2 {
 			regulator-min-microvolt = <1000000>;
 			regulator-max-microvolt = <1200000>;

-- 
2.34.1

