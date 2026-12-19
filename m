Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653808;
	b=oxELrEHcpJjEq5HEfSZHbKzdjLz+kuPpmGJtXTeNridV7IyqGd2r2HDXHAZ7wYsSMDys
	 jxMhVCzIyL3nfuoMnUdWpp2lRg9/4WDXfV6yITud6E/KsNbO0+gdtS1IauV9QG4ve4352
	 L46PJ2a5Fg1pzb/cUGLhdpkDCy3XggzfcS4XNNRij/UgquS8SzDJ107X2B4l89PUyBiqC
	 Bsu8WGyxxB5MlOTASdvow6tXqOf7OdXrcwWvhNAT5x/K2FgL2RK107utdMTx1FR3V9k8X
	 3q8gShzzadH/jwXJsFCfikmpU9IPElQxy2PxE27nW4pgm7OvIvI8TGtr0lEBShWfrjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bTVH9+VxbJRgbXw1UWMQ4d6jXRFq+ciTxcvZdrCAzfk=;
	b=MQwijhqJI5jcR9/9TbJ98SGsCwuhgMEEah3PikdccgfFZA3WIVR2LloE2JuAp7zYd9dm
	 +87gdsgmhzl4soP1x9Jnd72BWZR/PK1MBLyfn4gbNMjDRt1wKZX6TpTTDfFlluGzMBAu3
	 RsVr/HJxmu6G2hpGa0yUO5zDvd7bJK3HKBUH25nnWAT93Cg4yy/D2xpszxlNMW3cquTBD
	 sAH5PMSpbES+FPxZKBKqIijL5a5K270PYUNT2LQCbG9i5u8mjTQ3g1pNm7haYbzzWzUvN
	 +tPU+TmeeIPcwztX/owfstAczGgJYZG0JLtJ80BvqLCJozyt84ewr2VOtBec6CSxMTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PsOcLYEr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKx76Bqx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C89A606A333
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C89A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PsOcLYEr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKx76Bqx
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2pljo1076748
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:16:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bTVH9+VxbJRgbXw1UWMQ4d
	6jXRFq+ciTxcvZdrCAzfk=; b=PsOcLYErttaci82yWg66pYWj3NPxNKDC49UiLH
	LU3YyAw6+wxh6mApDCiwQs1iWV22AqXZXx5MIxf7vNXPdu5smth4dcwIeqPU1oEZ
	geFf+tRCAZz/Rb6dn9OLe2OFp6fzUeX1XJmczooY7DFZu160cMEsLgv6iqB4Pc1g
	OwRrZc+AuZkYDEuP6gJcZu40aNb75fmB+qUd8kbG15cUKPk9MwAxx40OQh8shkKO
	dNOYAjYGkYMJTzIn7/J/7wIACbuDm/DrqD16yPKsK5rOMjlqGriQQSNQw/LbJAH9
	5zmi84datS0JU3A4u5s98kiQoKuLrsyzgCNL4cGkLLDnvEng==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgyg5mg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:16:47 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a7d1cfb4eso912089eec.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653806; x=1798258606; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bTVH9+VxbJRgbXw1UWMQ4d6jXRFq+ciTxcvZdrCAzfk=;
        b=RKx76BqxM3nRJ9rWBKZl8cCR2XDTkELeoTC8OVS/J49G9agCzfnQvZ1fYJPgIyzCqn
         P+S9AE+emP4VcypsPXWs6qZzfBD2EsaAm+3cBt93pmNWH+GykMr6bh8cWjM9wWRLRSwT
         +sNjU39W40J1wa/QXr7utUi9i4/xNLcZQaqhJVHwEek0x61KGz3Lc/cwG7//6afTeUNA
         wM11ttavVyQSw0ZEFzJ/qbSM3H0s8tFW1344cxn8/QcTgugVBw9+Ij9hlbjk3pASrrfD
         5mvHh+2ttg/73wDe1wnlkLRIveLsq3ucnH5c0DDhTwsUZkxnJArIJSWiCJzoXtdudefg
         g6vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653806; x=1798258606;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bTVH9+VxbJRgbXw1UWMQ4d6jXRFq+ciTxcvZdrCAzfk=;
        b=LQTX9O5pDlxfBEzu4P7mC6QFkFcF5W/I+chprg9fqLzfh9//CGByZYWyDvPjORwG0K
         L4cMZKLBuHBppWQIdJuWdJJCf2g0w7DwNQRLkgbYwrzBEQuI7oAMRQyxLtKb1uIAqDqK
         t1UNPVkztJTSUZbdYt6LlvcFDgtxXDgurEAJ3CNHFsW6RnSuHMrHHechxrFLq0m5ifI8
         9b01ytzDhCUagzxq1JkM0TLt0/TPV5D0G0lLs7MITCR90pF70f/imc3MrdHuwjDqPPjG
         Qzj+uhvR5jh4XacwbRn6Ze4ZqwiX7O4XXRPoQLNnhvMMAZrdTFFzWH2VjjYsBM2FTb3H
         I2ig==
