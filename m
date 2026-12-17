Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525224;
	b=qEU/aZrVAcSEEoDo/PUnw+D+q5t/YypIV9nRz4+kJiG4GO0RT2CY7C7QgfRueeBl3vCC
	 +rIU5kIp9cpQEeEHoE6H7J/HIJUGylcQ/AH1gbXFsKv78iZB0AAq4cHCSX0TdbrgVnJfC
	 3puZFjPOEO6Kobvvrz6/uY/gswGj/flxKJKcF7c3HF8byxtTIemw7Qhny7Iqe4Wrp8azf
	 FhDeX1Hexu3SGoE73mqS2HHSk3iO/aiZVj+LvBdjQN3OB36WAQVox/ZsSbBg4P7TpeYje
	 dpfjUVOPigm1XvPZWHGc5S9yA8LBpasZbhex9Oq0Ad6ZzAH/udo32JtV9PqSxJuuMMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0qFDGYDE3Laa4QbwlrvrgarUMdBH95OoXjwf1jyEKE4=;
	b=HqpWTdAeqGSPsdUVcHFBVYCUeykpwg9vRN1BlKjBvytRg7Tq6vIT1TPOPU1cRekM9t5H
	 J8Ap9cn9AwfsaIWrNQkQ90+bh1zyVx4twgK02md1IseFiZAM0UIOjAEne4PK/ehmEB+0g
	 v7TLKIZwZvXe5PBdoAk6Md6aIPjXscz63ABUB5zfs9+IEQWU5pZ+pOVByE9LyKHkjLi68
	 x3pE8g3RzcyXpIH6vPS9gOx9ZbZWNcrygjistUrHI91/sKvIO+biIxCWpK247oCPXs5dj
	 txqeure4axyi6yMfXa80M1aKKVxGFzn3FEi6CtyPObWae+RVbvYYj01KNiMXJYCq6ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FV2CZ30/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EKK+DKM4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E51606A336
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E51606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FV2CZ30/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EKK+DKM4
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcjMT463818
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:33:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0qFDGYDE3Laa4QbwlrvrgarUMdBH95OoXjwf1jyEKE4=; b=FV2CZ30/Im9BkIe4
	XMc+ok1tHO0gs8OIskDQsB1RQL6ynFrNDbRL9Q/QlGPRXvzSqKy5nxs4iajZVlXU
	vJPiJWj7Px4/Uea/grt18IDWqGOyGjvci7vCaRDC5ZgEgv6o/IsGfynAbNDvEdCD
	Gtrl2fDP9iFzW6E6agnPgHQlZOpREK6VUL74sKNbRKadUNF8bl0GadVCNaeiJUko
	qwRI1l673WG2Tanc7bNvEdi6vypaEhUS0mXbQ+2aT919L1zj3cAqAkBhLxsKdy/4
	y6B/Q9yOXJ//C5Z73i/ty9Mctk16l0iR44bpnPnlvAvcMfccIOEj0GjLez/T/Rfg
	kGbUtg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce9kwu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:33:42 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b60129a46eso911662b3a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797525221; x=1798130021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0qFDGYDE3Laa4QbwlrvrgarUMdBH95OoXjwf1jyEKE4=;
        b=EKK+DKM46M+ZuQ1qxIniMQSPrImpqF+C7P0eZie/3ZsFsCP3uBBRqSbAYcIFxE93vz
         tWet154xh4LjZaKqkeyvyqKx8NEY9ahow6qfoJX7xI/wXPUr9hI31JMnlGqEbtqB85Ao
         GXhd5abG4eYBFBD7hG4OjVv1Den4ihka0AvDafAB8nXvjx8xbVCMi7y7v9ptHhn6rx3z
         ukN56uy2K/D9OnztVggUED965kvEb8S9dLbuH7tIksQ7TycJD9+AVVOPFE2DK0Axpl79
         zkSRnwX7QW60JWnIgDZBslfMFJsE+wq9V8innAuQtXvCrL8Vz3JkOa13Nayi2kuPzM2g
         E1iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525221; x=1798130021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0qFDGYDE3Laa4QbwlrvrgarUMdBH95OoXjwf1jyEKE4=;
        b=MvN7y38H3BstM4fmK+dUh/22bV9MR++XKdBLriLfXVKsCs9znYZz6vRirs1yKh5wRJ
         5Xeh1aRvkSR3UwjP3Vw3nxUROhhmoWc4Nj8rvA+0/rv/2VTpK5jEYTgBg/Rbn69dJx1s
         61/evkDYYi5ZQ0iT6Q+WZxac1V1zaS3Q/5N34Fm6po6zcSi1pP1aA8vhu80FjHrBwtUV
         jsdkH3JiP0Zdrc/pQcZT4se+Jn0LV4GmLNeHas2vZjb5XBa58VY8v/Ls/VTGXUWVXIks
         FwgPvR4ftSGhv+HtRGcufo7HJgkCzO1aCfWsdRPbuc9Pss+C1yN7esDE9jmg/JW7JaA2
         dx8Q==
