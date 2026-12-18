Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579872;
	b=IwSgyNFAEFyASB/pjrGVCbw1b5WZBFrOgQr+l4qs3MTbCp+hkdJ27RKV1zVRh9MOlitg
	 30wlWHuTHWDLEWjn54Juv/hvTx96lj+r8DNXqb1MA+4Klv+A+B1QtWdP6Y+Jp9NXJCD2l
	 2uiaL9Z1Gmjv8aPj/DA/Chqk+GKOEqLfWDv3ZyKl5Fmic++GJKnWYxc5ENo67yzPtHjU7
	 UdlY37FTQCOfHFlku2agrs/tN/kQZFY6r5I2IXKBRusSOPFgUX43jiAcf6wukS2jBnczY
	 /IOLt1oZYavLFDYdjaKfFLkCwjQFXxZYr+QtVh0hfyT0H5Uj8jdTm1sIOtYmCUDhpYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I7Lma3QDf+yJ3fXIZQUWLxr1nZ9Mb9caYgDGULshrN0=;
	b=Mq62ifojdKIQzNajizxWklox6C4ivn0tyarZuJaacpA7qQW5Abu6GBEUkVjCX/NMBTIA
	 Jb42mDQpjeioTIsAY8Cipe9hzr0GaUNdLdlZzNKzLHcz7bDN5IIoWT0CT+/h2LqB6Yo46
	 sank/Asp1ANIsGFy16BBEACqj1EObjkMpI6FNboLapNLVMYf+BoLMbYcKCsB2LC0x1Mh8
	 WMWLz+NYRQQ3liY76rnNbEoiTQp6FMIu+uFSUwguSzNlFmUYotffoFUOIKDL9x1lSG3bl
	 ht5F+tTUkJ1h3cHOPRYVSsellVfnFR4LOj9xVWYy0iZtv7qOmFIDjL3hZAYo4yiMZKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ciE5b5y0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EJEMoVEc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FAA606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3FAA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ciE5b5y0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EJEMoVEc
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PwYw1470343
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=I7Lma3QDf+yJ3fXIZQUWLx
	r1nZ9Mb9caYgDGULshrN0=; b=ciE5b5y0BTtwIByJYQyfAXH8lxdnddLNCjLpYq
	RV7h7F3Vb52OBvHwECrgvYDON2LsVBcuFarOx2d+GhLi+cnWN6MizA2Y3p3XELJQ
	ksTDJfr5vnOrezON9fLdN+vK3Vkerl/IlxYsZOp3WkfCVVLiGu5YUsY7iGyiQ+4R
	hwfZIecRCJlECjigTG2MFLpScm1lKL4F5wmj4RCy7yi2/Urelo/c15AW/puucDhL
	A3DN+5y//VZaD6fS75XVqKs5lMCeV+n07OHPFl1uCDlHiZK3KeJuDSbOJutwGmjg
	6jsyAUASPTL79zwQI0zkZuzOHbuWQbAQQ1WqHzFOrr1h0kbQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum595ps-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:44:31 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17334f36fso15963695ad.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579870; x=1798184670; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I7Lma3QDf+yJ3fXIZQUWLxr1nZ9Mb9caYgDGULshrN0=;
        b=EJEMoVEcsmp+WKzK56ohZQoSdoedCInN9ct0S48GyQ7xg1alCpswvD9bgUqOaDbUmu
         pHcRDUjBXpzKaIPDZS0q4uTwhlIMfPkSWb36uigeR7ZFlm2kotOhumpHXcywkbcFtNjH
         a3966XuS+b1RjxZwxsBwVBBDo8Spq5k0qjk/mXpjzbQipYUgFz0RkNhcPLGkqsv6+Oxv
         Am14p1w53a/03zfsuTaxk3/FsoQROnYckM6Bh5wuHj3RjI9cTgpeEMofZnHAm1y5OZ4U
         xZuvW+gXZ5krPsEFLoIPHLb6/Ek3xyX4XW2VyrewNkBJLeBnqNN84a2cpxefQuZqP8qD
         43TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579870; x=1798184670;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I7Lma3QDf+yJ3fXIZQUWLxr1nZ9Mb9caYgDGULshrN0=;
        b=pk8VIA6nRJikKZddzEVOb+OeHUO7Q3PIhmekWjc5iWsjkVeZJ1rIl4164w4SbHeDfD
         ag1CojarOTFyp6y4AvZJq4Vl0RL2v7GDJT6Jy4FFm5XK7PeHkTbABKhWBZFH6TQCpzhK
         QBe5W88rrU1WIUg6PebhzDvAmoLTh9KV8Im92ohAdSaMuvCVzRWAon7tyhrRLRJqstKx
         0qe/oSR1HnXSQg76VGE6tfMhKS+CIq73a3vSyr9bPjxTejFDhTMlatkxdQw0kJp/8f9m
         XeVeJ/OjRyYf4NBrPzLt99LlmBEhZH1KOMtHnFBg0FJ/5U9oqFNTAJnwiwBPpL68/gyN
         vzQw==
