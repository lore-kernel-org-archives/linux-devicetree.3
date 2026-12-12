Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070431;
	b=j4JriunTcGL7gugk/31ZyeBFlxmGJ9UBS64ljTbu5T430eCu6tkSj9vGqkYhNF797bTg
	 EodfF3kD3xTRiFaZjMn6oPK/Edggw2PzA59zOQlV2pTivszVc+G2DUGZGLQixws+w92HW
	 n6n77l6A3mrLv8opNpkBfgZiwTbZQq5T1B7OzzJRXyxfGI82clfhszRmxmRVcy6/MnuN0
	 LOqk0ddA5mGX5hXS5hZ4ofOdsSRD5wnRPWjFAv23e/WcB0EGTCwefOUyNbjjB+Eplnxeq
	 IlYHxxLSKA7XznrQ1Va1T1ZWGE1bRoOkCnIQqaj1u/1xGte9qsc32QGg4LDw9GUQCkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070431;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fBj6Y5wn1/dO2pjz96REw5g7Tpegx+iG3w+SMhvX4aY=;
	b=paJ20z8XeKlOS/RzUgCZRSMNLnR2TgM0+4q/RVQYUbzFjV8NzqecVNi0NRrmtnN4ZlnH
	 BOPDjTbyReq022EW+FF4VQZFYSeC28kVsByS9yNH2CHBGIzQa7SnAe0theueqWYbJfJsB
	 3UZWe7NALJl4aw2EzPp1o+DGyRUGIWXS/WQIYYneCETi3trZZu57H1pF4icN/Y5vJr8wT
	 p/F4iMy4lDpd+APUcv6UlGWpskR8+YRAk3pL6CFgN51TBjkSbxMUduLovwHfQqTUtkbgL
	 HwJP2soDmmhE5QcbufdTSu9sUzjKiNEona0DDL8yrQi47WmjwmUn510HaA7YIsAfQzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLksUr4v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GhYW/CMP";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA53B606A331
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA53B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLksUr4v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhYW/CMP
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58huu3807436
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:13:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fBj6Y5wn1/dO2pjz96REw5g7Tpegx+iG3w+SMhvX4aY=; b=oLksUr4vKP/beRNZ
	Mb1MUZj9hxnd+rH9PfOSV/Cvpjmml+ElTfWH+q9sImZjutnCNSjcrvFxLw4LNNAu
	HFORkH2cxyHE42vDtw/5eepLpXSkgQWb6lCFyHDrIBDsleffmQjUW8n+nJ2Co6Zw
	oAq9a5qhFjLYtyDWh5nOJstm9HwqMmChfkmwGh2c83io8QYCdCs2+XGMyTOAPCxP
	Abz3otRq04o2yo2Su0L3bJWg3yRpsO+9K/NIX60p3JEnXEmc8Z9ZMPY0Pymsd3ID
	N2IPBb7DxzC/Sb/Hte2+u2xCqbl3z2XAmyBRMSuUf3c02iAAg1Mp3uEC68ut/UvQ
	Q+6vdg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk60fq8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:13:49 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce13fef9edcso1208129a12.2
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:13:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797070429; x=1797675229; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fBj6Y5wn1/dO2pjz96REw5g7Tpegx+iG3w+SMhvX4aY=;
        b=GhYW/CMPkqzf96vU+9YKXdcjitB9P4f+j3IoXv6LeFI77L2/whtAvOj2Pp45qrro+R
         MqOUzPba5Ox689wAdX/ve5HxILxcFOLBPesOgrFZSZ4PsH++HKjenwzjsOXxaI+RgD6p
         HBQYj/4h7HQ2QKKv/UE4NIqbG98hL8Vs/cmzO1xzaP1SnxxX13d8Ko1ncWSfJhr39Ia0
         LlIdPz1s1v8Grw7hhyOv+W1eW15g03lk0ry7dWQhmNvsl1L7HXk6n0xc0GZuCj8rwxVP
         lcOkJlTcbg1GU5wP6LHeudqeqeX0RGsrU7R3c5vMN6s1WB54LAxX0mx7XuUQlQJuLrqU
         af5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070429; x=1797675229;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fBj6Y5wn1/dO2pjz96REw5g7Tpegx+iG3w+SMhvX4aY=;
        b=J8ZYFMDjiZRSZ9gbTrK1kmzKZg8Gr71hV3b10LU35hFFtKBqnvMUY39fmWmCmn8rnX
         D7GbtShqSIlErccC/cBcxymGt+NnNJjuDM5uYnlN/FplzZcKYXBrE87ujVLrkLl/2pI9
         oE5NfX4NOZDn49g282WocpLqgl1kUQ8AiQK9uaOFQgoddipyg5USsnKdMwgdnTVarSOw
         X7h11Tl7+IJEMXxdDZDeL23xOYnYMNPmcuEBhR+YM1KM65g5q8InoyO4+tpGVQZ2Kaad
         WeeCsHRV6HeaK5bicSySfqfLwr4J8P/vTCdHJ94uN1Cki2GYDjQKgw2fnsGluV3I4xpf
         rrOg==
