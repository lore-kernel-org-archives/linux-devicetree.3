Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407405;
	b=Su08WAlafeWKdUzTFY7jALXwn10PZ7OzVfCKfNwQxzxTMhdxWFyWIVIhb73lr++YV8jy
	 Q6spf+FY62ZppmNku3x7jwnBMOKZdkF91m1a/Y0DbMFNbexzBcoBxR7nrXiiQ9Hd+vxk2
	 uNcVCKCNR3W0+EdE2r6BhtM8SL3NsNDbC32Z6xtmVQzKn9k/+J16MUqdoXGIl/Cji1h35
	 UH3l/tBP1jjK5GJoc7QIJZ3xlvVmyUy0bYwIVmR2YxMp1AH/AXCLDKNVQY+6Quoa7i+tx
	 D1NdI2vu3fG594Day4gCZ1dnTQPUgh79kYWfsayr3p3uoQBgAG2QUul/hcQjxb/tqNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:X-Change-ID:
	 X-Mailer:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w44mUlr4c7yk5o2j18ZQ3cUm+bEjPeXTBA3jFO1ArHA=;
	b=qiE8+XmmsDzCvkg8cJ+Un/Xyv1FXA5W/tZbhDjDdxwFnJZRzPxKDPi6Zp7jFMdSlpNCg
	 aQ90aaV0SZE2mTrfdCNiWLw45uPPPP4eIHDPIrL08OHwIGfc4CzUXMvyiGyCmjwoVZg1h
	 wffvRa3ivtq7ugUGD0TazvrWgQgCe+mNRZFfsiq0Cc1XBbya3Sm1OdGhaGjupdtx99GuW
	 yKotcyYBYErq4DIT1b3umw2p8JYbDMkRqdetlXMn5gisyRG1ktUbffeVQeR62tc9DJ1tS
	 EDePq/8PeoBU8Nrx7aKgusB/57Q7KY0X0J5Mv56EXGHDXJY7Q9FPH2c2VEQVKe4x+Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pd9XmJyD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PK2++fft;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56039606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56039606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pd9XmJyD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PK2++fft
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG5rEjn105768
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=w44mUlr4c7yk5o2j18ZQ3c
	Um+bEjPeXTBA3jFO1ArHA=; b=pd9XmJyDNl30YJPIxBdFsKkT9QdmqhTGCH8WGl
	SyYOfYGTm/3+b3p2NooJGA4IOUerFxpYF6wuoLqEjmNsvD94wDju5HozaQLVjX+z
	Ukw8zxO8aoMp+X8Tr7+1tWwxWiaakmv8GFk65ar2u+y9ICgu7bhIh3hwQn/C6uBz
	kyNs8hJSM/bU8CMU3cOnMhz4g+rUKPa7lOD+t1fyhyQd7mlzdoPaqLvOWeYWo/oy
	vUCnGQdkPXF7zh+n0RCPnMxodjhJyGaC0QQGJVztY8OlFyudMqiM/fGtvbV6YCL9
	xYGJ7PeFq64qHs8eO66UVK5dIlICFdPA98Sg2FFBrf7PDFqA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1resr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:04 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce19ef0599cso55458a12.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407403; x=1798012203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w44mUlr4c7yk5o2j18ZQ3cUm+bEjPeXTBA3jFO1ArHA=;
        b=PK2++fft6ozw9LOdO1W2E9hn3pynt6JnVCOjzRnC4NH8s5+NEJvDFDWPg3fd8Ts3ih
         A8AKFDPkDpvrBIP8GYDYQ82GYBzFceLPrxucNMOkI4TGyR8s6Pt/fK0ER6RaOtllAgnA
         tE83gsfpqf0tSG/eQaiETdNPGsVLjy+2RvBmOo0Nt9SC4+WIlocPIkAxeFJvcjYDb1bh
         Dz2jQnQIdYH/j443ja81yeRouFCfNSw0JspBBiUkT/lE7vPttb9qNgZqlSKjEWecexV9
         bt8FBsykduVB6xW91acWgJyPPEjfrm3V/ibwZKkRCQdlETBjWhkzCFwg2YPoDACTY6iU
         Yaow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407403; x=1798012203;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w44mUlr4c7yk5o2j18ZQ3cUm+bEjPeXTBA3jFO1ArHA=;
        b=2J04xuyOPOkt4ykgLE89tpjJYmtIEwyELra3Y6LjbwyalMnMCFj6lPHCQ3T08TI+pJ
         XJdz+iQlOMfTKO7stk/MB1xEIoDM8Exki0oNkbT5hLONcgcorOA49qdPo91xvqXLXbEm
         LPRVZv/gKEavQWtRvnag8U71oTuISI2DCj7SAQ/yzqX0Qr+lhffiKySVyO/XjbSbLKAc
         uAJE56bSuj43UzkcqwMANmHjG41xhd05YieqhqMft2/87x2B1hfQCb9Eefg5ptsjOFeS
         KtKcIIBIDbe2ow8wioTWGZhLltJuhOQgK4SHGkvhfyQzaM+kWeXZqqyq3WBB9XZug8Nx
         uDmQ==