X-Forwarded-Encrypted: i=1; AL+hErHB9oiBxR3YROxhMNPQzDk8Jf6Af7Xu3xZMlM/JDkRRC29QGWV9IQVamNAcbSUdfLhtYSG3dKEKnWSt@vger.kernel.org
X-Gm-Message-State: AB4q+uFm0FEHx4zQVHQkUZdkKvULY9oVpfK5WM2ZSNUykwrRfF0dHGoI
	trWcRgJqzO9A2w/38dPggMIGibvB6IZYRg5mvqTsLD55zti2VDYu18z44K2tv1+xQrHyIz3hG+1
	6MVZxfS7e8BBtlbffvyUXhx8o/CRxVk0Co55Kd5J4qFWsdA7ZwrsSr/ahLakiqQ1I
X-Gm-Gg: AZFdTZeQW6JSOHwWXWTdWz+e3T0s8D6YsQYn0dXujoZ9k5Y0dJBRwb0S5xETKEfo2G9
	pndop6dAGswhQPW+x5Mt2bNTImTxRP2iQQhwx5iHOHLYy84FSYHl0O8Se147MqldEKWEVx+V7mF
	xwKGi3+9c+Rq00gAeBMj2XoHgH6oTOp/Vr+VEsME0ypChJCnj2t9R2XoKLvaA0XVRJVEELBd9NO
	5wbgQf2S89BxX+id995m9qEe8nqzp1EiStMwOF6KL5Hvbt0UIcRO/rmfCsnGDOkBQVGvLkYL98g
	8xsvWs2yHYIOR2GM28bnhXtAo7Tyv85hac046ztgGqCht77fjcg1YFWb+mUA5mpjoq+R0pvRAYC
	aYIBtn06ZYOBIgCnRkey3sgRwr7Fl7cUxziw40NDC24Y5Yhf+lJ7U7FUuf37u9ym0e0WHFEYYJs
	MTaCBy/VwUYMR7z0F6
X-Received: by 2002:a17:902:f64f:b0:2f5:35cd:fd29 with SMTP id d9443c01a7336-2f56b44dfc1mr12850595ad.5.1797579870426;
        Thu, 17 Dec 2026 23:44:30 -0800 (PST)
X-Received: by 2002:a17:902:f64f:b0:2f5:35cd:fd29 with SMTP id d9443c01a7336-2f56b44dfc1mr12850415ad.5.1797579869910;
        Thu, 17 Dec 2026 23:44:29 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d44129esm33757075ad.59.2026.12.17.23.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:44:29 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Subject: [PATCH 0/3] phy: qcom: sgmii-eth-scmi: SA8797P SerDes support
Date: Fri, 18 Dec 2026 15:43:50 +0800
Message-Id: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADfkJGsC/yXMwQ6CMBCE4Vche3aTthJRX8VwgHWKa1LArhoSw
 rtb9TLJd5h/JUNWGJ2rlTLeajqNBX5Xkdy6cQDrtZiCCwcf3J4fMiW2IamySSrTHZtTM3OMDjV
 i78WDynvOiLr8ypf2b3v1d8jzm6Nt+wCOLKCbewAAAA==
