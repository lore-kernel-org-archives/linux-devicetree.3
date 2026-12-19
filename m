Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653819;
	b=UmqDeHBBxTnLPxbF0rziceGNs8dHKZU9t59ya15GfxmxO0xNaYBQlZh03Co2goWc/ED8
	 MNYklpUYXVahSKUaiDXxLIB+2Pa0Ms+E3BE/6n5Qil9pmq8wzI/3EPZ5GQ+yfucyod63s
	 HLbsxkSkfrPNZRbQk5u997cdSgKJzv2WRhH6mKLXDB9vR2GIElyNJ9HGw3rNpm/GXdpws
	 H/sgtMqw7MGrD6+1CkCVqoadiXF1asCjMffHHGNLWxm/ooDp6Yve3hTCpD53DihhOflGg
	 zWVUL0J/qosu4FLQjYksYlxyZZeauG3X263Fq2cxaRZEJqpi2sXFHCsRxUj4lRZoT1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=;
	b=MrC6DDD2TKXkOg23L4JV2uADxBc8DKCa9qpyiykHimkMySIIDnx+lij1sK0rih5ig18z
	 rlK/INbd+sRlK1gzci6jU0cfijMHyfZmD+5dPjp3/eY4Y8uJpKJ4i3ZXCHM20GRDQ3Nxv
	 04ygfUIE9IQC5EDFYrkrPjjQm4scJVGbz6YgL48n2i/o5Wtb2PXDcbB7DSfZIj8xhcnEX
	 SrSidzSA0KUlILC23rNG0zsCjsaySftIveYUW/4xRDsRhTlYN4k2rEsjKojX9B76DgeR8
	 Qd+UVjvitXLL0ckAwKHx1CAGbIogHNMv5Kr2BvXoySF9JmgoRa8IAJ7FlH6UQDQ/2tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hIJBQcBQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XQCpmpt6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD5B606A681
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD5B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hIJBQcBQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XQCpmpt6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2l2lk290561
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=; b=hIJBQcBQ7qPamUlQ
	Z6qFijCOVzO0U40v+ZcNmeVmmOHRMkQdzXtpq5XqZaAiT7QofGMPJqKNUAKpSU5t
	4+p+5mthwA18VfccVnOtfezNocj+Cuzf4gzi/pbrHOc1AFw+EvJ4Y9vEcWCaZrUO
	SdxCdnUce4sgzNNtllAKUnq4PnS5JDeat6zDZ5ExHE4zooK6YnsIzbEVy0ohEyok
	t6pUyIp0K7HbhEu98QvAwPHW0okUup14mLQ0rO9bzIh0xA8ov0y/6R/spxCMWbDO
	qluQVFpeAtRayqzPbeEDEVw7Ke0cxVhsN5xTExAHz6hTr6fLrIjjQW1WN+CRQxYp
	/GSTXA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6g880-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:16:57 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f81059so1860493c88.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653817; x=1798258617; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=;
        b=XQCpmpt6rdZEwKNoMUjtmXSHofoC+Bn4atfyRv1ZojjNzy6QXgeAfXfTw3RkUL3lZJ
         WI3yHeByBv7X6AMukp8/736BuIySqRtsXw+wFURoAoqYQOmfBKaJNMoUDA/Eko7AHJDo
         isFPe5OzR9IKKUgRSjZGIPX7NrY4FYToZJePROcsQ99EL0lS0napwIL0Rs172S6Jo2bW
         00PF0hAp9Axvvryz+es/CTzVCzEjqChHIefF9LKReuF2bShmU5ccee95FnXqk110rwDy
         /WbhlZj1PRUnLy3fuwRRsedhWPv4opeS0BoidUFwJ2CuSj9MHJb0bGfOzzfiz1zCNAS3
         Fk0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653817; x=1798258617;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=;
        b=vTuRVvmVEw1jn3wDeCslRoFHluGm4/N55ZwWO7ZBLp0Xr+7+Qdq5DCaIPIE9f06wlL
         0GpV4QUbnNhsJigTzNvKjeB/keVKPkXx676WZM+L0vcAo3PS1qSfctNkBOvvwU9tDyNv
         BxSH/+spAKTR5mmew8wN+CNJM4khoGUuH9B59v/TXMMuWmaoffg+pKgsLi9bj38E8jM1
         2QHXElcRscPfKLFS8dh5Zp5WwnCBtIezhlbg1AedVBbiZETNx7wgOuKdiy57UiWng1kO
         7iFwoNbMCzHFkP8n/clc7KlnmdxL6RcDMVWUV43jEu6I9sd1t5dmJ8r8hHC1n/O1ak4G
         u3Tw==
