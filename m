Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188154;
	b=hGGxXAWOfTlDHuWE0aO2emMs08bFC8cnSakxCyJSMnM19r3ODGi7JFUf/+gDFeGzekg5
	 i7n/jcq1CQ/Gkf22RYSFcK3IKVWf/LvWMexV5tY7AwTFAGrsCBfdRcR5LwfWT1E84QjWW
	 /5bIpYW1U4xQrJNG044EMvba9dSsbS0JMhGy2t2pIUYT5agSwXLV1kMj3QteDlEMxheKp
	 NghakAU96F6hcQoC7U1aYIfD+1ve4kRxLBZjT5tLf0wCTLwB1bapSaB0QCqeMmCA7CauF
	 7FzOALnIGlQ7AD7u/1O0lKm351PnLB+xRLyHvjCWyHefCtKE3C2cycnMTnfo6/7Lf+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mrUbjRjqC2FDcFQIXn5eOLpOsFmCmvTdXylhZS8H3xs=;
	b=ogig7/YGOvo+7F4I50aGvgD14MV7gz+2CAT3ceaX1dgn24AghUnEjd7AyMJh2jxv00eD
	 Xs4fbiwpscayGnI2SBf9slbeLYzExGMv0E4br1mM0k7CzJ0w6qzZQy8fQILTYveVxLx0t
	 e9n+K1vIr1VjUd7ZYSlfy+nTS3x4f2MxwbrKyuLriDhTY/KuIN4Ka2xCbFPU2lziV6Qdd
	 WLWavLunmWHWEz2FxleT8AACZu8pw1yQDa9tnSLvQuTRg+IzCS3QoRVwxrPker+zjmskm
	 TF1aT2OqFxvUJalUdCPJNkUdunUl4Rp8PfHfpoxMjyZwDxSna2f2EzjZ5aRg3hvnU7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZLeROF/3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dFgmy5Y4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96526606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 18:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96526606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZLeROF/3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dFgmy5Y4
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD3wTG51284616
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 18:55:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=mrUbjRjqC2FDcFQIXn5eOL
	pOsFmCmvTdXylhZS8H3xs=; b=ZLeROF/3yFYVr0ADvNXNUWQG+bSpwdRDcbhyj6
	BM4LJ9vbWXL4Q6zfRQZuvHKCThI/lSgiwfUPRTgAgrnpNIVUGBdDjU40ib9xHza0
	Ild5wXZG7EwTu3j/o/ilzKyfcmZZF1La7eWdB4uVtJRxT/OBsLUf0RHxJiBXHFxB
	sr09FB28wjFYxcO9E/GNjfEI8GnPShQWg+YmxOg9c/gf0Eet2S77emC+y/IETwGb
	kx5Sw49CC5lk35EW6l86ZyvEkc+Ftsp1e8rPoUE/CL1okjRVjxlXLBe0kwcJXmIg
	KQOdv342vrBzUCtsDd+g194/TtutbZl2I9v9DkNDwxoixonw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj339g0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 18:55:52 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eae7c48b3so18047281cf.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797188152; x=1797792952; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mrUbjRjqC2FDcFQIXn5eOLpOsFmCmvTdXylhZS8H3xs=;
        b=dFgmy5Y4KURKXB29W+yDJWGZC3Pkq4UeA0wHLNVChURkmD9gmpWh9VdEalwE1dto//
         HQARdnkxFgv3sHfoP6i2NGxvdGoBrliprGdP0OrkIrexkSKJxnSFpxkHyRC9qyfRmN5d
         kRBjDPD0g56ljuZiT6qzQ9kRXELbi5PjmGlQL+Qfns+m3uWhWQCsPIokVzNlLv+eNiwN
         mIFACFq85H7CPfZIsv7AqoQF1fBpj2vrYjGkC+2Ci3iYfokT1ykB5rRtddZdc8h97m2y
         n748EdBebQsQx8JAJK3x9NGSvP7+ZF13AIGc3G+8GafToZT+fTeL+op932YSqZV5HiU5
         TgmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188152; x=1797792952;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mrUbjRjqC2FDcFQIXn5eOLpOsFmCmvTdXylhZS8H3xs=;
        b=yEhgRcmRj8EoeIiZqZ2KFdgO8Y8fiATkGcu/7mFqQX1ffqWDyMvSV3DUzPRrImkIe1
         +/pcWXkCBsmHC97w7nEEmEVX1VcGJF3qkdZW0Nqw5Yhm4Q7ppW9VFFsTeOn8oB0C5d4R
         p7QJ9HuLB/S0pCmL4uQZzJz7jVivRqW3NeaxndqWCRmtAt0QLfpxSQWv3ei3M5ja9Rmi
         nlI1oO5/iXRc5mq9UbEXUY1taYOz1181aOSjY7I5go329zJXQsK1pbETlNhpgaCWAmcz
         qDtlKlI5crqnIXo103uAYD6hW3I6gz+wJMUSgCF2QSxLZ3bgXjmgpkgyaIR3dpmRKf40
         24cg==
