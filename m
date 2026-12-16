Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380809;
	b=QGOKEvipj50bpKIu7djrTdPYfow2/HxGRt6hO5e3mFH6uWs5RExBj24W28P3VL4rK7Hw
	 BfbpoTthQ4wk84cWS5/Nq2NorosiJ/z0Qeu2mixi+FFwf2Uq+MtIR38zTFx+7G2H7sTO7
	 1CxNY9MbBVY4LnRVXYEOKMgG7ftcXc4cDByXuwyyp8GtY20PdFYQiUTCBVb6Ch63O4C0d
	 TMmZNIFf1cJAhR4Z0PYSEdHQLVC6DJ6Pjhn9P2aRo0Kg4WLBRWCHrMHWrdr9cQmVBO3jd
	 zW7zK7KI/Cl/jMaXmSKSsN5CJoi4zQ4UzH8KaB1PeoVDmLv4NdP7sDKdiYjozCmooGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380809;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
	b=XgNkbMhRMky/oSHaNHCizhDHp8y83Hd8bzggLGCLhUjpnSoDE4LSf8wg2m/r/qD3EJwm
	 sVFZm5+armBHBgmlxPaHR222krgvMbezsQFk90wHvMxwE8/br9lsjbJruPH9MbzalSbRa
	 XdfBaTo2E0/4jxdRkXDFmCBQ5OMFzKEwkunMYqOo09XqSliFQKwZRgMg3isX9Z3I0ZyIW
	 0MWlvPodlNa3M5PtNsr4N4T5UqF3W3FBxhP6YPwbFGHTT4PSPqn7YNEhAkf4chKyjr3IA
	 JZH5Jcxfyozp6jXIQNqI01jkUtL+xd6R9jKJnxdVrZAoQYlK9WrlL/nwWW7Jsz73XuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9CdkCJs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FbUFt964;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6B3606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E6B3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9CdkCJs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FbUFt964
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG0Ei9p2760548
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=; b=d9CdkCJsTNf88kOM
	pOMcb3+teccsfIvDXyzP4pV+HLlW/V/5GR0nVTWDe5f8E0TGjPRD/Q0KxU/GYL6Q
	0rYA7lcOBDJ9QeVQ78mT8GmKsUw4BgaYdATBwFWSQUnV0Kr0kjxtjts7iflfrVBD
	72qKd7UuhdeLpiTF1KxdL8peZbgqCxUc6AxAxxp0/c+DnBuYFakZA91VVNDdmnlP
	b2AnGKFF7VG8kXxrDuJr6tw08e1Se3feM7TYegemXFlZmubvmMsnPoLS+ma+VXPJ
	wFyS58IpXPEc/gLDsAV/0dn23AFvsurs4wUUyXpYNYziaCY0NISPToBCI/apDYD4
	PYKO3g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f12yd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:48 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55f25154c37so24606731cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380807; x=1797985607; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
        b=FbUFt964BVAoWdvtZZTz2rTbL76cY1pTOt3swwFweLFS/ki5ee+u7MFZyx4zJNhMfh
         /w6MKzN6yn/hksnr+WefALDixvUotcSDkaFhj9cOfJQGUF0G73i/drFJUyXqloqYN7iS
         qDuSyPMoFh3zsis+DHwwdRGYUnPg5guVMWV66VV8GWA7ETAVcN+csvXp/tiMdr2o8f+H
         nM2rm4LZ+M/BUa1BOsJGgodueEYLmOXNq68FITZNsntEsFlUDHcgyTmgVdQKmwyzjQ0V
         AjJs1nPvsDU76rRZJKytr15sHpXY2Talr0AKXAvvjFtRmLIxbAOAuLUJts7rD3cIFkdB
         BHsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380807; x=1797985607;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
        b=EcSrRkmTv331MtQk7ZjSOkIi9D7V3RgW6iI++yEg/ZYHQd4Q+i6zTuWdMCYBpNu/b0
         Mfexy+BvYq/dvhTaDP8oLh7V32ASRMfVHzZxJwMSfrkoRIQ8VnboGjOi2ss2pOvQkZb8
         7uFFaPv9tWTJG3Ch8zcgCbtkLC8ciszp2W40j16S0fDL2hInCoybEnyhBvcuyfwVk6EZ
         ssbk5RVQ9E8BC4aKh0FeKL0xMLM4eDw++jy/BC47fFi4DvXuY5P0/2GDS+DjpXsBVQnA
         xCSQ2Ei4cnJu7MUd4WDGGwUoVGrP3tHTLlbMMG/oa0GSno3H9VyegfGMZQtwpfMwZNY4
         eykQ==
X-Forwarded-Encrypted: i=1; AL+hErGu3jU8OXwfRGeO+BCM31Ep86lSJTCv1LRuyWKi1YWL1+nk7HwMoFhz/qyJG26jA7+fRZGBgfoHVI/j@vger.kernel.org
X-Gm-Message-State: AB4q+uEqZvCdk+RnCiA/HmkQUwIAh7zNTgriRBm/GLX+noGXiDxtoB+i
	9NZzYZkUpqwoCReWbTDqOqfhkU2gRiw598vCtdZBojq1d9tRJkFpgFottXdVVekI0N0JkTKmXG+
	tTIcwT2PDlw0jjy4Pq8rs5iS4ZJpX2S00ckJwg2UGLbh1jTHoohwbXmfDjs+u/0jd
