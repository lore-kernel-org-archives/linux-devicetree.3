Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655161;
	b=UXLLB4Pgu0JR7FqQ7gebtscItd149LhnC1E1d7F/nHtNzHxuh/tsNYOs/A8OVKdifQ1B
	 iOW4xwFTjT3qKiyOb2SxvQw7sRhR18NarXXjD9uFiIGvlkm+DJX1FpAqJsiSRGtHRSpOe
	 7AyzW0h7NBAax2ivE48a5TO0nc79datNXHvSopSqlzlwfHsROsXVxliTEmOe/VCns1Kkg
	 4JMNqVIcml2nfz/pYoNnt70e2UXWDBRNz3rRNGjG5RbgfGsvbDi3FF3lraTNzSdB5Lgif
	 R/7NW0TT/opBmwyg738ipAFP0btFQTEmWzvjJZghPi+Rb7FFXMrEwFlG2YxyvWIJwzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ILgd25A824AFaMiCzyfu3xx+Pnsb5dJR+sMzkjsvYPY=;
	b=4F8c+1Yu0Dj2iaBg6Eni8VZ3iJb9C+97dUV8KPb2gIxAD1dF1GI+40Bz9JfucxGO2z8W
	 UpJ5ShreLG4HszCQQpNpxjDJnepdQNpdtaJLsGmuXiuXlQdAdt5vvjC52NARvf8qB/WCM
	 o9Zdi0WfuKaJG0pg7a/d1nR1MHEJrIl73weMTvM9vD+9HYPLA+nmI5XtoffLRAQkrCB1V
	 KxjJ6h3Xkgf1fMaQ5V1Kvp+eZvAdWtqghyt/DoAs6/AFv1rwZbxNqIOI/Kw49/Ly7H1C/
	 5tj6CfdjwbQJMUr6f06RQrIzU+TNW2SvoJeO5rxMG3Fo560GTQu/uX5fdVzA7pJFptw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T/sCiWHq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ckuKPLLH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153C2606A33C
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 153C2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T/sCiWHq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ckuKPLLH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3PlTB1377418
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ILgd25A824AFaMiCzyfu3xx+Pnsb5dJR+sMzkjsvYPY=; b=T/sCiWHqExRHfXti
	DDdFi2ainQpASSMkuk/rq7AUUhpe5iv/vnnU9cRh/SpLZUFBaNrCCjlCe/dWZqUD
	ZpJ+n0Men5rcrtIfv672ZwUVgNFHde/pb6uO7PoSSDyBnlcC3AuHjt/dSo8Ae4AT
	cEVD5YBKiD6EYpCGK2oXNOSxV5nQ9trWXwaddqhvldV/p/+3Zh7bmbpfewbocj3t
	B9NWh483HxZNi68UiAoVSYGXTwaRsh8i+fBnczZckMBF/EIeqtsTaDXckXrv0WU9
	9+izdqKeeI5tang9GOfBPPc+rMXiI1bFaXCAzTa8xS4ey1zd+A3XbZbD/Sv2+zm9
	FznhQQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ug4a6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:20 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso3306761eec.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655159; x=1798259959; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ILgd25A824AFaMiCzyfu3xx+Pnsb5dJR+sMzkjsvYPY=;
        b=ckuKPLLHfyemxtBCT6hJy31Ffs+5iJIgPqtLpK3x27u34Jyo5yFAznqKxy5z+hTIW6
         m7aHx7FfAVGPa9ii5NfAAtdz4hjcu7yLPHtmrmhfXqxEUeMfHGAOyD5CTkjoWozzpvI7
         0dq1Nl1MsdcG1meLaHXO8Tkx8vIyuwLLzDQEZUZb4ig37mV3RCJlyHG7eMBoRrUpzrcg
         fy86VQjBgXDAyl9RghPalxvP8+Sq/9e46hDevWVg2ubORZlbk28CCrj7KpAK9PoS+lFC
         Eakpwghmf2X/f+HqDBVhdd3Rbaz9BtZiClyJHJCFB3bf6Kr2nkcHEkhF2VGFoGT3QRPb
         HsIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655159; x=1798259959;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILgd25A824AFaMiCzyfu3xx+Pnsb5dJR+sMzkjsvYPY=;
        b=OreLF6d1jnzqficENfIcSubqUPgNVdsat5sBoZqJcqA34YwzOeNBEKLPVenoE0J9cN
         eeNhRl5w4JJNedz0ygrt0CIT7r7YCROLOqfBkRzKzRUDU5X7K5rC6T2BAfj565qP6aqZ
         WcrRYte7hF73ssQxaVwziM4P0iAuhqCNEXnaWUTBkKNMVoRyebY1Q3hKiMOmFp22utp8
         VSCLLv+tugzab0RJLR3gehBu5FbMeEqcaousB2MNuWeKSGAybSM9RPGvCfigH0PcUo7S
         Hi3Panld9S6fa/A4yeYdKy5ilM0U9zy5AUWC/BRONM9zqBFleG6gbuvsM02C4nAr93eB
         aaOQ==
