Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594290;
	b=CI+69kwAujwKwXaTkwu9orqw7ppaX1nJDFMWuw3AUJgSJ/Cbhj8tbk19YyG4u7MqA+X7
	 h0oVt8vG4FfRtNk6XxdYjXUC0nBvpHaxDenYFNHHG6WiTyYuH6pd8+CwkXzqnEB3RHSKQ
	 esTumZWm9CFl0tzQjblQJ2+H53px0ZPoGZc83RcXfzjKTS3n37kvT+woyyJQZfvfdIsPM
	 ULimIty3+Gj6weSSMbJfOkbUGDtAs744WaT6WYEd4NMqnKrKVR0OkkkA4B7vLDDp285oD
	 jSjIaVh+hCuTSOVePpiaPhw/wICBaDTbzQ44AVJPfAw3hYMdj0qMPMiYC/lq45LdHww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
	b=lJuLsSI+mvlE38MyMdRSugJ3njbkMBVq2FxSJP8QBirjzUlWCkRucY8w4FLlqUaGMbYu
	 B5FI63TWF6d+wuc42Nyw2a+brQzRUu95sbFvR9d7LPi8wSRnSFGCiuAK3+xahXAM8FsnH
	 poxuIKjJhSCR8gEU2zPhbA05rcT0MsBvsktyMVKANB8s3Mihgnbej/4Ng3FeKwKqCGuyo
	 X+OHrThKyWYnZV4AMcKdBaZn2sObAvIcfcfUjjFw4QGa8+tkoqn1ZiXY3E9JH/ur4i4ol
	 xuc2PGogIIMoQMzVeleVl/TB2jhmC/HHpUNG1C/UbtIn+Gj+KMnOlRxrE8KYHaZIguw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n5WGRpu9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fkUJigcU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D8B606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D8B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n5WGRpu9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fkUJigcU
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdNb471318
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:44:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=; b=n5WGRpu9870ul7vO
	cQuobGLzv/fhVTK1E+znz7K3BSSkDLyuNpAae2gIC16iv2qcCHC0uBtn9/yTQDK4
	8tkEXozmCsfT73KtivPq3MaG5GZNALAFkd5aZNEWGgQgrfJZdbzxTXU/Pza8QPIp
	xu3Pg/aicIO9AsMLX6m/gfwcsF7aoM7pCF+Q6HP/L5ifTGteL/jU52+88A4bK0Ii
	J+n5+tJ1EEpqNUwhG5nTTXnLuRowC0RJKr/tX7ycnI6pNcQFIezEdbFYdpSxcVso
	za5RLVIFQ5+x4aD8/lL15LzbPSq2Q3Qd6M18DtWJJouvvZ9S4M0C09FdRh2MO4ww
	3QPVNg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9rc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:44:49 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1659399a91.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594289; x=1798199089; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=fkUJigcU4vG8GSz97cLAQ7R1J4sUzW0FF8m0k7hiH0viUg0y7My30rAaVAftvpB1aC
         huatU83r91eZbu6hCrcj+LxutmKg8qT2ok8ilrYkBrEJ3FB7eet0zvh1qacw1h/BQMZ2
         Zn0v83mA8etzpve3yRU14kyfZ4rlgWTwrjOW+L5Yl//q8UBjubHWgTHuWwmkPopOXnJ2
         UmwbOtt0VfXQggb6MBURWeieXwkgg8oeyaLZYpPzFIfCehNAV/P1xN9CoAMeR/+XFYCC
         OQa3gOl0dr91q0nhnOl/KSpfyiYDa/wDJcik28v2fnbiUp9SWtOm9IpOi0tuQq4rpGKe
         QKlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594289; x=1798199089;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=RgbuGlgv9GeXb4VU5SK6/Lu918DtBAopblKIlis29p/n7dz+1Xu/kFIwP5OEUEbiEH
         8eZbC5c34b3Uw20yJlxzGEv/VD9qAPDy85MaP7Y/mbUFWJn0fZ4w5bZVVhA5INR0tdYD
         KJrwkuwCJoTmIsYak16Tpum02/zfU7ecMp39QBSuhJh032nbBuO5E0aT9a8RsgNx3klr
         kRM1dZGde1C9Fprk+MuPUnGPo1mhraOdXEdoK6cYPBbIsyNgA8jpM5RUIhj+qGrhxpeq
         svJeGxLD7pRa8pV6E+1VsSaMQKLg2pbX11NjzFYosbusvLEi5E9KLKncyA8rzj14tuii
         sBLQ==
