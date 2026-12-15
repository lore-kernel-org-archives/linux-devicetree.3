Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329798;
	b=oF4EJZIwdSstQan8nY8GoM6NiixLoAJWARam/8MCs3PGEmcV0EWO5V2Mk8zF/PPOUARx
	 8U3Q+Txji/13LujojA3c2lXmJzZWwq3OuRap8888M5Qs8SwmDXbiHYULKGpktdgrbib51
	 bXD7Pj6Y8ON4awOvmYxKNPmzVzYKfc8zQ6qWTLMi7dqyAT4UNAcbJ12rsYult6Ae6I/7m
	 nMXELyWUTp7upD2QgkSQwZDTm/RsEtgPG2uDsSLRlchTiR3k8RRjN7Ae6lSDxq5mwr7nW
	 AnBEbaZpLSTPsfkGSFg11LgloxmUhENX4klC2mccl5Q7IdlD7NLXDtO5B5M9pC6lPQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329798;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W0xVwDOq/V9w5OPol4DJ64zUpGdYl85BTTC99v8lo2k=;
	b=ahgEyP80QywRC4FnQxnyjSwxL6z8OdvNj3j0roGcFqMjcVSRIg+6FjTpIfVEDwJ9Mb3D
	 oM0RAahicvSMKmIl7l+ZLw1fhCH3UCjfNWIjRF6X0ERzG0S3h1gyBhfX/aUEGK8LMaFGs
	 Sedtnj4Ycoz+XnQ+dzYybeoZeYpxOso7ESk0LkIzYerctZgHD8Ge7WfFxDQ60fwBMV1Nd
	 I6r5qmBZcFvEvhoBewKlXqH77MIExZyAjhbwmWUbIEViPwh9PlWTm9ybFRQpLqFUCxwnK
	 pHpsj5fJPObFcsBawYMiPcuQkAgM1azvs2Wcufsm4wd8jNTC90gHAuheIugacDJMKLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GceZfOAY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jIvw9Z92;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5795606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5795606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GceZfOAY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jIvw9Z92
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9LAL0726361
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=W0xVwDOq/V9w5OPol4DJ64
	zUpGdYl85BTTC99v8lo2k=; b=GceZfOAYcqOyXV8uEDwk6wLA5M/bqCaKkA7N7J
	cJccfYP8JT4ENGbpDZCfANZ5IjXa++B7HzEl/sMPhqrjLB2qiyuvBp+vfede5Mo8
	Ob3KY9tsZkhyB08cRkaEt0in5/RwZeCHCXukNV2aQsJkMC2SgAV7Duqox+zKof2f
	AFeMQ1epr9XD0wZ0NdS8R6PkTd4BZvLjrQew3pLNzS+fTr6whVAmaHIyLKS8OjMh
	Vmi6l5TKa6/HglOw9xD/J16PAof4ujDvw1iVU3OOUtrfNMSKh3ZyTMbDdLXoY+JO
	VoUKLXGluH+qC3Nr8judMgYd6V9XCBhtX63MVBaintwwKj3A==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuht58s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:16:36 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87860so737722c88.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329795; x=1797934595; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W0xVwDOq/V9w5OPol4DJ64zUpGdYl85BTTC99v8lo2k=;
        b=jIvw9Z92sw/W5/oPHdnZeY88sNOE6RJMNd0+lsXCnnZ8S+5Q2EMM9ugxSl05BQzPlv
         mW3WwoVGL/gCK9peh3BWyHvAE05RGvolxz7Cv3ncIpzRJ2ib3aEgfmF2lRafaYGtjeDe
         HxX3INoMD3+5cGYHCNdoMMj08CIc7K7W/hIjkzowFXuB4Vs163aUN2mV0l53x0AejxTO
         Eigiq6jFetY9oWH3Q4vop58bFdskh2hBt/fimzNMzLyH3sTLKbxLmT5HFp3PqWBiakII
         VO33hpfXBgOGYT7dcTT5fdHkSq7xdK+Hf6Hdr6BFciMXzmnBkElyzme2ryypt6rtPIaD
         i6vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329795; x=1797934595;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W0xVwDOq/V9w5OPol4DJ64zUpGdYl85BTTC99v8lo2k=;
        b=YM+kq3SNVgcg4/XNshPB2+3uSwNAQfWGSfMgRL5BDxj0rzjZ6PnJQ/v6D/lvJ1KVlA
         lj5fdDUxDY18xNivR2YegyzyVjA1Zc6rh8L6P0GXJTV1ZCR7ZyJSjizb5jpEcewom/T6
         k2exjLo4tkv8JsNo/VYqTYect0vIXgrL4NL2jFOftfSNqIKb4jLvRdx+pCEIQKckf9tk
         pWfXhY4cnmRZqtn5Q3xuZy1jGh3QLqjuy+NDGvRpE7yqsNqHhEPsbTVGFbp/pYQmnaVr
         mYifHf/2W6SJ5ujsGK0j8gKfvO6CgM/yYPwQOPhfNQBycxZrwO8G6oHbBHiZ8btpoEMM
         q7qQ==
