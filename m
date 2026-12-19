Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680971;
	b=peDVDDFWrcl8QTGQNFFCCO8JoKgtw1xRYuyngb8L5/fa6g829+JPJIGPj50LWHGkfkUa
	 P0C/OX5j/bH4yYYoOAvIXTykd6jzx8ANCB3y949/6br2NMT3WyzwjU2UHyUclPmkpJQoT
	 KKDrvJwPiNQ5+9eTEgGSCiZ15XCG3ofnwFJH6cI6bmYFxP2AX5ecSasBQVgvKFtWVal8F
	 1bLLrCZLL8/ZZdsateNGhPXa3IGwuHoeqYdJIpNnUnUW30OfwDj/C5oS8osFaOa2qvpWc
	 2q6Y21r1HuD5whLgE68DHkTugaFDa7Zm4dcenUX4K42IUCmm6jTtaLHi+5UJc11/+TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680971;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=;
	b=Aq8YakVKaYIE3bzTJ14k0SCniRuEr+SE3ydUefaiHmuQfKcwPjZ8UBnj15BN8xcquALm
	 BzTDnmFJ613zUk/L6AxPndh4jIalFMrSmYmM46RvvJvvEbIvYA+E+1bse9CvUBDsDqEP0
	 wSVl83qIH4x9VXqEREWTpvuqGjxin8J5cZkB7MgzG68sOf2+tZcP7Bw91YcVy7FM681U4
	 8QHGEnLhYmHlsEUJy4SeRxQklUgEmatoCOIRJ/AGn+Q/N9Lw1zw2SrruPBLWIYP3brtBy
	 GtPwV9RlHsRoExhO4UT6iVLU58fPpOWg0H6D5N8/7AIOFDCo1d85asrmf7mcKUaYZeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfThjf7F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jO7rz/Ll";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE41606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE41606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfThjf7F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jO7rz/Ll
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6udKQ2075663
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=; b=BfThjf7FKAwGp8lH
	M9NRx90QGu+Gg8veOKjYYvYkI+J+ED2cdFLd//dVKevMGfXtC9scjxp7+5YvyiSX
	62scc4IbcqaCDANDY33PO9PNaV/Wm4lSqh7mLRd/71V6OaVTebMvvhX7PaLFfyid
	MmIftrSCyWVrh3IsaB5XWc+nA2iYSvndrwJJlvAoNBjO/nGp6iXanYUJyvQbwxbD
	BZVn4vF+u2VhMUqHiQv2tuJyBrVaqmO997PheiYVdOPP1nDjKnFR47y2hXPcN16j
	47Xb9NIK0nwGZTUs7T13UPcGLUx5wK7+pgneZoph3KPbX/em7ChBsFBCELNd2P3J
	0/q9lQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0p77-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:30 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95266775625so31490185a.2
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680969; x=1798285769; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=;
        b=jO7rz/LlAdtdyd123sQAn4k9LkZ0HthNcg7piQB9xHcu0iwWKqpWFda3SjFdsiil94
         iRy0yHOQ+0LYQfEUczatH+COuEaxET4ik6WF6qjbkwBCSZQDSso+20VVQIfRZC7lBMiX
         l2CJcdDnhlraN/8zT8LHsttKh0+9TZGtSEeHSrlEjjWZ16pBI+uqx8F+fmzuSmTCSqDL
         iWukqGVqplIe/+FGSkqmaQ6ZyO6t3KCaIU9BCVUaQ8DgEjW2LTpwcGNZw3lRje3ZYZ6z
         xK3MlWiSl6S9NjmtBZCG32lUJo0IsB+wkIo0xxyLXcdXDB+8Hnbjjb2Yppka8vSgcKXs
         MBxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680969; x=1798285769;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=;
        b=byUMnJP2n86gLZ5PD+cL00ScIh1T3FCIYmwXyUsz9sTt9Yqy/vRTsy7W7jqbTRDjtx
         YVhl+qpZ4YCRLtWhOhiT+M4H6Riiq4i6CLLz7xQLXeWO6nzu/w4v+rIGnIJrw8xawP8E
         R1HuRAhfz+yUqwnSaanytvK/EApH9nsnlyAVML0zW1/Lc4oExekOodY4FQhUpIlCt4GP
         S7/u+0yCIeLpleUKA/0OeFIg5Ch6f3X2LKgq8JkO9v3jcAZibtBsEa9t1+o8o16dyn8P
         mJODik/owbSLph6NxlA3sJTWL/26uM25kKRD5/NpOAf6LphpLg8N4rh5nuAuXz3/kdfv
         Bmtw==
X-Forwarded-Encrypted: i=1; AL+hErGM7TIJeCGkiATJweYPJ085hTj3VH9AnE7XdFDYPRDQgrDI/z0rj+UO2NIqSk40a6Znm9KPdobIc7bu@vger.kernel.org
X-Gm-Message-State: AB4q+uEY/FyMYttHg9JBNoNkae3q4pykoJ+WeG6s4vBWCaEVvThGFAkj
	oqAytPNW5SncQ/8YOJfi0Fcblvp9/w6iMUf+d/PfAY6LyMUfObsjColGQ6CFFuInaLxXlmMsfN1
	gNfSydo3ZtCcK0LxPQj1vpdJEALUBzQZkj4jPUUf9pu0lduxQBixOLQpMhKbIkj7V