X-Forwarded-Encrypted: i=1; AL+hErFmsa3oLm87eN9YbGVlt2d/Nz13TKPVWLujWlC88DoyQPg6lgh+TOfEXP2lUsYf2X1XQvgq1NO/bkHh@vger.kernel.org
X-Gm-Message-State: AB4q+uFi2palIG232+xl2PJoEJG9j7pJWh9MTgDErRJOl38Y2divdimH
	wsdLwm7XzUBomVHhWzpUhGgqHvtI6pp5m9+uCK6cuzuC2AVbqcv7wH6d7e0m8WiUPDY9UCEOgz+
	eCFD/TEfjeQpR6jihgWW8mAwvoC6KgqZi1l8o2PzX1mXjpZDG5iBa3sn98jl8LXid
X-Gm-Gg: AZFdTZf936kJX6IYyANMuq7mxZdBOs8xcqxjA/ZdiYNeavIn2bMBpTmEDtdPJhV961W
	6KisBbBQETCCNlRQb/rrwr68R21W/HQ/RChrWdhg4wBt7KRnSTtro70YtuzUFjmghJj86wtzo1x
	QFNHcJ9O+h6rTd6poPwzZJJlG0NAC0iS9/LsqCMNAMuKRaI/SZ07TOTOEe7M97KxNrbrsgmg/R+
	nXzFtGP8RKBTkmAHVTdZtc/XSklJUPN7uWvuSS7yB99XWe2BIrCOC1ITi0YEZlWoTLsAMGUGMXs
	edcgaiXL16SVXT99Mwvn0rq5io2HpVFwRYFyDWxSFJaujTZlK6cki0ItZmlmUIC4eRcdjZ6RwEV
	s/YbR/sJ0YsiogG+OzlRUtM3xTuG/wZZLyE7DKiu9jmBvMqZ9b5koSF12TncWrG7MsGMDZf2g26
	rQOm9b1m1dcY/09Q==
X-Received: by 2002:a17:90b:2681:b0:3b5:c68f:3325 with SMTP id 98e67ed59e1d1-3b9702ee624mr4074996a91.61.1797594288255;
        Fri, 18 Dec 2026 03:44:48 -0800 (PST)
X-Received: by 2002:a17:90b:2681:b0:3b5:c68f:3325 with SMTP id 98e67ed59e1d1-3b9702ee624mr4074956a91.61.1797594287382;
        Fri, 18 Dec 2026 03:44:47 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:47 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:06 +0530
Subject: [PATCH v9 7/7] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261218-pm8010_i2c_support-v9-7-d2559081e265@oss.qualcomm.com>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
In-Reply-To: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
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
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=4642;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=bzuras7slVysESv2t+Dvtqwt02xmmwE+qu9M3jJa0No=;
 b=Kombc1ceJkbFRWYaM+8JaJcIgRTrzfwebNoicRYat5EPAAE4+0WVldqMfVbnHTQ5VGlDfGVIy
 aZzLrMMABhcBiLVAqQBFDB6Tri6TQaSkxpqzcL4198/3NxTVDCADI4q
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX/FJssW/aB4yT
 xsVATbg0qfBaWOF9FoAD11Mp4GX4kTq4wDLprgDpwROxJPjIunDy/8scAVzfFy6xJbeJ5eJsKWu
 domtrGZH2HV6JG7OqJfkPod2kdmbvkg=
X-Proofpoint-GUID: mMuWnY3NX3CgBerd7Tp9g1_UISBbgLUO
X-Proofpoint-ORIG-GUID: mMuWnY3NX3CgBerd7Tp9g1_UISBbgLUO
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251cb1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=lbcZtXRpr0qBkvjFNboA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX73y4lRg/mdOI
 C3zJNeJYRQN7/z8x+bTaMD1K1TMKcP43pTVMecqhKryHqp0HH12LXA7TEPUMp82yp6k7ZsGYWeD
 o7k6WH1Cs7Ka29uj4udJBwaurzEU9MF7K/L9GKyGkVw4ZW/p/ZW4FILk3swS29vdJchQ786aZJK
 CEYjArQvi/smWsI4BF+Mpw3/j9sJnAG3W8xmJS0l8xiK4DNrLr9evn+lbZDD1CMfoqsBGY1dJtk
 RtsimvP3HxkYdSww3+uSbCT0tseVmwWSx6eqAUcP2ouaFHVlmKkZFUN4qbYogILV6WpKKtsM/3t
 MGB9X8Bxm8N2d0S8YOQHBGWWLTJOu2WLnPWYPqjFbbK7F0T0C8LEesnCvMu93cZiasL9/+9npMq
 plFMdDUf/cyQkaCM0slrqlrTN36aZslTTFqXzSZth4zKn9tq9XRxOdzrUfCFhBSyDMYdVovGIBv
 V8ES+JRObVRJSqrPrmA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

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