X-Forwarded-Encrypted: i=1; AL+hErH1fvXAOuIB2yfckmOL6+iDrHxhidBzhLLFLBtqqCeBmcCvf0TRrZlIemrg+96HX8ut15oLutxvFivq@vger.kernel.org
X-Gm-Message-State: APuU4Z8cs34BNlDnqxlDFFtjrKJGwWoBm5yQDiYOkaN2ox3NLdd7rKAs
	Mx1A6rN3sdlnV5BWnb030CkMXlcmTiIV0zRqJGocRzDSv9x1y9yxcUpEGPKWk8LmOZZsco2zXdU
	TfEyJhwXHndpmuit9Cv1G56i1DmV9y5gP+G2gfQ7+QUPEc7qiMeppOoF4+0sUFZSM6+IZb1or
X-Gm-Gg: AZFdTZczsDu8rcgB19MfWT0qN+NfkFDg1vOUx92OysclGGPuxZnfjOpmAYbQVXjsueL
	BpEQ+OIUNfUee2wDJQyPy7sHUPcqDuC6NbALlw2ca/UYTGIwDSmg9PPJItn0uuB+U76xqszENMj
	rdoawdksS0r3rA4tOJp9SvMPckBUBYkdPdBKV9Sz9ggUjy9TKSsLvwjHTB+Joor0o/ekmcbcw7r
	I/lwD17HtDXSiyDRzeA+SD89WSOPEQ/kTVv3MJCW5ONl9XuUspg59XVQY9YiHIicDwkwHWkBj48
	RvdFv4lT51Q14eOuVNlUNOneijgxNgHsjxt96MQwNv0aTd9BkF3HEnUvysMP703Rm16zXPSCWGl
	JojxEEf+5/n8QTLi6PIvRc6FpjRDwuKRhJhwWggLSFX68zqiJwAoShqCOPy/zjMY4npluMshhnJ
	MZNU0YSjA7GZXCXDGbvD6FJCYVLuCQ35Yt+Q3JYJ//eUl3+7LtLxlXuwhHEI8nVw==
X-Received: by 2002:ac8:5f94:0:b0:55d:17e:f7e with SMTP id d75a77b69052e-55eab5f74cdmr79876161cf.75.1797188151634;
        Sun, 13 Dec 2026 10:55:51 -0800 (PST)
X-Received: by 2002:ac8:5f94:0:b0:55d:17e:f7e with SMTP id d75a77b69052e-55eab5f74cdmr79875901cf.75.1797188151134;
        Sun, 13 Dec 2026 10:55:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bebf962csm5296301fa.12.2026.12.13.10.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:55:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 20:55:36 +0200
Subject: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: disable L1 for the USB
 controller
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261213-rb3gen2-no-l1-v1-1-7cabd241689d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACfqHmsC/yXMQQqEMAxA0atI1gZMq4JeRVxMa9SI1KF1RJDe3
 Y4u3+L/CwJ74QBtdoHnQ4JsLoHyDOz8cROjDMmgClWTIo3e6ImdQrfhSsi2Kkutm9oMBKn5eh7
 lfH5d/zr8zMJ2/08gxhvFOJ/hcQAAAA==
