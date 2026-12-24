Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095755;
	b=4cHUjdrD83lXaDFo9zRjUtxRBZ54vmYfhsSjOwKkfgM+tr1cGXY6PMDu62km5SEX6uQM
	 RnZVLubw90DRh6X9uGHStOq5WJTPWeJjqXxK2FCa9glqBOtYFIyAcUEhqjNRmLNErmKFy
	 vfI2XFPGJ2jbbd+aekS2pkenvBinLzdxyba+EevA0LXKmpRzxvran2wp8I3QS88l+TD3h
	 Vaph8VcCY1r1Dw2ORtTKKz9yy2kusMPCa59LsjSb8RK7iZ/29Fjo4pvGrD2cAhdCrTReS
	 1tJr4s65FAETuALcsIBm66Kckj9j4XaffzFxuqq1intm/fZWFYzKBx3/wOFJ6eoV/2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A6mBRyGsHqqfDpEjp28Iktw6yZ9gJuADFm8Iy4RmQfI=;
	b=hmVBiXB00xKnC9AvbdxJ8IMo0jaYJ5GVKw/RLsvjWT15iBJPmecoXhvfXbmnP7Rs1Y6q
	 CFkYYwzQy3lAIYOLhXv2FyCjJQ2EcpWKKdnMwvs6IE8ViU5y/edq1JZO66qeyG1kqTfNz
	 C+n5gczG7JWHQL7JgYgQcB1YrVlwpkWzuVaoVDfl5MjrqPKxVk01R9tLprHbfbOgRJNvK
	 7vS4/biiPaB2SzT3iOWser36NbvlMnUmPgHQbix48WlJ1YYMJn6e9bFyqaXlvtk58xXf1
	 itEjDEZkL3Xe1g6tz6rfKDFebIgOUmRCx1leomnxSHdfvWKFY/WKk2J8/gelOK+Ckdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M+9RV+rl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OhSpBfhy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA32606A321
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA32606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M+9RV+rl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OhSpBfhy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SXU02278911
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:02:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A6mBRyGsHqqfDpEjp28Iktw6yZ9gJuADFm8Iy4RmQfI=; b=M+9RV+rluHYOB4gc
	8JpEEwi6GYX1fOMq3BT+w5A3RmUHVds1GiYsPsYdZG92RlA5i+nWxHkEHxcRBnSG
	8yDEBxOGyDg2d3WJtgz2ZPWlD6+Mo2+BnTunhCCA3g+FrLqX/C7g5XLa5uFHMYOg
	h9zHSDAfr+Al4afyINSA/ichdx40gY9K2Nk4FZKQYpTtv/JsabAJBMHYt8OPT5Xr
	+RdjYmW8ypkzpzSmigj0i0NYpYxC1eMS/UKTmRtv7eWr0t44QbeyGodT0VjIqWPx
	aomaXk2llWL/bZ6+zB0ASAx/zm+xg06uf1rJmnAaZ+vRkN6l0g7nwz+xaaHB/zHs
	PQH8SA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw71dsa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:02:34 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce13c91257dso1978441a12.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 23:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095753; x=1798700553; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A6mBRyGsHqqfDpEjp28Iktw6yZ9gJuADFm8Iy4RmQfI=;
        b=OhSpBfhyW/U/cppvSA+Q23fw2nZgAEJveGY2zokN09Vr26ApeZ9rJcHqUldzcfW6Jn
         VE8cO7A4JVo9xsCYpYsWefWasMTE7O5j0kGnim+kBBjqSFLpLnDFkV/i7dTczRs9Td9g
         3l68ziSr6D/N4GmQF7RWPcfp/zdDbNEtZGJWKq4eucUCxW1ZuzZvvR/pjpthKNah/JIT
         Zh4SLH7hR+a/oFB+YBXujrzJ3c2BeC6ZIuu0Mz9RRRR8fPjbILFeoi1qDhXUy9Gfkvty
         qjQCIOnsttyCy27SyQrLhEvpRpXNR4s8DFvHmRgUIZ0UeG6HOo3aDVIy4FUmSGPZpupH
         f5Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095753; x=1798700553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A6mBRyGsHqqfDpEjp28Iktw6yZ9gJuADFm8Iy4RmQfI=;
        b=isV4MUipTgeA/GSWSZCCPVM/YdpyL8KML5NV20D08+nJLTLBakUUJZgOZ8Qy8zYj9u
         ZjCP2eTmEefY6pCAPLz/QJqqwXyOG5c8qwUD1mo3CDy4X6UVMNzrtyESJ+NN0k3sqHYs
         +7JXYroQSbhtEvV5zFKYmaT+NI0YSNfg472qcXRbj4LhKFkfsLfoamiTSVDX6EzgQ4VD
         EaspSKKDOE1t23i6gD+WN4JIGf7YoWM8tEBTMQsopOaWhETlGHkl3vIDMkolfMC/HQg/
         srZZk2lY1HbG0YKM3cTXTJXlSKNbFv8J5TOaNrXdfNO1OY6YjJB8bZ7JXOGTuH0UqHf7
         rdug==
X-Forwarded-Encrypted: i=1; AL+hErGxJkJVpb+CkMUgWFscOhS9icRZ2fEjxz0qvRSVHSOBIENGjnQkucYWSWEQPEDbNNEVp/IkPVFURIJZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEB8vp+fB10XNaZZZn7UGx5n5vFWxbHQ8t3wiQ1r97kBw2ZUO5J
	N4Jl/59HOnzWYPqPfNLX2l2tleceUdPTVQ4xDGcKpmfZmSmBsx2RFllFw030g5WEIBOIFuOnNH2
	BX7VKUy95kRkpn34cb54SAvo43b59zbGJxOn6q+8D7r2/djEUqtgDeEV6n2GfT06q
