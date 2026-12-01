Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104855;
	b=eV1I1tS+NxFYjPPDelbdKpKI4dTF7KMZ15sv1tsnYTCmPxNkkM+YFR2PBhhEWT1Q33kJ
	 JqaIegtZYECF/G+vW79yNwvPyEDARJ+oaoFqYbcSK0a9jkIzybEXAX63catwJQNwJ5+DI
	 liL4m0C8fhjsEximRT8KHVArCQZlhhL4v3eLKZ0CRs94fAlGc++KgAGqo3o6B/MWC78Ig
	 Q0T6J8FLTkgEmSmZt3hdeMLPfgFbg4CBR4pOyStQ0FSysIiL6FWc6oYVIFITrhiKy6/j4
	 428dOv7jJg3/tGKrWNAOc3CVV4qCE8jCVQihL88Oibfu3YgmYMSjiLzQvj8T42hsffQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QCbufNtpYnNYfJQfofkiZjVZPWszPohfzFK/57cftaY=;
	b=pgdArd+9K1mNMGro02sxWpFWMQw/fuzySo1iQyQrZb9GDxkbyzyJ8aRmLYN8tLSAxF6/
	 d+4j4j3Ce6BGOZD4+rOVfUnQSB3Lwtzw5e0VZPlljwcuNfrzFunZ7n+0so2wyiPkX929v
	 Q0hQYVGR3uGTGvgiSh85UmXeHaPefik5TYXTX42thJjGyIpELassS1ZFxguHLq3mvV12o
	 pncy+qGxpl2vWrhl7Pypfh8toLaLwClGMknFSq3mkel3fYdnHVIbv8TUegE7PWD+H+PX4
	 h58OJqJmQv/DM1D7RmnrD2ne+1YPMnxIWRnpkYWW0D5tj9JOsXyaTvP8TifE3pjkGBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmG6F2KM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5TX6xIi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C661E606A32E
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 06:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C661E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmG6F2KM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5TX6xIi
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L8Y1024635
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 06:00:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QCbufNtpYnNYfJQfofkiZjVZPWszPohfzFK/57cftaY=; b=lmG6F2KMT40mLeIQ
	JD52F03WOBDWSk2On3qbA5fdpH5rOnhEflSVj/3MR4gpV4zxShU7TeC3l0ZBdDqy
	aKDTob5gCrbcQQiIKPSVf6c3vqAWPOo0kT1gpR/9zHZiWKkmZr8nwf1pDGs0fI/0
	ZRFhQjIb8CJxr/MErD/iK27DByaKCNtfLziX3mCvDUkrRfueHSxJGKoF42nVbgDE
	bcs7wL9BQVCZ9gB/KGapXIdzCxglihj71pCk2R4r3+WdF1zYNWOAOvRk2hk7Uy+U
	N1t1OTfyxXvvEbALDyW0fPrJN96ttolmR5O97+OMmGosm6O7X79MJEvB/c+cdx63
	3lJ6BQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgsx4e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:00:53 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b69b8c6dd5so11098485b3a.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796104852; x=1796709652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCbufNtpYnNYfJQfofkiZjVZPWszPohfzFK/57cftaY=;
        b=N5TX6xIiilznojvQGzW/mDtTfqWnj7Xp+4+i/Fvov2z1L9ZWx7yuvH/AOY+KMvE2nB
         3XPbHcnVyc3oTGcGTwn6Ia643ITGUBJhOG/iWltcQyHmCMVREtCqb0RybtDOQACbWLCq
         7frQ5FQD11Cq0HF8Nsobt3/6bL4mhQOcA7fU2Px2v+ht2wheP9hxu1TcP7QEAW7WgD3+
         QSHVQC/Nzo5CIz/8D4ft3rrcsSVp5AgAkrWgtWv8gBnOBQ3D/AEOBcqmTCxdTWCG9nTX
         e2bJ/44FlZtF5ccTOuBBE2/JEbLWpgSl/yt/ojSmuQRWzBBOU+C5S3MN6ONxYRooYZkR
         5n3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104852; x=1796709652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QCbufNtpYnNYfJQfofkiZjVZPWszPohfzFK/57cftaY=;
        b=MpZukgoWaGcI9pB+Xj5JvVvBRk6PkHDLsVtDdfMBtGzbQ8WSkQOoAGEZq62VD2W1Ia
         LtTgK0ULJgi0BgwM1FSbmRrFcVho2JaOQx/WPdKK/B6o1uchOwXPSJXl647BhRUJZufm
         ZEbPvFmbgmIFB+6mVNPV9uqDgSUTnI27xXJ4n/rkEE03YX3lQetXIaF2DFF+zP0v7eJA
         FQ7y0RG87f+hEyReRTYV4o+ocwyKFy9+rJ6Fj5vbpNPu9168v74OVFFnmTmvyIgKcdo7
         j5CIK0wQSxHgzszf5YctB6aVEozL7b9Gkh7DRYEC8fzAyzZduXx5yBOg0kQVDcOQdDH1
         +nZQ==