X-Change-ID: 20261213-rb3gen2-no-l1-ec5443396bd1
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1392;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3kWZmoRKMjLIKzEpg1X/lvhrlC3BuBZiFeDRUzclmY4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHuotApZOfBZJ0aK7JIyGJwp7YGESVnLNpXTtv
 pXRdFlj7NaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax7qLQAKCRCLPIo+Aiko
 1YjZCACvYaSMQs/CaUTaJX4Sw8N1F4ZENeLbY692oYSGYLsndyynBrqERKpbfOpu5DN5CxVrHDw
 FYqK7vcPom9aIxo37NPZJf+OZxYmpwVRy8fUbGmH0ZYCoRiv4ZnKpdraOQKlZGSuMdPi6i1jLLm
 N+jNd9Z/W4bMulxfJ1/srRx35j8aqD9t538BmzB9FO5gnMSoIVPfoVdNFyVBcsfOsdf/WA932st
 mdoBdf1P5asArgHp3dx+MyGWfDcxxgHucnIvuYLTUbEs86b5XGfm4ax/8nBAhk0GKg7Mgxu1Nk7
 kG1c9ZYaLZ7TIkjtaxrfA3hnVuw45QIKq2T84uis4rhYgrBY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: HqO6LtL5mSVW_1CZ94JERRxsRPLbzzS-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA3NCBTYWx0ZWRfXwZYyxFEIHvgN
 Dd70GDhu49xKQaSqtQ2UiahrnVrbZH4cMtjkbyl2VBS8rCo9CofkC1P99/lunzW0G3A2BWb46MK
 DQWK/qUyYrIWdcV6DDRy7vq4SuBzv+BQbZZso+30Dn7/2E+bYvLq8/SZBgPmUibQOdqPxklLn6M
 CQi4tRMqTIzEdKDEDXwjiC7WbaZ/CyGJy6GQfZWF4TCW/sC8VJjndqGI4ufJX5dfbrMIdbzMd1k
 6I3kIwW96Y0zORJJ3l5DFakzn+6RBV5IIvsjMWPliUoNdIQBlXgzX0vbCtWlIqF2Zg3i+8Vk88b
 30g3saXonboaIHI13hYfaaLGeCiDHg+GXV6knQ/7EwgL6MsjNVdmopOtS8iIA5ymQrecOSARe/V
 0JaGliR9zibyIpJP/CzFg3x6EM86K/KYesY86D8pN8Knyyb+F+hPsOECEuEX2JxBVL5RXlMiSQl
 lXGBw26VG80CFQAtusg==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1eea38 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ryBuhyfij4G2Y6sdVagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA3NCBTYWx0ZWRfX1bEzot9JX9I8
 W+iMI6X5vBdsvBjE4pClG60US6DfnqrMH7YuJyVWtHue6BIZpcgaih8/XBl6zMrGgUpXtZkNHtn
 Y+fJcmkYWUAapUqnp9YCWjHIBtLh2Bk=
X-Proofpoint-ORIG-GUID: HqO6LtL5mSVW_1CZ94JERRxsRPLbzzS-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130074

The uPD720201 often dies while its hub is being enumerated:

  xhci-pci-renesas 0001:04:00.0: WARNING: Host System Error
  xhci-pci-renesas 0001:04:00.0: xHCI host controller not responding, assume dead
  xhci-pci-renesas 0001:04:00.0: HC died; cleaning up

This leaves the board without its USB ports and Ethernet. It doesn't happen
if the link to the controller can't enter L1.

Disable L1 for this link.

Fixes: cde64269eeb8 ("arm64: dts: qcom: qcs6490-rb3gen2: Enable uPD720201 and GL3590")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 6cdaf5d23546..d2c4fe31d84b 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -914,6 +914,8 @@ pcie@2,0 {
 			ranges;
 			bus-range = <0x4 0xff>;
 			reset-gpios = <&tc9563 3 GPIO_ACTIVE_LOW>;
+			/* The USB controller dies if the link enters L1 */
+			aspm-no-l1;
 
 			/* Renesas μPD720201 PCIe USB3.0 Host Controller */
 			usb-controller@0,0 {

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261213-rb3gen2-no-l1-ec5443396bd1

Best regards,
--  
With best wishes
Dmitry

