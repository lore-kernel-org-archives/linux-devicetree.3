Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140092;
	b=LoZ3yjUhnCg27nMxEyXB19ItnOuvAV3gDxb+ROcRErMvt2e3aPC0/Cmv943DVlMDsnrm
	 9WdkfzbjqftbxK6Vp+hNqtTwz7Izra5aMeGdnNCvbfnIxqylF58eKfssjYujp8QsdBMk5
	 v2q9tCjepoFINy2CTKZlRVPhraEF0gFdcud056WDQJpoU5Khl2Mbm2bu/GcN7xPtkli5B
	 Vj2F/e/XL2EHjmWnscPTWvrQ86RBhbZERJyQ32fj/8XEK4U9OHCZsseOVCkcdQuwacadl
	 Q5hW6QTYbHIT+kErMToB3SSqd1cgDume/y4TjkAVTZZkipuuB1vntFkSXe3eVaW21AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tGuN2q3tHX7IXoYlB7xfNGeaZ4WE5vNjyKGIrDfQeY4=;
	b=J/6QoDTzPl5utNkp97weKTyAJVQMkxiGJqqjuZ9RgQrtWZ9Vi8xm9Lj/IxHEMRou/aBJ
	 A1ShEIrO24yG3MjZnNL0MU+jBhazL/4fVE3DruOStLbJFkAgSnKeSIL4DwFugM1kxQYIM
	 1RY7RzQwyPOjjQIkgHBE+o0nd3N9sTfTqyqOp6s41s6GH56NuUO2ucOdmhI8k/iD4YN2C
	 Gj8xPLKAdwGNFm8JlE1Akq7km6A0QjyaDdHC1Kic0mptYzdkeJBmOeXkJodSi4iAJxoZY
	 5ei24DWMwBzQpwmBjKz2Sp45H+l6lEr/8lxSDvfVB3L8eIGeTSdminjF2ZA3jXIiX2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QyKU0axm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B305goIs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D54D606A32C
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D54D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QyKU0axm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B305goIs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F883w2103068
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:48:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tGuN2q3tHX7IXoYlB7xfNGeaZ4WE5vNjyKGIrDfQeY4=; b=QyKU0axm/izqkqn8
	ywux8aqDzf+DJcMxLlXt24W9Rr+St5PwlRM2+7XTOFhNAVhdq6FX66L/w4hHshGs
	zmX+iCjw0l2WrvpvK/3eHCZmL0eCWDXog+wwujjORqIdxK50N5l57ZlBNaGMWWee
	ytjuraWHLZntob/vUTouJrepCTysSI+cRuW/qZ9U2Ot8LHdUe3jFzFSLwlpyF4Yo
	2dCH3kkgmICfjKsYrLy22L/vbLaID4NyjV0JzJgvfrPSsw5ccoZIVz8cOr9YRKP3
	Hk64mGM9/Qt0apUVvZdL2b03IUpiz/MG7jegcBMtf8bjCNnXaclgcAdm/nplCDxt
	I+mlbA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tmc9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:48:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so2043763785a.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:48:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140090; x=1796744890; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGuN2q3tHX7IXoYlB7xfNGeaZ4WE5vNjyKGIrDfQeY4=;
        b=B305goIspqxjMr2pHSIA37E8gCo0i6SWLJAlxi+luEPl7QjMErm53Gsoxn3IxdkJCY
         MhwxZPk5RjKx6gOFDsjOhsynU00JTAE+phAi8nBfms9HaRhav5MAuPM2LXrS79CDSJfH
         LNXTUMM/IFZxiMIePR1Dq0DRO8MLpXPig0gX5gMnk63wrUfcX5cWXHWvhs8cK/aFYxt7
         kgtDDiS7d8gOuE4QmXqv5syjcjatPVjiDdwZECrOG3v+I/QVfn4tYzQwK1PI6wQa5rdK
         epcQncfcWj0c2u9qCcgPkVYW07DZKYoVZmnbYBOmeo39gZZcpoLPB17J8V3GMtiEztmA
         oMvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140090; x=1796744890;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGuN2q3tHX7IXoYlB7xfNGeaZ4WE5vNjyKGIrDfQeY4=;
        b=CngmfxhRzUdGtsmLft4/eLJXR8Le2VlEzHxGvhG8vZC2lryVyYlKQ9LGUBO7VlgpUV
         P3MdfzkVaUtsd8jJXvKBOAOQt0hqu1ZO8sW2tguIybov61doqhoiI+gKv1llb2q2J2dT
         lTpPNPRF/9ABzvknnaUScZ8XYmBV4pnWeGqIBhf5i/bHgJ8sTaz6F8Qv04QnHmIBm0qS
         3Joz69vrHY2aaH5/Fz9OBZm0XgYktswgV7oyCUkzTPLvGq73pKQHDOxqDbrs3NN6fA5U
         TI6jHfH9EtQ6CPlECseEJeAxO0MVoqSKBCJGIULHiX0o1WgA7yGbCjLN1WvhetxJyOwN
         9gHQ==