X-Forwarded-Encrypted: i=1; AL+hErFSWGxg3+DVd2l4iQulebVGZpUZDl1HfsPssLIIs7VkYzAQt1H+UoE+gcQgxp59rDizBMohBaeGpduZ@vger.kernel.org
X-Gm-Message-State: APuU4Z8I4ErL6sxnGo1Ri4dRKyZUemVBmeLZiKeMbHUGHP+fHtb6NHQF
	u6s1y0uDy4Lz3HRKS+ClP4Ymy41k5P73h4W/MA/4ZWsPtdgMXiCvon1f3UY7ZFuGu7eSIjaI4CI
	/8yHF+gmXbJciNiWZ4EF2wuhm98ZhHfBjTC4ondqp+Qdd9dnhDz2O8NhZJF9AZN4=
X-Gm-Gg: AZFdTZcwWZqJtXyd9hc011rz5lQaRFQzlXWcRJ6tq7U1l3qbZmjmQubphBdSOajA5C/
	kD5/hOvzH6GNDYXUiUwHIwh0kanrOFX/tRAVGH7OUaq2mHWDYQM6ISvt4KMP+LbjIIje0Uljw8l
	b9hkhhG/5D6wNk+Vw/mygmGcCvB2ZS9c0I5oys12r3QAFDIAYn083ApQVQ4hv7fHq5++AfDrO9f
	0e1eiE36Cx6h4utF6yiER/gN530FnI6VmxJhksZ/QHULR2Wt34CC4vkfgK5NvWGmZBuZQUvm12H
	56L1JR5lWA7wXn8BZTZwsmE/OY9FeFi3cYpHe5UufUY2P5D0UYMLB7zg3Ho1pERz6bCV4hQBkGX
	OwmE+z88afYEK67LuTOIF8dwQZyLM0xKA6Mgh5QC1xR0f5XIDZnsv7IGnYHtURgrapL6M04wKJa
	LV7rs=
X-Received: by 2002:a05:6a00:2d06:b0:8a0:2cfd:87cb with SMTP id d2e1a72fcca58-8c87c862139mr33941722b3a.43.1796104852493;
        Mon, 30 Nov 2026 22:00:52 -0800 (PST)
X-Received: by 2002:a05:6a00:2d06:b0:8a0:2cfd:87cb with SMTP id d2e1a72fcca58-8c87c862139mr33941690b3a.43.1796104852033;
        Mon, 30 Nov 2026 22:00:52 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d329855224sm7332305b3a.38.2026.11.30.22.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:00:51 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:30:14 +0530
