Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221011;
	b=22dVg+PW3yn2fNSuzQ/2OGR/iU2FaH1vJPyUpekVN/8XzSIoF2/dpLJt15TcL0U8VVks
	 89HlCde0WidJsDRXSIuEti7sXa7/iHYfbZW3EhE9a1Pt4mSXiENTgtaaESUF3xRKQEuIm
	 Anb7txP30O+g4ey1L2pTqHdH9GcC/iU99hQNHTXNrQkIuyRLeIDHBissTeG25VOGVeR6s
	 BSSXCgTM6Hx2jvClKihuqo4GH/0+G9p0aSWpzw8lKBtUEeEIZNKpSVnQzJXpXz1MLBfBA
	 kzZrbEHof6K3Q+CBHaUIzkPe/V27qjPKloNv8htFcmmpw96Y+dyBWbZWd71zf3H0zpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2fvrHi4Wi0=;
	b=Wt2EuRO8jpT6K/AsvF0MHyCF6MLlV9cgOW15oXO1SpkfPdsfrILDifGWYEDrQ+z9HRrC
	 jw12Y0uyXwERTbxPzU5GYUH6BHtT5ZCGZArqqJCLDSN/sklDTrxlOOTcjP6Q6FoTYG0KI
	 bJAZt1F5U/nsQitdhkxL/jdX6dCfM4oyKRYpF1HTlIspBJM4CWIJA1ZnffKs2QlircsXX
	 4IxjJE6URkacQgm7BdsOqYKs3oDwnqW5/u5Vz+txzSlV6MSUE0rwOQq2HdYA0KzIyJONt
	 QfHalx4FF+Kw+koQa0+Bexpk9BPGEDTXrf6kbcMgV8i+PqehoT0tIGkwnXrWBXcNtKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HOxxopKw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="PY/7rNNb";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBE4606A327
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FBE4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HOxxopKw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PY/7rNNb
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2DUZR73285703
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 14:16:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2f
	vrHi4Wi0=; b=HOxxopKwsfysSq5VrDS/Z2eVuW5YV2EvUkgjMaj4NpXdajWFaIb
	l5aKPOXbuhEidUVNXr5BQ19BJhX5XJ5YVAINerKnCmoU3c4ArwL+lBLPMxagOPKf
	Nlxwd12qtkZ5VtFecq2pAhgi8pBTs4h0cc0Ghbah7jBMpvjfoC1alA0IdNhL0yc5
	VqKfieodeGOKnAYHavuw2AxZ3PAfg5ufVOencghebhW2KoKhZrj2FGNjLKIpzTSY
	Ng/1roQUptR0dOwJr3tlvB/PINqOUmD7O703/s0D/AEBvO6sNYw0azIUe2Vi2PKG
	E5N04CUqrl3CtMSk5AwY5Q3kBWsalUV2j1Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9eg5qh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 14:16:50 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04004edf1so83912695ad.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796221010; x=1796825810; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2fvrHi4Wi0=;
        b=PY/7rNNbObQ26S0hwjq9btlGQO1NvAtzmHATKfeMcg2V4YVIWDd2PY7dfWl8ll+PYn
         0en1hd+7ppF15eRiUJkZOtC1aAMfcMu7DaLkGG/xAsOfZcU+MAKMANrIjSCZHE/vt+ES
         CsahsbeQOFqLfEJyOBH3G4IWplOY0jXMNff67aY8Ms9fqryy+mDt+FDaEY/TSoaqUk0q
         0nTCmeDUVK+zPyOLI112P9RueAdS29aV3dDExUuzjDnBl+KBXnHp2Fa2Cd+Xy93LUium
         Wp1KO2aHvy5eXcZ4+kG6/dtd9wCNZCWPoxXrXMZ9eOpzM50/uhobmzoQ4aACnIkVYBnT
         cdtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221010; x=1796825810;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2fvrHi4Wi0=;
        b=fRVdbKq4xTqGI5UyU98k3FW7q26pEAhqEKDTIBn6iYiyi+ptHACo0MPz2BBGQ+BHHD
         IoehErhA1XGjTqfGRsVuQuI/Xx86A6v09iB7Zq5hHqSQoDXhF2EZzw9kQzHeF156sJMi
         Xx3yrlGqM4qynlqQYMHZaZhbgrA1YLe+KK3HKTbI+I7rpPu3/2J6J6gcFlrt/zk7O9vi
         PRLBbVDlMwmYT3jkOrhREgs/AuQ/AQSAn7TbFsZ4u0IxEPOtoiR9cMxlZK+HHp1k/NVT
         p5VtNz8ttjWJ7Wf7r/0LVG/rzw8OD1kgL7J5lhDyhrOaHkpAnK/4lA37FcqprtrAgfYS
         oOpg==
X-Forwarded-Encrypted: i=1; AL+hErEzZnQiecWymFoZsb4roQmugDzAflk8Arz3PtCTV9lioR1ude855a6lsyzmyvIcBQ9+bU7wrDH4GB9g@vger.kernel.org
X-Gm-Message-State: APuU4Z91Pj49tX+dWCEpRewOzAaKiEFoL25T+zihYCwnt2icgnndgx35
	mthLn9536i0D35++ofYeMaB6yWKF3S1BBlsS1h3IlYW/ty3TsqclZlP7WwOmYB4r0mm51mEgzeN
	24/TczE5fsUc47OCwc3297ayS7bL8pDhD1k3TdkMfqU2YBI5xzSJ0u5q3cr0NuFeE
