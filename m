Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477228;
	b=trz5kA/U0ZDse41h8hb7yyRfCIwG4fxUNQ8wNmY+3glqbxYdf6c/o/w/fSeQxbzSMJB2
	 VNZLunxZg3j04q3aVyGUmVcgzaWas3+gd2IFhtgoY+cN4sw4oskScUv+tmP4A6jaUFsES
	 4hswyV59rpmzH4zzA032tn4UySPR7DIEeatgbrU8ubk6fqLOILDhgw66ke8CztVzePBrT
	 Onj7GqF4FT9lDPhRL/FMfvnibQSuyiCovVWCShsTuZqBGJAyKvLZElbOIrv54tuv/BljP
	 OgnqvB+yIkHI4bPs1FXw+wdeWwZST1YdYIg9Imutg5O4zNbfWQFDKntBhoQOole3mKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cjJ/2OHvE9/srs98kejLkW9G9JW8wKBRujXCAR1PtiI=;
	b=se/unPYo2AUIoqiCcZc82XSXaRhRgzUcZANDSG3P4BCX6X884z8bmVK4YSCrhsTplXuL
	 WdkiFq9RalrH7Zt/20X1Na3etoFO4edbnMkba1mSTnzeXrm19Xj4r2UccdWYJXsj9OQ2J
	 /n/GC9IvKrJY/EvKE+NtoZsd7ukJw0B8+b6cGbUEpFiQvms3OOlFbk3O+1EkZdhSJsflr
	 mGD/lowIRfTXN4IhCyDZe+TiuIAaoDfOlfmUWteKmWDEpgwcjRt6wx6fEYVVog4sxZ9rC
	 MDH+DipJDTXbDDj9Qqp3W4VutHFcXiwPHnBX1CilLOSJltw4q6pZmE97H7DtGX7I/3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+uPM4mB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EfczDB8F;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A18C606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A18C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+uPM4mB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EfczDB8F
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH35fce2332047
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:13:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cjJ/2OHvE9/srs98kejLkW9G9JW8wKBRujXCAR1PtiI=; b=K+uPM4mBd4T2yC2s
	INlAigWpHBQY4N2Ch+CpNvs0LFbyLzeAa6aY1m0rj1PIs5ZXydGvQ7ATX9QauB1X
	uFPa8zsfaaztp3K10HGwydTQHV5QnFUCzO8O25QvUbCQrHgUX/xvfgJJAlJVspQH
	Gbc/MNestl8wOu6ZM4Axapwbdt7qoI7J2gBxfJWA27ycdx/oQwnXggk0XHEA5VtZ
	dBVik0tnt3Nb87EvA6DLKauQWLrATdKoeif8UjyQ32NJMFixg8nBE/RqdQvy4m9G
	I0KdtJ7KRTqpE2G4oBEpnCFvjVsilzuTfP/Ef/Pkx0NnP8KLS3KTPS70+BPFcWlg
	AMOOcA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgg0xj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:13:46 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2373e9b4so39194485a.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:13:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797477226; x=1798082026; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cjJ/2OHvE9/srs98kejLkW9G9JW8wKBRujXCAR1PtiI=;
        b=EfczDB8FSSuea8kxd5DrSAy/ZfuXJrgfcjgtjHVsZuT0H7tXNLGBfEOP8rTTLZDADt
         MmFVDyrUoRrcZ5IVdHStMZVNufrhI3fXARzQSi/0NIVpUwAi+qO2oI2R8QGCI53PdgPB
         ncHZdXVypNhgrYPIpZiAxauT87CDNEWtS8srifrQnPg9qB3QbP8Jw6g9x/FBNiEOynjG
         8Y854NyoApSiRC3vIY2lanIWpG3hW7IveECAmesdAEUupIWpws7EOIbKQ51XtKbNpthJ
         /7S8cBeLuqBpu0+Q48Amg1SsdZwmifywi9f+vPYxsQuAn8ovqCMMVW3Vt4wclBK1ju74
         VpLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477226; x=1798082026;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cjJ/2OHvE9/srs98kejLkW9G9JW8wKBRujXCAR1PtiI=;
        b=qHj3esrQgO7CAy9cHiRN+urfz5JPmxJB3Nk2ITPNLE1dHme1RHZ/181bz5AFh5ok4J
         RfaRYK+S4mYpU2MIFkW0o4t6hfEKZ5+qNkDnMXp3NEm11Qph+mmA8b4ajHQltlx4CQtG
         15IQWpWj5mcN283Jj69PRLNX4bqNhhMQDPoCVICKDq3Z51CTk1edXveixkolMbjo3EqE
         W+WK/y+ljxv9EyecB+Q8qYQITWBMlMzdu0XshX8MWNtnH6GLS+snBLeHWM+wfgH3raDz
         qVGPzWl5gaCNKapwYaZ5NEjkbD2OA+tlMSelM8H/ExGsIx8EqOCwcxwKEaRbUz6TYJbX
         fzrw==
