Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343297;
	b=sT9fSgtHuFJEryNFhDQytbkTdt12zojUhDQgz0F5Y4wVHrE8XbwTPE6M/L0RkV5YsHdd
	 A5k4KGnI0q0k0Clh+eX4qKtJvI0MzpX7EfO/dCPwi8cSG5XclOSa/8Gf8ED4/uZ/GsK5D
	 swjOIchMhx8YGgeb4td4Eg6P6LhN0MkghvH9fvmnCG9soKH5EoMFiPkTeur7cg/CM3PqR
	 EQvWtJLXq/2mfAybs4GvyLHWtBtCOFuK/r+L9qOptg0o0zzUhHNzmYVgV3HPL7wr2NrRe
	 vLVnWqISu+IopbIM1qFXqb4Yk6GngBXXy0K0E/pw1hFXsPJUwSTnU2GtuX+U8cIRtLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FA+cHCc3tGMIr38EZgVTZrzfi/l1wHBNm32Q3U/C2sQ=;
	b=5b62N4TqRTLn+fxdK1UITX8yl0FN4Rq5nrg7hc+IGnbINdWO1NOGT9+qumX1iOcVzUkV
	 HxukrLW4R0qxTtnh0daZJISew7Ocq47TiV1LqlOBOJMDLwuhHymbhm6ZRnaKEKvyxnVs+
	 cyaZ47ZmEjFsO3smbb+MMAtChhDyrQPAWLvrymH/dLArVYO8e5aE9LhA3HSa4PCoSy+36
	 x0fWDX4YIOyBxyZoQr2C8LFXuBgr2fN70ZXT5vUMZhQElSId+cY3q0FMC92mab4AGJN8/
	 JhdZiAMQVpaHi31H0KEdazZDOdDMGNDVEy8iXUzPGS2nVjaCjWLU1J4nhKzECSaqGcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Po4lgN9D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZgzho8Z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6608606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6608606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Po4lgN9D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZgzho8Z
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1bTm867052
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:01:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FA+cHCc3tGMIr38EZgVTZrzfi/l1wHBNm32Q3U/C2sQ=; b=Po4lgN9DvlZyTQBI
	SiIr89zQbgVUKx5yIUWhJTzhmI3PE1r4XXiXudJBjkRltQOg9iOFt8AgLzJwi98m
	lyYJsw4EN8Yy7XMcNSdJdZrj90EwaTKKZrEmKDo7RYC/rRvPj7uaZSOBGk1nBPh2
	HDmVQ2eVrP7WHd56ATv2LuBnNkRFRrtJJveN1JRR0+gOiYbODaOVXdvjvAsPmzdf
	SzAjXD68g8L646E8R/FAxm47fzQywKlPpacgPhGS3NJ9OoJWm2tqhmht3g6gB5sQ
	782Lu87j/PQX0sxbMVt62II1GeLDqtia+lhvHIq44oTsNRZbA9L3ceN6v/eLdy9z
	aAc+dA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a6ee-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:01:35 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2e7fa9fbbso474686137.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343295; x=1797948095; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA+cHCc3tGMIr38EZgVTZrzfi/l1wHBNm32Q3U/C2sQ=;
        b=YZgzho8ZzWq6dVgTed6VpRdq0NO+NuHH6/IzGefghtHUXm2Uso2qo+Hob5K/vrwEeQ
         gauj7nroQ7co0wwguiEccA3rVpOp+5/8HmAQoqFl4vLOkrAieJ76F6YslFtbF8ox6mXW
         hZ1z9daOWJdWXkFCalJ4kTyjfDIAZhzesjH2v1dLIEQONPER4TD3lgql6Wae/pbp6uaA
         ufeTzi1wWZXKhR15As5YkBGNDwpr8jB935wxPFb46bnxy+DSbdH4Yg4uEzP8B4dQhYkL
         Dhwg+yLwTZPCu0ETjRwjRwKwyUqkiwbZPzcR5jacwTRCLvliVHuudBDljsXK19BIdPTk
         5DYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343295; x=1797948095;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FA+cHCc3tGMIr38EZgVTZrzfi/l1wHBNm32Q3U/C2sQ=;
        b=RZlywwWXhOqK6GOsd2AR2zJ2R+TAJFQvq4p6q2X9ERColpb0F/33mVpQ4XQk7tcO0c
         JFxDOjhOTVEN8RC5w3V8c69/nRF866hYaKvnCaLPEQoUI24J1P4PoEAZYPB0lI0CnHQC
         oCDnTdkFg9+vrlcTIO/DSbW9LXlvSlx3NgBAkTHjd0PoAPEaTWt/JwfNYu64BxH32/rO
         lcfK/Cwtj0tCA8BcpvNvscgV8a8NINsCG4tnJvImGhyjeIOyzD7wT4L6/ucfdNeewnw9
         LP/PjcAoPc+Sj2TBTMfMDtF7WrHaplcQ2WuU2al7rw1PBmssiee+MW/ys1myHcteaF9K
         PuXQ==