X-Forwarded-Encrypted: i=1; AL+hErHMWTiHyen1SjetXv0V9zYAq3MmiTY1yBwmwby79PLNMV673hYZAb5oZeYKwTkyc2sqL5XBEH0WaYdb@vger.kernel.org
X-Gm-Message-State: AB4q+uH1jvowQ77NPS4T7gnIt0Y3TOGWr24zQI7cZKUvS1e3GWBqUKiM
	a4k/fp4CL0RJGXBKl3iv+UsKT/gmAcMJ04NiwPUPPftl/OA61uhHobRvlboJtAZYE1NZahW76ow
	01pfLQ4KDVV9tWezEioZBb2gSB8BaT4vz4/X8yXeCEg0CnoUwOw0yUft2ahfunm+V
X-Gm-Gg: AZFdTZejQhikUdQzahhNg1IkDxxmEdRTQh8ty8hb6sOBTreHmSgQWW7AMVw9pUq7wU/
	OIuwyntwLqObUScgc8dxGUnZE1rszSC6cvwq4wiVHOkdzOKztVGPaAe9v5sDfKeRhTPZHNTbrP2
	Ikux025XEX6laevy8bHZdmAeRBfzgDYmneM6sFRQvF7yxfisMqMmW/XhxCvPYutoKjwMay72kvz
	tnaVkV8yeHTdVVGTI0G9WhM67+7SvipA2BHDl+lBTT6ICzK6EldsTHk6EBl/TzXDxzf0T2vAKoq
	je2HdcJOXz6eerCvoghvKDvTnSnW6IQqrS32pHCCbR3Xv5PhJChSVVgwrDG7xf5lPoll9Cl+1Vb
	GyfmqyE5JDfrR1Q2HEYYVLKXG3IgdLowhOBkLAj2cs9n7N73BGJaUrETWMCRCJQmz3GkfRhGw1g
	Kn6pQqLK/yHm6hOHI/gc+myap3DSz7qRL4ltyWIbRAuUKS+rW/9MtDcq4bxRLC6dYcu80HV3XQg
	Xoe2Q==
X-Received: by 2002:aa7:8048:0:b0:8e0:8d65:9615 with SMTP id d2e1a72fcca58-8f08cf03547mr1898881b3a.3.1797407403008;
        Tue, 15 Dec 2026 23:50:03 -0800 (PST)
X-Received: by 2002:aa7:8048:0:b0:8e0:8d65:9615 with SMTP id d2e1a72fcca58-8f08cf03547mr1898839b3a.3.1797407402380;
        Tue, 15 Dec 2026 23:50:02 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm4368956b3a.38.2026.12.15.23.49.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:50:02 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 0/7] arm64: dts: qcom: Introduce SA7255P as Monaco family SoC
Date: Wed, 16 Dec 2026 13:19:47 +0530
Message-Id: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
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
X-Change-ID: 20261215-monaco-gearvm-dts-94c215503586
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX2QrVEVdnzurE
 x2y8/G9NJm+eyceYbBNe0m0iyjrAIFUc6Oc8By9r/hv+c/+AsoCtUSqLHjrtP4nMEqdUehYfW8Y
 Gh3AcO4AHDY8bOILGEZetqVAV1v3jG7KyPghWCrn7imwJHE/aYZ2IHG5dRQStrda/X83DnrIV/X
 UfCFMhgiiIC/JF9MYoB+pvNJYue8DY0YYOMBuwcdMn3/QRDRVKPefNlwDrKXck2BPNHmJz2pAWV
 +ZXc7Gl/nZIqX7nDJiCXVpoaA4vty38MDyAcdExwsNIk4lABMg1ckLfVsL1p1uTWPhRKduNjtfB
 JkRcv9cXihFpvviA2sevIniCXFppgFGQf/Fn9CLHmWGtAf9vpoKdYgojjYRPCL9NC/rVo7lNDsj
 XuIcW/VTGsSmL0OYxB0Fl6bnHKm8jyh45UFXnbvZhxYAU9q2prZtXXhGUMdQdFCMH0Q9UFBgAtd
 W/Cp0hLtHuIlB1PulKg==