X-Forwarded-Encrypted: i=1; AL+hErGMM4w9pO60OJf60+r0YzibaUmtfuAr3SDueo10vUirs1dY9AEEHs3f5f6a7YhnSJTv+S8jvcHgULuM@vger.kernel.org
X-Gm-Message-State: AB4q+uGPyOKWNno0D16bAWx1KCTDBXTh2Xyie4Yi8o55LZLkx7w+O7yJ
	Ku3nTrk+xbtuSSl7l0lPv5C36brK3AVJV22FTjoVgtCsm9utRwr3x+3YnAbpEBW3fCiyQAX5O16
	wWsm8xiuQ1Ww5cuWvJXf10fJlU9SZ/F4wDwcyKGIYZa8CX75AFy0fZWOWACDK50q5
X-Gm-Gg: AZFdTZekSRQ5yVUy4WSk9hyCBMx47jBaHPaktCCiP6O1R+JtJY+oOEHxChuyDjguG1r
	dc+WQkbdD+MsKIzQ4V3Ya7aGbkNl5nwHkDI8Wg3pwydrxN6EXNZWvoD1IYcPD67f6KKSEktreRK
	223COKsCfHjnLHhUcnU5B7khAnDmD5eJZ0GO5d8L7SiSsioytxpNXVwT5K6bz3YvCkeRxdrbvis
	/4KMEMHh9TlEo/Cn8WjCFl93sqo+0+GT61Y4Vo/F6F56Jiy0f+VzrqQjcY6PPH1n6R3+UTX8dVC
	kZlr3cVJkuRMD1ZUWIB0FkYLYgWo+3unYhVdp9OhnJyREgFcKh54vfuRjwX0cJnVo4koouO1c7n
	7iL28ubT2GUnpa+PsrkJggCA3j8lFG7zsgPETns/8U/TRA63Y2CfDg6ow55qvEgyGvWU43bDM8S
	9n1S28EBgcZSKZ5P+E+VApV58gFefMnoKnDV9XYj/ik2ezRwxM7Qxd2p80W64bFNVdObdVDJ68y
	KSjlYcKN1Qz4A3V0w==
X-Received: by 2002:a05:7301:10c5:b0:389:f4b7:eb47 with SMTP id 5a478bee46e88-38a9229ffe5mr2578986eec.16.1797653805842;
        Fri, 18 Dec 2026 20:16:45 -0800 (PST)
X-Received: by 2002:a05:7301:10c5:b0:389:f4b7:eb47 with SMTP id 5a478bee46e88-38a9229ffe5mr2578912eec.16.1797653805181;
        Fri, 18 Dec 2026 20:16:45 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:16:44 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Subject: [PATCH v3 0/3] Enable icc-clk support for Qualcomm ipq5210