X-Gm-Gg: AZFdTZf0HHBrJAlk9dJA6m76qkMMXQOPNjeQl4ERqZ8f/WQbNam/7WpoZCX1ee2p7Sl
	jihncF5zFU1J4daF7MONalBODMlw4ttpOJ6So5mFiPBx3on/scyvEkF4C3ZyNPZSO7Im1gOXttx
	iDGnJS6kPrDo3x6LEgxqa1fgc42jz0QpyI6nTGenBwlTwil6RfCPtHkZRncGm7Qa/SUb8SVfP+K
	3B8mcCv9974u0Egv/+dwtWU8V348uz6shGFWPJ5CqpcgidyROPh95OHf8m07RPlpDYvnjXViurG
	FxsJPkr5yQrtk2JDFTQJxvzgw4ahkJU55Qks49iTEVXzLzT4MCCkS/0DeTFYAH+gCD8vJMmHqsI
	MSja6ml+BUQl1UxgZ5oElKrB00umOYPBKgVjNCd5ivk7f768QHoNjheTXXfzz7NLuoERKN6Pfkn
	hQU4iINdtztPhwvg==
X-Received: by 2002:a05:6372:4584:b0:425:4e22:8b14 with SMTP id adf61e73a8af0-430dd61392dmr8422049637.36.1798095753324;
        Wed, 23 Dec 2026 23:02:33 -0800 (PST)
X-Received: by 2002:a05:6372:4584:b0:425:4e22:8b14 with SMTP id adf61e73a8af0-430dd61392dmr8422013637.36.1798095752855;
        Wed, 23 Dec 2026 23:02:32 -0800 (PST)
Received: from hu-raviravi-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm13001120a12.1.2026.12.23.23.02.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:02:32 -0800 (PST)
From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 12:32:06 +0530
Subject: [PATCH 2/2] ASoC: qcom: sc8280xp: Add Seca sound card support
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
Message-Id: <20261224-seca-sndcard-v1-2-5591d3c2f757@oss.qualcomm.com>
References: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
In-Reply-To: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        devicetree@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: ss_f6uY-VDGcchozkgabum1-2V_9Tr-J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfXwQlahoYx2rsD
 jKbrsuSSPosTt3cuwq45a9pl/RWlmHyKcHD6AX5il9HSNIokocqFAJ4/8xGiXM+wld7/B0yJShr
 aob7z0EvcW/NR29sNZh8Mh29D1lmp8OqRgFNvVuKGqfq1D87yjKI0UmSOgFMmMqccYpGZGxfbW5
 V1kM/nf5zMgCZtt3syGOge3czEkaHA1QjWh7kA7JAquaA8wqjue+cnBTcS8TnTVzJbFZYBT6nY2
 59yG1+EvjXcO1rP3Zvxqr1w6Mngl55dLYXFjka/WMt+lEwTdVTEQ1Zu3vHWf2RUd4YCEYSEkOgG
 MEmEmNV/AMyfN6YBI3BR9fvlLDBsTI73Wuk3XZ+SQ6E9eEc9S1VYJYmydmp6gCkhrq3F5XJWtn6
 MoudToijr7KKZblj/a3cTOh0s+uMZ+pAsV/8VqQinj4J2ZdYReA67dqI9bKJa1tIFV+gy95Jogy
 0X2FUVgDFUNaUNeZ4iQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfXwP1JvBK/jutE
 bMj5obzAxjPplErNwCw95sk63BhZHZTHDosts21SomXhiM/mobtRF/4uPnPCM9/VtGnTLyo2PaR
 Vfeut/VSacX/LgDj8khdSEdTq9NGnHg=
X-Proofpoint-ORIG-GUID: ss_f6uY-VDGcchozkgabum1-2V_9Tr-J
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cc38a cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Kfxja0Zpdc2GUCkUS18A:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240027

Add support for the Seca sound card by introducing the qcom,seca-sndcard
compatible and associated platform-specific data.

Seca is a derivative of Nord and carries the same audio configuration,
so reuse the Nord initialization callback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
---
 sound/soc/qcom/sc8280xp.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 89f14d435005..afc8d8f2c8c5 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -845,6 +845,15 @@ static const struct qcom_snd_soc_common sc8280xp_priv_data = {
 	.wcd_jack = true,
 };
 
+static const struct qcom_snd_soc_common seca_priv_data = {
+	.driver_name = "seca",
+	.mi2s_bclk_enable = true,
+	.codec_dai_fmt = SND_SOC_DAIFMT_CBC_CFC |
+			 SND_SOC_DAIFMT_NB_NF |
+			 SND_SOC_DAIFMT_DSP_A,
+	.snd_init = nord_snd_init,
+};
+
 static const struct qcom_snd_soc_common shikra_cqm_priv_data = {
 	.driver_name = "shikra",
 	.dapm_widgets = sc8280xp_dapm_widgets,
@@ -962,6 +971,7 @@ static const struct of_device_id snd_sc8280xp_dt_match[] = {
 	{ .compatible = "qcom,qcs9075-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,qcs9100-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,sc8280xp-sndcard", .data = &sc8280xp_priv_data },
+	{ .compatible = "qcom,seca-sndcard", .data = &seca_priv_data },
 	{ .compatible = "qcom,shikra-cqm-sndcard", .data = &shikra_cqm_priv_data },
 	{ .compatible = "qcom,shikra-cqs-sndcard", .data = &shikra_cqs_priv_data },
 	{ .compatible = "qcom,shikra-iqs-sndcard", .data = &shikra_iqs_priv_data },

-- 
2.34.1