X-Forwarded-Encrypted: i=1; AL+hErHORf4hi9SRVMG+o6mO4S2LHD/aS4RbDSUkGSDskzR3d/Yyxh/zkgbiRg4/l74TNfReBTxfBBUwQjZk@vger.kernel.org
X-Gm-Message-State: AB4q+uHUUM8fli0h+OQIhVF0bIVcBFKKieVpnzrSvIstyH/PC0vkOTyW
	tpE1HnZHbtyiEOHiwdv5OaQ7jJzaV9jyi4wFumttYIvNqzAAPZgOhKWRSmXkhlZAgd4suHvdo4b
	9LOqTmFoyBOxXkKyf6fIvwTgdNo0MRuUF+4pFdsr1BNj78C635R0/2gKQM7R0BuWE
X-Gm-Gg: AZFdTZflP9ph9S9NOI8HcoNzCVFMPXG1Yr2xNM2L5GjodOK71ncheBpUiY6zHgmHXHu
	78KVX6+ewgeaIuwJXJoxk5dnykhB9QsjT5mDh3hevpMEt4iA9jF8lnAOdMqhvzcR7/lLwYakpRo
	1cum/U/lGWPydLfDH4K3IJ//fjmHpvF+JuOXA6hetrCkAFW9JL5lFQF2Sugkr1e6db7U2lfAU40
	OPS+UE2ivKcjVEtcUGmsrAe8CmH0+2F+5QhCbBvcDQ8jorjbKafZeS0CPCIqM8qj1d/LZtrk7A2
	bg/L9l25vvKpiM9P5EV2yzoH6ieNfi6Zy4mgP6CojbbbzYSr5mW/zOdV/rS6ec27jKelGWzBdnG
	DR+SUqjozjSb5SbNPlGQSZhnHtMEprmP+PpuoAowWmmYgZiPN3HVEX4E/Ra6cdW+fdP1jrJIq/H
	otdNqgK5BAPyEQV69cdZ3ykbphh+5BY2PZlrtPKX9JpiRxuf6mzuoxHc8Gn+D84IOdmDoeV/RX
X-Received: by 2002:a05:620a:4444:b0:94f:1ae8:1a26 with SMTP id af79cd13be357-94f1ae81bfamr49527585a.77.1797477226275;
        Wed, 16 Dec 2026 19:13:46 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:94f:1ae8:1a26 with SMTP id af79cd13be357-94f1ae81bfamr49524385a.77.1797477225759;
        Wed, 16 Dec 2026 19:13:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbddfasm9815621fa.10.2026.12.16.19.13.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:13:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 05:13:28 +0200
