Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998294;
	b=RZtUCj6P0VyCqAfJXFg2kUnyjreWWT/SujEiOeEa48NZ5vOqprtgzhlv4mUeZKaGTZZ8
	 HeS1TW9+5AM5AhBp+flftpp74zZojzz5O08ObOgZCICr0vOPA6u84zBjMTSh+Fu2XyynI
	 2s05dtS5vh6PRW6T8+YyxZWl3ay/s/L7bjCG1xatDdNThFpwtbLZ9E1ZLDRHRRHfGLVgR
	 +DqRCkyKwlL0BQZdEhG6FzoavOhIVYK+jFsvkKpRFGXfgYjAR3xsY6bloIKHXns/h0z8B
	 xwPPtTv7iWQF+n5PW850AlORBvYZtqtwdNhyjKyDRgtiINWWf1rMTgXyBjWz40lrwXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fkv/mS926MQVM7Rm/ue4LQ1UYYSmwhS8ERa9Xfr2HG0=;
	b=FBwb0sn/fXUbcx/NHFSC6DA4eNTY4rfoQBfbOKJNxlTJYNidK/d88njE+dkKS49u2lvh
	 NeyaI2K/21fgysZEMjfaOlivRfMqmvNn8z6fMYBWBPNOzeYmgkK3d8ZwOWJr71r9YIfw1
	 nibF3cW3X1eImEXA4DmfJuFq7QK7ztB83INJsxNDNEmuQnVeAHPj7BZitcp3t51tdzA7I
	 fuN3QMRYA4lCB3AQZWwvSiT86Q2zFkKLgUoIu9Xfr3r2iFSYUTYmA9Je2sudwIphAdi66
	 zxLeg7c6CU8ZGrHPj5eyy1oroc0eFnagIYFaoQVVpzHKV2tSbH9NbMPS8R676lCh16A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFxfidbi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZwOZnLF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29621606A690
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29621606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFxfidbi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZwOZnLF
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pHgm130987
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:11:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fkv/mS926MQVM7Rm/ue4LQ
	1UYYSmwhS8ERa9Xfr2HG0=; b=dFxfidbijQu3DVy0PbpfwlmyM6dgFGvxqAWJiX
	otBx12xyMiFEe+U6E9yhIagkM6S4jID17iXeIDKhm3tNjyOo789LAu4OfDv6dN9a
	axqRpk+TR+xZXUh9V+yjVpmh5V08xEGbfYTWPeKnnLYB6msVXTr9RLy4fiKuA0ID
	eCdVs8TRqhmh6Gl3RvG7ergRzsfFsFA7gX/8ReQVsT5Ywyq88/MuJS5RCM42Cvim
	Y6ve6xjlfPg/XtArFOpG1kBwqRQrTwz4Lo1xwpB0ybpphJu/bcoWQW21tgslZnI5
	m0LF1UDG0JxlX2+Ue7nbbAOMfVRcayP6QxDwwszzD8E/gaCw==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hjqc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:11:32 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4ad5e0ddc90so711351fac.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998292; x=1797603092; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fkv/mS926MQVM7Rm/ue4LQ1UYYSmwhS8ERa9Xfr2HG0=;
        b=gZwOZnLFH51LXI3Lh6stWYr1luPF560UubChpk78d2TTutxgW/6ThsaUe9iRLixfrI
         m+qPXBqnJqzowOl9GwvqoKKqk1mDuIv9X8Xc7BoDVuyPlILDq2+KVWjezYekrsqiZ/bq
         AiFqZqEiRXk6Nhks+bFNUjWXXDbqQ+d7MlJye+AR/pDFQQFAh4Sl6mGfVl74TYrrGlDX
         p/8ka5htsZvN8bPvWafaReHwopDoSJwb87G3M2J1qUTny0sw1I1hWkpdgPuf96SeWgGA
         jYadIdSnBlmUp7TPfdyWI7ZMAHhR+sXcS80gmtxhT8tndkVcfTXzv2HvQIXIB3BuOJfn
         6UuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998292; x=1797603092;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fkv/mS926MQVM7Rm/ue4LQ1UYYSmwhS8ERa9Xfr2HG0=;
        b=d3wpRxcWwLslFCC8OodYAXC0AvKe7q7YnxqZX17K4dCHGV8Hz6L7Rf2qWSR6+qU6Yv
         LGo04PeLRClJBunJbxpQs/QyqhoKepEm1A6UmKkVJ34D2ynbnx/PdAb0/Mp/INJi0XvR
         RTdLyRobJ72JbjpyKZP9Ykcyd+09HndWfRVw8D/kPHXR2oDSOuHkQEDwRkRGUkhe14FY
         PiUrgJffhxpfITQy7FCtdWeOF4oXcC7kJoSul5lH9PYIXqLecXPO1h2MgEgL4UA3f3ed
         T1MDL+SHheA+T1aDZt8m6t0J4Wjjh39u5F8twv9Qpwq85fp1aOq1Lo/OJAKk30TfyCT1
         QXxQ==
