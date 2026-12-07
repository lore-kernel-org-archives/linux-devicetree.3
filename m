Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619638;
	b=E+b2blFnybVWuaoh4JUxo/AoyrD38z/4GstmVMjZESF2/OSU0BYrSK7Z+8DH02zXwcuF
	 dMK8dLvG28PRqLBmADzgHnxzKpvvI6eYPvKyZFwuazZcXSef+LOvs63Jq0iYtDRKLFpB9
	 rsmCNFmLKkZYAsFzRZok2UmNTNornp/K7nbq9wewnvo10EjhYb9PKDe6qI3v+Dky/iEKa
	 vQPbjjELgGobPr7584ti1gQE/j115yDlJzIp/PkXP1qarqrZNvQa+R3IlTFW2BSDS3kA/
	 b+wzx+6kmfJqDDNX1Q/f2f8GPr0rFoNPfvV53n7zWmnwNN9E7UzDSBloYLvcz7lWZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
	b=VNUHBngtdpFWKL8/kZsq+KBeM4yrhtHrgxNsbUyfxVvEbNNrv4uy4ntSLfw49F3gr6jc
	 YOzGbWG3uXvMtrXdoAoBJZU5KET8Xpr+UsWqAYSbQc6q7CQTqyLEJoSTW3HXNTu6HoOxn
	 bLQxKPjBmCG3LiKLSCnFJOtUZYmDW6NFvNjETHMlZsWP/5dz9iEPNeBSD4rbnbwy9D7V6
	 dnPsoiShLTxsziACum+UeqZJ9grqAHIldbZjC+UGx++hyskJEFOKQdYO3KdnfaUbmeKM5
	 l3Y16rSDNrknezFSbW+Ja1aaYhHBDH67Y98aegRprZiDkCgFh0oVdsYAFAEPexNCEqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lR6iHcKg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fc6Kack4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BB3606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 05:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9BB3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lR6iHcKg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fc6Kack4
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746L7p1963054
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 05:00:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=; b=lR6iHcKgun9U/pQm
	NX0/a2eDppQ3bT+t0VFXrud6dQy5rqvSyO+1BDO8DSzJgHaUPRXEkw+zi+qsv5Ag
	OT1dzjMrj4cUosLyrumsvQSyhaKPLprDskvQtEfQ3R0aAv5K5c5UHYQ/PavZngeC
	lG4Mca6EBYuo215FAA1FKsZgUaMdtrfxkWkpwcbuAc55MNpTGx05VpZLhQI3b0PO
	7glVN77FNd4NkRWKv8nJf9JQyrUEB1JnFK970cyQTr5sz2JvyDLTMBTVKG+SsUvx
	F8Z/4i37c0xF4/G+wjifvMs78OcubLsSuBhlxtKJAILahfaH+rxDshqmeW4Hfpfw
	G0I9vQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs5md2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:00:37 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1e7e3d078so19034175ad.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 21:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619636; x=1797224436; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
        b=fc6Kack4vBd244mNOGHLLk1cnSSxx3e7b6XfzikVDYpTEfx5r4igDRgZcLzFdeNOJ0
         FSF6NLvvnV+R+eEvMVaoFX/P3NeWwVddsPLJqjLYE1BVWTn9b9yJ/w3o8kfCr2ux44yK
         cuTEH4wMV233Qv66vwnA8Q6YxrHt6boBvGBVmGfi/fn17oAZXrNGLEeFt0p9ZIdjuqbo
         EzUD9HRcbWyOgqIjU+hprptyhjInDbii8znY4cZAHjdMYhdVM932+MmsHf0Qy6gEZgAf
         6HfUbheLfYEkcUSWAkCgSP2ojMPlms/dqLBUnSoMdCdL8Ki/5NZdx1NzFG170yOiaork
         SWaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619636; x=1797224436;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
        b=YzDBtYzEBhBrGoWf3ZGC+5I8Tz2OVprkj405bAHnSWIfSNIVEQnscIV964ffpr5lcU
         IXZyApyy6pNKW2JEmJt1XpVNtwxJJ/KFzSGFtrzgnTqI8w/kv5+GCrCWCNjiBVsjmKYy
         Dm+f65evzfO0WzggrGrfBhKbe3WedGs5ETPjqEiR4t61yXIfOTTXe4pC45bWHukBKjp3
         PxlQ8F6822U9yjKme/5SWHHLADj4fMPQCKOzIFizy2DqlH7Rbw+itMe1Uii4qAWuPTCC
         nKS4Vj3JhBtQ8s25HwwLr1h7Q1CcxkzUrTd8BJ4xlmFNoTBQkqo09h2HJlJg9ADEcme/
         PwWw==