X-Forwarded-Encrypted: i=1; AL+hErEFv9ImmQFYz2ssB9wjGhEFjpaPy1kgA0cI6aqnGtqwPCaolHXcv07rb048DUYqy4HhkoljO5o/0lS1@vger.kernel.org
X-Gm-Message-State: AB4q+uFKytW5q3tx+aHOm/ov3yNOtqmKzA21q+ljCqD6uydtGKp+oOWr
	T979BBL7CsdnAuAsI7ZStDXuqjZtLgxBfG15ENKSHxJiawr80ph/53MzBi8yvCtpWWI8ET8n4UV
	s2RWiL/ZkPlzSj2PRpfLDbwOZFbPI2PsKdcDJ6DpYlzP+M2etTe44fxv16g6hMG7z
X-Gm-Gg: AZFdTZfGm1Yf6ICc21SjLbJbk4jtCSm5d2jqZxSsYPdEw6i6rOZcEGodUGH2ydFEsTm
	X0kKUz6x42FrkBQl2gBjZtBQ53PuKeONRYF8EH4sUFmcYXs3owbW8ZTt0sfoygG8RmctMpX0fYy
	+PcN6e/Ta0roB2BZ+pZskYT0QIS54enCRHbvwiBwAxxXyMmMg5C/ybxZQP/H0OsyE9uAcCyRUkN
	tr5JZONp+cETw/riWcf+q4eN65UHVse99hLv5/eNYBtD4Vo73B8u+DpMw9GdEs70spgZycTLPH0
	BXCWuKsMfB3iguhj3nlBIAbH8ON1y5+4slpKs6StyZ9qlPvcWPZ+/NWIWUhJvlYPQwRcIy4+eul
	m+KZdyM4dPoU7TIhJ0LcuPaxOjbDxPnTQKH9bZCFm9up+IXWv80CmGS6FRTVP+sHue5yedgL6LI
	JcBjXUhDEK5NOnF9mgD/PG
X-Received: by 2002:a17:90b:39a5:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b8e9fef2e1mr319957a91.32.1797070428634;
        Sat, 12 Dec 2026 02:13:48 -0800 (PST)
X-Received: by 2002:a17:90b:39a5:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b8e9fef2e1mr319947a91.32.1797070428175;
        Sat, 12 Dec 2026 02:13:48 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm6415564a91.2.2026.12.12.02.13.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:13:47 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 15:43:20 +0530
Subject: [PATCH v5 3/5] arm64: dts: qcom: shikra-cqs-evk: Enable sound card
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
Message-Id: <20261212-shikra_audio_dts-v5-3-169069ec1cd7@oss.qualcomm.com>
References: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
In-Reply-To: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070410; l=6013;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=4ZI+YSCzvjv++jhM8nvBa1TZc6jMAMisKL/GMPNJS5E=;
 b=iaEDldkimVyMe0UqVbYHlwWlYLOkCXu/ra3iTps4dSNt0q8+t0Je9rXs58lNOot1pdx3knuDK
 dB7pNY69UjKCPnxN+y8rUao3BqCKaZzPU83p2avjYvTGw3SIRyAE982
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX0/M/u9njr9NV
 o9H1ANeVUEBmgfeqT8BvuMh81sY+RprBb+HqIboYtbQZ2u1n4xM5tX0a0QcJNym0E5gHbiZWthS
 2qIvaRKqpTt/Twct06I71xZIimMtSWRVzNI11wMEPi72qE0Z9LnPC9Eznl4KwsPiQSRO4rNt7gl
 sbUtLsz1KV6hwsPEYmlPxbuZpuaV46eFOO9UlwU70oqouHxc8cyMudq8l7K/hdf9InHwWOBTvIi
 n5+WsQgQzUvN5H0FjwlZF8Qi0O2NyO1ZnkZe5sH1mXuRIbgENV5m7zgbG/N1+ETFFu/2XyPavS3
 by0FEkrXEYxNNyU3Aqj8q8islvcm3Gq58royrw/VTCEwL8sYlTXe0OBC2i2QTEo0ZCE7karoamT
 ZSPJ0bU7VH2szdOyfFqs0rA9MP8lBgeJWZDrNAcg+IU8RKRnOnGFO+RmakA4yzKVlixOB+U4gai
 vwvdp7wEpLg694B5CcA==
X-Proofpoint-GUID: xYEcxS-0t3JoTY_LuCmNi89g6DepTG38
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX0c+Nh87nrFES
 WWlNyOHy7l12uSMcMfjs5lGhwm6VH4gZoIoWYP5tLCGUqMmRJZfmOtSD2AbDFJ3LjOIR5YVDXCu
 46nLsyLZiux5ubJMgKj9q/I8XQIBsJA=
X-Proofpoint-ORIG-GUID: xYEcxS-0t3JoTY_LuCmNi89g6DepTG38
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1d1e5d cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=b47BQBP9tYAaRHXfgqsA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120040

