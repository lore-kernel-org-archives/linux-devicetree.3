Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587771;
	b=GN1MnmdHbd49A/fx6orqo9PCehbFOsGsW/uVRSW0o4nVnBeAqzVKu/jJ+QnMY2byr5u3
	 AWrJr0oGCEedmv4+T3EFzJTEeI3yv2SzZZxXrxpt/hq2iXnwB3w3FiiqLxj81Bx7fO+W9
	 RekEvw6mmd6DSFHnOdh4G6hfmouIIzKc/UBINSqccySKq19tclIkAQXcIbI2BqrZudzIF
	 sOxBIpWxb7VMbA1ijFSP2z7blhhMIuUt8a71tuQCIL0wrLV09+NbBSs33UHnrlg48FZ20
	 7H+18+P81k/MFeJCUw9bkJJHvzBWX9DoRd7yqfwFK07amwtPLKkfw3qU6VERvZ9CS1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587771;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jLEpwpVOdc8ewWiTpz0DcwIqPYszBnPecrVw9X6Yd14=;
	b=DE8bJpIPCEzVk7HjeFP6Mgzx8m4Fw684pEBmiXPFTFV5dZb5iy+KQu9Hu2uuynqPQhcP
	 bhWGSY6Fi10pW8Wo8Z2IRdW1UhtxwKsLllBWacbT48jZouZ61NVyQpg7oiB5msPOG94Ef
	 MhKp9H4WtBsxoBv7g9bCXl+BqnSQrHONrHb+TCgnQ0BxY4lwl3Xxq394ruDbFWisxgrV0
	 C4uxL+zl7UxlP1ByVCHBOzdRPCWMzRkumLburdAL/SZB6rKbitMc60EpmvlXeZZJwopmj
	 zcgiQuZQx3+WzkinNLSlKgG3NyhCLbwhLRHbZLZX6M7YA0a1+mv3NXkq+txKERqgMSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fAOg0hYx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g+XlMFz+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22441606A33D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22441606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fAOg0hYx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g+XlMFz+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Qegb3767978
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:56:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jLEpwpVOdc8ewWiTpz0Dcw
	IqPYszBnPecrVw9X6Yd14=; b=fAOg0hYxFwySvEToQsLQxHzm00TnCSMESOqp1c
	jpvsNl0ZhwbJPudWnGcEUIEJqtN8Ic1fXmk95BnlKqqtFSpRLUPFr+NBnLla+l2S
	GSJ6XDuH1MdC6ytFfxLO6Prc4EeP5xKKYTAZ57YhXq02bgknonQEPgzu5X3xBhaL
	I0Q5DiMiwR8wGoI5/u3t1lFi7i5YTShuMxdy0TxCkRvTwLjHHX+j+gQQ+kiq2ACS
	YyngWxlMr7HHiBEDK+YnByDX2U6bAc4dSEqrd4RnP/siZnVedNiLFIh3onOA0z/2
	CgY26xHagv/xpuWJfgBOaEsXwviKcFO8jUqKBawcuOTP8QHw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v5fm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:56:09 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f53522770cso14976485ad.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587768; x=1798192568; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jLEpwpVOdc8ewWiTpz0DcwIqPYszBnPecrVw9X6Yd14=;
        b=g+XlMFz+TNPtYox7ef4z2bwphRegqDvtQuQLpCmhWz4Mp/Fg7E0izHpdXeN7JxXWap
         6zJBz7RzItjY982amoLlYorPqS8if5t49pxbj26DqXkBJXL94aQVWZTngRAMdXk/gVlz
         P7yzz1dC5XVmkUL6xdPn0uv0MyktVztgexW3i9R6KO4LY5t20+omLg7gOG1w3+zt+6ko
         87JJ/70B1WSL++g7IArSFzZHwR1+e7EfX4ExQkiB/58DXVXlV8YjiOR8oEgcrc4jN0iJ
         Isn9c7DHYFpI88M9ijGaI1fVkXGdnuNNSqW8xLPwM0vHfz4fbj80Tydsi1GljtaGdjOp
         aoyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587768; x=1798192568;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jLEpwpVOdc8ewWiTpz0DcwIqPYszBnPecrVw9X6Yd14=;
        b=OC/98LWKGIfMlXbcx0FIbAxS5Q5kCVIOTs6IQcpkz9swAnmws3qLFPWTVz0vR6gPIx
         T2FkKID8MoifmwE59cPtzUgt9v0ARYmsYQBiZyGkRtpjPN5nM8ToA2l8aiggGwXfndsh
         jVS1u0fojfXvToMRAVvXxPDdTyypYmHTolJtymjuZ8zmrTJpYKSgdLKd5SxxqktawRgH
         S2kGfCVQzPuKgjN0Rgif1k2zYhzJlYhlat3xBmDtD+5tE8/kFGFhyF6tVTiwgBa67gKB
         xHng8FCH3Gq/K0Gqk/CjoKHv5ifIHFVN5VxjDrU+zb97EZIKqcFiwGu7Ja1Ohs75mwL9
         o6Vg==
