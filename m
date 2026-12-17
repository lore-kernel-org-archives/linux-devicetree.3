Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514560;
	b=aKowDgopJj44P0NGzMI5YWhCp2/tNOrDlpbpcYtbpKzymx/8m1iVcIxfwgg7KrpIOpKv
	 OHlxiFTPf2tNeOWvynEaTIHnSYZ2LOnrAi2ltCHoQIcaM+AxlSCYsFhZ3ZtK+BdlvSkXP
	 uV2RD4R0l7BdE+1l5BaYeZguvjyceXoaTHcE2wi++f1BjN/Ch8u00Kssyr3WtxuJLi+qI
	 GMG2ENqh8Z/3A3IKInksOVTjYY2AC2uiwuH/62YjFgB/1wHa9Iuc/R9ySvF83u/jO/Hyc
	 7bjOHxAyV1m2GQhsvEwSWlqOcRHIn56sRKkqPEjOkXAVL+iDe1RAka0t2G9+rkKHZFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=;
	b=aHucVtTUIKqO6CdMiZRV3PKJir7fYtpX/vNMz1Cp5nfl9CPHT7ue/zTWyX7mGTVzmVyL
	 xAyoLg4s6EE9EpiWzB0jqrlv2Dq490tMvx13jfe256q3vxeQX/aRcTUdrlIaroRw3yV3+
	 RLkdwZOW1SQ1O3zD6L5qHeiPfKl0K6nMcG9uZQePZZ4VrZj0YawIlEcZC/mFtiSyFHgut
	 4fiZIwHRrQDyxABqOxGrowV5aK2EN1ks2XdplcdAyiV7ZoDLQeGigbAU4mCvkL7BBmaRS
	 l8BnTKd6uuJ0KQN9/dWBPh0PCsHaJNGvUmCVsO+dTwBr/NXiDIRWsFedL1o9H7yF5Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EVz6z5Wt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fl6pPxQg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32185606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32185606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EVz6z5Wt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fl6pPxQg
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQWVt1937717
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=; b=EVz6z5Wt29rvLnMC
	d5JQsJAK9RhmyaDiOx8kDe98HUsI3FC3z4DgtUPeDcWCtl+/gJVbOuislz4cxsIf
	s6H+nbDB4j2k+/nU5w42omie4bIfGFOyhvRjMYhdmnVz9piAfRJpYNE7/U0eBbx7
	Ipewt47jKCQaWZYpUCN6lZ0Y+ctFB+s3L1rAF6P354ONSh8lnNy2CeRNBk/Pdw7c
	w+IR9s8B8anvMl9rpTZmuqr1RPCCPGhkLBzxObIqCxOeMDyaQvObOZ7FZxmIA7rh
	P2XRDqJ3IVI6ajc8P8YlCOVOa8M/uxwxkiLbjmJFVC6TXmCH5mv/cd0JbZGELzjy
	bmHdWw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxst6p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:35:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso181375485a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514558; x=1798119358; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=;
        b=Fl6pPxQg9h0y2sF3nkGzn/IHtpnic+/vSxhkIYbOH0Z5l9rAz1ebpANqy/E1+9gRbp
         KtcSRife/uFReorM1a4zFHLbyOvV1GhVD575oQKykMI+1WDsdon2CDrQTSRVnDTEbX/q
         KuVQSi8HudBiTEKQoMiVOwv5LNqZAp6EU95B1/QLYFWZVaazoBFg1081Vw/N9xGJ4vw8
         GKeiY6JkuYyck7mcxFqogYo1i+BdMLHgTVBD7mSxS724kWa/TuvC/wTbgRft2cAaoK5q
         3XDomQANXVoP0CyZG2v7H6tz96lNqp4WyUE65dR7vvQV+IyOt87JYC2s47sZnhFK+Om4
         tNWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514558; x=1798119358;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=;
        b=FqHuv9+5xT1IA2xPCsh17U5sd7GkHzA1I5+sCYqloZ4gc/GSKBYalzbAmSCpssr7sg
         TSI+8bhNoRd/jxgO6VV7/9i2G2qVil4fOh8CwtNiSrxoV0qlNucwsl8cJnqWFvG0Fm2N
         Y7rzYV1UMljEqxUugTIMFxoaEO8YTfyhMu9mVU50NQxzgZBGIlFlEAb2iNYm0PbLk1Sq
         599FfgaCiuFzkKArZB4AgZirlc6+dRT1q4O0Ym5+TeNR9lsU7LbIGyiH7/vBQjvwCrow
         0xBWUP228lG7AGM8WMRSVUMEJqWmdNBMmHlidYn/pHtmdhC3HjAkM0ekii1e4GjKLLa2
         eKng==
X-Forwarded-Encrypted: i=1; AL+hErFvm6MPlTToH08TPq4gHjQO0QVtvyyhfS6OnU/Efl1GKMKQ2XxgpRhrOMPByOnrT4Rhx90YkkE9jf7G@vger.kernel.org
X-Gm-Message-State: AB4q+uGlZ30uUYzynuvs+Ig7WwNku1B4EaASsmvKHrQFcaPGJDMuD3rN
	7cURgWfbsGhJBwZZkSsbn/XIOQkrHcC9yoY/luQHFCedn9yRguF4tut6C5NrTm90mciJv1a3aeA
	f47YPeYgoc3czc5X2K9hRfMMUdNYwElsNtx6Q+VLf0hPw68XJ2wv7aeC4SjJWSHT2