X-Forwarded-Encrypted: i=1; AL+hErG9KwVuhwtU9CbtwFoLL9tDWU8Y3XrYLGPAQy2LjEkDLI5b+q/7RQlOK8CFUTh24lBalQaeidB4hPP+@vger.kernel.org
X-Gm-Message-State: AB4q+uH/aUqSeqft80us9QO9Nf4nDmnG7EzMm07dMsWHO7XPVkXIlGH2
	FwberigSYyE//1Jx/OEGmK/UcyQq/PVxhcvSkv157FQH5s/gSP2NwwOWwTi9ioHZhCOuIOmwe+W
	0VGWLyx5c2STjpCf2h95YuVFGzMSXOwix6GjiXR97QybIuulUuKYz+WmB90lzpXLj
X-Gm-Gg: AZFdTZeclwV5etIcJo8qRiHtks9JbLF09ZUZkBShHXwTuw4gGxhG2IiAaQptidWM1fv
	fFjMPk9FjakxWg8IsCTI08AF2IB3vqhCcaXwthQKr8WaLleiphWv7jd8hq9y1tIpIbXCsH+BBd6
	ZuUjRFJZge1wnmXTacxTDj7H90RZjpQTv4/6L6cQ0yB04pTaZY6IfZUN/6ohEgmw1oZHaLdP6z9
	hsl7QMlTxFww35pZAJxozXr+I2rGxKYno6SECFUstxl+jOxJ1gHesFMMVs9+D0hAVOllWUyn2cp
	jnZLLFdArsHkxQgTfRBUmc+jyoiTxw5IYvtyT4mUULjd9s6WTT7xg3DFFz0HmjZ0rTRCNnWAzln
	IY4UX6dUOwdvBlEpG8atX7aP063qKQL23NEm7F9YJAXAbOnJz9+DV5Uh/XOTHxqUofjzMiIn0jf
	72/eboAi6AE+iXlQSjF7n3DKZ30fAiK3tsyryWIRrueQlN05eInm99S8ezVucCxO8TN4i/GJqQ
X-Received: by 2002:a05:6102:2b9c:b0:7db:383a:a9b5 with SMTP id ada2fe7eead31-7dbbd550868mr551423137.11.1797343294874;
        Tue, 15 Dec 2026 06:01:34 -0800 (PST)
X-Received: by 2002:a05:6102:2b9c:b0:7db:383a:a9b5 with SMTP id ada2fe7eead31-7dbbd550868mr551358137.11.1797343294107;
        Tue, 15 Dec 2026 06:01:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040022fsm492499e87.38.2026.12.15.06.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:01:19 +0200
