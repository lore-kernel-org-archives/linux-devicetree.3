Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755326;
	b=ukrBnCm1d6/rFvtoPfzXESoe42KvqGvnrxIJDz3lMZ/RXg89bJIxuTghLG5mVIZDUgF0
	 IU7A3sS9RWWU/TIQOsWdm2iPGvgom/YuSkYwbr13OasA0s8l1SamDRXFpknBIWo5irquR
	 1Ze6goUY1bjbGh7zzTWGX+WwFij8P4S4r93fpbug7zL88KdF654WeD2JjMEhshtvoRzQd
	 2PJaityMPjKB8AyXeIWjW1wpq1xGdvPbNW3zW7X4SqylXT6vwY9WnXsnLBwhadlvKNepT
	 EgfvMnRgdaJthcuiRax18eA3q3uDyHFKABTPpd3DYEoUrp0RrEhP7kupkw+VQvWQsgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755326;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M3itsiKI2ebOTKwKrJdodJbe+HzffqyU9kTK1vv/djo=;
	b=YFJ+0oepxrcUSlfVYi65qXerdijdfwknIVrffg/m6MH4gLz/sqyq0MEYxam8WlCEIyC4
	 yakHm//zrwpklmJWJ7KCmcuI9hOwh0j1fIt/5pn9/ONAx4PFLIcU/4AJRLvSPLxwwo7QJ
	 Ak5eT2no5VIqSX8N9Sr6FVrE3SIfiOTNVUik+e1cZ4YyHJvm3x7sX7GRE1bZIs1U/WND6
	 m0rcM670GVaJolHODCB/NYeacI5wpWxqklvt61NptVRUHsIyzsyDPqtpOq007Mmgcto52
	 GbGn6EOssQvbIkVogSKWjFYFcBT1K3GRf4VAKMAsKwnVnQtbHCh8M7eoEpJm83Vmx5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PhRa8ZEO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEA9606A31D;
	Tue,  8 Dec 2026 18:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFEA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PhRa8ZEO
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8I7NBI1463848;
	Tue, 8 Dec 2026 18:42:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=M3itsiKI2eb
	OTKwKrJdodJbe+HzffqyU9kTK1vv/djo=; b=PhRa8ZEO833kh8Yby3SUD88g00w
	guf2CiDv5igVYss1P5nKvpyunuUAu7Ct/DLY9bLj1q1THZsMqFpZkhX3KXNrt6Qr
	9+/NaBCZA+w37tpYhbwIURUFMWkU1D+jNVpETIHT1TRhAb+6WvWpcbAWhubSgaNI
	YPQBgOejHIwIltn83JvUboR+N0O5D8K3wtLTCo3k5zt1e4bk8F0+ToFv+6ANOV3B
	Rx3dFaA8Buio2zpALhPfzdeA5jUrQRrZil6+gUhrGGBC+AwNxgJY7+zooZ/qyWsM
	n3ruM/KRbU/8fiZzeKrYBTws53dzJTMKRHlTa1eLflvgdGzRQ+ac4h3JmNQ==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee892h2y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 18:42:02 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IfxoQ1559544;
	Tue, 8 Dec 2026 18:41:59 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-pkumpatl-hyd.qualcomm.com [10.147.245.204])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B8IfxHM1559519
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 18:41:59 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 3914174)
	id 9A82C65B; Wed,  9 Dec 2026 00:11:58 +0530 (+0530)
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v2 2/2] soc: qcom: pd-mapper: Add support for Qualcomm Maili pd-mapper
Date: Wed,  9 Dec 2026 00:11:55 +0530
Message-Id: <20261208184155.3615314-3-prasad.kumpatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
References: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: _K7xTGoI6OXDSLSMfgKIJGrrCP7JEKZA
X-Proofpoint-ORIG-GUID: _K7xTGoI6OXDSLSMfgKIJGrrCP7JEKZA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX5DpeUc4ZNv+i
 vcrgQ6/siuVnIkuShjsXcx1BUT0myNEx7WrjDkwKHZ136lk5bUaTzVXvTHXLWCqG9hESw5AqC0u
 HiW2HhzJrJlMrn4wrLiq9ue88VvoSwRxO6XArLSL2wbDfGlXd5L5oTCFfh41tz1/a1DAxZoeY2h
 3wABDmwiOaqPo5vauhqu6goRUzsGAZhnq0eZahuEsFWET6gvJHeEu3kQb8r6qf4aUk+dlJHAdzS
 ptz+II7tXVpTvZWwEtU5CYhxjB8uGYmMdVduo3ZBfRqYNz7+YTxYLejgIVBojp6c5CVY3kVfbQw
 wO+L63RLdlDuR6UziAvztmXnZGIO6Dtxe31qFAI//iUDjLn0y8ssOXu0zUyROYzl8UgMv7MidiJ
 3Bp2Yc+0Rh9jDcISD5aqNOaqov3X1JdtTo0pnNYbhWAdWj2rDkZVT7gTk2QiazHPcH+28X8HNjx
 6aDUFgLcb3Lxjqz/9Uw==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b184f7b cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=GZwwcC8q3W0PmOCLCToA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX5IuDALuhZ4GS
 dk7icuDcLzzcawiUbNrhUvx/hVgqWcZbFTCcJ0JTtIoelaVKTHaRsmeDtRBdtNSchq6W21p9GZb
 s2RBODXV+K174reyKHqI1y00StbGtTI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080067

Add support for the Qualcomm Maili SoC to the protection
domain mapper. Maili shares the same protection domain
configuration as Kaanapali, so reuse the existing
Kaanapali domain data.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 0e2b7f4607da..d3f99c1a081b 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -654,6 +654,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,hawi", .data = kaanapali_domains, },
 	{ .compatible = "qcom,kaanapali", .data = kaanapali_domains, },
 	{ .compatible = "qcom,mahua", .data = glymur_domains, },
+	{ .compatible = "qcom,maili", .data = kaanapali_domains, },
 	{ .compatible = "qcom,milos", .data = sm8550_domains, },
 	{ .compatible = "qcom,msm8226", .data = NULL, },
 	{ .compatible = "qcom,msm8909", .data = NULL, },
-- 
2.34.1