X-Forwarded-Encrypted: i=1; AL+hErEDUb2WyiWaFfh/FZ8hNUWmWuUtGtoDbrEvznCKb0PDJ+vfGR+KB7v5p3ELFZLFy1sKnrTja6zDeiBX@vger.kernel.org
X-Gm-Message-State: AB4q+uGxaIbFIVjqoZBRtNf1ydSyGpLJ9d1hpWCUN8gFAC/OpWqLnTqR
	FZp9coGD2M0Wt2+J6DzxE1hYcs/CBqrnIFAkcl9z8iGqE03oyGpHpaWl7PSBHGAkvgsQ7R4EKjo
	U4Q21bw64BZ3lddWmQm7B/lSBLXn3V+bTW0+6vQkFhmhQgRhXOOoUz9fegrq5csWT
X-Gm-Gg: AZFdTZcbVhf7WQaU1ZY45+nDVsXaRTyRaaQawPfRfZuTd+irKBc0hli1eFCS2jJbt5Y
	KokPlV2QtPZD6Xl2T73nMgoHdcPSy7vYOevduBvE8ptgQG39VO5nw1tB3VRk8oifA+RhwFcTCRr
	FXclCenyweFhzHPZ9pHPuynabBFu+M0Gptenpin4IDu84l9CnGAMdtZF0wLl7KrkqZaEpITC4mj
	l/wRaESobtConZGkW07BTpEzKIgtmNjDytnCvoigUeS4QlFZke903C44AgEdQKs3bTGGrlbR0l0
	/52f8dhOX1Ms4u3iuL5WFMP6P+CHs+RS4irAiIY0Z6I5kMBkc65QqRGOo84fdgnbvzkMxpQJ6vK
	UvqRI3j3ysS6cVS0Piq9M4hj+gBuLoDrbIWGNl90ObiXLbRhAXmVifnDXHrBl+0gR/W4J+/oofW
	l8u89gdlDSuok/
X-Received: by 2002:a17:902:ef01:b0:2f3:fd4a:720f with SMTP id d9443c01a7336-2f5492c5856mr44716185ad.59.1797587768234;
        Fri, 18 Dec 2026 01:56:08 -0800 (PST)
X-Received: by 2002:a17:902:ef01:b0:2f3:fd4a:720f with SMTP id d9443c01a7336-2f5492c5856mr44715865ad.59.1797587767624;
        Fri, 18 Dec 2026 01:56:07 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:07 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH net-next v6 00/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