Subject: [PATCH 3/3] arm64: dts: qcom: sdm845-db845c-navigation-mezzanine:
 add the OV7251 camera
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
Message-Id: <20261215-ov7251-fixes-v1-3-b7811cf701f2@oss.qualcomm.com>
References: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
In-Reply-To: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1944;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=FsYoiHBna69SXFZaBU/GyeHU7jg4c5/GBGubmXnxazQ=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aih2l92/WgiIWH1l/s5rrY1tM86StfouzvCY11t85Wi
 n3v7mHsZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBEoqzY/wfP+XtLIuWs7pt9
 fVd9LxnxpKgX9WgxXIkp8juiOluC0y/zji132pqC1SH3nGJOaoZ7nXpTqrbWuCI+ybgtS2Ka+Qx
 H69w3bpHBiZ9z77CHqJlMPbhLduoZ4zdfN9y8OKPz5/rj3pmfhS0azy3xCLdY6xL7fF1XYtqCO4
 apOrsVZOUCW/Jju3al/NQ19flR9Fg1mF27PLVB9YRcpqdy01uVr7Offq6XiIzZ1HpBovDJqt8vZ
 7es+T+V5dc+lsVvcuJWHFY5vV7Nl79Px+LZuVWv9s00f/G25OqdMyUpdj5z/W+EiK1erjKzSict
 vn9Bl+xV0RRp2bJ0w4J9LnyG5hMuWUayzmtcy89XWrwPAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX4NjcN6ScvL4o
 r6QJa5diHDEWAXd/KyzS6aINljnHIFkPwFE5Q583Mph68J3rZid77M9apj/6sCRbUf6GnWAkou3
 es9grZyGBPMyncKaK6y01mxLpXp4drvssaScnZw2BUT2ke5DCfLEzAd5lhfY55IWsMcj2VyKcBz
 IUxaziYRJDuloDQTMik8g6ZaWfgrXMkA0UkSRsTgE5ZR17Ca1YjWsL4GnjjHcRjU7MUXOrGhS52
 4cbM72mBHiwnFhUVbfRvmIjkNXnz4akefAqm1jnaGbl7uhEOEPymX1LDShiS3E6Yvii0VvPKN4Z
 /o642z52StgfO1ZRf3DOdxTPMxZNLMfuiyRSXYmfty4+v3kPyTgG4Io6nKwGqigz8/+Q2EWlC7a
 EPG7k9sMAIpCfDKJyuFAfx/Nw88nHTCT+KR5dk8doJZmfHKTCdSgR0HHN1u/dq2iKEAgWDyUfPc
 nER16J1qp9BMF7BAISA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21483f cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=iTOT1lpNCEPZPS53HmgA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXxv/gbLk7MOFs
 Eq4UgiOFKpoJUwbKcwH7GHVRxM0fhzW0lQqUUq55aaZVe2pYd850Gm8hUE3M3jOBUl5OZABhUcu
 3wCLxaaEPD+l+gHYAKyXUeA2Po1gX5o=
X-Proofpoint-ORIG-GUID: RWXL-DihtlCQWuNoI1dgGAGdhNAx4OSu
X-Proofpoint-GUID: RWXL-DihtlCQWuNoI1dgGAGdhNAx4OSu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

The navigation mezzanine on Qualcomm RB3 has an OV7251 tracking camera,
connected to CCI I2C bus 1 and to CSIPHY3 with a single data lane.
Commit 80b47f14d543 ("arm64: dts: qcom:
sdm845-db845c-navigation-mezzanine: remove disabled ov7251 camera") has
dropped the description for the camera because it wasn't complete (it
lacked CSIPHY connection).

Describe the camera and its link to CSIPHY3.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../qcom/sdm845-db845c-navigation-mezzanine.dtso   | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
index 678a17c805f7..76d8d1ced3ec 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
+++ b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
@@ -27,6 +27,15 @@ csiphy0_ep: endpoint {
 				remote-endpoint = <&ov8856_ep>;
 			};
 		};
+
+		port@3 {
+			reg = <3>;
+
+			csiphy3_ep: endpoint {
+				data-lanes = <0>;
+				remote-endpoint = <&ov7251_ep>;
+			};
+		};
 	};
 };
 
@@ -74,3 +83,34 @@ ov8856_ep: endpoint {
 		};
 	};
 };
+
+&cci_i2c1 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@60 {
+		compatible = "ovti,ov7251";
+		reg = <0x60>;
+
+		/* CAM3_RST_N */
+		enable-gpios = <&tlmm 21 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&cam3_default>;
+
+		clocks = <&clock_camcc CAM_CC_MCLK3_CLK>;
+		clock-names = "xclk";
+		assigned-clocks = <&clock_camcc CAM_CC_MCLK3_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		vdddo-supply = <&vreg_lvs1a_1p8>;
+		vdda-supply = <&cam3_avdd_2v8>;
+
+		port {
+			ov7251_ep: endpoint {
+				data-lanes = <1>;
+				link-frequencies = /bits/ 64 <240000000>;
+				remote-endpoint = <&csiphy3_ep>;
+			};
+		};
+	};
+};

-- 
2.47.3