X-Forwarded-Encrypted: i=1; AL+hErHY20zrmdyw1CB6Fx70yS/0cDKQYV1aSNNg9lL3HKyQjAbxlCeRIflqp+wVeGU7ixUp+dqenIb9q8tW@vger.kernel.org
X-Gm-Message-State: AB4q+uFok87X75nGsPLtD3IYLiuCuPLSx9rnCR3i6IQaBA3Dac9G7HeU
	mDY8lj8lPANzhPUiIYUQcpxOonjXx0Ju3F50LfdmPNX3R2RSN0BbOa8IrTvHDf1vwun12J3H1pY
	aB9PGZf47p2YiB2KY3b0PpVYF3N4af6YNb8AaTw/uXWKamXmBaUuxw8bkazpJPwpb
X-Gm-Gg: AZFdTZcoFE8uN/xgXAg9C/pff1YwFbjw6NQvxO1YNpVAzQApJ1IGAMu6PYC/nFmKkar
	hoULDpUgfxqBnUqWLNxoXn65RflBISmsrP9/JYpUI7AwjfGY2qp5AZfIZ9nnXcHlVnysO821NQc
	0zHmV2ubfPF/8lo52BkCl/P5IrIuz+A4UwiRJC0ZZDJv4UPp5wECLDvlNzZPNa2FhuQ2UvH6v/a
	Vf3xTLgmdjJuTFb5qsCNeg0RH6bnp7u1YVVh0PP0wtkka9oXWnYDnMH+tnhpc4JXHuADFwzFMp+
	+G9v4Fz+z1lp8Kf0KnyhwVzG79/q9Vh/2AEWUkYriqreUUry3vY+A2wKfxb3tVuFWLIxLF/dUeC
	XSqFs8OdHMceFcDRGvI1KU7qzhO4iReMdpmZ0A+RQRuJ6Rpgkae+mktYfSCGqaFQs/+j00wAUjp
	2CuXG2G4zRPZnTbjZ2BBi0vBT45Uds
X-Received: by 2002:a17:90b:4404:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b5e0680dfamr8753331a91.32.1796619636229;
        Sun, 06 Dec 2026 21:00:36 -0800 (PST)
X-Received: by 2002:a17:90b:4404:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b5e0680dfamr8753281a91.32.1796619635696;
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm5099509b3a.23.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:25 +0100
Subject: [PATCH v2 8/8] arm64: dts: qcom: eliza-evk: Add native HDMI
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
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-8-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3266;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=toSudAqPceXP/FrLYK9rMDL/o7I8z9+YmJ8HrDCGs0I=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1vrnTTtfgUMV6zz2BaXUHQcFIyctVF5cUDK
 H/6g9MRQDmJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9bwAKCRDBN2bmhouD
 167gEACJc5JMmWGOlf9619aPlIaBZWGF9RMFvZMLP9A3w/zFod4PHbPBXrvls0bEadpGNrTAeMW
 /ogVv0S/Ch0du36wFl9TY/nZGxVoLo/J2r2ciOhINgWbt8p4y3I1XrNi5a8+vtywYrTxIzYTQhQ
 9FDT7x+hcpmbzozH8f97BYJ0dSorcgTD4SXOehbTwdo4vzWoZ/836z7cCIv5DIhY4F9CdBcO3RC
 3udZOE/6j2Uim3auSXre1co9ED74MDJlA4+VU27J6P0K1mgzjyLadYM43H//tr8CScaG7dEhu57
 ae8SNAbIRo4YMDeG50cBTihUwEa2cjRz6n9+t4TXMhISrOIX+LHOlepyUYLNaLapiSN1Bno0Alr
 g5zfUAmIUPYmnY0w/3x53OQ2nnGWTXmHdvxsiHZoZud0ae/KNUN5dPl42j9k9dxGv1svrzrHExa
 AYsd6+Ij2FerYr6xDDSH/cwYKrEnAorNrBpWrbMEHXTHe/OgqiRcaiBqxAPE4VtQU1OcB4c8Jo7
 lL1UIqwYw57Z7GiJOm6TsixoD538MV0cWwtejyJyr81wAoekcJ8tl/so50L0AOGqd19UqmBf4Ep
 3Th5Ol8BrtHn42vqTTCyCoOUPdxIV5JCBDvSvO/jWt2urlebhFuSbViQ3NZiYFJFYp4W68vYi+9
 vBEkMjF3ev1kNew==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXy36pC7+0hHXR
 L0y1E+8ll0fQKvj5lwOCHFoYhjtZ2U9bAoj7kAFpxXNuhZ/i/9cW/3KNSGo/xFK9GaSbMR2b/8b
 Kd+CX7dSiJcyyw1moJHhcr5BWaLo72DxqS3TI3ODCG5YJERLP91p7xkFNEUkuWVagMJtwFIeJvN
 u16cs7UjNfHgqT303JfS1yENQ6LNCk3xaXBNUTSpMifSFUtX4vXgtm0dasXrCLHyW7HRmYBs3aQ
 UwIoLlqAt2VGZMJuPm/fiSeLzuZnDLgRWbvz5xTmSBxLf8TkQlpIzzmupqVGtHZppmwfuq8vRM5
 QuhHfXvZX4JHNUywajjt5/l/jcEhtqBs1BmfEiHSi1UYd5rqdbkO52SKq88J2Vm/5vcO7WjYIvH
 mJ7TlzcDnQcSNxgb/F6AD6AWyB7nhkS4+9wuI6KQ+qwfWA86AM2aYPd6Zau/RhEzaRBjzZ/PUBZ
 iVGOCV03RgM5d4bzRXA==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b163d75 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=zC-t_P1c5xh5SWU2YfsA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXwt6/NGqp6tiY
 zl94VKJzSmnAOQfe2VAzZ5Goj7eiYl2nPOS8SfBILOhT4eiXQ8lRoJpGv1oamkk/5HnvMoVxaRT
 TCiWAcogjz2nF4mvPew3rjlXHxbpyh0=
