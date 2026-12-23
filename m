Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985089;
	b=Id2/c2C2ri0tX73K4GlDbvwJgTu7e4CVUXq40pZrgYlarIdCwyBKqqghFbzJJaICkbt3
	 Fzjwh3pHcAsowEM0ZBjElyPQKICRAt0VUmFwV7mXQT11OoTkgE74ecELqiIIR6YrEQFZQ
	 Aes+Nkx70Drptrn1YkIa1ApW7crH7FiMpCyLMZqT2Pp327WfAKmflgq1tNd4qYMeiQ9rL
	 LxHBoo3kb79Jo+QnyU0qh3+S+RkUl7OkiJs/zsGRVp7fNipXShBrIMh6DTX66AoFUHX+s
	 E8xX6qMS6OhffpS0vZEfpOeN214THS/vjMDlJ6XiPGI15kIpClTSs4tGAxnm2OJtR/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=;
	b=FJYMC0087lh4sSD24vcCnwG2oSW+n34By2kgNMIkix/WddfMqLbZnGocAqLzZes4X2xQ
	 +HdpUDxS+BWeaXLChwexQccj7ar03LOiIOSI7bbuJ1qazTC53RSMwG/GYb07xhDHkDI0P
	 MlHKk5+VHSXlrBRVHYQJvo3M2cpv5xPXykgXDFhkCX4KgIT0+kPSCiV8e4mY47zjBgl4i
	 qDUuEaR6qabYrvUp3cbwgHZmwbCD6YVYgodNHDXICCJUSRym0BEQ6VoWEMXgM6FQIpX00
	 nuaNh0tgRpXucgd1SULwRhSNMiZK2O4xaTWJBfoeSyahglOyQHh4E1garPT3nO+EPKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXJUD+zC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZNPX0Dcx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B175606A337
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B175606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXJUD+zC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZNPX0Dcx
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZp4d2616751
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:18:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=; b=SXJUD+zCpUcQaW8o
	7iAOC4AK4S6dNCmZJZ62gpSFEQeQIYadJDxxjtEaXyieyO1LvPEMku9bnxEirdp0
	EXun5OL4BVxOYop6qLy96OZlRDoQb4dJIn3VSjzgqhkvLFFaQXTCbp/mAv6Z1fR8
	eT+9ByxbIGMXqNCHyH6P7OQH7QxrY5L1p14CCnKkUaPPlH4yYNn3m/MldneP8WMw
	tS9n0rIU3Nu0a/4Kh+q4nBxNJtsAaZhg8L+UbavjQ0/n5znakPXBWyq5bKezdLrG
	l5ImkFhJo70yepNP47RSP8QUsN5GQ8JMDTGlXqjQbpTRA6BS3k5gXLi56dGEr+vH
	FriGHA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqsye5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:18:07 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94d50bd21f9so247395985a.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985086; x=1798589886; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=;
        b=ZNPX0DcxMyhcM4JhofrqBxC8cxDNf9hQGVEZxopV7WE2Piyh5N9BMJAntcBDWsZe3l
         uL15Qz9h6kWJcTKE9lWgQmjcKNBqtKesOUWpRAMqC293UqUzxJD3hzGNiskJms1Gl1SV
         Iukb5WS2P0ql2iOGghuXYAErMZXLK5MOteEmHlwCbzGcrjyNtaUbacBzOYA/s0ldL2hu
         D8aXBbm9EL2Fw2mC1Z298M50RtU0+8vS6/Dv+aq+VlK5UhgK4nKkeFRIZ0xXt9qaAO6C
         idUvMSgos4WEGeKdpXaBHhrCG8o390/EC1wC17tyVPU7JzrvH3PDkJSoZ1ta2Xpt+LdZ
         wO5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985086; x=1798589886;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=;
        b=erXdyWo2P80B4wy2fga/7BywRhYgxx9pl/BVXF0NBplbym8rpBUsz8WC+Mdj4FqD0m
         AjvERhYoctpCQc5HlIWR3l3SOSIeG4svJsQuH5KyS1/Z9oT4G1kPK/LeZ0XMQQItwNdI
         NJFStrLm4xLixLnhBNXnoKj2lbaqOsqdKDdoNg1cSQWaRibbuJCi+r4qDDMr5IKKze9W
         HuJvvreFUYT935cLbsiY4FtBqSqSs4Q1htzDBaOYCx8XnCPlPuM+VS/YRWOtvOK2Pu3B
         A0AT6SrBhEfmGh+xdRFI1c6UWv1wHL0UxwNMIP6pJjnoF1o7LWPJR2aXJOb/Xrp2kG8i
         k+Lg==