X-Forwarded-Encrypted: i=1; AL+hErEZMswazhwzlylz3CN+j7T1LEFK1SAJfej/tWejMBXasCfXYnTh3A4h9ZPwT5/VrzaIhrMF2+Q787MU@vger.kernel.org
X-Gm-Message-State: AB4q+uEN5LjjQCt+IP+oGYe3n+lCjqiwC2rAKGg56tvHSRnFD8MOjdmr
	4wpu9W/IbiPJnnRrErZOgN1Z1N2dXJMMm7mKlnfmZCZdh/AdBpN7ZmbPhu40LRzvHOXAkZbbwfk
	gSgO/NUxIDmz6xnZYH/oznRGvzybODdq9E8cmTNXOe9FE7dgPXJmizrCKhOdiILsi
X-Gm-Gg: AZFdTZfWi7sG8fHSmTlFci6vnadVQiBIUpG93x7OE5qkdKJ96AKoWhmoUOXJJ7BTVMR
	5wT9yfYyNtdWRYw63mMhc7PjYGHE4x5xiJjM6etNZY2vMNbIc1oTM5ex3OiI9QL74IvdQxzQIaQ
	/CljJK/ynqrHgdn1JzhcnXooAVD3ReEh/cKJLR0ESvOcFhumhpt3rMrKx+yjrg9RqGsYePw9d+D
	qwgeD3Lg0Cbfmt8WIUv2FJnh4zcC4OlHqcEBr41Nv486kXzUlFP4WvlbrZsP/9CK8xAtmFRwD6X
	cQjn/FgvNT6xR/lMDB1rWTs+sBgr/gPh/6VLM3VZ6A4BUaELzZ/5QoSuN2T6c2EUREplljEh1mG
	ayfZGvtCNGzz6gJWWifqhnBYLXyCWNbRnBRXpazAzfxlXBfMNkrcYCsm8rqAPcgQ24eOCGPgguS
	UoC1rkFQBNwoV5+zP+E6Ytz4kIzwSgXCGlmKLoHPa0ILVRChYformSCYH/VTenf6ZTdXBRxkmPl
	98f2CF2BerGgy6/cg==
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c14ef97258mr931011c88.17.1797653816770;
        Fri, 18 Dec 2026 20:16:56 -0800 (PST)
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c14ef97258mr930936c88.17.1797653816224;
        Fri, 18 Dec 2026 20:16:56 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:16:55 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 09:46:34 +0530