Enable the sound card on the shikra-cqs-evk platform,  including
the PM4125 (Rouleur) headset codec, WSA885x speaker amp.

Also enable the required LPASS macro and SoundWire nodes, along with
the necessary pinctrl configurations for DMIC and I2S interfaces.

Also enable the required LPASS macro along with the necessary
pinctrl configurations for DMIC and I2S interfaces.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts | 224 ++++++++++++++++++++++++++++
 1 file changed, 224 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
index 2ded25c4304e..1eb722264152 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
@@ -23,6 +23,125 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	sound {
+		compatible = "qcom,shikra-cqs-sndcard";
+		model = "shikra-cqs-evk";
+
+		pinctrl-0 = <&i2s2_default>, <&dmic_eldo_en_default>;
+		pinctrl-names = "default";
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
+		wcd-playback-dai-link {
+			link-name = "Headphones Playback";
+
+			codec {
+				sound-dai = <&pmic4125_codec 0>,
+					<&swr0 0>,
+					<&rxmacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai RX_CODEC_DMA_RX_1>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		wcd-capture-dai-link {
+			link-name = "Headphones capture";
+
+			codec {
+				sound-dai = <&pmic4125_codec 1>,
+					<&swr1 0>,
+					<&vamacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai VA_CODEC_DMA_TX_1>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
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
+				sound-dai = <&q6apmbedai VA_CODEC_DMA_TX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		wsa-playback-dai-link {
+			link-name = "WSA Playback";
+
+			codec {
+				sound-dai = <&wsa8855>;
+				dai-tdm-slot-num = <2>;
+				dai-tdm-slot-width = <32>;
+				dai-tdm-slot-rx-mask = <1 1>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai AIF_TDM_RX_2>;
+				dai-tdm-slot-num = <2>;
+				dai-tdm-slot-width = <32>;
+				dai-tdm-slot-rx-mask = <1 1>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+	};
+};
+
+&gpr {
+	status = "okay";
+};
+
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
 };
 
 &pm4125_hs_in {
@@ -33,6 +152,16 @@ &pm4125_ss_in {
 	remote-endpoint = <&usb_qmpphy_out>;
 };
 
+&q6apmbedai {
+	#address-cells = <1>;
+	#size-cells = <0>;
+	dai@183 {
+		reg = <AIF_TDM_RX_2>;
+		clocks = <&q6prmcc LPASS_CLK_ID_QAIF_IF2_IBIT LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "bclk";
+	};
+};
+
 &remoteproc_cdsp {
 	firmware-name = "qcom/shikra/cdsp.mbn";
 
@@ -52,6 +181,18 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&rxmacro {
+	clocks = <&q6prmcc LPASS_CLK_ID_RX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_CLK_ID_RX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&vamacro>;
+
+	clock-names = "mclk",
+		      "npl",
+		      "fsgen";
+
+	status = "okay";
+};
+
 &sdhc_1 {
 	vmmc-supply = <&pm4125_l20>;
 	vqmmc-supply = <&pm4125_l14>;
@@ -109,3 +250,86 @@ &usb_2_hsphy {
 
 	status = "okay";
 };
+
+&spmi_bus {
+	pmic@0 {
+		pmic4125_codec: audio-codec@f000 {
+			compatible = "qcom,pm4125-codec";
+			reg = <0xf000>;
+			vdd-io-supply = <&pm4125_l15>;
+			vdd-cp-supply = <&pm4125_s1>;
+			vdd-pa-vpos-supply = <&pm4125_s1>;
+
+			vdd-mic-bias-supply = <&pm4125_l22>;
+			qcom,micbias1-microvolt = <1800000>;
+			qcom,micbias2-microvolt = <1800000>;
+			qcom,micbias3-microvolt = <1800000>;
+
+			qcom,rx-device = <&pm4125_rx>;
+			qcom,tx-device = <&pm4125_tx>;
+			#sound-dai-cells = <1>;
+
+			status = "okay";
+		};
+	};
+};
+
+&swr0 {
+	status = "okay";
+
+	pm4125_rx: codec@0,4 {
+		compatible = "sdw20217010c00";
+		reg = <0 4>;
+		qcom,rx-port-mapping = <1 2 3 4 5 >;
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
+	dmic_eldo_en_default: dmic-eldo-default-active-state {
+		pins = "gpio71";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-high;
+	};
+
+	i2s2_default: i2s2-default-active-state {
+		pins = "gpio100", "gpio101", "gpio102", "gpio103";
+		function = "i2s2";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	wsa8855_spkr_sd_n: wsa8855-spkr-sd-n-active-state {
+		pins = "gpio2";
+		function = "gpio";
+		drive-strength = <8>;
+		input-disable;
+		output-enable;
+	};
+};
+
+&vamacro {
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
+	pinctrl-names = "default";
+
+	clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+	clock-names = "mclk",
+		      "npl";
+
+	qcom,dmic-sample-rate = <4800000>;
+
+	status = "okay";
+};
+

-- 
2.34.1

