Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216123;
	b=Xkbq/ShQWDd4jKwOtuCthyGcSMsB7VZHC3hPRl9J/p2cItST3J6D0Oj2GvL0CJ3kOfmw
	 kHnMsXmIcZJHLk48i7Hya1BDqs2Pyjq7cEv8m+BROxfKB92rHTl47ZS+w745YfLe9LH//
	 xOq6smTFMTDcql8WTLeAXKL38ZzecIvEiuL4xgLUpIr+UNVHaSQUJ9zP3aaPLzMcYzYCz
	 yStqo4EU4RI10x8+O/uNDh5EpR8LPuLSdrf2MmACZcBEVvsac0NPhhPw4aW3jvSBJoyzB
	 IIG7SUo0EcQS0mJWjOMA9zR57CGM719fR6nh4IzgMEWoTMirReqAC53zN20TJD5Azgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=;
	b=HWssocdXwF6+N84yvEMCJOW5S7w1XbUFsziRgYi1LmO5IzJ2885TX5lXPwHigZyD0+r7
	 nvGVXqTe8k6urAybBLu8zZD9LBk53A+7h51SgsA8Max0L8eMPXzj5N115eDC+exgZndHt
	 AkQXzEtrk+voGV4GHzucvL+vRfihakL9LlgAKesRDHHhVt3uDWmAJqKMyPkDZnI9HQ4Km
	 m2klpsgQKoZ7RSPY52WmuckEpju+6RXHTd5l8NplROI7XSB+fZDzGc7AnC9M6F+hJ7wRS
	 wfKtb3F9HSPFV2KpDobBNLvZYLVZOs8h4GCXlmBWx44b7yM8CnyoJKzboy3ycfAs0/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XC5Nidjn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icmIo4n7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19E0606A33C
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E19E0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XC5Nidjn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icmIo4n7
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG117A3903077
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:28:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=; b=XC5NidjnQM0JF2zn
	fjqDWabPGRN15xv6PkUEheZVC0yb2uwNP4lQzAu2ePyj8h9EisEdopaSZrC7mcLe
	mRY7YRHiycvFtpgpcgWVTLwdZw43V1OnT8HDxmDLaPl7+qr50tJu8p5cLqgLXXZz
	ZuZk7OYw0Ko/jec/VFp4xx4rru47m9lwlikVYwIsgeNcwFAWm9NiWtkEsE+Hov7d
	tNQ2P7KsISfYSY29f5+zTqT9y+1Po47djSXBMlYJ6tC/Z4VFZH6HR8hkfKc1enrP
	4j6a6Xby/WgTJ6mqzmHLorIsLtPPzZa43SnqJ6EoX6t3aQXq1MWIlwZPndAmsGnb
	bQbw+A==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46s3vb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:28:42 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1c68ac7feddso9458796c88.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 08:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216122; x=1798820922; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=;
        b=icmIo4n7m9YHzySniAibqKRYUIQRf1tdmGcAgifPVs8lNOJyzrrFAEXE/YXGJ+nWMF
         +3RW5g2PhMKGS5JhnbxXULq1OxQlYgGifoV/g6NlUMzExnlkLxKTvxM91lV9Rafaqg3T
         F3DAbnhPN0Tc1U1ahCrqnSa3ySyo/Y7ydKGSwJm5wmH9TxCTljWVzSdWx9ekgOEsuNKY
         FgP/fKCRBAggGqRxVD/cU5YVFmIga6wQmjpnx5R05gzi16QhqWPzk9WqabWMQGbFwKBR
         VJdV/4/jfFlp+Sm+TMVDAfK4a/WBZpFxnQdVB9FCagooXRfcA+eu3C5Kop52RnyH7j2d
         KFWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216122; x=1798820922;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=;
        b=IB3pV6WJFLZmEIuQFyfod4596iVV9T8YJs6NoJqdUhaSl9povPDEGoSCXV6Z6qb13/
         y0bRdx79eR9Qsj5h0AhuIB55vCluGd33/bMpL1glfhC8Vq46mol2lb4kloIpHsqGdtTx
         Ymz/0fwe8hTWD8X9nBRn5sL3TyPiHJQkxPpJ63kZ11JKs/CPSAvwCdt6xeAUb28yK1/W
         erHfEE8OKvydaaGQVVGWHpagSmkPtTOKu1l+8tp/85J9rurg7wVSfzGRJwrhDoWE9zjQ
         Ns/ZE5iIQgp45mPkrk3R+Yi3URzulIVjwqyurjyoB1k855uIK4XW5XRfiNAhgVShvEzA
         HjZg==
X-Forwarded-Encrypted: i=1; AL+hErH1L8GoJab7a1/D2sR6xk7xTC94G09uZ8a+cCQk6X045lfAmFosjP8fs4JheQBMNQS1NGhofIJx2dXG@vger.kernel.org
X-Gm-Message-State: AB4q+uFCZc5a+I5didh4SPQ2BZ3LdJCNkCMacAhNTVCgqE0Zadi/fw4O
	Q7rX1PeBCURUdIljlfF17NdFkcllnxBO+BVZhbtwuWDCj6PtrdFXn9KIC1CkoTyDJ15y7GrMhlr
	w+HOJOoE7J5pL19lOsV4J3AeZ1aAe3fCzPrL2JS2ueUXoKTSkFHqRNRSUSMGBuDji
