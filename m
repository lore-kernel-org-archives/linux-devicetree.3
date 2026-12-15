Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343186;
	b=s2IZSCepc9tEEcGUdhOdbtQOKfgND1A6uPyIDJCpqtUXt3pYku+YLimjFu7gAeG/FmPg
	 cwW/wbnhCrcbPdOdX2ZqLeyRAq/KI1F8PiRm5/wN1qiyZ/C6lBBj8BoGMU+ShuO1N+72h
	 i8gyrqP/D3g/o6fxfeP4Jqm99c96AdqO4PGWflE/nOM8QGjdq+hYZAV3UIy2ycVltkz2R
	 QtnrUWMU2ouIpK/UnG7tNj+uVXKvldZLFMHR4O9NfsyESdRQnyPVOSKliVjrzGA3UhzQK
	 8U8cpirPOB+zHJNxKLbTcZZutKFpEGHERy3n3NwT6lg2XKpzsrIRQ793w85qmSxoRhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343186;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
	b=fP+gWH8lNkOXaQK3NR0NrsjPWi4icT4DdPt/lOpZTToIb7USyjHyxdLA6/tL1ii9B7CK
	 01/CIWmNxGb3jTPBQMdVaxPTdhMxf49z5SlMwPeX8VLxabMlKP+vOQdGRjd7Z9VhCatYV
	 aqBCauxmRK7hH0Aw26f6+9/scFXhwl4s1a3naW3FwnV8w7RaQXI4iSBfXaJX3a8sShCaD
	 yQ55Et/2ShsF59mxI/OxlinrcMzuDdsDzx+ikVQ1UJ0KRXzzRAs1b6Uo6quMU1rRzhZOm
	 jvna1OGPp7Qymsxo3YBJtDIUu9kYfoY7VRGYknuDhHdpI1rvu9N9NHnxF86wQJ1SRKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="HctU4X/q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cu5Gj5dD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDD7606A327
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDD7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HctU4X/q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cu5Gj5dD
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD15r83191589
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:59:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=; b=HctU4X/qHQox4zgJ
	0fk8+1xtlpFM62wSbbaVm0l9k32a0vNT1tXEGZEFzlGK2GoXpy3Y9yjRQKdPgK5p
	hznsh6oKBps2USDUSKsx/Qnh1KaYbGOMqA9mzzyAepNm0FDTCsvWq1MSrFUGXjgW
	7KcZ0TUG227xvNQ18OexzJFgPxeXBXxh6+J+YkvHaZqf+3K0fzbxBNcFF2DoxnSp
	azzPX5+abY4RKUMd2Il6zEF5CCT2TF4aFVOceuD0qG3luPZYO7Qj0Rh2htYyex+W
	KZjrEtNu2wNgCCrkX1YlqEhYcX+2hzcTAdOdxWkQVdf77PM+QfXnEt5dA0sFBCzu
	H5fTSg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1pwq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:59:44 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso844637a91.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343184; x=1797947984; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=cu5Gj5dDSYnxpH1BnnVJJOYpSd3E/SJhmCYFgBc0CxzIPjeDpRslC4MYIoIdOUx+Gx
         ddc+gkFF1SfCuCOPQZX/rJrwOVx/barRsVTvjt3w/87eTjVsgW8SGQsWlLOIrzkqUeja
         zgOFaJANv5xmQRXUSvAFpaqN/NhD7P09x3epkG47g2wmpfj0hZTJAtm5xiDrmNZUeuvP
         J90eV6J8skvoYwdkY9xn3Xr1LZE5u3JY0FQbaY1oJVZ6DbM2CvIhmsG4EhtLrmxdWoLq
         8uLJ/iHP8b9vUJGHXUMaSRWVzcrvGHzMq71iV66udhy1TJ0SI/MS5AdTgxnKcvn8c43+
         GrIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343184; x=1797947984;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=YWrnDdMFEnMQzkF9oe5Ndp9Y2c08yaELvZKLvF5BUnF3RjBgCumPs6/sIq+5B5Hn6i
         ZB7uAYYGpMMDtl55yOjXY4B+X4iiA/ckmo1mqMN8tNRGVjQBeD/iEIrQ2dhTzbGfJ88c
         psLQ6/lOYuggg/pm9/7tY3ehIYrBevQy31lt7Vn5DuZokdw6J0CvxG2oXkhEJXrzg2ta
         DbE7+rcyiCwNbXMuwNVTFXaMqlySw4R7zIp/7AICOjdpyG07vv5QqEyYsxwF7Xdh1IcI
         rEOvngbZlnLcLCDXLgVF2Sw162k8KKXdZwvhmsrJFHtu6b1QUGPk0D+5r9p5s1ANONzP
         gLlg==