X-Forwarded-Encrypted: i=1; AL+hErEmAn13MLmNQ7rf64ezC+bgK1A+tnFr5S97kUXsHJ5eLPRGaZjelyWkGdxtjPyXxlkCZaJG5kc3pod7@vger.kernel.org
X-Gm-Message-State: AB4q+uFFcTWL1kJtRgP0HtFZcWrEcwgmaM7qBH0C189PqkgF+07NQM2+
	woKhfTjVOzd77esZERmXPpOvlvd7afjPqejO1Je1h/7xmvd0qN1hJfuIu4+8C8DMaYipjoqsX6e
	5Xi3KBV6ed9PrPecQz7NY9Ny4Udbs3JNTfUTc6KnK/vyfTWNwbJElfKUcASSKeKyn
X-Gm-Gg: AZFdTZeMdOTud8uk5O4i3vQUXARoel+SYCXuiml4Abappv3m9nMRhtItWdXpInjCnk/
	fqkIMCWuEKjqaYJUeWTU8sw48PGlRqZjBS3FodSVCa26y0G3UenlKHhwY7rVZCBDoe/CBSpYmaV
	y6w51UwtJjlvwYTEV2IGGjMJkIenwUahtzaCSzHkDaN83E2MbDuzc3y8G8ypAtdT3vBZ9mSRbPj
	FjNXW2UnhhobTrgiy9l31kJBe9giA84RfDSMwddrochp83yXcDeJl5hmFMswkFZsATUyhOXteW3
	+FtEm74mRp9Fp72WtsiYs9siOk4iPrAQQZUTVYDPaiQ9vt10uDCeAz+uWMOqxWEUlsQgwfcc9Bc
	u9Rw4GgymDcibJ0Zb0YBlS1UQbMvc6PNoee8hbmV4HqiErKydzacHMM+b5FCYMCTjs+rbuacLVW
	3b6rC/Qv2/h452tMAxIGqYCzntOZjz6aKoAcqH9DgXS4+Ua4dBTSBU41vP8SxXQ1Rz0+kmcIF7b
	edv78nS/oVD08fI
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr991849eec.23.1797655159063;
        Fri, 18 Dec 2026 20:39:19 -0800 (PST)
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr991785eec.23.1797655158494;
        Fri, 18 Dec 2026 20:39:18 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:39:18 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:22 +0530
Subject: [PATCH v10 12/12] arm64: dts: qcom: ipq5210: Add random number
 generator node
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
Message-Id: <20261219-08-dts-v10-12-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfXz9OwlaZiH/xY
 13I2ba4DZZGH/MFVE+JwqTYSiE9YfDB6iesYRV+2Ir+q3ymNR+HLvW8yjEJzcyqT96mztPGGa/y
 /hqdVmAx9q31S64EDmofFhn+kl1RCp34hE2vGW+4m9gl4lX90kQpgWy1yvOx6O5FKJNP60ez9Ff
 /Kk2s3AyI6zHqPAYr+suC12ozCe3K0xfeG6Cl5CEXpPq8sYLCBWZSrV14uJDkSTw+taD3EpMUiZ
 cr3cFlf9pofOR+8NmjS/szSsVjo3CkcrupPuqv/SQUzlcGf75RgPIgl91qAPJVF3A9pOIheSWv4
 L0+CIbu1pIgQRewKuaAQiUMb+z6nLSVbt0n/y+HoYByvqiPYE1Es9C68kKrwA8yEfCJolaL8Del
 m+YxOVu96BZ7GfaI5TwLpjGiq34N01p0zrt/p6KfEC8bMC1VgLDQTYCq0xadAAv5mzqLP1kW3jl
 J7KETXp2TQuNZ970ZgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfXxDMuYJsPE5Cq
 ah2u5OTrZkmDoZnDwXVIJCkJbEfSnTscEc8X6WDlTwArvPZFCaoUL0574Rj2eUXltCf8z9SN5OG
 VVzsTlMu/UB6PsU/2MFZpB8GLIznWls=
X-Proofpoint-ORIG-GUID: yVoOmq1h3fRz3T9USyC_adwrcZw5skTr
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b260a78 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=XHihiHp7Beehtrn9I_oA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: yVoOmq1h3fRz3T9USyC_adwrcZw5skTr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190018

Add random generator node for the RNG block present in IPQ5210.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index f42a1487ab39..7edf67a36bcb 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -403,6 +403,13 @@ tsens: thermal-sensor@4a9000 {
 			#qcom,sensors = <5>;
 		};
 
+		rng: rng@4c3000 {
+			compatible = "qcom,ipq5210-trng", "qcom,trng";
+			reg = <0x0 0x004c3000 0x0 0x1000>;
+			clocks = <&gcc GCC_QRNG_AHB_CLK>;
+			clock-names = "core";
+		};
+
 		tlmm: pinctrl@1000000 {
 			compatible = "qcom,ipq5210-tlmm";
 			reg = <0x0 0x01000000 0x0 0x300000>;

-- 
2.34.1

