Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548137;
	b=JtrhVWX3lPSGgM7M6DrjWlYOaYLbXRPzACw2WOk3OlgJOyAIWv6LjvU9CBy6OV0TDfVc
	 d+znvGqdgF3cgEsfeESlgwSxrDwn52s3apl1+fNIDskn7/BWtk4VtxVLNX5ucfh8fjm/C
	 saK6YiqbTLxenzKn4PeR3yBJrRLdQvCu1eH8RdcjxoffW0E6to/6V5WYPJ6kXfaDqiGkq
	 bYqm674Wa//JwJYKnKs4Bm3w0/BF+5vSF2W204U8cBRlq8tG6C9f3PnM3QWn98wkRm7Iy
	 t3UkJWoWLfAJUodb3kDaGPT+s+5xrq8pJeSjDt1qZSs7gzbwForYNceSJ+zBJHSpY8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548137;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=;
	b=S1frOjmu7AXRYtiPoF7mUq9Q2CsHrROGOBz81SSmjAKBJU70+ULj852rUWlp9/VjKMjI
	 NRidk5C97jqRLtmR88QmDmguIcRcCvfX20lid+0GdQAYwfueV4PYee6EGePTkppaY67wv
	 4b420pYdu2YPSXHt27OyWOBEvfBM75/soSfNCOuEhYYMxQJZzHQBncVFd1qh3UJ1XcHFO
	 5401uIbgUQhJWLqVLmXOzq+mMy10aijMHe12hJ76REAT0KJj+iMZzGT6+6cd6hl5OkK6v
	 oDthbpzAfJ6eRwKMUEjzqp2Atb79qV35e19TIsL7xvYSFK+rmxMJzZV6riBslqlAoIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovPmJYBe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hyq6VLNU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25905606A682
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25905606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovPmJYBe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hyq6VLNU
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBlHhS1551743
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:42:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=; b=ovPmJYBe4o6sz3++
	R/0x4UyPr4f6gMKiJr8A+O2IgN/+DnXY8V0EdQxnyuaj+sO7TvqscQK7LewGW9FH
	ay1rZ3FI7NziYSBwK177Zs5aiONpM2IjDkZgb0dRrf/wB1o5xCax56Xa6+nXLG0d
	Lw1GmSbnIZ5tnaHo1J+964Mzk6N721z7qocLMG9xh0sfT0J3rFAk7tH2cD7k9OuN
	J1nIIF+OuwNj/34CZXSCfNrFs+/V0eeXyCbg90n6FC3uZnJnxz+UByDHrCXONsUo
	EtqNyEuLLH05HkE5zod/rR9kwoup/xVsbmlnX5KmRJYLgOE6jH6HpaAveE6ivIUk
	HxskmA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwsttk67-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:42:16 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso7837979a91.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548135; x=1799152935; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=;
        b=Hyq6VLNU+haqbvp3e6jG4fsg+lMnY99Qh4/I8Wfg+SZuLbBFq+0UpgeH2S3CCVdeFY
         KfW3cwgivgR62i/w+0xkAz0lF5OT6iKys+NhFDIQWFCSwHxgzgrdOOQ1CAALygOxooqv
         CivFtl5TiM9M6T2INA4kQ6Ju3s5/qOLqYaN503chmAoy9wD/NVqC424kvJgcetIUgp7l
         k7fHAEun+y9xcH1TXSD3JF9q2mUf4eUKklQ3JkFKiW/IYVs3hYGaB2sxt+pElnWWUGDM
         avK6lLrxf1GNtdHzSx57pqmLqn/XjlZylwcrnWtSrN0vISuScCRcs/ALmpXaBPAFWIFS
         cBmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548135; x=1799152935;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=;
        b=DzcwVYUR42luCdLqJl2NGN9xY+r0DXCLCUnLoGiWIv2Ax3irIqEQYy65AzlJRPXH5J
         XPWPywhaWh75aVkJWOSPgPhO7JNJrjDsev5rm0OPAELGurQe3B69uMK5JK6r36IuRsKw
         4uoqarg6C05ii58izRZqsFHoFSTksBmaJJeokuNrfeE7ezknE9JesOJno5LbAT06rs+h
         lK6vFehrVNzjnBH24zyA66UJLMYFG2wB8AXbZ/8c5qDum5FXN6xzkQ+1S/G6C3z2YJsQ
         m3W/BbRHChH/WagvetT6RjYeJwa3XWLUcdZUrLLHuk8ylC1nR+kir1P6V5ZpcDyzeCJs
         xBHg==
