Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074519;
	b=YfcpbF6R/eDd7KKwwLHUKwcMOjYV6lZ0GxlUS6ppyHxhwHX1FyY4RfS4FutxIpghqmrH
	 K9Wpo73EvngakHBkoq8goxGd+14CU9p36oy1PTI9PzY8hH2ZoewjrzQIgHzvEoYV6k0v9
	 +he3o8Z7AvlExYotmFZRUOW7xNejFYHzl0Cglu1+Q8+49x+olPWZNBp+BU5d6upeIh7ZK
	 K8v7cKENTRQt+9z/9iH6sJUOfHQibNOg5Lhv0qoyyXCwOAdr5QoxwQtOLw4i2b3yn4tQz
	 6oi7Q/1ckUacwuKL2FY4kDrUFpsqLF8rxEs05AExqn3p3cfbW46M3JMvg3zl40YZGpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UrlWggm/tmdKeogVgNStFvq8hMF7HwwNJc6Nu3pwPGo=;
	b=ObpVWJP0YWGct4A7WJVTGXu7UmRBZiQi1Aoa1b8baNdQ5jX54LhlvKXQxiKjaHnyL63e
	 7S1WPwqTkTzwYz665qaCB2bHyHt2STH3osOY9DnI1305OBCB/OOHhnAqmcATsCd9820ED
	 +xOVtl3GtRNS2wR4tMPcrOuiKZzdSU9Q1IrUKzgHXbsIpiJpWK5q3hmzKljzcvi88YCCZ
	 AoT8fR8bigWsm3oNlH2Ah0Rl5trtz4F64WgY/lVWwSwGWVdHalZeI/CdUXEw1iNM7sJ1l
	 n1BYJfLjQIdURP1QC3DVbkqVUfhGnYh2EXXhmrIfJQ9jE2WW2N5a+mNzNH8nB4HcALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYh3Mzlm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kj51ybUg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B91606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B91606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYh3Mzlm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kj51ybUg
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQMAi3186522
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:35:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UrlWggm/tmdKeogVgNStFvq8hMF7HwwNJc6Nu3pwPGo=; b=lYh3Mzlm4H5kPqR9
	D7JFWgSWLs6rwYHV4iPy9ne5qNcgFnkeNnFr+29L4/BH9D0Ba3RoYS5l8bOIX2lj
	1tq5pZYUGmXqSYMXOa4J7+8CDYtA6xd1IQaZX76fAu6MTWXHT+EMr0W2rzgeqqoR
	iCHJrnEi1pWgrpIjwzbinF/vJERI6/ISl224DyoeZNQbH517Yb6V8jVxwFkrWu7s
	a5xRsKa1QP3HoMzkaHJxhjhzWRV6rkCtMXwlst7Sh5UVSmnszQOg2J0U/qqyTPOp
	h7QtfOyjuaBrxnabRchgPENsW+6sHUFddYxRa0eTjH1x9FRN0RDTDjSU5ouyPyKP
	0wys+Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfub2n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:35:17 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869accaac2so7034702eec.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074517; x=1796679317; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrlWggm/tmdKeogVgNStFvq8hMF7HwwNJc6Nu3pwPGo=;
        b=Kj51ybUgbxafsEmUsnr2fkELpZbj0bch7W3pXD4pFa8UbDShGx8MeaFT+2S5GupnpI
         8mqE0/eYxVe8XRufKvP9gZkLaxcl0hZ8RHQJ9kfe3Z7DkUF0K/ZmW1SrIeKSuG14S14M
         dnuAAdUuDt7KG0Yek3pQX+iD33Xj61tEIxO8fGP14i5wPGA+HNbQ4eGBXP+05FEAxvMb
         NXU33F2RP01H3o54mB/vzzFB1iy7SvPsvGhedV4WGjXDB+aof94h8NjwXIIpWsvO6VRJ
         4H/v4X1mNLZ1uutDG3WEMYCUS7xy4DBmdSKtFjW+mKWchO3ZI6f8vXcSdShpunbIZJBJ
         3LEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074517; x=1796679317;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UrlWggm/tmdKeogVgNStFvq8hMF7HwwNJc6Nu3pwPGo=;
        b=nNp2BzXBvUbUBz8xGFACtBSOolGGSyNTmz1AIE8xV10Ob07gHf2lD2Ib+ql28dV81o
         U472ZmvH3SGr1gc2b2YTtZuPN7HmZb/q+2yFMUzVtGaPP3dSTzOVfT0mUfa61Stfr7dH
         C1OWk6btSW4oPGUOSHr4SJwtpUyjF9UrQX9arbaaZErZL5rPzBnUTdVOAm7H8xJAwKYZ
         aM8zXNK/hO/OQpDXlJI/Uw3rLsVtrJk4NNE2rh7mWYisFWqJggawrxx5wYQ1+y5xQ2hh
         nP+nw4FA05fBExQrszETeOJz3YigN5MFKOfLJDCG8q6BGzlK+E1paYNm/Bk9WtaO0EoV
         e0dw==