Date: Fri, 18 Dec 2026 15:25:43 +0530
Message-Id: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAB8DJWsC/3XP0U7DMAwF0F+Z8kwmx03SZE/8B0Io7W5pBGshK
 dXQ1H8nVAiQur1YurJ9LF9ERorI4rC7iIQ55jgOJdi7nWj7MDxDxmPJgokteapk7uNLCk+YeqQ
 BkwyoG8DAkYYoW28JXTyv4oP4HhhwnsRj6fQxT2P6XE/Nau3/qHqjzkqSDIZqa7y3VJn7Mef9+
 0d4bcfTaV/KSs78n3FbhgvTNKgq549kDd9g9C+jlKq3jC5Mq5Unhum4CzcY88ewuvKUKQwCMSt
 yPji6wizL8gUM4/xIlAEAAA==
X-Change-ID: 20260903-shikra_ethernet-ae7bee5e804e
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=8324;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=aC84zCn+qF5HaLPTYXdAV7x0q7B9hfyYcsNIiDKwryA=;
 b=iyzqJleEqbRsIFc8NAiegjh18czZgtZCq0FHtC7yFNSVxTBQjbZi1Pvt7P17zv05UdW0/rz7R
 DY8x3TKY8BcA3QY4VYDo1PWh72uHzcGtCFvTosyk/qpHTgr4ox1RhBS
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: MX-MdgZleEl63GIKpbnNptOtUnXMID1_
X-Proofpoint-GUID: MX-MdgZleEl63GIKpbnNptOtUnXMID1_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXzqchoINCnhvk
 Lc/MzkzaR6tj3xJq94Ov+JfkjN3SHfAzoSV4IznMZeUt+ukSiF/e1vaoGl7NMTcq6bTNpOxZeaA
 zNtRNOE3IYUXXWoEZLAAPjtb+lkkd5HS6oR5UmDhunjwG1T5hRSsuenYKcZ4HdK4kJM3UZ9aqiY
 llzcK1NERgt8TPSN9SVxoEztZU9hQ8mcO64YmvWcFmtgTy3asp4nxa0lqZj9qE/3moWzjh4SDJo
 4OU0Nzawlvot9ivGxxzCPlcSmMSfYY14ZTF6QF/nz9EF0kMCHR51i+2LIIaSS8uTtlTw7SYpN9i
 PWAPJobv39cp3gKxZYTlCHlu6Gct3U0VHxt7/+hQUEo8FwVzv28NBJDat7IdzG1Du0boYDweBq2
 IOg2steAQoJo+x04NjXQyOGyIv/LsbcSInGyyiNgWXtpTWbY4DZCY9pEbk5O0bd5TW8H9fU6FJ7
 8VK52enVGRsWYuDFSRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX6sskl5ss7iIk
 wsTydv999ImQiRs038OqGlWDFiQKh+AHnSmCS22m3zySY4sLfX61Zu2ziBPt23rLwV+QwxnOAAH
 DKkhwIuR7HNwBt6TuJ8l5Lqnd2vw+NI=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b250339 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=ee_2aqc6AAAA:8 a=EUspDBNiAAAA:8 a=TKBBSSEnUQWDLVrB2TcA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

This series incorporates feedback from the RFC and adds the dt-bindings
and driver changes required to enable Gigabit Ethernet support on the
Qualcomm Shikra SoC. DTS changes will be sent out separately.

The series has grown from the RFC and can be broadly divided into three
areas: PHY power supply management, proper support for RGMII ID mode in
the Qualcomm ETHQOS driver, and Shikra specific clock dependencies
required for NOC access.

1. Shikra EVK boards use a GPIO-gated regulator for the DP83867 PHY
power supply. Patches 1 and 2 add supply management to the DP83867
driver so the PHY driver holds the regulator vote at probe. These
changes are largely inspired by similar work done for the QCA8081 PHY:
https://lore.kernel.org/netdev/20261015143849.483339-1-elder@riscstar.com/

2. The generic RGMII fixes from the RFC remain. As suggested, the new
flow to use phy managed delays is protected by a platform specific
boolean to ensure that it affects only tested hardware. Legacy boards
will remain unaffected. Some other optimizations are carried forward
(initial link clock to SPEED_10, common structure for custom
dwmac4_addrs).