X-Forwarded-Encrypted: i=1; AL+hErG3o8VPgADKCH754VrrfehR0T7mN9qFk2y6xVL8922MPSEE6Vvvtf0+T+xjpFzEkOVcfZqkaEgwzwHl@vger.kernel.org
X-Gm-Message-State: APuU4Z8YPgPr6Q0U+NsZHFBrZp28DJrgvBujsV32SV7Aa62Ayz/mYY18
	6WaxUa6sbjDZElEfMwCVOZuwGkyYmK1FukyuXrh+Jy7GLfVAKZKO2GcjQJsK/AbHR9tU79Wf+WR
	LxQi5FWx8WbYrz9pP38MggqHBFSxmbEqZOcT7wzMDLUin89qwTvS+xWHYLa6iHNdj
X-Gm-Gg: AZFdTZfSsMVyrNjwvTR702tfDowMKsfKEUI7gPK/+TXgghSxlav1YMZ7hee/xrd/tdg
	sLlVBTPX9BYz8RHRZC/iyB2jvUcfI/gl1NI34ceabuFKuKhi2KoxS6LPKjXkL1YwXJ3ll7kFz9f
	bomm/uTbfLF+i1rGHS81aKzVBv8Wf4yfwW/YlyLyUsqB5UtdZJYhPLhVnaqbSZ4mqHWgo9wwX/m
	RBnIHQ20/R0EwxZFp7+JWfFZqivb/W1SqHUiO9OC7sdlfJR/s3Q/JgIyoeSc0ffjpITMuHJAst0
	opdv/9IeaxPw9G0iHXG16IhYvisJKJnMveZlYZGzyeoAYMTOc6SCsNEIu3o2yfppdtVc/PfIh0h
	I7QoqUsbt08DI51S7oab7mVwMXqV6Ssv2/3KV4dH+TRzOXvKuaVngLquKYs1Hx3/SCQwjoNzc+D
	H/KKPkq4c8CwzcRdllw7HyHBjMPBThdVM0vmXUpyq9IYgLmvcbR5g6tYGjUyv7h1Y=
X-Received: by 2002:a05:620a:4551:b0:93c:2c0e:7ac with SMTP id af79cd13be357-949bab3e8demr6533790185a.53.1796140089736;
        Tue, 01 Dec 2026 07:48:09 -0800 (PST)
X-Received: by 2002:a05:620a:4551:b0:93c:2c0e:7ac with SMTP id af79cd13be357-949bab3e8demr6533783085a.53.1796140089157;
        Tue, 01 Dec 2026 07:48:09 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:48:08 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:47:56 +0100