X-Forwarded-Encrypted: i=1; AL+hErE0mCeM6EWpO0lj0xupdypia2BEAeBIiEZhick9S/5oPqhcGytkIPXvGQmZB3fNWcshQESbUqs0zM1n@vger.kernel.org
X-Gm-Message-State: APuU4Z/RhN9wDa9ocnU10YAwv/TUovNOn7iFxzVUj175KuafKN2UjIUu
	tgOovM+TGhZLqk+6HxWgqPk5oo+t7Ir0oKb+f/L8U5IZH1CdkBGynKURjRTrxfXVi7E9uRtIS41
	klvAplQANK4r6MXAkDeeam16Wt8Qc2moVXy4+QsVXSkUOStNNl28u2jYqeUERImqZ
X-Gm-Gg: AZFdTZdaQH3nmidoEMivzVBl5YhQN4TJZrp+KsQ0m3AkW5ncU8XuqacCQRd3jOw2PLL
	gsIW/S3skUl8f6X5vHMlFnoXHJWZDdWOWVF2J6/AG/x7PtmRkSUW4+KH3UT35xkckB9xvjfg0bM
	pkc2Pr2Vf7CRgCWUxBmHYUz9pYRBXg92yPKfalsClRfoyngU9q9hoUHMoHMxSLDWI5Euo7NphbA
	q6hiZzK/PIakur/sFbtQUukhbW2vm43igbjJZaxftUZbZYPvG+ho0PNTodBJGOKN1WrfSePL47g
	G6aQHA1s9vFAULLcPr8TCKwwn05di1zjbbjIqN13xL0aUIZ3xb3xZqZ6/UuyorQ74IqHI0t8QDy
	Z9qmE/sPnIoy6N3v0elmNUt719SKpAHfI0ltS3/YMrr9NfDfJdfl8ae3OPm7yMtBYO1IqFWYDRA
	zNZi9kS9wYMQ==
X-Received: by 2002:a05:7301:d18b:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-386b4f1e04fmr25979186eec.1.1796074516677;
        Mon, 30 Nov 2026 13:35:16 -0800 (PST)
X-Received: by 2002:a05:7301:d18b:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-386b4f1e04fmr25979139eec.1.1796074515810;
        Mon, 30 Nov 2026 13:35:15 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:35:15 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:04:04 +0530
Subject: [PATCH v8 9/9] ASoC: qcom: lpass: Add support for Hawi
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
Message-Id: <20261201-add_shikra_support-v8-9-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=5925;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=3hUljeQRRNYiEGPFDQ8FRYP7waGVhPcOEHmhMzAn+BU=;
 b=ec0uGNG5oy/TBUxXSZZwJwKP0CqQkFvLoVbunH1eKBGGRrKE+c7T2EihUeNcK+Rdl0lTftb5g
 c4Xqd8/YNMmAeCd+tYb5Uxzha1WeXxGv5Ghz6e0o8zTVqDAu15jDySQ
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX4kRbMBQKv92r
 PHiVjxiynnUN1feHJ9Dv14eTdUQPSu9/xvEe/C2HRHM1YDXouf4Ca/Ovm8f3+BjCpcVSpy9WPS8
 VyEVusVinSMamv3U2JtOZNinry+zC0k=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0dec15 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=zKpKYew1M8ZmoBANItAA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: H-gz39WF8uArNSj-PBrfndPXc8hkcwkI