X-Gm-Gg: AZFdTZfyerivn+xsIHAr+JSX+8OKTEIFGpZ1nF90DL30BLWhDiqvriNS0b+OUwho3Om
	gGzMH0rcxLCIHStN6h9H7kHZw0PvMD1P6MRDC0IXPWc3HsQF/T/Iko+TgtkvL9Ia/uPKD4RF1z2
	K4LzcDjn1kZwOXxy8CMGmn7vCex+Z1hx00xxCSvwXJ531jIhIxPKL2yLz8Tam2utt3ESNXeklII
	qh40rD1s1URm7C5y6mfHcrl1xMefskcAx/AKP0hkOVriB/Kpby47eX1vg/y7Y70yOV/G6szj/em
	tmSM7sBzVqvA08VHfeMFyCywuLeaWOEe2IxAUCzG0iI69IWrADFabfEe9gPwjmwDDe42+FpGCwD
	i7tG6iA2mmddF1uWDeW1Z5YCJOItYxv1lwTO7wzmxs9JpXNxsL/7JZtMqew79n3/wJ3V6+sNyaZ
	4c1cYDoRKXAz/qqllU9FlI2FsOCjk9z0Y3+Q6bjl8sZjs9nNaFeEvr1LZdVF8cw2e5afEbViaU
X-Received: by 2002:a05:620a:230b:20b0:949:caf1:48d2 with SMTP id af79cd13be357-951ddf94d30mr162848385a.45.1797680969297;
        Sat, 19 Dec 2026 03:49:29 -0800 (PST)
X-Received: by 2002:a05:620a:230b:20b0:949:caf1:48d2 with SMTP id af79cd13be357-951ddf94d30mr162814085a.45.1797680959128;
        Sat, 19 Dec 2026 03:49:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:53 +0200
Subject: [PATCH v2 06/18] iommu/qcom: keep the driver data until the
 context banks are removed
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-6-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1276;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ClZkZVe2/h12nUxMrKykHnBSd+hrXEctTd/VBeku4jc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZavmZbscHhiYtCrjgKZTf35NytzX3a8W4d4/bqJwJb/
 H4Gv1rayWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJhM9k/8OttVWoQrh183F5
 bwnOyQ4KQec2zw69KaGmWtjUe8s9bJPNtrmyL78/MmXg+m2+Zt5GX7GXm9JE31vYxH3bqNweZsf
 Rx+dftfPWTPM/2xVXJ2aahqVrTTHzfrphapqb7rPFhz2YdP+pvC/pWBPVNEPfimXq/qNWJ6Kmf5
 UuZeZ7WhW2oyq34khthfKTOFsh5aNFU3W99MWnl0tzL+5sEWTeYRtYE9T4yCw58Pw5242brGp2x
 3+1cjY+GPMip7u6q+RI9SUxmazV/ZXmn8svLXZ/1/XZ2mBKpxmv665adsW7B9eIpfid38ygJbNr
 6d1zh78IKvVfsn6ZyWJ5dtOTij3nTNaLXHz1KWjGY9V0AA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX1Ac0ok6u9M3Z
 aovRf5dp0NVZA7VoYMnbqOSxVXET81OCI4T7DaGg2P+gf/4QOIOYC1RqMuxGMKgYj/8RKIr59ZL
 LuBhGFOnUuswM6gE0fE8j7rWte/CfkI=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b266f4a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=6ZCeNK5MqKdK-BKm:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=ikV5Ti71GcHY-YUSzksA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 3T-hKFJUBo3uI0Xc_n3e91xHXNL7iDon
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX/jDm+1u5p/o7
 P7RIP971LMongwR3USICjmv8F6t++caMPmsnJxujH7bFZYxebJfvTFvGi+d+0YzIUbimOEFF3Xq
 HMSx43IROSIMh1lSVyRLgWtp+JaV0P/fvC/xnLN8MT/HB9tn3ew5bmyvu6CzpiG1g6D9bPdH3kE
 rN0qZFComMn7z/h0AChfw4CkShcLbT4VXOhPyIsHmJGs4+9cc72Lj5DucRq7NcZ5Gp9mWrrQ+Bn
 fCGLNDAs8zwggB6faW1FLkTYWtfLdAPWDvS0Baf41kRk5RWUr/74/AdO7hkqtEE4nz/S/PQnOJa
 yVEx+ern9ybX296lx/0pbdIuibQsZ7pkaiBGSA/hRtER+Z8gZP001Nzaph/fzukO3zg6Ok7G+wQ
 vHcgvaH5kgGJb0oRqQ3OvVyTgmgVp/vjRPUT9PQdYKtOnKrjNptNtl4IGg+6+KJo219Sm2ORpVC
 LTJZAw5vSkc/KHTAphQ==
X-Proofpoint-GUID: 3T-hKFJUBo3uI0Xc_n3e91xHXNL7iDon
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

Unbinding the IOMMU oopses in qcom_iommu_ctx_remove(): the context bank
devices are children populated with devm_of_platform_populate(), so they
are only removed by devres after qcom_iommu_device_remove() has already
cleared the parent's driver data, and ctx_remove dereferences the NULL
it gets from dev_get_drvdata(pdev->dev.parent).

Drop the explicit platform_set_drvdata(pdev, NULL). The driver core
clears the driver data itself, after releasing the devres resources.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 8a2f803dc075..745750856ae8 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -928,7 +928,6 @@ static void qcom_iommu_device_remove(struct platform_device *pdev)
 	struct qcom_iommu_dev *qcom_iommu = platform_get_drvdata(pdev);
 
 	pm_runtime_force_suspend(&pdev->dev);
-	platform_set_drvdata(pdev, NULL);
 	iommu_device_sysfs_remove(&qcom_iommu->iommu);
 	iommu_device_unregister(&qcom_iommu->iommu);
 }

-- 
2.47.3