X-Forwarded-Encrypted: i=1; AL+hErGneNwqAfKeIKcrxZnOljm3WNWGclpBpZCbxT8O7MTc4dgtn4IDf0Oi4wNGxVHhfFY22q4Vy12w2+FB@vger.kernel.org
X-Gm-Message-State: APuU4Z/OYzCFPyVv9gqKwFuRUnmdjZwQCDjTitHvxZzYFtxRxFac0w0l
	PvUG6R8DsoEFa1ZIZHharWWm/S7qiVlD9+ukrJsf/votxReSWnxvoGmxDjHpSBQfg6JGL8gOpnT
	gxYddP9iUEuYJfislKlm9zTNyWJRlrNeEGg+f6t37QciJKkdy0hQUat+Iq3VTjQV8
X-Gm-Gg: AZFdTZcpqpviS601BzGqN1qSTlHaTjsiazCsnDrPJkMgXOFzYGf4bjZCvoKf5uvuW+G
	RdJLM8RQf/Gq0C1w+dpqs/WAfRo29FJ+SFYqYUWtB4bUGv1nWH8HJgGd5+kdbkOiCFDMrr6lYf8
	gH9jETK0HJFtNf3gO6BQqEn796ImLOuQdcMNMi2OLk5FIhkpzXA1WrANq7MNHSFk7jnX2ALOzvj
	8jSAxrcHBjDwVDJe/qT6VTy4W3XWRiKqzSt+NJn+eXvmgQ6Lk9Gnc5dG1i+vc4fMl/9iyHHDJZm
	kHUM96AUSCW+J5pn2MBnU5V70jk+P7pdxtnnAVRaWhtQQWrZdiB6nJARDqPpyHgG9hGgME+bH2C
	vrZCImbVMqkrUiH8OYei/YLSnJZOs7VbzBRXNc13w6ObuI4nyw1A914WFRK5J69RiO3t0iDj+yr
	TdzYtuT0wIxVnsqn5Z
X-Received: by 2002:a05:6808:c16c:b0:4f5:dc0d:e005 with SMTP id 5614622812f47-57fc60debf4mr3109439b6e.22.1796998291544;
        Fri, 11 Dec 2026 06:11:31 -0800 (PST)
X-Received: by 2002:a05:6808:c16c:b0:4f5:dc0d:e005 with SMTP id 5614622812f47-57fc60debf4mr3109387b6e.22.1796998290943;
        Fri, 11 Dec 2026 06:11:30 -0800 (PST)
Received: from hu-luoj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fce0dedcbsm1028328b6e.8.2026.12.11.06.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:30 -0800 (PST)
From: Luo Jie <jie.luo@oss.qualcomm.com>
Subject: [PATCH net-next 0/2] net: mdio: Add AHB MDIO support for IPQ5210
 SoC
Date: Fri, 11 Dec 2026 06:11:20 -0800
Message-Id: <20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIgEHGsC/yWMQQqDMBAAvyJ7bsBda0P7lVKCJtu6BRNN0iKIf
 ze2x2GYWSFxFE5wq1aI/JUkwRfAUwV26PyLlbjCQDVdkBDVbMNoZJpbwtp0Q29GJ0E1Tl81t5q
 bM0Fpp8hPWX7fO3jOyvOS4fE36dO/2eZjC9u2A0jtcauDAAAA
