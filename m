Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755326;
	b=vlK5Wj80N4UfjB4OyFv9siComKxFMy8smP+mqOLE73d0r1v9GCLAXTrsK/G4KDounymU
	 uukQ+1/4XjIfx+wYRjION44FPTrx8xuJOAX72b3SwwEYRxbIc+I98RI98Mk++vwrgyr7C
	 qM55CgIz447uhBRXIfjl0LwFnqgvkiqQd3iTpWbHDnzGw39APiTezQ2T8F5DhvZkMtyvb
	 B2qhs9PjDJF9sInCzdAJ6cZDiIFKQNN2mx9TL5AC4ft+Ntb7dwdusdYA4PVPd+e+HzSBK
	 Sbr/AimPlXlIQEAxZnSUom9y/ER7IFHAHYtpXCePCvRL92sIc+r6NiDyX6ONL2q6gug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755326;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J54cTvTuZN7vB5ckL6NcQyy2im/IkOAr0L6hLQXDFcg=;
	b=ij6C7oPucB7fgmu9C9/ZIRYl3qh9w8mUmB4gmTga8LiLduEgw6TBnlk9KJQRjS/39P2O
	 l+UYmG4wfAmqZCVa+JAJlw9T0hJ1FZIet6a6xHI7HbrO4GnWIarCfnQ8QrOQ8WXV+xcH2
	 jrAFe9IdgohoNlK2NmJGXMpbGrjeFh73G5xwZq+V1PGXRjRIkNEeKytGb7Qo6qlkkaY+Q
	 s9Cr7TitgjzFtQloEGbVN8OjMctznjYKtEwZOMX3RRgBtBJOfS99qnUg0v3+H1xSm+6tO
	 ptMaQceA3TOkAl0qCHvRr5DMh0lcIVGmglSXQp5QBXfBWwtorDYAnhlcJE22cXUzeXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJDpHOHh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4428D606A32F;
	Tue,  8 Dec 2026 18:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4428D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJDpHOHh
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8I7t6b035914;
	Tue, 8 Dec 2026 18:42:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=J54cTvTuZN7vB5ckL6NcQyy2im/IkOAr0L6
	hLQXDFcg=; b=oJDpHOHhecZRmGHxCd7taYFmUX/EONQjdBmNUazCyww6YXZP3EX
	LghdaPWDy+0kCXzSDEHq4739LtlHA0ul7jC7tfmVZI7BjwMk5Y/xQGqIpyVGaASl
	eM7SqubE68TZ2/JnDbiHxllZ7Ks64CSwueiLsfUvZhs6rOO7kqQ7JDVXpvTi7cAL
	KBYZvP23RqOTR/7YExzFvN3es+4BBlbRKLEqgQwR+TWeT2lC72qbDN+pbzUEDAf3
	9KFRvecsI3jEeNqjoF3K12t+zf/ZGUrnYVC3nGzBBrLOaZq2Oa6/B0LkMrVioWt1
	LkBS7Z3/JJug0Qi+9KcXX2QwBy2xvCnbLDQ==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3nahk6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 18:42:02 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IfxRU1559543;
	Tue, 8 Dec 2026 18:41:59 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-pkumpatl-hyd.qualcomm.com [10.147.245.204])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B8IfxV91559517
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 18:41:59 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 3914174)
	id 93740645; Wed,  9 Dec 2026 00:11:58 +0530 (+0530)
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Subject: [PATCH v2 0/2] Add support for Qualcomm Maili pd-mapper
Date: Wed,  9 Dec 2026 00:11:53 +0530
Message-Id: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 2F0y-ljBVrrSI6LXBhdbASYI9fNnKDef
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b184f7b cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=FkMSpElKE-53GGZBvvEA:9 a=zZCYzV9kfG8A:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX3vBF2lfLMxqN
 rGgsnjnOzlO0Vt2HsecdoPx0prmjEL4khG6MDi76GnOBOUyoXvOWiCYVB/0qGJiX3UA4Rq5TEJn
 w5m9pNsNMvYAa/r4sxmbCfYHPySnqf8=
X-Proofpoint-GUID: 2F0y-ljBVrrSI6LXBhdbASYI9fNnKDef
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX0T4qfTSWW8Zj
 HS4Fh4n1wIl8RrshAUQHJpA4Xu6ub0uxsGVIpdp/RNnUqt7JWTDhOf7uC1DBNxlkbNiVRDMjSwQ
 /a9kGGsvTKFDJ5c3Vr6wjehKs+rLEF+nSvfSEAl7GgxJWq/1tcWEg9+jFAJwQ6LaDBk9fjKwpu6
 w32tLrhEi1RpSvtN9yedfQXl/AjOtaR6Buswo82NbJhh3LdRoDfqWG6a2QlBUltf9sJ56A0UmJL
 4MIsuMCDpTnbBG1s93YdMJcp/m3FJCEWbYEyGJZzlzuoljj1ljCx7H/gmaY3dwsEG/tJ3nh8JKp
 iAn3yUy4/glKNK+Q5+CVMUcwybyumH3IsUn4ryOmODsExqUJ9p+Aop5YV/S5o73/hWpXU6uO/cQ
 Nllu0QC2m1dXOfMN/3e/9Uq1muc9wzmNVhJ/cq9C9XVSLxotqQt4AY8va5Mcy9AQ1dR7scWee+X
 gIZ1OnBwQqKooQj2z2A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080067

This series introduces the Maili SoC compatible string in the DT
bindings and adds the corresponding pd-mapper support required for the
platform.

Changes in v2:
	- Update the series title and pd-mapper patch subject as suggested
	  by Jingyi.
	- Verify that the series applies cleanly on linux-next.

The prerequisite DT binding change (e36a49b011bf) has been merged.

Prasad Kumpatla (1):
  soc: qcom: pd-mapper: Add support for Qualcomm Maili pd-mapper

Yijie Yang (1):
  dt-bindings: arm: qcom: Add Maili SoC compatible

 Documentation/devicetree/bindings/arm/qcom.yaml | 3 +++
 drivers/soc/qcom/qcom_pd_mapper.c               | 1 +
 2 files changed, 4 insertions(+)

-- 
2.34.1

