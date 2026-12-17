Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477225;
	b=25Ks+2G5TH3paePV4slCnV3feutNfKkA4cloqxOuhkSM8pjFJUDQEq8vNFDudjgD8jh0
	 RzdAawe+F+ajAsNqIWItmxPnM7KmMH2Hk1oop0j25vaWNJPGgHGT6Obdn0YSfyQ6dAJuN
	 kfbEn5nxv/CAokzxnHKaIwUOPXq3O08SgSxVs74hPlOmXMnAcBvbwaOaboZk/1JIjgP/s
	 o3JixOPF0EQvKi2kvgFS7RqH7XUSSShWOuGwDfLBh9zTQKzlXVeLvlq2X+S7K46BFuX6b
	 aNiOuZ3NpeDDObPZjOhflMSOGg79mmLO4rjKI3K2vOH37KNlrIwqnplIIszlhAeCk3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
	b=awqc10TQOS1tQH/V5BSVq3x9Mte5YSMQIHsAHy8C7qFfwErzJaQNIJloCHQExJVkBfYT
	 nngbK7IbEfL6KP4MMp91LGdbv/JUveDqWx4th8j8gU4E6c9IpQ/TxU+wiVjFKDnRPQ6x7
	 WpMhGJ2KDlq5FUlnwA0KFzK0kjq3BlpP5ocQc6ccwfEd1jqa/GgkMrU2SDXo+aQjIVK2Q
	 WdjJlPoKL/IRqVgG6GYId4lySEuM+REVfBw2vnAB5GFCJLiTD2qbovUBZxx4DtjdzVtB0
	 RC9gKckCcLIhu23bhfGJd+AHwTIakXsloEACYCJ5YCs/3xuypjVK7v7tc1usMlJrRZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tj+OiAFx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BlRIFh7E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B97606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B97606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tj+OiAFx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BlRIFh7E
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNtvir1747315
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:13:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=; b=Tj+OiAFxPy1Q3g09
	MeViIK5vjNuojOqAEzlFOMSffnikpnlx+huS2e1GacILIyaHes3lbob+LwY2guJ6
	7DQ7wFhSXYEj8Fh2WG/MT4KrJH2xMQjOqtlGMioYtUhoB7jYzt7rwnfTLjM0v6uw
	UJHgrNnm9Ga+pBmaK6WjOoFcJvHuqoaPaBlm2vAP76HJUDFA4xtjENETexrpE4xj
	bnbwOU9BBqULnPslAlsm+AlRR7cVDkHSw25DpmltKo2hBy1YJnbP98xNj8Sw8C1C
	nTxtFDOHGul7ZROF1LABwwi7tr8mhSE4XjSDK1EiEVo0j1OgkYQ4+BSJwW3M35Yf
	QzfESg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsuq6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:13:43 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so76051885a.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797477222; x=1798082022; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=BlRIFh7E5oZuvf1yekzt7/3sJnxBPZFdWxkuqQF5iEdNr34MG8kToJ+v2MsUSQ/iPt
         WoY967/BxxGrwuBdbnTLUg25jrhbgZPBBInc4xTCErLpb9tk9xaOe8Vuvjw+X5AEmEG3
         5lq4Pj6ScJ/poWiHwsVg7yyWYv63AwIgWcYAeR8J7CJ/IH/uau8fViYFCT/NYPgSPknn
         gshnFRLcrSevQUjCAY5aN7q6Tk1neb1CzxYC/bJvQZ5dcyaeheXcyb4vKv4hpqsaTm4l
         QDQ9r5ayb38VUoR059hSUCRHCox7r0cj1HzlF7ZuXTTKnQFxmvFPUxKhRqGJPW+up8pg
         Ejqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477222; x=1798082022;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=SDZ4tT7/nkcutxLX2uL0Nn7XIRftf2TrrgR1NphE79WxbUWs9Npu89AQ49rnCYCPYq
         76PX0TQ3WiuiJgLI+hqK5gide3YW9hfLj/R+ddmfJL7yRQQyPyh5xjo0CskqO4Z/3HEc
         /CybOV6LfkwHOOYBc9FGhCvxtbP4Wv0+Pgr6O9MhHlOmLZP1gCQ9hUCgznTlEs5cI7oh
         sYvGMvc6/UOWDyDWM/9GItCWPb8zk98KP+zX2BmDqpEEgqyeK6ZFPpB5Ok/9eR9U96qm
         LqZX/g3f/yYVLQPGKtUYM/T9jB9oXUtyJ1sBLEjfMgdslcYfOR180qtkvRLaHqVn7rGV
         0lvQ==
