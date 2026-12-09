Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780722;
	b=Bp6a8AHhaI+jwXMJin1bPoJygSAFTYqm0om+FdP7jIRB0tLQrdf+9ANjFlQa1iSo9n5r
	 lWl5xG/f1ROXNzZoJmE56ZG+MNUpoW7vHOWSYz+qXaeP3WYgd+H8Q/hthSmgkR56uqrQ6
	 qtKsIzm6WWgK7CTrDlrEESixqtFzdGaEkK6JImFdVaFGsXHnIZoZkUwGLizeekyBWHJD8
	 +SQQH5drc/Yn234rFlMkt58c4irploXO7Fbg8TCXfmq5Tdp9nUpTGsEzQo/BOBdwa4Jfx
	 GTJwuA1FnJeS+Wc7AlT8AzIta3qtycaUYx+XndnuECEn5o0ngv+ecOqcrJ5zrsrUCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780722;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TxGtC/SNkSoP96amTkNyDjEz1vPpWp+9izrUcn9hQ7I=;
	b=MtRlZgXcKHaxd07Sm/6l86cCpwIRWPgnksEhyhP13jlGheT/4Sg+vtxIfpmFAueDtuGr
	 JnQ2EOAsgoaEw2ACFAwiaoydIN81oUhVu0/j35YN9ehFzc6ZjANEkNsj1OBvCXeW+fwpu
	 6mFPYQCmyHcsU/K4a1dQJtGRIFb2Bc7aZNLHjWdrBTkn/JQx1wUmwWo3NcR8mdoE5640x
	 6l1yKAlMTZzc7sL6q9XGxSWa2uYPRxSsh8Y9G/+h140Bcefyi49QH+Ut4cSpppwKLL4JR
	 IB80n5ctlCZPStVvulm0vx0pqV2Sa6FitHF5/HrjjAZoUiZqdgIl96AQBPov7wCloaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mxYEbp/M";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O8y4Ry5q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D58606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 01:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61D58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxYEbp/M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O8y4Ry5q
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kk4WK495409
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 01:45:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=TxGtC/SNkSoP96amTkNyDj
	Ez1vPpWp+9izrUcn9hQ7I=; b=mxYEbp/MDe2KuNYbL12rYnLvWzndIZzCFyp5ik
	jnMnWgA67yg8OIH/EyAvnMuRvwJGhfwihzt8TOa+sSU4n3RdbNcC1/w3LvHp+Cvt
	xqFyhHiNrv2a35mu2ZQ0BTowaiv1P7Fz2y0+NipcuuSdJ//nx1XVCsiXCC4SG86I
	NqZIXyMU5k9f/pRgmJt+KhVVxqbNE57vPCAJ8Gb5DNFkn48BtCdi8S1YhBoI3kNs
	+cPLFM2U4GZLRFWYGfTuMpbo1EvP4pwlfDU2FzyEWg8hcCahcC89xxPnsq0H3WB+
	noBU+yLXR51wbkwIn0BOEieApWzsaV8KxoutedNywKiPnuuw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j2wsw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 01:45:21 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd77f53db5so187885a12.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 17:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796780721; x=1797385521; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TxGtC/SNkSoP96amTkNyDjEz1vPpWp+9izrUcn9hQ7I=;
        b=O8y4Ry5qQK37SbuG69kA/Jt5qyVuV1d4STJmD0R8npXoxwlqeEc6nzv3kMedqfAAN8
         OKP49iUtp91b3Ut38vUTHkFq9oJRscpAYHDgHhkrAOrW8NjkoI8Dy/8O/CJUGe+qChgH
         bdWgDo10Rr+8mdtUKujU0RXrBLpRgGW8ssxEcNUYaqLt4w88vLINf/9JH6G5LQ69k2XQ
         42BpR5+4JssjaoF1OUmgoOEcE1ELkTUAchFhgLqWbap7lqEVQswM1ZmgwukVIZUg4rMb
         s+mYKnJFiCwg8T4/VHDDghWWSdFp2/ouSs5BBzpSuUodwRgZiRtsFZFN8AI96GoD9rAs
         fm9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780721; x=1797385521;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TxGtC/SNkSoP96amTkNyDjEz1vPpWp+9izrUcn9hQ7I=;
        b=qGidp7HsPOnZuRumrGe8EYytAd545pYDjKamdASInkBFMbw9pxdKJxUSjx0HCprI5R
         X0ak3jTGSWUDICOLnzH26YG1pHDUla3In1Sz5zmLjrt4jG2+MfgoCWG6p+2kWQ9q2PvM
         /EnWAbCTWr7lW0wCeKRPbF7z/nmKxnMmLQohlzXrTYMUJa85WTi9NXkah4qgginmJvxp
         tzAN/F7J+ArCfQsaFZ3VohccCZ1ZxCMoMFQLU4W5ioszF3Ig4De2hsWX4IIfLnMsq8kK
         JMP0ACdq1b5f6gWs2/6xUt9a32/p0M1Ux+p93qJX4jgoAQYC4rNLiYwE7N/ABw7vz5vS
         kcrQ==