X-Forwarded-Encrypted: i=1; AL+hErFMStC56FUEbD27whZ5BSJQpom3S22fbTO9d/t/GLQCz1mCmyGpDMWxWib7Ckh4WDOX4kRg1zjHGOnJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEe2b9iVjEc4lw16iBsAp0GIf5mFGu6PrF86rmgGRMnz/EankfQ
	jsnL1FREEnTa7BDL6p6GgA2uSA3XSZjDsiaCs8CUCR8JgqVNhuYgGZdokx/vTvEoVihIdLsEhvy
	an15UptZCMDVK20YcYOtj0nV/4X8FC/zmqG3g7NhP7y7FbIyFzpk6DJvkIEaXPpnY
X-Gm-Gg: AZFdTZcbmXRpujO61vn7BanrJjjjE1hjtuCi7nqHkzPaQnpb5KNom8kHrsIeJpDywUT
	98ddKi1y+u6vfGv/yGMhA50q/u7gNvHkGANz3nAJwiixc5mjgkc9/qUEcm7JTMuGpVXKSAoRifZ
	Yb5xfenIcMlk74JHmUOumZ8lxPWEYYXajjH04KHw/Kx7HX1Tr6HsGJfJ3YVS+nH2OrsNho50eIw
	qz6bjkExXZKHHcnb2SFZUnddkwn38QZc/Yr3KGt4NwEiJuz61AEhoAAyqpvZYrmFy6YHDRsCRww
	jXpxMtiFcTMeeJtEvfVHHda7vW9jIjqA3GMeBkysXJcg0a4//usWF2CS1jsctw63lZxjWDiqJ0u
	4B195LYsT8TtODq+hVJlSaFmDVDPJQr8El8un7rWm+90il5ghYn+l4HhpJTH3lBLJquvTKma17b
	sfh+XjUn/o2cGKan8H3jc/
X-Received: by 2002:a05:6a00:3d0f:b0:8b6:33a:a4ed with SMTP id d2e1a72fcca58-8f213086fb3mr2089804b3a.55.1797525221331;
        Thu, 17 Dec 2026 08:33:41 -0800 (PST)
X-Received: by 2002:a05:6a00:3d0f:b0:8b6:33a:a4ed with SMTP id d2e1a72fcca58-8f213086fb3mr2089780b3a.55.1797525220843;
        Thu, 17 Dec 2026 08:33:40 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm8976692b3a.29.2026.12.17.08.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:33:40 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 22:02:55 +0530
Subject: [PATCH v6 4/5] arm64: dts: qcom: shikra-iqs-evk: Enable sound card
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
Message-Id: <20261217-shikra_audio_dts-v6-4-d316a60a2e4e@oss.qualcomm.com>
References: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
In-Reply-To: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797525201; l=4781;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=8AdFDXaqB1EOvRMbI749dwDIEjDPuoejYpRfqIts3nU=;
 b=FClZzDgH+4CKtdvvL7MAhT2wQ3KADAfqy854rTwiMvQR97+H5FqDuU4YhwDg6xbif70c5J+QA
 okwwCrLMD5cCHKO47nA8U24b2QINqpCfZzNWX+nEfQvoXmYPOhJMKaL
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b240ee6 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=gAFAZ2oFMDLOpEcE9BkA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: -b8PwQyzVzWqBQgCrozJqSEaM9cM0qIT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXxjQdCJnwSKAv
 K/aYQnRpTNhBrKHMZMVVealjCzdZEAK6HMY2PHlomleIGPNlmtTXmG5IOQ0nLGEiTd95I7RZow3
 K0y3WluipVqXeJKjlAPE2tW9/xRZMw4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX1O1fM7q0P1XS
 mOBpWURX8GS9hbUEs9+p2gCUGkUYQstpRlICvqpVLTbIhr7nxEhHuFrFpBfLkkBqAc/9HMwJNx6
 nNJvGcrQAAaKxt7z8LU25igqg8AYoFr3jTt6k0SIyiZnE6NaRkNCswWhH4OGtzQNd1lgHpFGPHD
 zZQayKYRdBykNXqjkbXVWhkk9yIjPIsBFKkGWVAdW19IWL0CbdVZCAZbxw0hEm/XanD2B8SXkOO
 glMCTTAVA49Id2hSTR/OSir8G96TalHjQdYunzmuuMCn7/Acz7/Q2hZWNqj+B/y+69nJnd+/Tou
 FO0s9Xu1LotXO+7rNuM5v+N5CzKoiupB8n54sUTYMODLonUXTqc+m4gd5bs4AZ4RdzpSv0plG1f
 vt6ofrYAKkyqUO6nrN55mF5kEAKJK+qfN2/IKR6ErrdnZW8hLI/x2xwp+c3ari41L9HC7XK3vOq
 /webmED5iBKhKlGSlsg==