X-Forwarded-Encrypted: i=1; AL+hErEJ9cSVncBVaJMH2XzZ4FRno1aK0HjHoxfC5XRRLoSi51z1DLzzOrVT0xBMa4r2eN6jG836VUr3zM7N@vger.kernel.org
X-Gm-Message-State: AB4q+uEK94zNzqLO4BCYvwxJAzCAJ/y0Wm+veHxQx82CmFxpMsmdJqrO
	J7c+9L/oey5IlXT2rWYJiPu3YxqW0nFo0wHAMlfj3RhioPcDs4t3NRHfru2OYNh+IwLKDFtiSMB
	zT1ImDSN/295cDb+gl4ITsTYzwLnMHDzwVpw31YzAApJinM7HkiPkucefFxveWuaF
X-Gm-Gg: AZFdTZdFhX8og/GcmYAC/JEV0uS+akP7Mtit0PsoofUUi07wEelqjrGwQGUe75kUtg7
	QRfdalStH9F5tKRktpckryBIEXrrvZlefaVvZUGsVkbDDcbWMLoDL1Fh7NtdNFJRBXLd2tXhITk
	2fWVQ7FPI4Lgsc5hEwUAwfTgdgBb/Q4oWYIT7DqFAhzayUfDOegVFx57btUgN3ICjEInKGYicCH
	4SpBpB5fmPOG0tKoPl2Q2TiUUJhRAAQpRzz6bg8qes2y19HKBUo08uMtMB2h4bcoVmjOWJ4dWLq
	NtYyWYlJVLY639Pf++6SjTgMnsm1pltKtNj1zVM8yBKFjZQR3TwNYgsnFL6rexYPkkur8aU84a/
	Brwxz4wLbnYN8j514IkQoPg0dtu0zKsw01WQ5fAXmNqRUJtxE2rxqVBmNDqGUUhHKkDV4pIG965
	DluzWV+LaVqetE
X-Received: by 2002:a17:90b:4794:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b93141a189mr1548006a91.64.1797343183909;
        Tue, 15 Dec 2026 05:59:43 -0800 (PST)
X-Received: by 2002:a17:90b:4794:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b93141a189mr1547988a91.64.1797343183373;
        Tue, 15 Dec 2026 05:59:43 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:43 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:48 +0530
Subject: [PATCH v7 7/7] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261215-pm8010_i2c_support-v7-7-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=4642;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=bzuras7slVysESv2t+Dvtqwt02xmmwE+qu9M3jJa0No=;
 b=FkCsTbDU8T6YGdONn1oLNck+tCVIw7IAU5y0VFelsf/CsFhxCqhikwfCCiPbeW5aEga9QfP2W
 xs8CmIOJatZATmBAsdD/qHoRw4cw76yxtF5NQkI7vGsjOxKsDx3heWJ
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXxhX6Yzh5bzBE
 0fhqBK6kLdpDPa7QlyBQnKSIUFJ7vNIFVIexhBzxQNv2GLIeAgb5iXs4fTet1OrnuJWjwcrQQNf
 6ZHNVKb1LtQ/QDZ3KW1CzlhzK8QcLlQ=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2147d0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=lbcZtXRpr0qBkvjFNboA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 0Uh6QFzUaRK5tKC_vNiCdhg6pwmTs1J0
X-Proofpoint-GUID: 0Uh6QFzUaRK5tKC_vNiCdhg6pwmTs1J0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX6nheLXab50vS
 AE8xiNlW9H6xOWq0qBRpxGtzihe3+o553+3UZiEKjEI7cssSgsNIh4F7mmopdMBWWaKUpNglpF/
 JG8wGAHRJP0V7BBSo8Fi6jRfwUDLHPX2s4aJh57Z/QmmaXDKEcBtg77NS2/G8JuL5lhi//1KzjP
 /2Ug1c5VdwqpIfUTB+7qup8nLQjPVv92pDtsAcOa4zDfpECWFS1AV6UEA075szxIZK35VrbdxtQ
 645S+/bdw82X8aB7iVF3+q9b/UgivvJIhgKFssfp5SsY+OOBCaYx9oNKeo7WeueIX4MiunWGjTR
 WbjZDeKq4B1takbWufI9p8/t/onsc6YlaZy9Gtuxt+CNTShQ95cQxR9PcTXmchfPVkeVrk46hqN
 53YJqC5ulcAY/hhCJVxR4QDnadKei+OnFsnBjX5kc59h2wcGVoRJMC3loVv7MxGaU4+sC/WwrYK
 lEnkypSsrtjWuBYGYIQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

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