Date: Sat, 19 Dec 2026 09:46:32 +0530
Message-Id: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACAFJmsC/22PQQ6CMBBFr0K6tqZTaQVW3sO4oGXQSZRCiw2Ge
 HdLTVy5meRP5r38WVlATxhYU6zMY6RAbkjhsCuYvbXDFTl1KTMppAYBB07W8lJB3ZtKa111LF2
 OHntasuV8SflGYXb+laURtm3mhYIy8zROSoLgEbjgRomj6HqDpRYnF8J+erZ36x6PfRps00X5U
 /wqRJlQqLWRUKNUFv6g7281j9Mz/TV/+zHTBuTbEc1NMeAy8yyWUCXi/QFJOwVpEQEAAA==
X-Change-ID: 20261013-icc-4519fb86668d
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX5nXX4BY2B6Qi
 RoIHXf5YYE7aSsE4ynrcz/qyHamtO4Eouiegvi47m0fsYyANEyfoOrHvBozUtS6623AC4EVHXCZ
 9d3oAlcaJ3YTyoT2j3oZwleLl+E1Efk=
X-Proofpoint-GUID: jc76cRVdpgPFXQSCLMCV6Y3mGzIQ80vh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX/uG7xpG6nELx
 uBDkFdA9UBpHBusXixjGfDNSzAZHRBMIKLcdFetmT8CxxlVUJ0xaH3rI9mquhBEZ+IL8SSFSHLz
 bc2kUWiA+8Ub8463Tf4WIk8y65E0ScPYupRqm/92aDiSc6ueofL+Fv5xRHe973hrM/4NHr4SiKh
 dRru1sgRf278Zc/PpjjyR3r5FUIzMSd2bGI+MQCrk3bx6Zy/6VroNT2E4SN2dOwo8gtAy9Vvy2j
 1Rcx/tRjxjajK2X357mgRYMJU+8FXB7J49E7v7W5K4uVtJ+weGGRcvmS/WzNBqJI3fXTgDN4K9U
 MKFuKThW4X3H5/L9ddLS75SAD1hZLBS72xTPBKotnp3ytvYYWtuW5WRQS/ko/NR/zi3as2S7OUg
 rQ8DHr8cTtkcHNbd3bVt1grfvXK2S9P34WcI9QBG6WZHFjV4CO2IxagbiJfB7vQZSmESFU8bLIk
 lOlvLrQlvjXemk43Whw==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b26052f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wl81dVeC2YmWyYG1D1AA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: jc76cRVdpgPFXQSCLMCV6Y3mGzIQ80vh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190016

Add relevant master/slave ids and update the gcc-ipq5210 driver to enable
icc-clk support.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
Changes in v3:
- No code changes
- Rebased to top of tree to resolve conflict with 04ec4c08f276b (dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC)
- Link to v2: https://lore.kernel.org/r/20261013-icc-v2-0-196b219e25c1@oss.qualcomm.com

Changes in v2:
- No code changes
- Rebased to top of tree
- Pick Reviewed-by & Acked-by
- Link to v1: https://lore.kernel.org/r/20260514-icc-ipq5210-v1-0-b5070dfbe460@oss.qualcomm.com

---
Varadarajan Narayanan (3):
      dt-bindings: interconnect: Add Qualcomm ipq5210 support
      clk: qcom: ipq5210: Use icc-clk for enabling NoC related clocks
      arm64: dts: qcom: ipq5210: Enable interconnect capability to clock controller

 arch/arm64/boot/dts/qcom/ipq5210.dtsi           |  1 +
 drivers/clk/qcom/gcc-ipq5210.c                  | 16 ++++++++++++++++
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 3 files changed, 28 insertions(+)
---
base-commit: a4dd24199129da616e98d6840b96b652bd7c2e9d
change-id: 20261013-icc-4519fb86668d

Best regards,
-- 
Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