3. NOC clock voting (patch 8) now uses dev_pm_opp_set_opp() so the
required VDD_CX performance state can be propagated through the clock
controller. The Shikra binding (patch 3) is updated accordingly: an
if/else block constrains Shikra to exactly six clocks and requires
operating-points-v2 and power-domains.

Testing:
The following boards were tested with the PHY-managed RGMII ID
sequence in earlier revisions:
  - Shikra CQ/IQ variants (with the TI DP83867 PHY)
  - QCS615 Ride (with the Micrel KSZ9031 PHY)
  - Talos EVK (again with the Micrel KSZ9031 PHY)
  - Talos Lyra EVK (TI DP83867 PHY, this board also has a GPIO-gated
    regulator for the PHY power supply)

Changes in v6:
- Select the no-MAC-delay DLL-bypass sequence and link-clock rates
  solely from phy_managed_delays, leaving the RGMII interface mode for
  the PHY to interpret: Andrew.
- Remove the obsolete warning for PHY-managed non-RGMII-ID modes and
  rename the bypass helper functions.
- Link to v5: https://lore.kernel.org/netdev/20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com/

Changes in v5:
 - Collect Rob and Lorenzo's Reviewed-by tags.
 - In the dp83867 driver change, clarify PHY discovery and
   supply-enable delay in the commit message -- Sashiko.
 - Simplify the Shikra clock-name constraints and retain the four-clock
   limits for existing compatibles -- Rob.
 - Clarify Shikra's RGMII-only hardware support and explain that the
   EMAC RCG clocks gate DMA NOC access outside interconnect-provider
   control -- Rob, Sashiko.
 - Guard the reduced 100M/10M clock rates with phy_managed_delays to
   preserve the existing clock requests on legacy platforms -- Sashiko.
 - Add a probe warning for other RGMII modes on flagged platforms and
   clarify the bypassed delay fields -- Sashiko.
 - Pass the requested frequency into qcom_ethqos_set_opp() -- Lorenzo.
 - Describe the OPP sequence in detail and clarify the implemented
   RGMII_ID support and QCS615 POR omission -- Sashiko.
 - Link to v4: https://lore.kernel.org/netdev/20261117-shikra_ethernet-v4-0-c41902e5f2fa@oss.qualcomm.com/

Changes in v4:
 - Re-added the bindings patch for DP83867 PHY regulators which was
   accidentally dropped in v3.
 - Skip dp83867_power_on() if CONFIG_REGULATOR is disabled to avoid
   unintentional delay due to its code stub: Sashiko.
 - Moved operating-points description to the top-level of ethqos
   bindings: Krzysztof.
 - Added power-domains as a required property for Shikra due to its OPP
   dependency: Sashiko.
 - Protect the phy-managed delay sequence with a platform specific
   boolean to avoid impact on legacy hardware: Andrew.
 - Dropped "net: stmmac: qcom-ethqos: warn about legacy RGMII PHY modes"
   since only Shikra and QCS615 are going to use the RGMII-ID mode.
 - Added additional details to some commit messages to clarify Sashiko
   queries.
 - Since QCS615/Talos was also tested, a new patch adds its platform
   descriptor with phy_managed_delays set to true.
 - Link to v3: https://lore.kernel.org/netdev/20261017-shikra_ethernet-v3-0-26a8beb44b8f@oss.qualcomm.com/