Subject: [PATCH v2 3/6] interconnect: qcom: icc-rpm: Allow negative QoS
 offset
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
Message-Id: <20261217-msm8998-icc-v2-3-b1179274bd6c@oss.qualcomm.com>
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
        Vladimir Kanishchev <grenudi@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1584;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2xTq5qY2xiwneQAZP780855aG0xlRrn88u1K3KdISJI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI1NXusi9N+Rca7lfqDcQqg0amcBIK304th3Zp
 SPDoj3mPYiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayNTVwAKCRCLPIo+Aiko
 1eWAB/9/eRMgUX97W1Ild8p/9ztTpZWEDZtboh18+91AD4eE1Cgj9kX5dQjBi3Sy99JCmIlSNeS
 oASnYT6yXjkYS6FdTplNAbXwXTBPSk7i56yeHKN+WrXduk1CP+1nfcs8yCn2zuMyNkW/YGN4GMB
 GPmzYEJ2mQsdVd+7bWJcg1YgGqh5ZtmozSyqkPur+BbRUJeMoUvbNbN/av4zhNuv5e9mzmepUPU
 kL8hRvy/qnTF+fBRVy0BjKVpYcIbZfzCnPH6wGJjFZwc4II0PDC7+PqUB2xj8iuZagmM0uxi8W+
 j2Bdm2iiRmpNC/VkQChqJmIqBF07kRmaAKt5H/BcgGTYNqth
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 4vs7uQjh7DMv31wiroTusWw_oxnfpULA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX6uqaq9IRkjvj
 SE95jJXohBCgIABFFq5HcW24Jnk9znsguRULz3tT6gXDKbvaPqBhiQ7Er/YjlIxZOByM7vOWfol
 lHrArdEvtwg6nXg1DaZ9GlYAToDBMXSjsia5yZP1Z06RABgXcj+0lXtf9KMJ4pi9Z+wdyR9LZJz
 10PvN+C/L33T1Y3M3DV33Vz3dEu/vQU6XSK6QMvYyYaycW+JNoGAu54KwnWBK52kS0yWo6juIET
 cyJbdb61AUCkkP/jvgxNuDuc/GWWYlbntOcuE+HWPkgny90omxaDc4TAVRNONJ/2yRSpvu02mNu
 DAdgkABR7EniYLnEi7H9w5xSV67zhAx/p3inWMmnTy9+z9vT7yNj0lIyFbSVHPFiWOsEQSSB86M
 04eTClFkpwbMgIL/ZSKHAL0YNn362yPyUpuoqOl5yvSuXboH0FApUQzSy0GlhBArxSnNJi8hRGx
 Lx2O1oughVri5xNxv8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX+U66lYphcIK+
 pnfg7Q1UhjVQ+EnDc0IO0BiJF05vNq7ry0pRxbcqln/nePTF4q+hQwmeKZnXz7vJJXiv9j/ssO/
 hm6pKJwnrjT1MxH9mJLX/HmkEoppY6c=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23536b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=elLCU9-XzFY9okJIdEAA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 4vs7uQjh7DMv31wiroTusWw_oxnfpULA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170012

From: Konrad Dybcio <konrad.dybcio@linaro.org>

In some very very very very unfortunate cases, the correct offset of
the QoS registers will be.. negative. One such case is MSM8998, where
The DDR BWMON occupies what-would-be-the-BIMC-base which we usually
take into account with the register calculation, making the actual
BIMC node start at what-would-be-the-BIMC-base+0x300.

In order to keep the calculation code sane, the simplest - however
ugly it may be - solution is to allow the offset to be negative.

Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
[db: make the descriptor field signed too]
Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/icc-rpm.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/interconnect/qcom/icc-rpm.h b/drivers/interconnect/qcom/icc-rpm.h
index d2c5f45eeedf..1c6b77923dd3 100644
--- a/drivers/interconnect/qcom/icc-rpm.h
+++ b/drivers/interconnect/qcom/icc-rpm.h
@@ -57,7 +57,7 @@ struct qcom_icc_provider {
 	struct icc_provider provider;
 	enum qcom_icc_type type;
 	struct regmap *regmap;
-	unsigned int qos_offset;
+	int qos_offset;
 	u16 ab_coeff;
 	u16 ib_coeff;
 	u32 bus_clk_rate[QCOM_SMD_RPM_STATE_NUM];
@@ -136,7 +136,7 @@ struct qcom_icc_desc {
 	bool keep_alive;
 	enum qcom_icc_type type;
 	const struct regmap_config *regmap_cfg;
-	unsigned int qos_offset;
+	int qos_offset;
 	u16 ab_coeff;
 	u16 ib_coeff;
 	int (*get_bw)(struct icc_node *node, u32 *avg, u32 *peak);

-- 
2.47.3