X-Proofpoint-GUID: H-gz39WF8uArNSj-PBrfndPXc8hkcwkI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX9qbRzd14lVqt
 V9tU7YwnGXUzefTBuyA41NmqtWk/sM7GoteCcJpZlolYSy1OS+N1q1tx9fCvMY6pfGgIjaaq/IE
 Vz7PhcEv1wmVAIwv94az7g15X5QU5hJ3zCFs4PiTAe6mm3bgZ1GjOqMEz5tB5uEAGXVXpn9houm
 dvy6ybs0E6WXKzb33PjDnZWjiKYolA4SlQ+CS4K06Y8HAG+EklWwvscrjJRLVj0BOgOoqhm+z0t
 oPvEidwjmIbMxlPtxIc5+BASe5bT/fjHcw8xtT0/qy+bHdot2QsnKvWXimd0FnWyjzMXUB4XtwV
 mh0D05IMUtPK2cgB9GNQ9TYzQSQcXKcQErjezh+OpO8alSfi7BwRlNDQ5jTeUpQIGzkV7ERpZnR
 4mfbH5kF2vJIqQYpVEnspwEcTwBuuIhp7qcWeuw4kHO7krKZyHZXBUexBj8GK/aLW4xictFtWVk
 hjqbRuyPcHoDHxSzy1w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Hawi and Maili use the LPASS codec v4.0, RX macro register layout
of LPASS codec v4.0 matches the v2.5+ layout, so reuse the existing
v2.5 register access helpers, controls, widgets and register defaults
for it. Unlike Shikra, Hawi does not require FS counter bypass or
adaptive filter blocks.

Add the "qcom,hawi-lpass-rx-macro" and "qcom,hawi-lpass-va-macro"
compatibles, both pointing at the sm8550 match data, so the version is
read back from the hardware at probe.

Enable the VA macro heartbeat pulse and the RX/VA macro LPR clocks on Hawi.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/codecs/lpass-rx-macro.c | 14 ++++++++++++++
 sound/soc/codecs/lpass-va-macro.c | 25 +++++++++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/sound/soc/codecs/lpass-rx-macro.c b/sound/soc/codecs/lpass-rx-macro.c
index ada88e5f3b1a..dd5223013574 100644
--- a/sound/soc/codecs/lpass-rx-macro.c
+++ b/sound/soc/codecs/lpass-rx-macro.c
@@ -665,6 +665,7 @@ struct rx_macro {
 	struct clk *mclk;
 	struct clk *npl;
 	struct clk *macro;
+	struct clk *lpr;
 	struct clk *dcodec;
 	struct clk *fsgen;
 	struct clk_hw hw;
@@ -677,6 +678,7 @@ static void rx_macro_disable_clocks(struct rx_macro *rx)
 	clk_disable_unprepare(rx->npl);
 	clk_disable_unprepare(rx->mclk);
 	clk_disable_unprepare(rx->dcodec);
+	clk_disable_unprepare(rx->lpr);
 	clk_disable_unprepare(rx->macro);
 }
 
@@ -688,6 +690,10 @@ static int rx_macro_enable_clocks(struct rx_macro *rx)
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(rx->lpr);
+	if (ret)
+		goto err_lpr;
+
 	ret = clk_prepare_enable(rx->dcodec);
 	if (ret)
 		goto err_dcodec;
@@ -713,6 +719,8 @@ static int rx_macro_enable_clocks(struct rx_macro *rx)
 err_mclk:
 	clk_disable_unprepare(rx->dcodec);
 err_dcodec:
+	clk_disable_unprepare(rx->lpr);
+err_lpr:
 	clk_disable_unprepare(rx->macro);
 
 	return ret;
@@ -3841,6 +3849,10 @@ static int rx_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(rx->macro))
 		return dev_err_probe(dev, PTR_ERR(rx->macro), "unable to get macro clock\n");
 
+	rx->lpr = devm_clk_get_optional(dev, "lpr");
+	if (IS_ERR(rx->lpr))
+		return dev_err_probe(dev, PTR_ERR(rx->lpr), "unable to get lpr clock\n");
+
 	rx->dcodec = devm_clk_get_optional(dev, "dcodec");
 	if (IS_ERR(rx->dcodec))
 		return dev_err_probe(dev, PTR_ERR(rx->dcodec), "unable to get dcodec clock\n");