X-Proofpoint-ORIG-GUID: MWB9Vj8Oe2r0Dve9oGvjXT8KVA8SvEoU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX27KFTPO1PCiM
 R9Kzlj5ykN4ul9hPehhGP/8TcfA3JtxVwSI/GU0NYydzcwyaDwgIpGEHGNqTBr1aXuNFuXBBVNG
 +qDmxmSGXXxY9KOG0VQ7Z7dS4zOj6O4=
X-Proofpoint-GUID: MWB9Vj8Oe2r0Dve9oGvjXT8KVA8SvEoU
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2242ac cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=g-FM8_9kop1I3XgImk8A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

Monaco family has two variants: Embedded variant (QCS8300) where
platform resources like clocks, regulators, interconnects etc. are
managed by HLOS, and GearVM variant (SA7255P) where they are managed by
a VM acting as SCMI server.  All Monaco family SoCs actually share the
same hardware configurations like memory maps, interrupts, DMAs, etc.

Following the Lemans series [1], this patchset moves those platform
resources out of monaco.dtsi and gets them accommodated in
monaco-embedded.dtsi, so that monaco.dtsi can cover GearVM variant as
well, i.e. monaco-gearvm.dtsi includes monaco.dtsi and overrides/adds
properties as needed.

The last patch adds the SA7255P Ride board, with UFS storage, UART7 as
the serial console, I2C, SPI and UART interfaces, and thermal zones for
the PMM8654AU sensors.

The bindings for the SA7255P UFS, QUP wrapper, I2C, SPI and serial
compatibles, and the SCM memory-region change, are posted separately;
they are listed as prerequisites below.

[1] https://lore.kernel.org/all/20261031131042.1200862-1-shengchao.guo@oss.qualcomm.com/

---
Ninad Naik (6):
      dt-bindings: arm: qcom-soc: Allow SA7xxx SoC compatibles
      arm64: dts: qcom: Introduce monaco-embedded.dtsi as a placeholder
      arm64: dts: qcom: monaco: Move pinctrl states into monaco-embedded.dtsi
      arm64: dts: qcom: monaco: Move platform resources into monaco-embedded.dtsi
      arm64: dts: qcom: Add device tree for Monaco GearVM variant
      arm64: dts: qcom: monaco: Enable monaco-sa7255p-ride board support

Yadu M G (1):
      dt-bindings: arm: qcom: Add SA7255P Ride board

 .../devicetree/bindings/arm/qcom-soc.yaml          |    1 +
 Documentation/devicetree/bindings/arm/qcom.yaml    |    1 +
 arch/arm64/boot/dts/qcom/Makefile                  |    1 +
 arch/arm64/boot/dts/qcom/monaco-ac-evk.dts         |    2 +-
 arch/arm64/boot/dts/qcom/monaco-embedded.dtsi      | 3454 ++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-evk.dts            |    2 +-
 arch/arm64/boot/dts/qcom/monaco-gearvm.dtsi        | 3052 +++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi     |    2 +-
 arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts   |  223 ++
 arch/arm64/boot/dts/qcom/monaco.dtsi               | 3304 +------------------
 arch/arm64/boot/dts/qcom/qcs8300-ride.dts          |    2 +-
 11 files changed, 6794 insertions(+), 3250 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261215-monaco-gearvm-dts-94c215503586
prerequisite-message-id: <cover.1797397676.git.ninad.naik@oss.qualcomm.com>
prerequisite-patch-id: 359b7a5a954c05a3c327fd796920d3c9734bfc48
prerequisite-patch-id: a90118cb422f1c6d7a1077238c24ca854b3d7e23
prerequisite-message-id: <54889078481dba90f31a794aae19ef81b0fc813c.1797397676.git.ninad.naik@oss.qualcomm.com>
prerequisite-patch-id: 2ae8c1a3ccbf25516622de59588198483653715e
prerequisite-message-id: <3f3ac7b7b5fc2c1b096ef5670e7d2f61eabd6d82.1797397676.git.ninad.naik@oss.qualcomm.com>
prerequisite-patch-id: 10dc8205b1055b1400895244da120c9fa48602bf
prerequisite-message-id: <83c902b3b2d373f2f4a715bc2576cf030b4cf2da.1797397676.git.ninad.naik@oss.qualcomm.com>
prerequisite-patch-id: b76db74bd01f9659674d4e6e25e5e3e056a93acd
prerequisite-message-id: <bc885a8fb12af6c337159f68e8e1e4d22e8774b9.1797397676.git.ninad.naik@oss.qualcomm.com>
prerequisite-patch-id: 5772fe9712d1c0f7805728eadd98810596feb26f

Best regards,
--  
Ninad Naik <ninad.naik@oss.qualcomm.com>

