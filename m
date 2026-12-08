Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725483;
	b=lXsUBNmP0YJGPAU0CRul7fSZOmSGMIxDqBuuFJ1UUzrdhRdkBcnm2acOTVEWWqESqNCS
	 YOEVkHQ43a41QGuyd+jDppy+RdhuQuDossyC1ut0Cp4/Bdp7KoCPtQOmPMrN3YjhOx4/3
	 szWeBvXEjaDPmNLVId9lvvDpoW0+Fb8kSS8XOtCyM54AgkndTF7zSXu5ho2Tv3xyovpss
	 dFvml0LnZb7JF0Qp/fCGb0FUc2MoRycjnw/8PXmUgpdA7tVu2V9rau3YaSqlVKFcmyYm+
	 neylKMHBI/pdK+OKl1OxhqTPOL3dyEHLf0QpMDCyE34yo2VLrW/xYMf/ckLzZPIXFFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CyNfnTSqtU7Nm23A/EjfGw6D8xu2gpUFh2O6lFuV+zY=;
	b=uGBfHh+4GDqkZVSzltc/6GPAAjI9nYLTEMD9BK2Wpm6Ip0j5TFZ8bfabAQNA+8h0a/N2
	 LWRf83i1Acih89x1wp7h6AqY3rsSVJtWJtwKOdSaz/Z/RXemwZVFuOms6e9pypuN6mcA8
	 sB+ne2lebR0fjpOaMz/FYIBVLlC+/TXZ480f5+PUbKYpFny4VQ0wQESWQ4fK6JQ/0mJrP
	 RCaE7G/mHXI5kb+SbyEHQfjj4hRGVTqrlEvTWB0Ht7ciFoqS3oAs7fvn4mSGomlTPyAad
	 PCAzq+TVsVtUlLUt6FzCZUQU41ZMWHPmc88/ce5uVLxhR2Qq+20dftiE6oREyn7jKDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HbOqf9Bx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T0o+0sbn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D59606A33B
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D59606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HbOqf9Bx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T0o+0sbn
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OQ1a1432557
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:24:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CyNfnTSqtU7Nm23A/EjfGw6D8xu2gpUFh2O6lFuV+zY=; b=HbOqf9Bxp5ph5K1P
	7zif6BvXM2nCiz/2xSml///NaCQNaLRM6fCKoOrvKeZ1zD/SS9idM6Hzdd0G/NHT
	RNASuSaLWbPxgA5O/e4N3izvYydW0uYC7a4OwxKmZs8FEWRGFnJ3mbh1Ck3Yyk6G
	wQuy+zfMTvqIn2oEui9nvx23cJkNGnywjvodKBLq2csZ9WNzpKaiouscDtbbL1mw
	Mk3EGQeC+zmycPrashvjLUAR9fc/0oEWRt0aQergspbfhX/tUi/hlm8aXTMtKRgK
	7mFI91qiZGaVFfkcmH8LyOFmOqMPU4Izjh6jHG8RtaNwzvDbIA9HO2j/T18tQwL0
	fkb7Iw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8nej-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:24:42 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9212335e257so11587616d6.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725481; x=1797330281; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CyNfnTSqtU7Nm23A/EjfGw6D8xu2gpUFh2O6lFuV+zY=;
        b=T0o+0sbnJJeLHFAmASAS5iEPBxUurm/Jwlv8hDv3QDxCOEZuyAqNLTUA9IGTbTyF/D
         oyY+DFt9jzU3Fl2Xpr1L5bLYjuUt5HionqFNbft/wgsEQA+m5XqnWHpwi951QTzmn6Sf
         IasKrEq9O9ANG2hCYMarTOfnayL9GoNc4ljeR7sIsgfYq1/StxKRz5DUPKzI/pqfMCH/
         pjai4b97D0dNJsjmze3z5QYpJ91TElwemd/ALXLPMYO2+bLs/D8dzRfAFxDlOChqaGuR
         tf1xu+XScYyvizjN5ItiPocarU/fmeoRehL0x1uj3l6hFUuHrSfH19XsA0+OeKgJxOm2
         SOMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725481; x=1797330281;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CyNfnTSqtU7Nm23A/EjfGw6D8xu2gpUFh2O6lFuV+zY=;
        b=OvJTGNz6ieOjmNeDB+611pAzehQMEUMzOBj78OBp03/7wjbC73WswmdCOZ5TCqIJ4g
         4cS6mKUXlOGhD2ht6N6cMlN5q/72pP22Ta1kA681Cxcyw1NbEkN6A0cVUNjVUkmPswnh
         IdS2SVXFVh9FeMObmZP29ilsvxCvPMw1qyiy8uSieKkoqnmW3uY6kW224UfaeBZOZBxO
         Ay9lkLcDtFh15LV+8oaiizpBTi7zkL1NfETlXhGzAqFMYfj/LURFs8VWyO60IAdVD1Dx
         6roqG5WM1JU+d9ds4I7RUhFpBcfA3Y3gK382PUU1IJAIjnzImgJ+QMc70vNt2qfiE17F
         25aQ==
X-Forwarded-Encrypted: i=1; AL+hErF415jyd5xJTgZxZyhA2B1omzWdENrK45W78ggO3eYFiQzUUcmlNj/g6beNANPn+zCcOquJBc9CnlQ2@vger.kernel.org
X-Gm-Message-State: APuU4Z8rt2YHiAU2quPTkOqJsCzwJYJhQyRAKye4bkXgOeM4G+6/4RK5
	lNbh3FeXvhOGGAgqyeez2l1MYhia23EumKOBDCWA9/XL47yyUbjurrXuqTxXBZ671b3YdwzDwQc
	2FvErrNNBsR2AT31Pw+s/sRhrDTc/RzklcQmO+u1Yu88uelxII2Yw/BKvo5CN+kIp