X-Forwarded-Encrypted: i=1; AL+hErGqws6NOZAmoPaW9aJwT2oUq04goROQq5UwByDCOYxqnNxPcjrfJgjHWNLZ7bHAewf0jbzjADqlDMnK@vger.kernel.org
X-Gm-Message-State: AB4q+uGl9WJ+pfNmtxuNC6pFrAzCRv1L3b/oNwzRMjaoupJLi5Oexbes
	cvs584f+uk1C67+kTAiY+sR7DzPN/2sgRpI2CH8Fu8QraJZ/XrHTy1dKJPQQcQJyG62VIsrCER4
	0LibXRNq2F9+809sA1bfaKiPuQpOX79huMlMiTSnvQT2uQyPE9oKn7CLqKf+IUf31
X-Gm-Gg: AZFdTZfFAKNodopns7vymyrUiPMG/x5ZD28IfRFY1iOWxhovCYi3ttw5V9Zvrd0NHsU
	XwVVGPkPsHymdQ+8pHscdiMSgn7owywlrbRSKUUDnMzm1j/dPfwqR+umfuynD9ES7TqFwcGCD3e
	2qoNIdyGtZ7x4bSDlnPu/2LpNZS4WJik+HqvOwzcPyJbHxNu731zzbggd+R4LgFGOUm0xl2XRG5
	iSt4F3ZNPjjjeHi2Axd6ke6vXSetmgu0KsLuiE0vHhQCxuZ0wFvkVUji6zAGnE/OeCDuCLm/jNh
	WDPaUKcsIVGIIVUPTzwCMrymtYmzVrQ97awsCVX2JG3sq5mQcSlskdNeU2AtJDR+QMBaSnN8Hr1
	9A+TzVE2qRO2j+POhLt3nwfoGCKHx8RM0oNP7EvwXiVKTF34mny1KUcVGAhTdYdLsa9dtQE11s9
	Pe3H9MiVMx/gm04Q==
X-Received: by 2002:a17:90a:e70d:b0:3b9:4926:7df2 with SMTP id 98e67ed59e1d1-3bbbb6b57ccmr21249042a91.31.1798548135132;
        Tue, 29 Dec 2026 04:42:15 -0800 (PST)
X-Received: by 2002:a17:90a:e70d:b0:3b9:4926:7df2 with SMTP id 98e67ed59e1d1-3bbbb6b57ccmr21249001a91.31.1798548134584;
        Tue, 29 Dec 2026 04:42:14 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.42.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:42:14 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:31 +0530
Subject: [PATCH v10 7/8] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261229-pm8010_i2c_support-v10-7-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Adine Vikash <hello@adinetech.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=4691;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=0NgYdDdhD1MEXzSohjfP03Oi4TQ/jM3cFEsjd3Jn7Gw=;
 b=0v4r5bsit0wHUmcHUwxZjI+kiKE5IDTdrGs3v4i4JV3hEoUVGpRA7cimNxpAjF0rnWfxwPzOC
 byhqEQNNiV5DjVf2Ogn77v4vGWrIxPs9jnfFYdnlPwN3oA2gmXg6Z1I
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX6XaAbiupZngt
 y0OAgp3TZf8Z98wCfK1X6nmj9IToPFQ4RlsEGdC1F+EYr2K4lygjzX3yBIDVDyXyZNSaas3SWM7
 SoglBEgbYdltb2hm/y5/HLbWg19VEuU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX0o9aVmBNLn9F
 6IpVRTJ9jilliq+EhebVmK+oiHIgNhuJe7CDlEcsg3W0OCd1RrcxQSuhZg1sUMbWE7AWZBIblMS
 3U3/qvCYcgZk3BmUzXOLnkTIZRjb3k5pHM20Zrn9Mjv8adEUUWPw8DVR3dpM+wUFa0cfL4kOVf+
 FgYvP1/7xzSihIbZaI7jcagdMwyF/WCWyiBGQhP22ZTdIwNxE4SpSL/hFZTSqoyujpq+xIFMDpI
 2zqIa+IL101ssr6rdbF6YToYu0b1hz+FECHkB8RPz9iyrsTNi3rzsIUEWvHCyUBHQCeh6ZHeDQb
 2NlwLyBN6c1ICskAoWzanaCK/v0h2K/MtSUn0QQNheRT0k2davNphpNk49i64kOYkIW40F0qxJY
 VgAT1npevimvhK6ixknqGlFjpHnUIT4IgrL6KtMg4DEvag3NPvo7K0dF1YwsvUmux023cpl7mfT
 1bG9Fd3yRSQoniYQR0Q==
X-Proofpoint-ORIG-GUID: _I0CLUfyxZ5OdIkEloq6kgqr5WD8EOW0
X-Proofpoint-GUID: _I0CLUfyxZ5OdIkEloq6kgqr5WD8EOW0
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33aaa8 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=BGDOunw4AAAA:8 a=lbcZtXRpr0qBkvjFNboA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=Qvf6fRXNrUag_2cH1x3C:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is often wired up with the interrupt pin tied to ground. Only
register the IRQ infrastructure if we have a parent irq.