X-Forwarded-Encrypted: i=1; AL+hErEi6JUF/dmasimAuxuUkfYlj6x1jq94RlxkGIXJrSGfe6ATjgm/6n609/i1tIfLOfL0MygwMGoXq7n0@vger.kernel.org
X-Gm-Message-State: AB4q+uF1W+EV4DZEDQxBmJfLEmfeXXU3Y7ktqXXHtkqwh04tyNZnc6gk
	H3phdwWl8uW1SduGmINGa/Q/d9tanVSW+dN3N9K2TrvZauiso6lfqSMH0r10xx4fQNvZzoMxjRa
	lHVfkZ34rJ3Xqsbn6x24iupepbDpn+prsXsVvsxhZU4KzgbHUc7Y/CxqnYG42u9uk
X-Gm-Gg: AZFdTZcuBLns6CWIqmgu1/3cgUazXHZldO3gMltu5VpG218PuMju19imHrI0XeQcLCh
	oKyvdGluNwaZenG3EDj9OEUqUSujMTCodGfcQT1ruHtYaPpuxfMDwhBEX+K9/u3mTdFPTPw5Bvd
	fMFrkghvweCS7cdsNGlbAZT7jSo+S3uocntgbKy/XpPx3GChldq4CV38LwdASxbdf1T0iy8E+n9
	MlZTOepR6eo7l6JPse3CyshFe/8jW23qWWg+LzAlEewU2jBlNh+S/13TydzDzW58JUHkam+PfuR
	oMAUC2HFFKpv6Un8W4VwuqpOHF3qs/MYkolyWrHoqoUWgJtgbsmyxVRdf/o4tfB0lnzek0tTlos
	rB5bJT9bx1LawOW8Wthp2xwZwj53zGM81VKb1YL1JNz3hhqXMT8SZiaJUUJWjsrEUZKIwjpveYq
	Hz8yy+iyCKjUI8H/hg1Tllcjee4fHdHRSNLex8jHrM5trlzZS8On8+ZYs7cFEICl8pcvgdxJbs
X-Received: by 2002:a05:620a:29cf:b0:945:f099:8776 with SMTP id af79cd13be357-94f0e97915cmr76284985a.4.1797477222374;
        Wed, 16 Dec 2026 19:13:42 -0800 (PST)
X-Received: by 2002:a05:620a:29cf:b0:945:f099:8776 with SMTP id af79cd13be357-94f0e97915cmr76280985a.4.1797477221867;
        Wed, 16 Dec 2026 19:13:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbddfasm9815621fa.10.2026.12.16.19.13.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:13:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 05:13:27 +0200
Subject: [PATCH v2 2/6] interconnect: qcom: icc-rpm: depopulate SMD RPM
 child NoCs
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
Message-Id: <20261217-msm8998-icc-v2-2-b1179274bd6c@oss.qualcomm.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2196;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Xh72lNqYplYKcJYE7R0i/iKu7/QRhdm8ZKGDpnSua0Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI1NXqjfut0YgnATs2t56Y8en8H8NEqgL3TL5S
 gTKeFZHVuOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayNTVwAKCRCLPIo+Aiko
 1UwqB/97yMCEcL2FanVFPdeoNIA1T0TzMrTi697/oG4eNuZd9CePRkJBAO6rTyI843wWxCDAsmQ
 CuNbLVJq2uR2jruTIAmm1/MBQKRBNzcYA5rXENYMqXdxZUbZ0tx8k6Yso9CDcOhbWdVNAAeGfQK
 MENObn0qknmaEnSzFQIlfPPy54jkagwjRRdKVhToT7Xjk5seKhwV2TuR8d/oqLf4tLgyznV2Sqb
 2YPBp30EuYSuGgDyHH+seSXuHrEEsqmU/dBmMF+TwGKkV1SB1Yya80cValdz/LqQv5jq1DQTThy
 1l8MQ9KNs+cV3QudYrKzdNPpXf823N20HLCjy1Qta6uafoKv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b235367 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=e1y0tE9BwqTnTAXGza4A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: wiECmzyy8qudKJumcYv0zBuTCSqEy-_s