Subject: [PATCH v3 2/3] clk: qcom: ipq5210: Use icc-clk for enabling NoC
 related clocks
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
Message-Id: <20261219-icc-v3-2-4ec48fa6559b@oss.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
In-Reply-To: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX6tkuy28i0p6p
 hS+FVOHUQLN6axv5MKJ3Od3t3oVQ+Z3iUtl74zOlQRQcnFFfbnDCw4WYYjJoFQhANsB5ulzp9d2
 s6ZTxMtxwKrPVlxZmmj2Z33VfG9YfXAIBl0ft9I26qU3vyxyujlPQCdZZkiOHiwA63IPM/r8N18
 +dyupxJeEZt609pZHelxNwSNajEpsT3AfqFlyaOqj1Oyme56x1U3avDUf6pGPbspoKnHSKXo9qU
 SFYaJTj7B1Gv7bpRgVc6yFcjM9igNrP4VBE6g7Dw0YYScg7XeTG5lhUAWgx8l7WbOfSbx/kURnv
 gvutvBnpD6BgHAcOORMObGsmJCiUJ+t2urdpj7OGVu8tpnyRJ66GOGQIzzcHuXCF5L94MBMCasj
 ojYFKO67b2jCB+o1tpJg9le/NGWHV5FnFcz9IAxYeiS6Za1XS6XNxYeuWO4UGDCpsKf2g3XUiYz
 3vCJxbzfm1zpl/UrITw==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b260539 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=2vMkRBvVivtXAe3DWLoA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: xj2zfDdnkV3q7aTyl8IpF_4_z8WTyCR9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX1U8VfJTNhVW8
 WWYMYrcfQldpYtYCDvjvtCHP7g36Gj8VekVCmD5Y0eb2PF8QOLM/tdLjzZSjhcD1T0xiNKCm0Yg
 K9ay63cHSRlTGHXgJZ/ClRSM/OJc0CE=
X-Proofpoint-ORIG-GUID: xj2zfDdnkV3q7aTyl8IpF_4_z8WTyCR9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190016

Use the icc-clk framework to enable few clocks to be able to
create paths and use the peripherals connected on those NoCs.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-ipq5210.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
index d15bcfff1759..a89fec2b565d 100644
--- a/drivers/clk/qcom/gcc-ipq5210.c
+++ b/drivers/clk/qcom/gcc-ipq5210.c
@@ -4,11 +4,13 @@
  */
 
 #include <linux/clk-provider.h>
+#include <linux/interconnect-provider.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 
 #include <dt-bindings/clock/qcom,ipq5210-gcc.h>
+#include <dt-bindings/interconnect/qcom,ipq5210.h>
 #include <dt-bindings/reset/qcom,ipq5210-gcc.h>
 
 #include "clk-alpha-pll.h"
@@ -2606,6 +2608,16 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
 	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
 };
 
+#define IPQ_APPS_ID			5210	/* some unique value */
+
+static const struct qcom_icc_hws_data icc_ipq5210_hws[] = {
+	{ MASTER_CNOC_PCIE0, SLAVE_CNOC_PCIE0, GCC_CNOC_PCIE0_1LANE_S_CLK },
+	{ MASTER_CNOC_PCIE1, SLAVE_CNOC_PCIE1, GCC_CNOC_PCIE1_2LANE_S_CLK },
+	{ MASTER_SNOC_PCIE0, SLAVE_SNOC_PCIE0, GCC_SNOC_PCIE0_AXI_M_CLK },
+	{ MASTER_SNOC_PCIE1, SLAVE_SNOC_PCIE1, GCC_SNOC_PCIE1_AXI_M_CLK },
+	{ MASTER_USB, SLAVE_USB, GCC_CNOC_USB_CLK },
+};
+
 static const struct of_device_id gcc_ipq5210_match_table[] = {
 	{ .compatible = "qcom,ipq5210-gcc" },
 	{ }
@@ -2634,6 +2646,9 @@ static const struct qcom_cc_desc gcc_ipq5210_desc = {
 	.num_resets = ARRAY_SIZE(gcc_ipq5210_resets),
 	.clk_hws = gcc_ipq5210_hws,
 	.num_clk_hws = ARRAY_SIZE(gcc_ipq5210_hws),
+	.icc_hws = icc_ipq5210_hws,
+	.num_icc_hws = ARRAY_SIZE(icc_ipq5210_hws),
+	.icc_first_node_id = IPQ_APPS_ID,
 };
 
 static int gcc_ipq5210_probe(struct platform_device *pdev)
@@ -2646,6 +2661,7 @@ static struct platform_driver gcc_ipq5210_driver = {
 	.driver = {
 		.name   = "qcom,gcc-ipq5210",
 		.of_match_table = gcc_ipq5210_match_table,
+		.sync_state = icc_sync_state,
 	},
 };
 

-- 
2.34.1