Subject: [PATCH 6/7] dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: fix the
 pins pattern range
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
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-6-4cc1a5c7ef72@oss.qualcomm.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1196;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=McARMgPn+CMdqjfGnsd1SxM20iwgMetAGR3f1sMYjlQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwqCM1x/pqMIkcePUFC61EKRTNuNo0+9HEQT
 9/8+XVpoCiJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKgAKCRAFnS7L/zaE
 wxsQEACoxfd5nDaxnsrxUoCxfRZxfblYKi5T/NoJXFavqRRMEu45HhiPvJ3kt1p3MiEa4/lE3eq
 t1KgkPZNK3u4WZTVEKIMpeRaECuk4AzPZQrVh1G5dzbwXEaAup+EFRyG7w0yDmZMd7dWIUgbhMV
 LcoOQb3oALcHlDOfitpOcdS3bbZNKwJTf/sivjy+OpwXfCF2Vbf7UiuSuiHsTvnQX/ZYdBETk7C
 HizrLktMHkBxfB+mqMdWahRS54GylmzBxwZZESFOB0f01fpRvS8loacUCfnK1+ZP3l9tB35eqgK
 xOSCglY9DoYYmF7Y/w22SFf/ZZ0xKRzp2WuxK+c0vX6kIE5wd5dJ+X4kIH31SL+tY3JDFo1ihRh
 xrVqkt6M+QMOCbj1xZwkBNOWkBR9BlcXJUANGO10t9/xXXetPxxMntahNbpfSevggRROJvVig/f
 w6nE7ZdueSfRc4e+/o7T7E7qqYMKF3dUgwizVvOG9F9H9TU3RirfIm1y27FhsHcWh7WZF5A+SM+
 cW176lpkFmdQx4g1BNI87ViTrl+DQcQsm4S5irwQVn6tOoz3aAcrGB4QKqidNXDhzFEe8hmRYQE
 8ghAj/zzT943cTqBX4RiGuMJoEtDpd+Id+i+x+qWTis0lI+g3noAzqtX93vBk8QjTbCQpz/LP/A
 rxhKUeVEbHm7SUA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX8RjhNV+hAsyL
 ZIxuOcAyqPr35n2wCeQJs6YFi90SPaKGk5cbRK07tXvvA9hKmk53/BSWgZXAwgzJvpC3P5j754m
 jyQWTePSXkhteLI70wQtNf2qXbx12fNG6lq3d0WCdMC5izyt24cYj94xHIW5CbMRXqENF0IaqVX
 j3nftBxikrEzmWPmxZ1EsGSO7Oo2N+FBVCD5dTb4ICBKc2JEChHg8yDGr/VTNNC4Puma8wqWYdY
 DEQhl7xw6IlU9YbxFbNOClSf35LMrdh2uL9aORu0d+TfvLKyJa3s6mgk8zlHIaOPDcqv9BBYLda
 FAx0nlsxouJjwTuG5Pq+DZBqbPSyCbmoN0WhOJtUj6GsLRJLu9rurpkdJyDI2onToNZbyXVfoLX
 5TXnOv4G2qa3J5E+FT7HZ04dIuVkrDE4+uP4/w+3EWkSWkxm8NvJdnhcQRu3xOBCsBdTvLtwDkP
 /7ZrL10YlJRGtAUiKiw==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0eec3a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=PSwo8QXYT7NYMRtLNokA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX8IE0K+FchRli
 SWol+2lwUqsnaat0B/nZ7BUvJNyzPhNnBQgfSt93lcyWXVD3vXBqdNHL9meJ21QDInut4SLZa0g
 iMnbnkvbHOrbhc6oLtPEegoqJicogkw=
X-Proofpoint-GUID: ZE0LsCAIP0qM9YwAEe7TJrD17jGqL8Cj
X-Proofpoint-ORIG-GUID: ZE0LsCAIP0qM9YwAEe7TJrD17jGqL8Cj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010062

The SM8350 LPASS LPI has 15 GPIOs but the pins pattern accepts gpio0 to
gpio22. Limit the pattern to gpio14.

Fixes: 2b4e7a87276e ("dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: add SM8350 LPASS TLMM")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../devicetree/bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml
index 46aec0713775e8132c7bc8f3a5003ef927cd35e9..3795d966c5b2d7888910475ac9f5f91204ce17f8 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml
@@ -57,7 +57,7 @@ $defs:
           List of gpio pins affected by the properties specified in this
           subnode.
         items:
-          pattern: "^gpio([0-9]|1[0-9]|2[0-2])$"
+          pattern: "^gpio([0-9]|1[0-4])$"
 
       function:
         enum: [ dmic1_clk, dmic1_data, dmic2_clk, dmic2_data, dmic3_clk,

-- 
2.47.3