X-Change-ID: 20261203-qcom-sgmii-scmi-sa8797p-ff0e4efb1c1e
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579865; l=2088;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=Aln3wf2Jczvjp8BrgEZEy3QXWOhT3VX40odiJbPMyxQ=;
 b=MJzYb5gGZbYd1jIWu8ZhJZw0a9ruOsdPnB1a28deSeA0xQW9LUGYcrI91/9x/Mo5fEnx1ZfVQ
 yGfYfhbYtNWDxYDnfsPcd4E87xS8Z4JZGWsd0dR56kbiLWrEANZiTGy
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX4gvgmBO7/tx/
 Rk5PV2oNK+IPe59PV6Frg/zElwUhBng2L8PLJnIySaM2ZNFv2Cf2v4GNj+lrDRbseROH61mL5i9
 D7D+DNGDvHSzmoHnidSWQZcPT0RcqJW986WOwp7ZX1e189jFTFKd3dA0sV3ZEcK3nRMlPISmJw9
 Y2j0lvcJydtby6VbiFl+5Ox5ZyjHG6mexS0xCFdzzOwEOAiYC+m7jvbrHp+R9WSGWcm3CGkkyDC
 anTB9sMS9wCG42ZUX3HZ0L0/PkTamEV1gbFl3e4PbodTJY+WJ+VgEcAb0ZPsEnvyov+oVHAViw5
 Imx4lX29rtRF+6eTi8Pt1tOp00KLqUaT4nPaDUKP54ohJjBnLcRVEkp7seqHqnfdM8G4DsrxPn4
 b/lrMzJQw/PMr/iwGXl8Qp8xNOZftQcjaptWS5aeJ5oakGHNmrKUaJL9mPsyEaoG1cn0tiOowdR
 RqDQyqYb6OXWq1sp8Ew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX6a/sLNM/i8Q/
 XDRb17Vj5zWrblSGzIzsktzty3fnGjvkMGGJtSVzpmaAoElsHq8KSiJLHVQj3dswiKbQSIMtwJG
 WKT0uZ1GbXkAV47rzbJBXI6hYWQnt44=
X-Proofpoint-ORIG-GUID: PjV9IEODA1m4YbVAla--MAdKQ8Rrcu-o
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24e45f cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=j0S5Nvny_TmOyr5gw90A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: PjV9IEODA1m4YbVAla--MAdKQ8Rrcu-o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1011 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180030

This series adds SA8797P support to the firmware-managed DWMAC SGMII
SerDes PHY driver. Unlike SA8255P, SA8797P supports only 5GBASE-R,
USXGMII and 10GBASE-R, and has two SerDes performance domains, one of
them used only for 5GBASE-R.

Patch 1 adds SA8797P to the existing SA8255P DT binding.

Patch 2 moves the driver from OPP to the performance-domain API so it
can handle more than one domain, and describes the supported modes of
each SoC in a table. This changes when the vote is applied and dropped
on SA8255P; see the commit message for details.

Patch 3 adds SA8797P support. set_mode() takes the domain and level
from the SA8797P mode table. Moving to the other domain while powered
on isn't supported: on SA8797P the SerDes is connected to a fixed-link
switch port or to a PHY using a single host interface, so this doesn't
happen in practice. In USXGMII the lane rate is the same for every link
speed, but the firmware scales its bandwidth vote with the level, so
the level has to follow the link speed; this patch also adds
set_speed() for that.

The users of the SA8797P modes and of set_speed() will come with
SA8797P MAC support in the ethqos driver.

SA8255P keeps working as before. Tested on SA8255P with SGMII and
2500BASE-X: networking works, and the SerDes vote is applied on
interface up and dropped on interface down.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
Jichao Zhu (3):
      dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add SA8797P
      phy: qcom: sgmii-eth-scmi: switch from OPP to performance domains
      phy: qcom: sgmii-eth-scmi: add SA8797P support

 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml |  45 +++-
 drivers/phy/qualcomm/Kconfig                       |   1 -
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c     | 283 ++++++++++++++++++---
 3 files changed, 295 insertions(+), 34 deletions(-)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261203-qcom-sgmii-scmi-sa8797p-ff0e4efb1c1e

Best regards,
--  
Jichao Zhu <jichao.zhu@oss.qualcomm.com>

