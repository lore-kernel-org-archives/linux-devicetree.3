Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582354;
	b=LtmOUQmIwuhRJsDZE0unub08i+cSlcTjrE1hrrZbAj3aBACdeBAhlPciUJSoV756dU4d
	 Jr3VTxYxhNjQxu6XfrT+XP3YYslGz9snSHhVAilpCQMHZX23YhAOcwbr+0wR4YwOScNu4
	 lZeNrUkMasuzDauHz8aX9IsPaOFRaRDr0MCG3d75CKp0vLwTpUKK3+Hy0cGDKc4u4Orzi
	 OPv8n79WwRKLpq79ShfxxMlhU2Ou5RTDOfu3PvSZwq4NcHDhbiZcPJnXJIdUnyiNzngsb
	 mvFdoDtDmqxG3NWQky6EjKaVWlYyypsdQbw9ZCjns2PV5SK0I+Fjx8CqGkcDDQO6jpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nuux/lYjdQzoqDlYiG+xVPUEfaMCkld+TKnngEl3Z4M=;
	b=k3i1ENrGyLzkR1A7mwgUbgg7zHWGESElLfFWX/i6yyoATQVUaskV+RbUHrewwvvrwRFK
	 eXlZNDNyCfIBrVBDQLbcu8XX7LDIdc8t87xmLYYsScpJLcS8fQPhlvwWKkP0nhG+3M719
	 89ZKBl+EvDnRk9ywcv399bCUJZ3AX50GMX4eVIm20zchCHwqNRuzW7pYh8nqh738Z4g+v
	 SimQzLVI6XRuzgW2Uzmp8FXeUJ8Yi7mvYLOdQeS/fTlENwPd9RkGhf7Qo5j1W3iEVBRAI
	 JZrSjA70r9r0aTFWbJIiq79SzX7TxWVi83i0gxulmW+unW05KZht4m/952f27523i0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eT4UDW5f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QuzhM9t4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E90606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E90606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eT4UDW5f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QuzhM9t4
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QNo22637389
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:25:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=nuux/lYjdQzoqDlYiG+xVP
	UEfaMCkld+TKnngEl3Z4M=; b=eT4UDW5fvkN+lbm7vGUlR36EitnUAL6cuJNeEO
	+OGsA57bGcgGYUyPZrnjNtR7RKq1wRQ33NFkUHngCdhft/a+g5MDC1OQq1QPD2H0
	a14VjRPGDvD1C8k0772pag7xgkjSTFZcOqsxYso53hCHiBjHsYv3J1Uj786J4Qkf
	sHKyc0976cKMfPRhjVTP+nG7cd6KONA4eVhmRNkZPu/ErjtaDq0xCC58Jj2wklRg
	8KNqyzCNIIzLciokZMAvc/iDGtBwf2QtVxgFK954h1LYp53U5TjjZ/FctYb8IZA2
	gowIs9rBzU4TsXzuqOv6yGUtcJsLap7z+asHz6F+YzsUooXg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882nf7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:25:51 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a486ff73aso5230937eec.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582351; x=1798187151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nuux/lYjdQzoqDlYiG+xVPUEfaMCkld+TKnngEl3Z4M=;
        b=QuzhM9t4MzrUHXTAGP6Gqq5y1YqLK+MaBQAPyL1hTp7XxBhBrl+W/xQmxruVPgIu7X
         lG/MZud9ok/dH85BAnysp24BR21smeDiSBiIpQeb/6/KdIhfDT8qpnP9ImiBOypotql8
         0EutUihS5rXnIKDLiqMCZkU/WdLG7MHrXiJECKcZOgbFt2U40qWPII+YzvLVZn9MUPv7
         IXYjr44AGUZF0TG/52/ehowFdVP1kMR/CUzR8iuhEpXRChNeA0FHVJc5qThes8slaS1V
         kD6ckGIf1SWESqb38UJ3Or7BadqFa541MjVsWR91msF15Bx6jw0etjftMO/Wt1a7ezDm
         00Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582351; x=1798187151;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nuux/lYjdQzoqDlYiG+xVPUEfaMCkld+TKnngEl3Z4M=;
        b=ENy39SNtSFro57zOrCp5zdzBJ04FsARINyBOUZOAT3jEpjrhv8cjz4qBTqnFdYg1lH
         zzfsMBvgHwKfhT7b6s42mhu5ML+Rs+UcsGiRhel+auWl+IxI1yaAqdqUXW6s8jt8s8Ov
         J3IJZgspHnjHYxOJGYFDvuSaf877Nrnm6MjtIZmGVXeBVfMyXSEclX9hVdNb6MgP6xgh
         vLpUOCdosXtcbEZktPF1kseCoRR24UpN6V9nlCO3F9x1hGrAo0fZ/m6qeDwOufPn19Xc
         t4R9WlNeUx8m7PUGFS3h+WPuIFuco74lRn1dYgGFjX26EngeNcFKSP8MaBd/uQNW0fxr
         nlQw==
X-Forwarded-Encrypted: i=1; AL+hErGWJSc7q+YbXsBeB3Q1pMGE9F7FIuLWVK/mL+CBJ+rbcuw+VvuhYaai+WsBqlzl+RsUBYFlIOmd9zsi@vger.kernel.org
X-Gm-Message-State: AB4q+uE8twT6Ujh/NTL9S7CVXeV6uqlfjpOTZ88q7DAzrfGOE5B3Nb10
	O2YcrLpPf2z/nKWI69A1GiKBNYj3Q4N5hdb+hWzivd+OfQJi7Q2AX0g1RiSyILI8zbxelwFmgAq
	RIPxHNDBhda4aMl//7GuGEc9+QOC/DbuCwiI9kKZcwwH1Z8hJfb0/WwmtSBwPWT3l