X-Proofpoint-GUID: -b8PwQyzVzWqBQgCrozJqSEaM9cM0qIT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170065

Enable the IQS EVK audio card using MAX98091 on I2S0 for primary
playback/capture and VA DMIC capture through q6apm backend links.

Add board clock and pinctrl states required for codec IRQ, external
mclk and digital mic routing.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Co-developed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts | 170 ++++++++++++++++++++++++++++
 1 file changed, 170 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
index 5df30ad8211f..de15128cc784 100644
--- a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
@@ -23,6 +23,132 @@ aliases {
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
+	sound {
+		compatible = "qcom,shikra-iqs-sndcard";
+		model = "shikra-iqs-evk";
+
+		pinctrl-0 = <&i2s0_default>, <&ext_mclk2_active>;
+		pinctrl-names = "default";
+
+		audio-routing = "IN12", "Headset Mic12",
+				"Headset Mic12", "MICBIAS",
+				"IN34", "Headset Mic34",
+				"Headset Mic34", "MICBIAS",
+				"IN56", "Headset Mic56",
+				"Headset Mic56", "MICBIAS",
+				"DMICL", "Int Mic",
+				"Int Mic", "MICBIAS",
+				"Headphone", "HPL",
+				"Headphone", "HPR",
+				"Speaker", "SPKL",
+				"Speaker", "SPKR",
+				"VA DMIC0", "vdd-micb",
+				"VA DMIC1", "vdd-micb",
+				"VA DMIC2", "vdd-micb",
+				"VA DMIC3", "vdd-micb";
+
+		pri-i2s-playback-dai-link {
+			link-name = "Analog Playback";
+
+			codec {
+				sound-dai = <&max98091>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai AIF_MI2S_RX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		pri-i2s-capture-dai-link {
+			link-name = "Analog Capture";
+
+			codec {
+				sound-dai = <&max98091>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai AIF_MI2S_TX_0>;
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
+	max98091: audio-codec@10 {
+		compatible = "maxim,max98091";
+		reg = <0x10>;
+
+		pinctrl-0 = <&max98091_default>;
+		pinctrl-names = "default";
+
+		interrupts-extended = <&tlmm 28 IRQ_TYPE_EDGE_FALLING>;
+		clocks = <&q6prmcc LPASS_CLK_ID_MCLK_2 LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "mclk";
+		assigned-clocks = <&q6prmcc LPASS_CLK_ID_MCLK_2 LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		assigned-clock-rates = <12288000>;
+		#sound-dai-cells = <0>;
+	};
+};
+
+&q6apmbedai {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	dai@99 {
+		reg = <AIF_MI2S_RX_0>;
+		clocks = <&q6prmcc LPASS_CLK_ID_QAIF_IF0_IBIT LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "bclk";
+	};
+
+	dai@9a {
+		reg = <AIF_MI2S_TX_0>;
+		clocks = <&q6prmcc LPASS_CLK_ID_QAIF_IF0_IBIT LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+		clock-names = "bclk";
+	};
 };
 
 &remoteproc_cdsp {
@@ -89,3 +215,47 @@ &usb_2_hsphy {
 
 	status = "okay";
 };
+
+&tlmm {
+	dmic_eldo_en_default: dmic-eldo-en-state {
+		pins = "gpio71";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	ext_mclk2_active: ext-mclk2-state {
+		pins = "gpio110";
+		function = "ext_mclk";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	i2s0_default: i2s0-default-active-state {
+		pins = "gpio105", "gpio106", "gpio107", "gpio108", "gpio109";
+		function = "i2s0";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	max98091_default: max98091-default-state {
+		pins = "gpio28";
+		function = "gpio";
+		bias-pull-up;
+	};
+};
+
+&vamacro {
+	clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+	clock-names = "mclk",
+		      "npl";
+
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
+	pinctrl-names = "default";
+
+	vdd-micb-supply = <&dmic_eldo>;
+	qcom,dmic-sample-rate = <4800000>;
+
+	status = "okay";
+};

-- 
2.34.1