X-Forwarded-Encrypted: i=1; AL+hErEYn2c174Xt89PBlN0ZbjjMHzyB7ciQrxTye/8gj+PHTWWwrCvS38IE77CF5kL2DmSeNIOGJxmvXawV@vger.kernel.org
X-Gm-Message-State: AB4q+uHcf651dywCQ3dJkDbnITXgtFvjuLl+ruj/hjMQFFuyq+8zAX+h
	5EzTMBPfpfcAghrPK4Vlo0SCM8sHfEpRLt3FXWohVFd67Rax/cj20f1lFMKsaz+TFMigxL3jVnu
	35Rh7I/p4ka0+VA/tT8Eo+oR4wt6ee0Pf61l0ZmZ9uTOumNkbDaYj8spgIYWp2LWvwqoWC5+9
X-Gm-Gg: AZFdTZfhmSBVHEVAmV3pDHumMzTfMRg4RGqV4zJtSGKN1Mvv2UE9bCcvgd7LoFn1ITm
	hRJ+Zpamj8YB0s0oskF6faae+6n8l9oqxJ6S1FWyuZt6YJ8elF5Aeu9zCySVke9+QQdEuKZsI1F
	0HFPN00KquAdCcZb3vwuQkM6i6gzwnPfK98wHZV9DIQTUxoUH97vU6L/H8152C1G+7dKQa+pR0K
	psYALJzjOfccIaO7QOICzB6+g7587YNkURfRqpwvgUN0xqOqb2/LTIyfZltzlaQbSsJi4sOQxOv
	o11/RN7X6as4Ll48QlFMYRPQkOS/XNZIcDKf3uJUX8/MV1WgWWKAXsCEo5j9AqG4NhQUeULZ4Fk
	ONS48nBEVNGH/aKNYbwStnUXyIUgndIZVch33p/Qs3hlVFxAExTHJouQeF9KOxpzUkVOGfLPO6f
	hbaj1ghJ1bgx6s27Ni9aLYBtP9Y/DkTkq4UaLeU1ZGb5FoJTEgl13hekNo2RSnjOalhM7EtWmq
X-Received: by 2002:a05:620a:454f:b0:953:2649:e4b2 with SMTP id af79cd13be357-9562c6c762dmr681494985a.32.1797985086451;
        Tue, 22 Dec 2026 16:18:06 -0800 (PST)
X-Received: by 2002:a05:620a:454f:b0:953:2649:e4b2 with SMTP id af79cd13be357-9562c6c762dmr681491085a.32.1797985085982;
        Tue, 22 Dec 2026 16:18:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:07 +0200
Subject: [PATCH v3 13/19] iommu/qcom: halt the micro-MMU while programming
 context banks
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-13-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4591;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Km6Nar7eM+GrB84KSGFD6AIgVfpiYz0I+adKcwhtl2A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMD6701BTqePlWYKxGkp7IkoqXI5Z54QdHCg
 EKccyBBRHGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAwAKCRCLPIo+Aiko
 1b2vB/4xIk8jS06VUvRi3KTHQ6WFClWIZ+YQ1pWyaJP/11nIDtkLvzpPY/GvtlZOZohu7Jt6G9O
 08o0uMtf/eDoQqrVACQPy4E9s4kcylBFs0ExJd7hz4uuGCeMJwGekXZSLGyMPS4OjmIJ/YHZTFi
 BgnszByCZRqvg127LIuZIBwmtHwW0mY4UOHlB8uNzU/QlMHVISUtjiEO1qzZvMmWoSV+gYq36O0
 UqpjnkMj177X7sUUi2rUsN7LYHjsBfqkvltA0R8+p7Se21hTS6jqEUNergZjukyVjlyCGJ7P/Z4
 WGvQm8+OiIif/+SjQmR25kijrR1qlkp/lmKzfhoWpiFO8naT
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 6-qfAASO2m3i7PkSWKYHmL7QkZKFzGvq
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b133f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=3K1L26fHcIV91VHLagoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 6-qfAASO2m3i7PkSWKYHmL7QkZKFzGvq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXytHb2RNI9ZKL
 rKu4eePR1HBW/2okeudf7tkcCbfeTlVSREubhlfwfvNoLK5QUM7N0whmHfQy6r/hllfnmrRVKwn
 AVw8BX3o+z/FtallXiq+36wVvUKzZbU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX2PN9JyFVvfPz
 pHBNq1x6ThZQJW8miGcNs6qCG3Bp7Hywy2VpRh8/YNCJWg7/Or6aht62qo0Q8XPuM7Efi9Tmgc2
 T5xMZRSoUW86oUB8nQZWkdBhVHiDuf7wCXFYQeZ9MKpBUQhbuRRQFieyOXLw8s+4NBFFkCB2Dqn
 WKEbQTB/RSRNTs+kqtMyWsSWQ/72sG9Ukq1rrzeM2Ce8yGscfYIb2mkaLH6AiLNBuYUQKy/4WXj
 y5VDc/Jv93Vh7BjI6CESkxDBCoXhXsAjQwmsoO1SQ5QogRyoecIV8oqcGvtMQLYfRLBSsfOboyJ
 LaTO+1XHfYctTj5PbjWMGTmqZG97UoLTpTVcyWYYObf0kM1Ma/pPu3gFA983e4xz6te7XRtDtXd
 9KMgMN1HezNcmDYdu0dIOX+aobsRIwuTwEyfQvrqKwDp9cmoL7whkIC8bBMeGwdSvGfgJKsOPR4
 +0akKW8M4TwDfVV9GtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The context bank registers are reprogrammed underneath a live translation