X-Forwarded-Encrypted: i=1; AL+hErE7qXboYdzaizErK4MR4jQUYN60hrPUQBvzDihMnisRwUUjM89Ozo8KWuRZwmmH8uejc6lu0Kr9u8uT@vger.kernel.org
X-Gm-Message-State: AB4q+uFJcRkRBJQxPO5OHLL0Aw0nS7lfOWNOQ4XOGVJ1YbxW1N4nIWXO
	spph5E9C7xucB/vmCp4cM/yw1cKiN009W/2igGliPnOgmebz+0KWH/epCT5LTh4SRduA5rEQEyc
	NH1Cmz/vUaARTMs5hXYmVcR7Z6V76EPLP19NacPlGsj5e3zmjgi2OYQXBOPMiFclx
X-Gm-Gg: AZFdTZeVYtL+/aN+2lqts3phuvptvcQ7oKhzt77VUz8RNV2Y+SVB5vUCM8pa2r2tShr
	oHfJp6TuQeJt0c6c5v268VRuQT2jpPHHKA8vL8ESOyEn2bfaU3SVEi5+bNNVi8WuwePc1X4jsz7
	CSrTRJMEM5rsYzL0cYQsAjfvqOtQjdPLxs68bsP7qauv6D5WYmWtPxGA41gYozM45QQ33UIoVpl
	SbrWJKS0QoLBeOe9SENrAqQ+UI9eQ1Vu7jQ0Xf0WSXZ4AeyYDqgjOCJ3y2eUs0hpNeZtxE1vMT+
	3yD/H1SsiNj+nzedWCQ1pF4swxRkS+TKf0ev0D1IV+RPiNpWaB+T1Zk0Crl9MjXeTzyi7AELN9Y
	BaWu+5MIcbjtKQMv1WO1pbkMxWXC/ma7P3qny6gKp/2dU9UAel+brZExJDuhcrxQX5fBdJ2LL/N
	vmHof1ok1+QdtN4hyVDo+oDXLHu7Yhyv3roQ8=
X-Received: by 2002:a17:903:1b04:b0:2e8:7686:4d46 with SMTP id d9443c01a7336-2f42c53535emr12748775ad.34.1796780720746;
        Tue, 08 Dec 2026 17:45:20 -0800 (PST)
X-Received: by 2002:a17:903:1b04:b0:2e8:7686:4d46 with SMTP id d9443c01a7336-2f42c53535emr12748645ad.34.1796780720246;
        Tue, 08 Dec 2026 17:45:20 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5c31sm4794575ad.16.2026.12.08.17.45.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:45:19 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Subject: [PATCH v3 0/2] Add coresight nodes for the QCOM Eliza SoC