X-Forwarded-Encrypted: i=1; AL+hErFU1XkuMgeHcDxqr0GiQqj2LZ9sl6MmSPKLa5SNQ300iCFGgp00W3NF62yfBX9vl61vWaMm+y0n3BCo@vger.kernel.org
X-Gm-Message-State: APuU4Z+bElVISorJLjXjZShs03YkoKPjHrsTlHKhCwLw1TFE/yz1adLg
	PnlQYE9LN4ByAPt9DK/6oquHEBS1kByEnaQ14Kl/tsUHSqGX+qMtHXQI6f4jDiVI1x6rDTSGsS3
	YBgVoAK8xmYYo8FUkQZj9HqDx429ugr/H4qhfd1Ik3FS/ODJGJasmSeY/SSCjo+z3
X-Gm-Gg: AZFdTZeDT2m2bitikPGuMUUMQZbexg83pF57GTbGvUlxpKWgkrmUwhjjZR+jIcgXDBE
	90+QyagX1Iuyg18y7sab1FZdG3nAg7Zz8Dnyzhlz9D6lXvTzEPQfdWCqGDjD+PyTUu+4M1VzfHQ
	SoiWdb6CMQSryEhGfwO6pcdpeLVXWygsq1LZhC4AwatjARpsC2TSAKNw7zmvQrc302yC8YoYzA3
	+oelkBRv9S7oOukYYN1b8748tXtiZLbAS0X1nl33Mjvyhr8FrwtBeE15P3Ww7DPHRzQXbYgJ+RJ
	BtSAx03ZJf54pjMkjzt94BOCdkGnqSCezlYZvL/p4iRxBiYxrEiKWPvCRZz3UnMQ/NFhuZlxZme
	wsd4ULGzHJ7Kgb05PmUFLvpAiHem2hwGGWajVV6fk7emFFyy7WHSVRjjehXi1pd/sy9E5S0Te0/
	9o1sOoMlKjJFe608f2
X-Received: by 2002:a05:701b:2312:b0:1b5:b04:139 with SMTP id a92af1059eb24-1b78384b178mr1388697c88.0.1797329795441;
        Tue, 15 Dec 2026 02:16:35 -0800 (PST)
X-Received: by 2002:a05:701b:2312:b0:1b5:b04:139 with SMTP id a92af1059eb24-1b78384b178mr1388672c88.0.1797329794822;
        Tue, 15 Dec 2026 02:16:34 -0800 (PST)
Received: from hu-luoj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3168854c88.2.2026.12.15.02.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:16:34 -0800 (PST)
From: Luo Jie <jie.luo@oss.qualcomm.com>
Subject: [PATCH net-next v2 0/2] net: mdio: Add AHB MDIO support for
 IPQ5210 SoC
Date: Tue, 15 Dec 2026 02:15:07 -0800
Message-Id: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACsTIWsC/4VOSw6CMBS8inlrS3jlU3HlPQwhBZ5SIy20hWAId
 7fgAdxMMpnvCo6sIgfX0wqWZuWU0YHw8wmaTuonMdUGDjzmOXJENjamr9QwZhzjSnZ11bfKsKQ
 VhaBMUJJyCNnB0kMtR+8dNHmmafFQ/hQ31S9q/F67ezvlvLGf48KMR+LP2owsZiKlHOsCL5L4z
 TgXjZN8B3sfBYBy27Yv2cngnd0AAAA=