@@ -3998,6 +4010,8 @@ static const struct of_device_id rx_macro_dt_match[] = {
 		.data = (void *)LPASS_MACRO_FLAG_HAS_NPL_CLOCK,
 	}, {
 		.compatible = "qcom,sm8550-lpass-rx-macro",
+	}, {
+		.compatible = "qcom,hawi-lpass-rx-macro",
 	}, {
 		.compatible = "qcom,sc8280xp-lpass-rx-macro",
 		.data = (void *)LPASS_MACRO_FLAG_HAS_NPL_CLOCK,
diff --git a/sound/soc/codecs/lpass-va-macro.c b/sound/soc/codecs/lpass-va-macro.c
index 87532e4da5d2..1e785a5ad82e 100644
--- a/sound/soc/codecs/lpass-va-macro.c
+++ b/sound/soc/codecs/lpass-va-macro.c
@@ -266,7 +266,9 @@ struct va_macro {
 	struct clk *mclk;
 	struct clk *npl;
 	struct clk *macro;
+	struct clk *lpr;
 	struct clk *dcodec;
+	struct clk *hb;
 	struct clk *fsgen;
 	struct clk_hw hw;
 	struct lpass_macro *pds;
@@ -315,8 +317,10 @@ static const struct va_macro_data sm8550_va_data = {
 static void va_macro_disable_clocks(struct va_macro *va)
 {
 	clk_disable_unprepare(va->npl);
+	clk_disable_unprepare(va->hb);
 	clk_disable_unprepare(va->mclk);
 	clk_disable_unprepare(va->dcodec);
+	clk_disable_unprepare(va->lpr);
 	clk_disable_unprepare(va->macro);
 }
 
@@ -328,6 +332,10 @@ static int va_macro_enable_clocks(struct va_macro *va)
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(va->lpr);
+	if (ret)
+		goto err_lpr;
+
 	ret = clk_prepare_enable(va->dcodec);
 	if (ret)
 		goto err_dcodec;
@@ -336,6 +344,10 @@ static int va_macro_enable_clocks(struct va_macro *va)
 	if (ret)
 		goto err_mclk;
 
+	ret = clk_prepare_enable(va->hb);
+	if (ret)
+		goto err_hb;
+
 	ret = clk_prepare_enable(va->npl);
 	if (ret)
 		goto err_npl;
@@ -343,10 +355,14 @@ static int va_macro_enable_clocks(struct va_macro *va)
 	return 0;
 
 err_npl:
+	clk_disable_unprepare(va->hb);
+err_hb:
 	clk_disable_unprepare(va->mclk);
 err_mclk:
 	clk_disable_unprepare(va->dcodec);
 err_dcodec:
+	clk_disable_unprepare(va->lpr);
+err_lpr:
 	clk_disable_unprepare(va->macro);
 
 	return ret;
@@ -1973,10 +1989,18 @@ static int va_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(va->macro))
 		return dev_err_probe(dev, PTR_ERR(va->macro), "unable to get macro clock\n");
 
+	va->lpr = devm_clk_get_optional(dev, "lpr");
+	if (IS_ERR(va->lpr))
+		return dev_err_probe(dev, PTR_ERR(va->lpr), "unable to get lpr clock\n");
+
 	va->dcodec = devm_clk_get_optional(dev, "dcodec");
 	if (IS_ERR(va->dcodec))
 		return dev_err_probe(dev, PTR_ERR(va->dcodec), "unable to get dcodec clock\n");
 
+	va->hb = devm_clk_get_optional(dev, "heartbeatpulse");
+	if (IS_ERR(va->hb))
+		return dev_err_probe(dev, PTR_ERR(va->hb), "unable to get heartbeatpulse clock\n");
+
 	va->mclk = devm_clk_get(dev, "mclk");
 	if (IS_ERR(va->mclk))
 		return dev_err_probe(dev, PTR_ERR(va->mclk), "unable to get mclk clock\n");
@@ -2188,6 +2212,7 @@ static const struct of_device_id va_macro_dt_match[] = {
 	{ .compatible = "qcom,sm8250-lpass-va-macro", .data = &sm8250_va_data },
 	{ .compatible = "qcom,sm8450-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,sm8550-lpass-va-macro", .data = &sm8550_va_data },
+	{ .compatible = "qcom,hawi-lpass-va-macro", .data = &sm8550_va_data },
 	{ .compatible = "qcom,sc8280xp-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,shikra-lpass-va-macro", .data = &shikra_va_data },
 	{}

-- 
2.34.1