X-Proofpoint-ORIG-GUID: wiECmzyy8qudKJumcYv0zBuTCSqEy-_s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfXyNa3EJ8pFNrs
 DzBF/ki9AZg0wNlvn/PAjynW5cUeOklYjIynF8f+FbKIuTTWjqy5nMDH2iVzHH6scDjCOF2Qvvh
 4V1w52+IqvaE4AkbYeVl4lHP2Yk0Pze3yG6T45QSb741wyUBmF2qMEam5E82MXLrzNip1FPbzj5
 8HetkJuk83tRY1DmYMoSDA/HpGOxhunzklXkJ7l6JjFt8n/xLouSxYgtR1tJwbJGTM6YVqkj/Jz
 p+Nv/mlTxhRQk0nj8shK5ShFqZ2Ru/YWXysErkGEemCowKHRQZP3t3fLLb7WV15TGF3Oh9+85+e
 23AlGAFv0tG4uThFcAo4jvMeomCu+7ByvSC9nERiYuB7PdisZnee+5WhVtSn8tnTgZgTS5Sr2v8
 0HVGx8alhR793U8ke0OVjPyzd1zKY5vcReZh1C1eb2a+wLa2eDmNxL94sTEd1OM9raFX5w4RuvU
 9e5Qt7tIow8W2XKuaNQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX6z5HUgg0k0kR
 vvpJWe5ZSUBezSGoi2IGVmRa6adFUEwd9CrwnnbX1grm6mXXhnWh9FGJ8pzx2yPRteKahkGzWPk
 o6yB5ghuvrtnyv5MITSfIk5sJ20pABw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170012

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

qnoc_probe() creates the child NoC devices (the QCM2290 and SM6115
virtual NoCs, the MSM8939 SNoC MM and the MSM8998 MMSS AHB NoC) with
of_platform_populate(), but nothing ever removes them. Unbinding the
parent NoC therefore leaves the children bound, although they live in
the parent's register space and use the parent's regmap, which devres
frees together with the parent. Binding the parent again does not
recreate them either, as their DT nodes are still marked as populated,
so they keep running with the state of the previous parent instance.

Depopulate them at the start of qnoc_remove(), so that they go away
before the provider they depend on, and on the probe error path, as a
failing of_platform_populate() leaves the children it already created.

Fixes: e39bf2972c6e ("interconnect: icc-rpm: Support child NoC device probe")
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
[db: use of_platform_depopulate(), also on the probe error path]
Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/icc-rpm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/interconnect/qcom/icc-rpm.c b/drivers/interconnect/qcom/icc-rpm.c
index a533f0f15fbd..f2ed7b852289 100644
--- a/drivers/interconnect/qcom/icc-rpm.c
+++ b/drivers/interconnect/qcom/icc-rpm.c
@@ -677,12 +677,13 @@ int qnoc_probe(struct platform_device *pdev)
 	if (of_get_child_count(dev->of_node) > 0) {
 		ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
 		if (ret)
-			goto err_deregister_provider;
+			goto err_depopulate;
 	}
 
 	return 0;
 
-err_deregister_provider:
+err_depopulate:
+	of_platform_depopulate(dev);
 	icc_provider_deregister(provider);
 err_remove_nodes:
 	icc_nodes_remove(provider);
@@ -697,6 +698,7 @@ void qnoc_remove(struct platform_device *pdev)
 {
 	struct qcom_icc_provider *qp = platform_get_drvdata(pdev);
 
+	of_platform_depopulate(&pdev->dev);
 	icc_provider_deregister(&qp->provider);
 	icc_nodes_remove(&qp->provider);
 	clk_disable_unprepare(qp->bus_clk);

-- 
2.47.3