X-Gm-Gg: AZFdTZezz66Ulh72hT1U1o8Xo31YGjhH6gE21xphtgptipszpucZDoowDcOGNLlpFpZ
	sMH99v5juJ7RyetQbT2VnKRYtNCzGjNotm9KX4V/5MXi4SEan/biBVkn8cSQ8EnvFTdfyRJ0vyI
	/ctDeJvNgdthzbij0cLBrzZLr7Kf1iBNQBDOm3rslEu8mSjkua+PCe51FzaWxmv+B95R88ALHgq
	vlTB9ZwoS+zZ32rV9kbtH8v05G4o70F3J6d2GKHn/YgYWOLmSTDg8mNRW7aei2ghvCiTUyhKcmo
	vc7KIi04drr1bwE8gE3C1Hhd9NQp1Cuab/oBQq1btIsjwKOprIWR+vHqxCHM1ptCTayLPN7ydec
	R/T4/O5kci/wdQglE/EdDYqgBd0WgCAU/rXrclpW8irrUZKoq1kILlWy2JWeDcuC7zq12jm0MM1
	aY8KJE+GznaDS9TTZDUnAUkdO5cTfka0khKsKdab6lddB9vpf3kPEoSG3rZKZCLdFWX7z/ojqV
X-Received: by 2002:a05:622b:210:10b0:560:4203:6a9e with SMTP id d75a77b69052e-56042037486mr438281cf.31.1797380807250;
        Tue, 15 Dec 2026 16:26:47 -0800 (PST)
X-Received: by 2002:a05:622b:210:10b0:560:4203:6a9e with SMTP id d75a77b69052e-56042037486mr437951cf.31.1797380806668;
        Tue, 15 Dec 2026 16:26:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:19 +0200
Subject: [PATCH v3 12/18] ARM: dts: qcom: ipq8064-v2.0: use the documented
 tx-deamp-3_5db name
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
Message-Id: <20261216-msm8974-usb3-v3-12-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=985;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lyC/RhXq90tuneKyFvDopgAsaWNG76MGyNpf7nniC5g=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqrDqtTamcCMnWp7dyNadffF/KzaOLeVr5jq
 WwBqh721QeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqwAKCRCLPIo+Aiko
 1XsaB/9x8Ihr07A6q/TftJR5W47gmwIn5ab4FQNe2KndbcRUPPDS/NWQ0n87ThHLe4e1tixEjsV
 A624zfaRL6xejNbRqDbCptWNqzpHr91FkN4G1PvGGjuJcJ4JrBKzDLrAQItlOVIQygTfQEPEE/J
 A8M6K6PBpKDMrDEHJPqBBFR+/jSLW+qmhAzh4ISRuGDvvFWR5R+aJ3D4RtnBhv55aNQQn509iAb
 Toec7hiWPyrIB6SNvYseJcHJ4cTfJ6oSqSTkjlszBDpRYi+IrMSEyuMmTxdqU7HqD5ZSvUYD9AH
 dF2xZuAauvZmaYZm8oltmRo/cBBKAc8A5SEIvi+wFUD6rE2e
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: ELgN0vneo9cDRs4KTCfpI56CKhb6skrq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX6oSU0l6CzT5+
 2DIWIUnvOOuE9XII62v198uqPcnN5Vhl5pZW1wGpFEJOH1xFBwOz+hUoYqUhhpsiDG4CcKwZMW0
 UofuT1StRkDoXEj8PS1QarP9xmQ9pVE/MB6UWqIr8Z/49X1ebBUNNPKDAcJs/YAzy0dcjgvLWUL
 naWQeYyHjQc1HUYbt7C4pra00SjJVA+q1uY/9FGup0p+xX/QmnOc4GVsZPI13Gp7Dc4RslZ8WaQ
 L3I5KroSUY220+Vb2jOGwVC+QBvAmgvCq8FUJ/y/lrWTOLluhfbx913Dwhty4tq7DyLZQeykECG
 6PNbaudNBvudLH00AZiagMR+waAUUjPBakZZ7pMqqXJumY4Z8TVhlRSLtYJTcW2DlR+JP5MU+Kp
 snZhtjzDrr+y7nEOuRoQ1RYGaIf59unAk1Lu9dlwGFLt5pVoFmgYs7j+27kSWGzgBcz5XszAkIx
 rWMVRce9M5QQMDchzOg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXytIXbGXysPzb
 zI1fdhEHDzLpDgbnrATLZmeXh7THXKtWf0d3crZES0Thv+5DAE0fUzvcpWPFHT+hZzQiFomH0dG
 n3u7jtMCSqdBpcvqfy4rWtIuWIJMOc4=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21dac8 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=aV1aGLs9sWuR2ZrsAnUA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: ELgN0vneo9cDRs4KTCfpI56CKhb6skrq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The SS PHY nodes set the transmit de-emphasis override using the
undocumented qcom,tx-deamp_3_5db spelling, which the binding does not
allow. The driver now parses the documented qcom,tx-deamp-3_5db name.

Switch to the documented property name.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
index deece92f610f..a937271e71d2 100644
--- a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
@@ -59,12 +59,12 @@ &sata {
 
 &ss_phy_0 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };
 
 &ss_phy_1 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };

-- 
2.47.3