X-Proofpoint-ORIG-GUID: BpkfkOFXJQXNyLe_tMXmn-n9JKj0tSJM
X-Proofpoint-GUID: BpkfkOFXJQXNyLe_tMXmn-n9JKj0tSJM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070011

Eliza EVK comes with two HDMI outputs: native eARC and via Lontium
DSI2HDMI converter.  Add the first one, with the 5V power supply.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi | 103 ++++++++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
index 02e58a4bc91d..5807402147be 100644
--- a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
@@ -27,6 +27,29 @@ key-volume-up {
 		};
 	};
 
+	hdmi_5p0_reg: regulator-hdmi-5v0 {
+		compatible = "regulator-fixed";
+		regulator-name = "hdmi_5p0";
+
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpio = <&tlmm 184 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		pinctrl-0 = <&hdmi_5p0_state>;
+		pinctrl-names = "default";
+	};
+
+	hdmi-0-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_0_connector_in: endpoint {
+				remote-endpoint = <&mdss_hdmi_out>;
+			};
+		};
+	};
+
 	pmic-glink {
 		compatible = "qcom,eliza-pmic-glink",
 			     "qcom,sm8550-pmic-glink",
@@ -249,6 +272,34 @@ &pon_resin {
 	status = "okay";
 };
 
+&mdss {
+	status = "okay";
+};
+
+&mdss_hdmi {
+	pinctrl-0 = <&hdmi_ddc_default>,
+		    <&hdmi_cec_active>,
+		    <&hdmi_hpd_active>;
+	pinctrl-1 = <&hdmi_ddc_default>,
+		    <&hdmi_cec_sleep>,
+		    <&hdmi_hpd_sleep>;
+	pinctrl-names = "default", "sleep";
+
+	core-vcc-supply = <&vreg_l2b>;
+	core-vdda-supply = <&vreg_l4b>;
+	vddio-supply = <&hdmi_5p0_reg>;
+
+	status = "okay";
+};
+
+&mdss_hdmi_out {
+	remote-endpoint = <&hdmi_0_connector_in>;
+};
+
+&mdss_hdmi_phy {
+	status = "okay";
+};
+
 &pm7550ba_eusb2_repeater {
 	vdd18-supply = <&vreg_l7b>;
 	vdd3-supply = <&vreg_l17b>;
@@ -323,6 +374,50 @@ right_spkr: speaker@0,1 {
 };
 
 &tlmm {
+	hdmi_ddc_default: hdmi-ddc-state {
+		hdmi-ddc-scl-pins {
+			pins = "gpio6";
+			function = "hdmi_ddc_scl";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		hdmi-ddc-sda-pins {
+			pins = "gpio7";
+			function = "hdmi_ddc_sda";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+
+	hdmi_cec_active: hdmi-cec-active-state {
+		pins = "gpio46";
+		function = "hdmi_tx_cec";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+
+	hdmi_cec_sleep: hdmi-cec-sleep-state {
+		pins = "gpio46";
+		function = "hdmi_tx_cec";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+
+	hdmi_hpd_active: hdmi-hpd-active-state {
+		pins = "gpio47";
+		function = "hdmi_hot_plug";
+		drive-strength = <16>;
+		bias-pull-down;
+	};
+
+	hdmi_hpd_sleep: hdmi-hpd-sleep-state {
+		pins = "gpio47";
+		function = "hdmi_hot_plug";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
 	sd_cd: sd-cd-state {
 		pins = "gpio58";
 		function = "gpio";
@@ -342,6 +437,14 @@ spkr_2_sd_n_active: spkr-2-sd-n-active-state {
 		drive-strength = <16>;
 		bias-disable;
 	};
+
+	hdmi_5p0_state: hdmi-5p0-state {
+		pins = "gpio184";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-low;
+	};
 };
 
 &pcie1 {

-- 
2.53.0