X-Gm-Gg: AZFdTZfM8O0ca/OOqRjvBODoaVQf+hTCnsM3Psn2Xdx/3uDGOXUrqROk9H5hj9ZX+Mg
	0B9tT4WK7UbAxfea3hEkIFeJto2Re4f7Bfg1ud3Q50ftw16JvHMcpFzfkB4ZpT3O8L4cmsIBG8C
	JRxVDYDR10wN2lK996PQ9i1urgDj+mgYNRshxmGZcgj0cY8l/V/2ssVoGe2SzBWGq2PrbuJXmbO
	IGSMaDLZmMrF3EB27gNdibIZReKa5nIjQz9w8a7YVJ155gmcKGFPux9WnXEFgVOFWKD0WUwc8yJ
	7a6oIP3BcSqaRoJ7iJ3LB71bQngsmAqCLmIS8e5bFaER9HasYl/+6o09V2DPd3O+WAitiyFiz8V
	KnuMK9hYG0RKvvmnHdOhbgv04xCEWAddERxt2bdeJu2J5RWojlbc2m8g9tG/23kzSk8rSChirCR
	kooXYuNAPmU8Vf3uiMzREkJt18MqzXUN+CSglIgnrG3A==
X-Received: by 2002:a05:622a:580e:b0:55d:36d3:a949 with SMTP id d75a77b69052e-55e389577a9mr198719701cf.27.1796725481000;
        Tue, 08 Dec 2026 02:24:41 -0800 (PST)
X-Received: by 2002:a05:622a:580e:b0:55d:36d3:a949 with SMTP id d75a77b69052e-55e389577a9mr198719511cf.27.1796725480578;
        Tue, 08 Dec 2026 02:24:40 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:40 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:55 +0800
Subject: [PATCH v4 05/10] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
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
Message-Id: <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=1696;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=AZoLtvzWytC6XVSQISqROr6dU3wL6kQxYH4kTBTZ2yY=;
 b=iP8F+5SOc5/Usu3KdThmOlNFFMwTCEtiId1/OQ+WFXZD1UvfWTqE11plbxDV1uJ4xmJSAIGNE
 gjwV7VKrQtCCJ6nHxrzfT7H2QkOHvV1PkyGBe+vM5mPlmJuQb3n6bcI
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX11HzBrumNGQ0
 dHLUEJR9my7ZQHSO1ZwKmcntA30fQQRwF+LQSbdYK7iRGwaZKucv2eZj2iARCITcEivxqkNDynB
 4WZyup499PTIfm8VMOTTl3lhkW53nFY=
X-Proofpoint-GUID: -QMljQoMzFn1xKmVIwAFVf4HhtwwoVAV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX2CShaCmtptxC
 zNcWRqNStUKitE0VrAnG8zEgYETLYIXVMQ17ADd1cWXjOJjIgjAuzhwwm0Q1GP2RxjytzHWB9TG
 oIxtPRQYLzs+4111GwZLR/e7kjmkfpGoa5OrdX2qIpMxkUUcUcaEC4TjSCO0iR0reuM+hSHQZJl
 U1kWHj57m+33Hb5q5Dfc7u4XHSrV0FcZwHqZu0N83d1Q5S1W3SMEAN6w02i+xFeTHfCjAhOocK/
 mdLQDKTJ8eqafWiYVZFL63bRXRoB/X008+GcCmsGxOIngjbANgFfyD0q1eGs30EmJ3B30cdgMS6
 HgOH6W7lMlr+2TPjtPpmByTunisaFEHrjUiU3Yu2AbpCGYD0Tjz3MWSZMH6qWNJIzOJthaF30/u
 j9BnGg+AoEFI+L6OX+sDZwE4F9mDmsDCYSj99sKCBrEkw2zkFH/dDJBZsWQdywB6WCoIyrqYdYD
 dcMUxckNDrue4gN7C8A==
X-Proofpoint-ORIG-GUID: -QMljQoMzFn1xKmVIwAFVf4HhtwwoVAV
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17daea cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=RSBLeK-T4UO3RqISSHwA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
by TLMM GPIO19. Describe it as a fixed regulator together with its enable
pin state, and add the CAM1 reset pin state, so that camera module
overlays can reference them.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
index 561d16b64213e180a375b1f73a7590a827f60909..86f1f86d633b5d9aba1e0638694c0fd8a88ae50d 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
@@ -221,6 +221,21 @@ pmic_glink_ss2_con_sbu_in: endpoint {
 		};
 	};
 
+	vreg_cam1_3p3: regulator-cam1-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_CAM1_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		startup-delay-us = <1000>;
+
+		gpio = <&tlmm 19 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&cam1_reg_en>;
+		pinctrl-names = "default";
+	};
+
 	vreg_nvme: regulator-nvme {
 		compatible = "regulator-fixed";
 
@@ -1251,6 +1266,20 @@ right_tweeter: speaker@0,1 {
 };
 
 &tlmm {
+	cam_reset1_default: cam-reset1-default-state {
+		pins = "gpio110";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	cam1_reg_en: cam1-reg-en-state {
+		pins = "gpio19";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	ec_int_n_default: ec-int-n-state {
 		pins = "gpio66";
 		function = "gpio";

-- 
2.34.1