X-Change-ID: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342
To: Andrew Lunn <andrew+netdev@lunn.ch>,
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
        quic_linchen@quicinc.com, Luo Jie <jie.luo@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998289; l=1726;
 i=jie.luo@oss.qualcomm.com; s=20251128; h=from:subject:message-id;
 bh=+1EKmLRVoyDjV0P8eCJ0OhNSPfnf2mZjPjA55AyqmtA=;
 b=aU6p4Y0kWSageaNeyq6b1Tpc9XXt5PWlaPs5I07iXssoV95g5HMX2JnrcrkHeqjwD7duepMMJ
 S+RU8u5vNqZDRCA9SzqSWi8J7RbaB9UGCmH7A8+kMM77/zJGx9BM/Jl
X-Developer-Key: i=jie.luo@oss.qualcomm.com; a=ed25519;
 pk=gSsYMDakxtd6UDFYDdA9y9yjIs5Etp5GK/3DoXWPyS0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX4KTVEuQ6tFUa
 TCv/EOl4mqJA8ReuWnVQ50g3ll6wdq+qM+CvGddQyUduaSiHmE+iuHt1EHV6cdl18rVN+heDb2A
 R37nwDKOrvQ8W83uNZjHg49d1m82C2iPIEoEyvWc4EAP+d41AnOJX8tX/Lbr/NAPKCEANKBmKE+
 A5p27sYM767XpkM4vhXi0hRQuSm9s+fdm/NrL9LpLK1vt3SK8D0fUBncgOUGLfoJOkNBUIshjqI
 N5IDbbzNnS2bqDTWW8yiS+fYmuzsFkWPVVFTViNSfRxi8JPGTPtMmFjWpsDcQRj7szpDXQfEzZm
 6QH4POjdS9DvCDQU0CzS+I7vOztkrAWTDqoW5DjW62sBg4OUSTOGTFk3bO8qP/71zdQ9Sr0Sfcj
 qCVwfJ/ZCdbr3XsvUsX/p8R9JIo9Q/RZiNisT6Sv54aUYhKK3CDWd862b5zGKf6QPs4OwfYNBsa
 woJB7Stz7zn+rqd4uMg==
X-Proofpoint-ORIG-GUID: bhUfkY2ge2kmqiK1SO5PcWX2jLPljczt
X-Proofpoint-GUID: bhUfkY2ge2kmqiK1SO5PcWX2jLPljczt
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c0494 cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=tjBcdYvHYE-aS3iDw9QA:9 a=QEXdDO2ut3YA:10
 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX/fenzNpKQl0v
 751E6EqOn88rqwuTD2qfTbDNizN5QyQjpgFx3IBpqvgUr4+ba8WlLe9FUrYdx9+nEWZpSS5rG+X
 D+GgSt59LU1iOMaNOh5n6TI8hrGP+kE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110056

The IPQ5210 SoC integrates an Ethernet PHY whose registers are not
reached over a real MDC/MDIO bus; they are mapped into a 2MB AHB
register window. Each 16-bit register occupies one 32-bit word, and
bits [20:18] of the window offset select the MMD (MMD1, MMD3, MMD7,
MMD31 and two debug ports) while bits [17:2] carry the register
address.

This series adds a small MDIO bus driver that translates Clause 45
MMD/register accesses into offsets within that window, so the PHY can
be described as a normal child of a standard MDIO bus. The bus serves
a single Clause 45 PHY; its address is not part of the window and is
taken from the PHY node in DT.

The controller takes the AHB clock and AHB reset for register access,
plus the system clock and system reset, which must be enabled and
deasserted before the window can be accessed.

The patch series is organised as follows:

1/2  dt-bindings for the IPQ5210 AHB MDIO controller
2/2  AHB MDIO bus driver for IPQ5210

Signed-off-by: Luo Jie <jie.luo@oss.qualcomm.com>
---
Luo Jie (2):
      dt-bindings: net: add Qualcomm IPQ5210 AHB MDIO controller
      net: mdio: Add AHB MDIO driver for IPQ5210 SoC

 .../bindings/net/qcom,ipq5210-mdio-ahb.yaml        | 102 +++++++++
 MAINTAINERS                                        |   7 +
 drivers/net/mdio/Kconfig                           |  10 +
 drivers/net/mdio/Makefile                          |   1 +
 drivers/net/mdio/mdio-ipq5210-ahb.c                | 234 +++++++++++++++++++++
 5 files changed, 354 insertions(+)
---
base-commit: f1c42c4dd54f1c80f9f0398af73185b2c08fb691
change-id: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342

Best regards,
--  
Luo Jie <jie.luo@oss.qualcomm.com>