Date: Wed, 09 Dec 2026 09:44:46 +0800
Message-Id: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJCyGGsC/5WPwWrDMAyGXyX4PBXbdeIkp73H2EGxlcbQxq3th
 m4l7z47GewyGLsIfgl9n/RkkYKjyPrqyQItLjo/53B8qZiZcD4ROJszk1w2vOMS0FowPlB0pyn
 B7C1FGH0AOrtPBKVQcquPHHXLMuMaaHSPjf/2vudAt3vWpL35Y+mr4hBCtJBXIAU0NHsD1+AHg
 mFsuawNWmmwX0RhDxgpn3K5uNRXMz0S7ADJWVFNLiYfPrbP8kJxfc/VH08sAjiQaHRnSLe10q8
 +xsPtjudiO+SyCRb5L6jMUNV2shlr7DTZX6Drun4BueRk0ZEBAAA=
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796780714; l=1706;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=KjGZl3e+vHdnopiM1gmwYbi5x0vrdeiNFJU6hXgzFbo=;
 b=Ps/E1Tb2gAV4QcPywJUZh5MIWGZRWPWhM0rJwih0jMQPu5sTTZfRIxRWcIsowzDZWDrhFoKf8
 kOzSGcjOdICAkv3hRDnA2oSptaD3DiGtZj70/0e8fy2ke7K9ed9HNQM
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: yEGls2Dj6jtgmpQ7ENGHyMZe4U1XygJ2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX41SohfEzC/A0
 pKJQHv+uqzfKf1dxRL6UWSchcyw0DRP7rgjRIF43bdrpeQtNGydoWu6gaxXjdbVHTRpMKfC8T42
 MvaYY8m6B9XNAp5JXFugKa3bbRHl2DZS3Di/DodC2OuSxW9joDnlZ6xUWioVWL6fGnEQraWtgEo
 0BAq3f0KAR+LGgO3YJRmxZ2rfLdc330AULPmSmKRAb8mUz1Yf7EdHlZpBStOEBBwuCfCA7DyQnH
 02iJCLETWXeFNwwzG6vGyBBObW/l0FDfwd5m89LyrYFm0/pcUTCX6cv6Huu2DBpN3JFHDXtdyjA
 Z0/0EXX11wCKAzANLdPyYILN6IsLxk5Bnize7EwFKaD0m19gG8hCfSN42DPBu0c/zDbm6RxZ+12
 DbZLKO7Iskp8qRqrxD7rloIGB9t/EkA2wFI+Hjq+UqJdpgquAqnpJJpUfWMlmTCaNfu3OagzvMz
 eTTmjn8d1LqIJKO7ZwQ==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b18b2b1 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Pitd1UQUPAqnyXy6cy8A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: yEGls2Dj6jtgmpQ7ENGHyMZe4U1XygJ2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX466RFtLO/bhs
 NHwdDJvj5cXp4QeP5vrejEtUblTHnlT4ua2MAupT3hOyLIQssC7vtoMQCAnkJ4EJCRp3zRpF2z3
 N3z/JEasC0vK5PZ9vlg1rAoDXmtF+cA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090006

Add DT nodes to enable
ETE/TPDM/TPDA/CTI/Funnel/STM/Replicator/ETF/ETR/dummy_source/dummy_sink/CTCU
devices on QCOM Eliza Soc.

dt-binding dependency for fixing the probe issue of the TraceNoC device.
https://lore.kernel.org/all/20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com/

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
Changes in v3:
- Collect tags from Rob and Abel.
- Correct the placement order of the tpdm-modem-1 device.
- Link to v2: https://lore.kernel.org/r/20261124-add-coresight-nodes-for-eliza-v2-0-48926f5a97ed@oss.qualcomm.com

Changes in v2:
- add qcom,cmb-element-bits property for modem static tpdm devices
- drop port2 of the wpss_replicator device as the dt-binding only allows
  port0 and port1.
- Link to v1: https://lore.kernel.org/r/20261124-add-coresight-nodes-for-eliza-v1-0-e1679ce78547@oss.qualcomm.com

---
Jie Gan (2):
      dt-bindings: arm: qcom,coresight-ctcu: Add Eliza
      arm64: dts: qcom: eliza: Add CoreSight debug nodes

 .../bindings/arm/qcom,coresight-ctcu.yaml          |    1 +
 arch/arm64/boot/dts/qcom/eliza.dtsi                | 2137 ++++++++++++++++++++
 2 files changed, 2138 insertions(+)
---
base-commit: 2c0da72bad5631bda9c70dcfbe3497a0ebd9f936
change-id: 20260902-add-coresight-nodes-for-eliza-44a20d730a78
prerequisite-change-id: 20261118-fix-tracenoc-probe-bf8025cad2ca:v1
prerequisite-patch-id: 1a8b6c3c6cbeffe85cf7e9ba18047b9e7f93a059
prerequisite-patch-id: 3e735b506605c095cd5145cbbf6d05e52865b923
prerequisite-patch-id: 54676cd3a27d629eae2579b3f806765d2d2f4596
prerequisite-patch-id: 90f74c034275c8673d6c5b44692297a4899e4bfb

Best regards,
-- 
Jie Gan <jie.gan@oss.qualcomm.com>