X-Gm-Gg: AZFdTZezDZXIjHU3HBZc4BOWFbqddtjanM1eAIeHmoj9dHXl/STW6WFe32Z5lOAqGA7
	U98+0hxQydgaGp01oAK5GcpXWeBDTOX64/52G0ACFQxq7WCt398wJhEEDt3CFXITAgDWNSbIIGd
	X0sNO0zj+XU47sVfK4g4uE0T/ZxEZo5VnxWppTo244zNqv+abwa8xEA3SNFSAflPVm4pSMxHiYX
	WQBZEm9hgFeMA9V2B8WtlhF9ziUVtk6m3vGt4coV0aIA7/epVMcNY/vRheVmfd4vKcMq6hc8XV2
	L0qmjzGjgDHPYLQPiFOH7n/NQZ083g9djThSF2F0B+kIpT5XN9EN1/rAWKJKEv9NOcRpmuxV/tu
	XJMHC8KMaDZHm0rXaz17k7aS5nzmCkQD/WxPf25WRzVdU9lItSrAUAT/nh2dUZa0W5I7slpV+IE
	87DfpKk4ZxZP76ltwohNKU6Ls9zgDlYFU9NvfN8/f0nS0A2yxZ39n91Ds=
X-Received: by 2002:a17:902:e74c:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f03f118b18mr407197355ad.14.1796221009488;
        Wed, 02 Dec 2026 06:16:49 -0800 (PST)
X-Received: by 2002:a17:902:e74c:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f03f118b18mr407196945ad.14.1796221008961;
        Wed, 02 Dec 2026 06:16:48 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f14c8a7281sm54505545ad.61.2026.12.02.06.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:16:48 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v2 0/2] pinctrl: qcom: Add Seca TLMM support
Date: Wed,  2 Dec 2026 19:46:41 +0530
Message-ID: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX3OeJCB6IfLfq
 pqRU71Pg2SFZ8Is7BZggtjT3MAigHaT1TAAqxYBTMPOe8gJGgPvqFxYSIH1jHs21ThfdZDc2/Z0
 fDPyON/T0yZNKX+Qz+UO9ZFnRcAKBJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX5jv5pSpvfkOV
 l4/GMG/P19H/FJeVk2LGbJ9G/CvDaPQaY7OciKEcUQym6kH6I6IbIdWjEfqnTpw5Ps3mdRpo+B+
 bO1VQ+hzGDYHE1C3WwfEfSD41HFAg3hNKn6gsOhaqOx9LAu/york1qZcloAGKBNCpVDEKzi8QGL
 RAYC53eiPOCoTl5QJv/VwJRE7/q7wVgGm4DrAmqZ6N1kKjT0xgxO1Yv73mWiFfRloKa+K+UKylG
 rZD+vP6q92700FhNX4xceESjXdguWe9UC7TTnzv9HiwmowdMM7D2FeNyVvmLC4AgVoBpa+QF0r1
 2QWMv2YentVvkRFrVEGLpqGbW6B6V7FrxFUggaUncWzx5JROAmRG40aqjAQHYdS3fy6+fNId/8G
 Hheid1xr7tB04v2T6wWbz6aptZ8lRmEhb5IhKa6n1bkaqp+vObF1o4iEkcUsB5HuA4Or96xlok9
 A5Q0WQ55Jpvi8TrSG2g==
X-Proofpoint-GUID: jVLInmPkJG-D3AxxQzjQ2pr7qWIV8aDQ
X-Proofpoint-ORIG-GUID: jVLInmPkJG-D3AxxQzjQ2pr7qWIV8aDQ
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b102852 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020056

Seca is a Qualcomm automotive SoC. On its SecaAU variant, resources of
several peripherals (clocks, regulators, PHYs, resets) are managed by
firmware and exposed to Linux over SCMI. Those firmware-managed
controllers use qcom,secaau-* compatibles, while blocks managed by
Linux use qcom,seca-*.

Add the TLMM pin controller binding and driver for Seca.

The Seca SoC device tree will be posted separately, once the
bindings are in place.

Changes in v2:
- Introduce Seca in the cover letter (Mukesh)
- binding: drop the redundant "bindings" from the subject (Sashiko)
- driver: no changes; keep Konrad's Reviewed-by

v1: https://lore.kernel.org/r/cover.1795517583.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.

Yadu M G (2):
  dt-bindings: pinctrl: qcom: Add Seca TLMM
  pinctrl: qcom: Add Seca pinctrl driver

 .../bindings/pinctrl/qcom,seca-tlmm.yaml      |  135 ++
 drivers/pinctrl/qcom/Kconfig.msm              |   11 +
 drivers/pinctrl/qcom/Makefile                 |    1 +
 drivers/pinctrl/qcom/pinctrl-seca.c           | 1705 +++++++++++++++++
 4 files changed, 1852 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
 create mode 100644 drivers/pinctrl/qcom/pinctrl-seca.c


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