X-Gm-Gg: AZFdTZdDQ3q7rwXztQoLi6jG8UTCCOpvysuw+15niRX9RBEUyWV/QkOmVeD8SpwUxjk
	dXnou5qU3pTgrSwQumbArIgz6dW+fx9fEfesy+Evz7/KWoRc/97Kv2SdN6wAaMHbnkEsl1YBuw/
	PLBAe/+GP1RMlk5nyNtkwiXkPUdPHUDGtZsD1i5sR7F6jrq1vr22U5ZuyNc+rTo5ZkYxGpjO/eg
	MLffIdju63YQ66WVGVrDO4sBpCTOb5NwF9lgwhI2arrmNkvAN9wtJyI+Zt/1+fLHYm4WbkzlIEv
	LhEk80HHJJfL9Os38s+odnX3XC0+RrFoMdGoFM1DgL3CvFtfJyfb8eIozgDefq5ixILfT19SKjt
	z5ZyRvcMjmNLdBH0Hz9+dVj5iQPAbx5N9U1mzcuqB6pGQd6xLTaVOPFqHPzSdY43jNFo/y3h3Na
	On0YgbZhF7hhlFcGg=
X-Received: by 2002:a05:7022:b15b:10b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c9b893e25emr11491769c88.30.1798216121607;
        Fri, 25 Dec 2026 08:28:41 -0800 (PST)
X-Received: by 2002:a05:7022:b15b:10b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c9b893e25emr11491752c88.30.1798216121076;
        Fri, 25 Dec 2026 08:28:41 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:40 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:42 +0530
Subject: [PATCH v2 06/11] clk: qcom: clk-alpha-pll: Add support to skip PLL
 configuration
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-6-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX2+jq6/G2Olay
 Co/n0N5jenagFXa6nuHjpaWPQZTcYwvMTDuHpvGVNj3OilNPvLeBq6FxSZu/AFXco7/udgs4v78
 tuXGJTk6wVhfijlEfALSxCkBgg47PXw=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2e99ba cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=0acwFryUwAlR3FHL9NYA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19
 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: ehvNEkt0X72UhiSBzgDLGmW_3rsAfGFh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfXyqQw3web0+QC
 zPoPq5JDHpSVUhGZrFEKqyESU2obAplHwGvAvJ2ZjuAk3N9S93ZXXR4vXdX9sFopXdJj4wDPPEk
 BKxOqBqLz7ynFXwO62Dusdc/y2dTQoQGZswxE7kzcdlpd0ejn+FlRXZddOf0Feh/uMVU7bWrcsf
 JpPlsOhNucDyidcUiRxtvm7b0MQBGSSFCb+Ye7At5XeyO3IWAl2aRJzfjJox/J/n+2liNLwqGhT
 Ihio0OnUXN1h7lB/BLCbFwWxZMfZNUZPcIU2Ew5b4xDXrx+J9ExOig2OZoD0uRojdnjvf2b5GIJ
 UbYj4eCYUWAzLYc+vEeVmYbm0K+of0+LfextwyGzDvysDdoTNDfF9fJLhQZxv6I4efb11RCnek5
 j+LMPjGcDItNp6f0CwjpyS0PxCL6CvIExNda2rWl2R7GGSmBJbvFbIwtC+DT5aUjj8v9X1VKVlA
 HjOverm3RF0vpfuF2nw==
X-Proofpoint-ORIG-GUID: ehvNEkt0X72UhiSBzgDLGmW_3rsAfGFh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250065

Some PLLs are already configured as part of CRM(CESTA Resource
manager) initialization. Add support to skip PLL reconfiguration
for such PLLs that are already configured.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-alpha-pll.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/clk-alpha-pll.c b/drivers/clk/qcom/clk-alpha-pll.c
index 4843855ca66d7c34b6fa3e7cba8cfc5ee3597cfb..0c6896884cdeebd0395a2ffdbe4ea4181dff5b01 100644
--- a/drivers/clk/qcom/clk-alpha-pll.c
+++ b/drivers/clk/qcom/clk-alpha-pll.c
@@ -2348,7 +2348,7 @@ EXPORT_SYMBOL_GPL(clk_alpha_pll_zonda_ops);
 void clk_lucid_evo_pll_configure(struct clk_alpha_pll *pll, struct regmap *regmap,
 				 const struct alpha_pll_config *config)
 {
-	u32 lval = config->l;
+	u32 lval = config->l, regval;
 
 	/*
 	 * If the bootloader left the PLL enabled it's likely that there are
@@ -2359,6 +2359,12 @@ void clk_lucid_evo_pll_configure(struct clk_alpha_pll *pll, struct regmap *regma
 		return;
 	}
 
+	/* Return early if PLL is already configured */
+	regmap_read(regmap, PLL_L_VAL(pll), &regval);
+	regval &= LUCID_EVO_PLL_L_VAL_MASK;
+	if (regval)
+		return;
+
 	if (config->cal_l)
 		lval |= config->cal_l << LUCID_EVO_PLL_CAL_L_VAL_SHIFT;
 	else

-- 
2.56.1