X-Change-ID: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342
To: Luo Jie <jie.luo@oss.qualcomm.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        lei.wei@oss.qualcomm.com, quic_kkumarcs@quicinc.com,
        quic_linchen@quicinc.com
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329793; l=1996;
 i=jie.luo@oss.qualcomm.com; s=20251128; h=from:subject:message-id;
 bh=puq0++jDNsAn65Si4W6rwtyPHxh6rlw7gXc+S54fk3k=;
 b=PuY9339rzWTjKkGVV5Hoo/ciJNs7LSxF98RBS2knaBWxouOi3yXqWmjcPZbGL7tsf6i5ehWwh
 xPJEaFXPiBjBATOvnSSzabDhHUI+QmZdmQ66tfVLfFVmoy+cJBP0ri8
X-Developer-Key: i=jie.luo@oss.qualcomm.com; a=ed25519;
 pk=gSsYMDakxtd6UDFYDdA9y9yjIs5Etp5GK/3DoXWPyS0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXy6WOOczRWtDE
 h9M0HBfwFtj97dVrRjUQlahMkfr22lAAqoNgs+iI8BYSinuHlKiKeEDzTC+SaG0L1oevVuZXjVZ
 x3tBrCmFvp1Fk56m2pLjV2caBDC89pbLTloiKpIvU5LC7CRaqNMeBpz3azCKMJdjtlhiHxyL8Mw
 k8AGoas0/vnz0anAvcZJyg2czzMzIWWjMMi52NN2EGZC4H4DBGJ3ZoHqr5pc4d59SUjezO7qeNp
 67noZ3YYZeuL+n6XXaosKHa6+A7V3/vbZlHgPen/VJ5N+PYmi4/TLSoDagD6AQc8zszW2fdzgn3
 43fwMLYGsD25vCl7wmnGoqgGoeDENFgp+gLrAvt7a8f/jLgsKvGw96UirXWbUK3+gK31q84lD+i
 sdjNd3WrpMqqH457UVnzyLhM3EP9kfpSEUXdRdhoWo/AWG6n9eUA/CC+5VOzvmyC4sucAsGPRYU
 DvtyA0PioUCjuD7eB8A==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b211384 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=tjBcdYvHYE-aS3iDw9QA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: jFaZB68PMXchnJrkyRbnnO1Q0ypail1x
X-Proofpoint-GUID: jFaZB68PMXchnJrkyRbnnO1Q0ypail1x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXxAj9r8kZ5jlj
 uE4OG7BtfW2FtCL0elFeO5+qTIafMazZwpu/SJMSQJDQX6yABhVvbfEIkkBI7CtPZ9B/Z7hzU1V
 yp4yLUiVbOHMI0pX18KwWQJPtYGob0s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040

The IPQ5210 SoC integrates an Ethernet PHY whose registers are not
reached over a real MDC/MDIO bus; they are mapped into a 2MB AHB
register window. Each 16-bit register occupies one 32-bit word, and
bits [20:18] of the window offset select the MMD (MMD1, MMD3, MMD7,
MMD31 and two debug ports) while bits [17:2] carry the register
address.

This series adds a small MDIO bus driver that translates Clause 45
MMD/register accesses into offsets within that window, so the PHY can
be described as a normal child of a standard MDIO bus. The PHY address
is not part of the window, so the bus serves a single Clause 45 PHY at
address 0.

The controller takes the AHB clock and AHB reset for register access,
plus the system clock and system reset, which must be enabled and
deasserted before the window can be accessed.

The patch series is organised as follows:

1/2  dt-bindings for the IPQ5210 AHB MDIO controller
2/2  AHB MDIO bus driver for IPQ5210

Changes in v2:
- Validate the register window size (2MB) at probe and drop the
  per-access bound check.
- Check that the PHY node is at address 0, as the binding requires,
  and drop phy_addr and size from the private data.
- Link to v1: https://patch.msgid.link/20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com

---
Luo Jie (2):
      dt-bindings: net: add Qualcomm IPQ5210 AHB MDIO controller
      net: mdio: Add AHB MDIO driver for IPQ5210 SoC

 .../bindings/net/qcom,ipq5210-mdio-ahb.yaml        | 102 +++++++++
 MAINTAINERS                                        |   7 +
 drivers/net/mdio/Kconfig                           |  10 +
 drivers/net/mdio/Makefile                          |   1 +
 drivers/net/mdio/mdio-ipq5210-ahb.c                | 231 +++++++++++++++++++++
 5 files changed, 351 insertions(+)
---
base-commit: 078098e3d3c79b629bcc59bec0ee7f3f260b4d93
change-id: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342

Best regards,
--  
Luo Jie <jie.luo@oss.qualcomm.com>