When there is no parent IRQ, also skip adding the qpnp-temp-alarm MFD
cell and its IRQ resource, since that cell depends on the IRQ domain
created by pm8008_irq_config().

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com> # Glymur CRD
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Reviewed-by: Adine Vikash <hello@adinetech.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 82 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 60 insertions(+), 22 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index e127b6fce849..968af642a934 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -208,6 +208,14 @@ static const struct mfd_cell pm8010_cells[] = {
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
 };
 
+static const struct mfd_cell pm8008_no_irq_cells[] = {
+	MFD_CELL_NAME("pm8008-regulator"),
+};
+
+static const struct mfd_cell pm8010_no_irq_cells[] = {
+	MFD_CELL_NAME("pm8010-regulator"),
+};
+
 static void devm_irq_domain_fwnode_release(void *data)
 {
 	struct fwnode_handle *fwnode = data;
@@ -215,20 +223,51 @@ static void devm_irq_domain_fwnode_release(void *data)
 	irq_domain_free_fwnode(fwnode);
 }
 
+static int pm8008_irq_config(struct device *dev, int irq, struct regmap *regmap,
+			     const struct regmap_irq_chip *irq_chip_desc,
+			     struct regmap_irq_chip_data **irq_data)
+{
+	struct fwnode_handle *fwnode;
+	char *name;
+	int ret;
+
+	name = devm_kasprintf(dev, GFP_KERNEL, "%pOF-internal", dev->of_node);
+	if (!name)
+		return -ENOMEM;
+
+	name = strreplace(name, '/', ':');
+
+	fwnode = irq_domain_alloc_named_fwnode(name);
+	if (!fwnode)
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(dev, devm_irq_domain_fwnode_release, fwnode);
+	if (ret)
+		return ret;
+
+	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, irq,
+					      IRQF_SHARED, 0, irq_chip_desc,
+					      irq_data);
+	if (ret) {
+		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
 static int pm8008_probe(struct i2c_client *client)
 {
-	struct regmap_irq_chip_data *irq_data;
+	struct regmap_irq_chip_data *irq_data = NULL;
 	const struct regmap_irq_chip *irq_chip_desc;
 	struct device *dev = &client->dev;
 	const struct mfd_cell *mfd_cells;
 	struct regmap *regmap, *regmap2;
-	struct fwnode_handle *fwnode;
 	struct i2c_client *dummy;
 	struct gpio_desc *reset;
 	unsigned long pmic_type;
 	const void *match_data;
 	int num_mfd_cells;
-	char *name;
 	int ret;
 
 	match_data = of_device_get_match_data(dev);
@@ -255,6 +294,19 @@ static int pm8008_probe(struct i2c_client *client)
 		return -EINVAL;
 	}
 
+	if (!client->irq) {
+		switch (pmic_type) {
+		case TYPE_PM8008:
+			mfd_cells = pm8008_no_irq_cells;
+			num_mfd_cells = ARRAY_SIZE(pm8008_no_irq_cells);
+			break;
+		case TYPE_PM8010:
+			mfd_cells = pm8010_no_irq_cells;
+			num_mfd_cells = ARRAY_SIZE(pm8010_no_irq_cells);
+			break;
+		}
+	}
+
 	dummy = devm_i2c_new_dummy_device(dev, client->adapter, client->addr + 1);
 	if (IS_ERR(dummy)) {
 		ret = PTR_ERR(dummy);
@@ -285,25 +337,11 @@ static int pm8008_probe(struct i2c_client *client)
 	 */
 	usleep_range(1000, 2000);
 
-	name = devm_kasprintf(dev, GFP_KERNEL, "%pOF-internal", dev->of_node);
-	if (!name)
-		return -ENOMEM;
-
-	name = strreplace(name, '/', ':');
-
-	fwnode = irq_domain_alloc_named_fwnode(name);
-	if (!fwnode)
-		return -ENOMEM;
-
-	ret = devm_add_action_or_reset(dev, devm_irq_domain_fwnode_release, fwnode);
-	if (ret)
-		return ret;
-
-	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, client->irq,
-				IRQF_SHARED, 0, irq_chip_desc, &irq_data);
-	if (ret) {
-		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
-		return ret;
+	if (client->irq) {
+		ret = pm8008_irq_config(dev, client->irq, regmap, irq_chip_desc,
+					&irq_data);
+		if (ret)
+			return ret;
 	}
 
 	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, mfd_cells,

-- 
2.43.0