Subject: [PATCH v2 3/3] arm64: dts: qcom: qcs6490-rb3gen2: Fix power-supply
 reporting on batteryless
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
Message-Id: <20261201-add_dc_in_support-v2-3-ce0714828365@oss.qualcomm.com>
References: <20261201-add_dc_in_support-v2-0-ce0714828365@oss.qualcomm.com>
In-Reply-To: <20261201-add_dc_in_support-v2-0-ce0714828365@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org, raj.aryan@oss.qualcomm.com,
        kamal.wadhwa@oss.qualcomm.com, jishnu.prakash@oss.qualcomm.com,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796104833; l=2153;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=a0ufMuBn0VVB3RfA59nXmnYO7Qe1QSzhEI9xLWHV/AU=;
 b=oReNl3O8RYk1Gb4s28k0kTVaBIwu4b4Oo5+vp6zrwneLhKlD/+NBilCB3q7xFGWLVzYNtu2SQ
 F6ZnMvFXvuMBaP1LPf3yLvP8LK50L/L2BboZkEQhkg2sb0tO0KS3Tqg
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfX4kQnaahynzH7
 DOLeuZmACr5Jt/fcxcUBUvkdbS/XQJpOOGt4Xtbkgcel5h7oHIseQHtL6dxgJdPQaWRlW0+5nIp
 DfjCg5hMpcJaddFxpxnOMoM7fPVZdxfDcMUt07ohWH2SVR45sd6Y7N1em/x5Y2rMvymS49bqwYQ
 odDhIoi6KZehSuftHJokqcPjZVAM35+tiDxXmU/ZJGn6yA/H/l2Qd7hOmnvo61qbyJbVglWewke
 cBQexs3ieC93yMxU5pw4itUvUZ45CyeT9DOwTklehvcRpdPyLqUaQfxu8rtabIFLrMITEQQuQr3
 7wETl/yPivrjqWuyYf89HF9UbTRWyBnQ4C1jhKOj9DEVaKRlBEOI3xO4Ele6wFKs/JI3ztEPlq6
 lr4nDXkakwY/PM6q3Xb5GkqShFOfTOq+qKQlRWfSonv9N/IQG7oe8YARYk4Eeyy52rEnKZPngWl
 T6+G6ZyWJDkFJNV69Yw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfX/ZLpJLYQJUSn
 DhFsTBTPgW0vJJeKbQCEtfoep+kGm3B1jdlhmMoNTKklsmaLTd987BaXJCCDljPZpPslJH7uarA
 zDJYywJErR8MbQccWFBbq846tlbixfQ=
X-Proofpoint-GUID: _jEmlV1GMOyjJXih5AVLX9QOOybbTJnW
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e6295 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=uiRv6oxWlIJog_gQAfkA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: _jEmlV1GMOyjJXih5AVLX9QOOybbTJnW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010023

The shared pmic-glink firmware can cause the battery manager to register
power supplies for hardware that is not present, resulting in incorrect
power-supply reporting.

Restrict registration to the interfaces supported by these boards.

Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts                  | 1 +
 arch/arm64/boot/dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts | 1 +
 arch/arm64/boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts     | 1 +
 3 files changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 682bcbc0b466..f46e1fd48d34 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -195,6 +195,7 @@ pmic-glink {
 		#address-cells = <1>;
 		#size-cells = <0>;
 		orientation-gpios = <&tlmm 140 GPIO_ACTIVE_HIGH>;
+		qcom,battmgr-interfaces = "ac", "usb";
 
 		connector@0 {
 			compatible = "usb-c-connector";
diff --git a/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts b/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts
index caad57b79c1e..0d701919008c 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts
@@ -70,6 +70,7 @@ pmic-glink {
 		#address-cells = <1>;
 		#size-cells = <0>;
 		orientation-gpios = <&tlmm 140 GPIO_ACTIVE_HIGH>;
+		qcom,battmgr-interfaces = "ac", "usb";
 
 		connector@0 {
 			compatible = "usb-c-connector";
diff --git a/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts b/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts
index afe184687f19..bfd89ec8e687 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts
@@ -86,6 +86,7 @@ pmic-glink {
 		#address-cells = <1>;
 		#size-cells = <0>;
 		orientation-gpios = <&tlmm 140 GPIO_ACTIVE_HIGH>;
+		qcom,battmgr-interfaces = "ac", "usb";
 
 		connector@0 {
 			compatible = "usb-c-connector";

-- 
2.34.1

