Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287176;
	b=n0ASHkoFyY8u4hasX+qyJOEO1zkcwyovpISJu92w3RpN2mPqBmdzt8gJGmZs/UIbnfYQ
	 YD7e0lsxjHhwKWu3XOuVgftXYTJMQbmnDDwZ6XB6OpsVaGolb04sdFELC7LK4T1bfD0H6
	 pjIiXOfjJHjL/oQyb5ruIhahA8sD2wDvhOQ7zIfwPfAGrjo7089YJ+4LeZH/ue345YHrt
	 mddE3rQKOTl4KT8T9ozORhEssoQfJpOdwS8j/GF6mpYrOgNkJuPmYsEB2QzYc6JINiHgc
	 F8yUxlZ+xvMl2oxPwGJFGvT1dWyf8wlboQrHwfAlgpPcGRM/rETlnhbFmqO91TjhdMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287176;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A2GRAQ3Cnjg3Wlwl/8TGXI+wgLZB619qezTd0R1k+/k=;
	b=pDRKiLrtt5rWBn9e+AhbttMdrPH57TWFJKduAHvpCIohgwT6cNbArmGD9FjRX7E3Ya1I
	 XDuy0XUxPq0OZsywfvZWJsDt1XQTdTD7c/tGy4FI4xAUDfvkifkS7w07HPTc/w6hO2nIR
	 a7p3was/LaGhqUMA00jzWklUVtDjQ4QZqx5vbE31BY0ra8EpAItnheJM1WcQhkXINqWb6
	 m/1+FPHwdk3nwpGHnyfz6CiKDfMctmsiWyot8Xtn65SOlDxcruj37A5SptgI1jDR3iWD/
	 tISJ63++f24uAO9aIuDhPMg4DmJXMhI0nV7/Spvb+yG8zQX435ceJcI1jneqNDv0leA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dvQruzey;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174B7606A329;
	Mon, 14 Dec 2026 22:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 174B7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dvQruzey
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9GhK3987697;
	Mon, 14 Dec 2026 22:26:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=A2GRAQ3Cnjg3Wlwl/8TGXI+wgLZB619qezT
	d0R1k+/k=; b=dvQruzeyq/rMdbp9Zpbc0pR15dJtvGFIqzqWB2I7zZ2iPvE3121
	09XgQngRZl/tsxm0vtD5k8+L6tuGBDa0MjEq5BGYf/V47tTyMZOIkoHhz+d6CjjR
	bWKecURd4iE7yHcYmaPPuamwGGvFoZq+iy678IkdGICk9r7J+y7tBR1Y+iB4WauA
	TIrgHzSnlFVM0g2nM6io4eKovsCnjOJd6tkJkA9era54zlU8ejx9YE7auhJrWYqi
	sSmcr07obSvFF2lrfC5alXH1hyO+W7b1QmVmcZLZVONaz0gWsqU8NowwRU+YbvvK
	InoTJoexYlNnCM+C6oR39Bjpl88RYoqk9Yg==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfjbk8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 22:26:12 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEMQ9H7223004;
	Mon, 14 Dec 2026 22:26:09 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-pkumpatl-hyd.qualcomm.com [10.147.245.204])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BEMQ99H222996
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 22:26:09 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 3914174)
	id 6BF9F656; Tue, 15 Dec 2026 03:56:09 +0530 (+0530)
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Subject: [PATCH v2 0/4] arm64: dts: qcom: add audio support for Hawi and Maili
Date: Tue, 15 Dec 2026 03:55:57 +0530
Message-Id: <20261214222601.1920473-1-prasad.kumpatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-GUID: fMtmw8knwwcF7G2QeDISIxjQlQTfYx4m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4OSBTYWx0ZWRfX8qJE+SY+fCqC
 Hq6GU9IUjxmLJvvFvG4bUJbkzNippqa3rasMNR+obXVi12/8Lq8evJMlSNWtEDMl7QQx192PUpg
 DWOnFgoazi/0WgS9DL+Elm4my3K306ikWPGmi78Y2PuF6qBbRhZD1SXbGbN/sOnoT7bFg2zgGkl
 v72cPWVA25McVfaXHS42kjYm4udohYccYWL+dEVZ7XrIZ717mS+zqmete8FZ1XD9hsWyL4KFIDK
 oLp/bINfW59jKFtaijKNn1hkUw9X8kBXKuPrnVGKctN6sifneNHtsqi/C29lETfmCleiG4EDnZ/
 GcriAkZNcjZrpWpspd6SvVDFnZATsIFvaSrQDrB/CeRQ3O8Nkjg19oYUjYfu/o7uMbfQf6S+0uE
 CSkRL5ppk4BdANQybgTy/BySdoTYedngUrhHxLpyYf1F+BxjaS3a/L95hZqdX5fKxoAJEZk0a4d
 NEZ/34p+B5I4sM6ySmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4OSBTYWx0ZWRfX2dHLtI6z9J5g
 ZJaHC/0OF8WtMOzBp6UazwnQwM/CDbsYWcCsMc3Gr1sgQYPtzMMz679t+7NHBz4ECmounAkALqO
 e9jRl4V07jrNl+0/DZQjkwQPUOnz30A=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b206d04 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=lArhWu4-aZR_V23EwyQA:9
X-Proofpoint-ORIG-GUID: fMtmw8knwwcF7G2QeDISIxjQlQTfYx4m
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140089

Add LPASS audio subsystem nodes for Hawi and Maili and enable playback
and capture on the MTP boards.

The series wires up the ADSP GPR audio services, LPASS RX/TX/VA macro
codecs, SoundWire controllers, VA CSR clock provider, LPI TLMM pin
states, WCD9395 codec and WSA8855 speaker amplifier.

Changes in v2:
  - Rebased as four DTS patches after the dependency patches landed.
  - Addressed v1 review comments around node ordering, blank lines,
    TLMM GPIO ordering and redundant speaker status.
  - Folded DTS line wrapping cleanup to keep checkpatch --strict clean.
  - Added Reviewed-by and Tested-by tags on the Hawi LPASS patch.

Link to v1:
https://lore.kernel.org/r/20260923084627.748920-1-prasad.kumpatla@oss.qualcomm.com

Prasad Kumpatla (4):
  arm64: dts: qcom: hawi: add LPASS audio subsystem nodes
  arm64: dts: qcom: hawi-mtp: enable audio playback and capture
  arm64: dts: qcom: maili: add LPASS audio subsystem nodes
  arm64: dts: qcom: maili-mtp: enable audio playback and capture

 arch/arm64/boot/dts/qcom/hawi-mtp.dts  | 205 ++++++++++++++++
 arch/arm64/boot/dts/qcom/hawi.dtsi     | 312 +++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 205 ++++++++++++++++
 arch/arm64/boot/dts/qcom/maili.dtsi    | 312 +++++++++++++++++++++++++
 4 files changed, 1034 insertions(+)

-- 
2.34.1