front-end. This happens at attach time, again on every runtime resume
for instances that have to replay their context bank state after power
collapse, and SCTLR is cleared again at detach time. Rewriting SCTLR,
TTBR0, TCR and the MAIRs while the micro-MMU keeps accepting client
transactions races the in-flight traffic against the new configuration.

The hardware provides a handshake for exactly this: setting HALT_REQ in
MICRO_MMU_CTRL, at the start of the implementation-defined register
space, stops new transactions from being accepted and reports IDLE once
the outstanding ones have retired. Downstream drives it through a
qcom,iommu-enable-halt property.

Add the handshake, under a per-instance flag as the handshake is not
wanted on every instance, and bound the wait rather than spinning
forever, so that an unresponsive front-end degrades to a diagnostic
instead of a hang. MICRO_MMU_CTRL is shared by all context banks of the
instance; the context bank programming is already serialised, so take
the handshake under the same lock.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 52 +++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 2bcb5fb8839e..af4159ff0d99 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -35,6 +35,14 @@
 
 #define SMMU_INTR_SEL_NS     0x2000
 
+/* The implementation-defined space sits two 4K pages above GR0 */
+#define QCOM_IOMMU_IMPL_DEF		0x2000
+
+/* Micro-MMU control, at the start of the implementation-defined space */
+#define QCOM_IOMMU_MICRO_MMU_CTRL	(QCOM_IOMMU_IMPL_DEF + 0x000)
+#define MICRO_MMU_CTRL_HALT_REQ		BIT(2)
+#define MICRO_MMU_CTRL_IDLE		BIT(3)
+
 enum qcom_iommu_clk {
 	CLK_IFACE,
 	CLK_BUS,
@@ -51,6 +59,8 @@ struct qcom_iommu_cfg {
 	bool				 no_afe;
 	/* context banks lose their state over GDSC power collapse */
 	bool				 ctx_restore;
+	/* the micro-MMU must be halted while its registers are programmed */
+	bool				 halt;
 };
 
 struct qcom_iommu_dev {
@@ -261,11 +271,49 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+/*
+ * Halting the micro-MMU quiesces the translation front-end: it stops new
+ * client transactions being accepted and waits for the outstanding ones to
+ * retire, so that the context bank registers can be reprogrammed without
+ * in-flight traffic racing the change.
+ */
+static void qcom_iommu_halt(struct qcom_iommu_dev *qcom_iommu)
+{
+	void __iomem *reg;
+	u32 val;
+
+	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
+		return;
+
+	lockdep_assert_held(&qcom_iommu->cb_lock);
+
+	reg = qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL;
+
+	writel_relaxed(readl_relaxed(reg) | MICRO_MMU_CTRL_HALT_REQ, reg);
+
+	if (readl_poll_timeout(reg, val, val & MICRO_MMU_CTRL_IDLE, 10, 100000))
+		dev_err(qcom_iommu->dev, "timeout waiting for micro-MMU halt\n");
+}
+
+static void qcom_iommu_unhalt(struct qcom_iommu_dev *qcom_iommu)
+{
+	void __iomem *reg;
+
+	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
+		return;
+
+	reg = qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL;
+
+	writel_relaxed(readl_relaxed(reg) & ~MICRO_MMU_CTRL_HALT_REQ, reg);
+}
+
 static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 				   struct qcom_iommu_ctx *ctx)
 {
 	lockdep_assert_held(&qcom_iommu->cb_lock);
 
+	qcom_iommu_halt(qcom_iommu);
+
 	/* Disable context bank before programming */
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
 
@@ -304,6 +352,8 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
 	/* Translation has to be enabled before the master resumes */
 	mb();
+
+	qcom_iommu_unhalt(qcom_iommu);
 }
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
@@ -510,7 +560,9 @@ static int qcom_iommu_identity_attach(struct iommu_domain *identity_domain,
 
 		/* Disable the context bank: */
 		mutex_lock(&qcom_iommu->cb_lock);
+		qcom_iommu_halt(qcom_iommu);
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		qcom_iommu_unhalt(qcom_iommu);
 		WRITE_ONCE(ctx->domain, NULL);
 		mutex_unlock(&qcom_iommu->cb_lock);
 

-- 
2.47.3