X-Gm-Gg: AZFdTZcEy79zHSMM3u9bz/51RIyYyzdhpSZHIDeMEfL9D/zeO7s+hE2yelFyADd5caD
	zlV/D0Ca+Rxzbedrt838fiBmvRBmAuTV7qPxMNZljHeQL/z7MtZq47hg0VQOkikxXV30Raoye7g
	uzv333rSHQ4Kvi4T1gFcIBc33XN6Aw0WxSew2qjLHULPtHmdgg9etRmJPTFlqa36yGyKnzSXe/+
	SF8zc/1taus+lv+sqALKZwLYNvh6PPQGe5VxeUVQSgb4txo8V9NvOfzad37/BVm8xyQqHXpZret
	1iUsPXIX9adK0idCFVBQ2IoCubO3qTRmonmTv4MqcFRiGxvBMaMmWvMXYJRgERIdJCa/UPzZCvD
	o6bzKq5BkjdVpMopPaol83OqhMYeAbIAQMtNWyc+yb2t2u00X8fOFUXmRQFl3c4jO3OoVqgTOci
	mwr1tw7kj/MMF6KIfY10aRopDsmZGRWsfkr+L65Q91gto=
X-Received: by 2002:a05:7300:3251:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a725c77bemr5624273eec.12.1797582350755;
        Fri, 18 Dec 2026 00:25:50 -0800 (PST)
X-Received: by 2002:a05:7300:3251:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a725c77bemr5624237eec.12.1797582350204;
        Fri, 18 Dec 2026 00:25:50 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm29267944eec.22.2026.12.18.00.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:25:49 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v8 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Date: Fri, 18 Dec 2026 16:25:25 +0800
Message-ID: <20261218082531.536405-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 1ma_c0sW3-OvuZXZP53mnl7hQKMWu8CZ
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24ee0f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=dOfCPqv2FZZLksj_bNUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX9uDkIyGVsNVu
 yGGWypC3ljM1iIj855Z2nxLeJAGdYvIm+PZA8f1UP6TEjH5zFVE9OvyhLRzi9wH9v1mL73J7Zcz
 9p+ZXQPNLrItXswGswcwPxoeB2ElPA4rEbNeVQrgYfBn/ddHuHFJ4M5QP7ryGob5a/kszduWaz9
 A7CR0p15D9aqFIXpMZZoVvZdEeNgpzHZT4Rg79LQeG/0/DXnkYoxnU3rEuF/Jb0Qu0BZUAF4Ylu
 Rk+PBLfCJ2tu/62zLx5cJq9qe8tYeHQPqc58XfM7ih6bNEfO9VfJJMn/yQHQcPd/22uTeqinfIi
 rLkfl4ZvJkHj09+iwCebiqJSDgp+a9piq1BIIydl/oBU+LWY9gduYlemZvKdZj1qLPMflenUM9O
 255KNFG+plEhEsVK/MlxVQgFQzlmbwnrE9W9N+m18KQDaYvdTECtPdKqYE0Fn9eTp9KG52ql3EX
 FdBUugIFQFKBrkQ2sAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX7zasRIThqIyq
 /rZVuu9cPWE5GbZ8XS6+O1y6cvo/6sy79pPiPYGrL0+Yk0/ZMywk3eeQsKuooouJrjVpyd43wjA
 mr/z5ncwLctfmWpPNVtL5t3yR52sD70=
X-Proofpoint-GUID: 1ma_c0sW3-OvuZXZP53mnl7hQKMWu8CZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

This series adds the CoreSight trace topology for the Qualcomm Nord SoC.

Changes for v8:
- Add labels for NSP2/3 TPDM nodes
- Link to v7: https://lore.kernel.org/all/20261211041204.948381-1-shengchao.guo@oss.qualcomm.com/

Changes for v7:
- Add label tn_ag for TNOC node
- Link to v6: https://lore.kernel.org/all/20261210035442.762233-1-shengchao.guo@oss.qualcomm.com/

Changes for v6:
- Drop stray blank lines at the end of the DDR0-3 TN in-ports nodes.
- Add nsp2_tpda, nsp2_funnel, nsp3_tpda and nsp3_funnel labels, so that
  board DTS files can disable the NSP2/3 trace path on boards where
  NSP2/3 are not available.
- Link to v5: https://lore.kernel.org/all/20261209084023.534529-1-shengchao.guo@oss.qualcomm.com/

Changes for v5:
- Rebase on next-20261207
- Drop RFC tag as dependencies are cleared
- Link to v4: https://lore.kernel.org/all/20261130141919.105669-1-shengchao.guo@oss.qualcomm.com/

Changes for v4:
- Rebase on next-20261127
- Add arm,primecell-periphid property for tnoc and use arm,primecell
  as fallback (new dependency adaptation)
- Drop cti_aoss device due to it has issue to powerup on secure device
- Link to v3: https://lore.kernel.org/all/20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com/

Changes for v3:
- Rebase on next-20261110
- Drop RFC tag as dependencies are cleared
- Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Changes for v2:
- Tag the series with RFC due to dependencies
- Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
- Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
- Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/

Jie Gan (2):
  dt-bindings: arm: qcom,coresight-ctcu: add Nord
  arm64: dts: qcom: nord: add CoreSight debug nodes

 .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 3077 +++++++++++++++++
 2 files changed, 3078 insertions(+)

-- 
2.43.0