X-Gm-Gg: AZFdTZeuJOpK8CqzMyPo9LI12MpHynlOlJGdQkHXePX3LlZ1Hdcifmtc6xKtEvY0tGW
	SdNDFpUFQ3RV1GLlTDgYWAa7odIWgw8+UQdoBE6qnqCilcwD9wnJ00uK15D97zO1Bz8JHHEBm9i
	aTaK74ixcqF1/R+dVEBfOHsX+8RkJoTEct7HOvijwcvUWxrUU1jClacD6M6jd6I+KSk3ai53ar1
	LSEjyCwli66bbsY5HZHuRppiSU9sBGJHL79w9h0jcZoLTZlyhhxlOdZafLw2d7R8HRmPlAm8KwP
	ppbSWpdes3AbzHm91BH/70sWQ5yYDTvgFDGdag8BrLwRoJPItSxvOojdPpcojnI0Z6YxmCQ6x4r
	zZxy0FGBAiliDfpyPOBKAAkcBx+wERqZxQWV5P/Hyu8kaAhjuFEwKSA10z3lXf4oUkYyQuwrlLN
	di7eggW+GrXvL45BySpfiA4UCHu5BY9kY6gmabef/nkxtccZoC5CS2+h9zXO3mdeAixErqnYrY
X-Received: by 2002:a05:620a:ab18:b0:94b:a2e:7d6e with SMTP id af79cd13be357-94f11d0f744mr251843685a.27.1797514558029;
        Thu, 17 Dec 2026 05:35:58 -0800 (PST)
X-Received: by 2002:a05:620a:ab18:b0:94b:a2e:7d6e with SMTP id af79cd13be357-94f11d0f744mr251836685a.27.1797514557391;
        Thu, 17 Dec 2026 05:35:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:26 +0200
Subject: [PATCH 5/7] clk: qcom: mmcc-msm8996: enable runtime PM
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
Message-Id: <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1011;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=1Xl0Q1h97SYjFiedyz58MJTC0Efux6Q0Us3AZcSxH3w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+UvW7U8Xom83WjWoEHD4jULRI8zQLGY5kh82
 gKSOFalJryJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLwAKCRCLPIo+Aiko
 1f/PB/9ICOJsfhDG3bJ+OmlMwaxfxzXvBOKyM/jnU/uIA9ijOQsVpAiiClepobpRU296oYVZnqo
 TFaeq+TyA6ldGrdYixLLNklmTYSY2dNisuENI+5nz/jnnumDQJl6fs4JQ5u/WY/YwJbVKQ/krUf
 /qW3gV/Zqeyp1PVzd7nXolK3VAVDobCeqlsChOkZ75L0wLhcL0Wp0bMqDg0g+9Gon0hOyyTzeRi
 krGHiyKLISTTvC31lQSjp4ywvaL9Ys/QdqzJIp8G3YKe7aps+zY994gjDFXaAf17Z9zX/Gn5hAE
 riMH3ChBj1G3WPjesS21EaJ77Ou7R2qLuU9hUGgTMMt4x+jX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23e53e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=pIabIXUxIEVk_nG1BQEA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: g4zwGg2bVF-CrEZQyQS0Fjj8PQeR1mzs
X-Proofpoint-GUID: g4zwGg2bVF-CrEZQyQS0Fjj8PQeR1mzs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXzaw3/rIVcipW
 WoJisCy6r9ywEbFKi016Sq0BosxQyRX6tAYZXb/qVnqnL2dncmsxy+Q3kkE4z+TzmAXF2q8ejzW
 nojmIjm72lU00nwXZ/z3wQUCu/BanLYWI0Kd/JB4JnfW7ttLxESF7eD5kFosiRh5raWeT47Gdib
 sxdMRt8w81gZiiSt0RgK7GSdwY1P8N5EmF0L9HN+yZP6rzeYB1lH+B5vAaAkZYuuNiFdbkJJa/e
 eZT/KPc9A7FEf4M48ZV0T3MWvCMqcoD00i7DttnGZjRWVejzh+zGP2/DUbgkPhpTjObxUidEPqM
 0fDHgPVX2x6LsfGqyafPF3xP1gIxQrBtYkHTTLW9TCV+1G0iYae2ob1/258kwdi+LT7R8yQK7ou
 EZreLVfFISGpGCH69Zg3CJ39XICd537yR69tCEN/F5pp9gfvaz9VJ4jpQwFHLswuH4feLZxjJd8
 sP752cDXiNVEN4yPNAA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX9K4dbJ6v6h/H
 gXvMEQlyFk9HWJnWY6vz1F4sn+xjoQyAPrut4OTC9RCIp17H9J7NAckFTto2qos/l/7nyywQKnc
 qaMtbLDZYJ0TXHQX7sJc7QC/BFeUP/A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170054

A performance state the video codec asks for travels up from VENUS_GDSC
through MMAGIC_VIDEO_GDSC to the power domain of the MMSS clock
controller, but the controller does not use runtime PM, so it never
holds that domain itself and the vote does not reach the CX rail.

Enable runtime PM for it, like the newer Qualcomm clock controllers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8996.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/mmcc-msm8996.c b/drivers/clk/qcom/mmcc-msm8996.c
index b8dd374df2e4..518327123515 100644
--- a/drivers/clk/qcom/mmcc-msm8996.c
+++ b/drivers/clk/qcom/mmcc-msm8996.c
@@ -3602,6 +3602,7 @@ static const struct qcom_cc_desc mmcc_msm8996_desc = {
 	.num_gdscs = ARRAY_SIZE(mmcc_msm8996_gdscs),
 	.clk_hws = mmcc_msm8996_hws,
 	.num_clk_hws = ARRAY_SIZE(mmcc_msm8996_hws),
+	.use_rpm = true,
 };
 
 static const struct of_device_id mmcc_msm8996_match_table[] = {

-- 
2.47.3