Changes in v3:
 - Remove #ifdef CONFIG_OF from the dp83867_power_on() function. This is
   a result of the recent discussion regarding similar handling in the
   qca808x driver:
   https://lore.kernel.org/netdev/atCSWZQAyqvz62_K@aspen.lan/
 - Clean up the -ENODEV handling in dp83867_power_on() and use a boolean
   to identify if supplies are provided -- Lorenzo.
 - Patch 7's commit message now says set_clk_tx_rate instead of
   fix_mac_speed -- Sashiko.
 - Add a new patch to abstract away the common dwma4_addrs for different
   versions of ethqos rather than duplicating them -- Lorenzo.
 - Use OPP table to set both the required clock rates and power state,
   update ethqos bindings accordingly to specify how the clock rates are
   described in DTS -- Konrad, Lorenzo.
 - Link to v2: https://lore.kernel.org/r/20260908-shikra_ethernet-v2-0-bbe3389d0652@oss.qualcomm.com

Changes in v2:
  - Collected Maxime's Reviewed-by tags.
  - Updated Patch 9's commit message to explain the double enable vote
    on the "stmmaceth" clock. Open to discussion on how best to handle
    this.
  - Wrapped regulator vote for dp83867 inside an #ifdef CONFIG_OF check
    to avoid adding an unnecessary 200 ms delay on systems where
    devm_regulator_get_enable_optional() would return 0. The change now
    mirrors the QCA8081 patch -- Sashiko.
  - Fixed ethqos_set_clk_tx_rate() to double the rate for all PHY modes
    other than RGMII-ID -- Sashiko.
  - Moved warning about the use of non RGMII-ID mode to probe instead
    of fix_mac_speed to avoid spamming during each link up event --
    Sashiko.
  - Fixed error unwind drops OPP before stopping link_clk -- Sashiko.
  - Fixed OPP vote set in probe not cleaned up on error -- Sashiko.
  - Link to v1: https://lore.kernel.org/netdev/20260904-shikra_ethernet-v1-0-a50765996035@oss.qualcomm.com/#t

Changes since RFC:
  - Two new patches add supply management for the DP83867, replacing
    the gpio-hog approach for PHY power -- Konrad, Andrew.
  - Use dev_pm_opp_set_rate() for the NOC AXI clock and require
    operating-points-v2 for Shikra -- Konrad.
  - Warn on legacy "rgmii"/"rgmii-txid" to encourage DTB migration --
    Andrew, Maxime.
  - Updated binding document for qcom,ethqos and snps,dwmac.
  - Drop the duplicate "axi" clock from Shikra's DT; use "axi-noc" and
    "pcie-tile-axi-noc" as the only additional clock-names.
  - Initialise RGMII link clock at SPEED_10 rather than SPEED_1000 on
    probe.
  - Link to RFC: https://lore.kernel.org/netdev/20260612-shikra_ethernet-v1-0-f0f4a1d19929@oss.qualcomm.com/

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Mohd Ayaan Anwar (10):
      dt-bindings: net: ti,dp83867: add supply properties
      net: phy: dp83867: add regulator supply management
      dt-bindings: net: qcom,ethqos: add qcom,shikra-ethqos compatible
      net: stmmac: qcom-ethqos: convert ethqos_rgmii_macro_init() to void
      net: stmmac: qcom-ethqos: add DLL-bypass for PHY-managed RGMII delays
      net: stmmac: qcom-ethqos: set initial RGMII link clock to lowest speed
      net: stmmac: qcom-ethqos: share common GMAC4 address table
      net: stmmac: qcom-ethqos: add per-platform NOC clock voting
      net: stmmac: qcom-ethqos: add Shikra EMAC support
      net: stmmac: qcom-ethqos: add QCS615 EMAC support

 .../devicetree/bindings/net/qcom,ethqos.yaml       |  44 +++-
 .../devicetree/bindings/net/snps,dwmac.yaml        |   2 +
 .../devicetree/bindings/net/ti,dp83867.yaml        |  14 +
 drivers/net/ethernet/stmicro/stmmac/Kconfig        |   1 +
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 287 ++++++++++++++++-----
 drivers/net/phy/dp83867.c                          |  35 +++
 6 files changed, 318 insertions(+), 65 deletions(-)
---
base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
change-id: 20260903-shikra_ethernet-ae7bee5e804e

Best regards,
--  
Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

