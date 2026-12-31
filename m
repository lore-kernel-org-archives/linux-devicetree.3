Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710734;
	b=HnGzqmtgZDUyAjtJk++kKCqHcEfsPmWTw32EVkGT0uHyPMQUN8J1ZT9zDTSnxR9tyZ8o
	 Y9N79V15hqr9fBkhrQCNvWZ5L9bgnZhscjwSJYyRpx8rqJLVeW0AHgrCXGuD+6xiurG/a
	 DT42AxVz3ukYhPUycx9BQGKWRNAJwrej17q87m91ifl5W7rP/rzf0AZfz3mJW0SPp+nDi
	 f9cunqQSMZqDEgUO/3fDNSffYSOzlViMmAD+ME9kib+avlwHXLXXHlJXWkUmdmmqeYXH6
	 KM1Ju5OVdvFp9r+EIlfWIAQhamfy5hF9tk0iA1cvfRO9pOGx4H9z4C3vzxrlmaADUqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710734;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m1XOx578BRA3L8zYXWgA99FdOR06Y4CJQlwax45Qcmo=;
	b=Rp3pZH4giXm/MEsu/xF/JvGCXznjUNG0Mm6O6ZnkgaLqZoFRa6VtaCt++VcvXCdWAMZE
	 jUZKJKq5vUyRC043ys60j35jWWmV6HTYkDU+Oi6pseHe2WwSDeeuFOmxY1Xbee8p8V9hn
	 ZHVKhKgQb32YpMsfyH+K3V8RQwkOBl+xZmJJnasBQNuXrrCLnEFScusv7o27ylgXBw7pp
	 nkMU1o+htHydrl2z5SDzrVZDlrvHZ9Uo12QuiBXeqCwGgfCosHvXv39X0qUBhEWL3YazI
	 XtS4bUhrJ6Cms6S9mS+laaAcpEnaI2EoKFBwkhHRtHwLlsFktRsG3wqXxMjl6DW/i6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWI+wiKT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBoC5OTj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456A3606A68D
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 456A3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWI+wiKT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBoC5OTj
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VLli2609552
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=m1XOx578BRA3L8zYXWgA99
	FdOR06Y4CJQlwax45Qcmo=; b=EWI+wiKT48uq/TdtTgmGmn78tUoM+O6t+289IJ
	gSKejujDUOI6DXarwfhAXzvRqIKalX3mZZE0h2dEHZfMu+jSL0el08OFT2DMIBrP
	YdXVaDPRxYINF2aaCkN1Hr+9GvOe+DZn6jNqd++qPD62MVMRen2fgCZTVX3QQtGC
	9JOS/wSVwL3nVS2UXm17EzJl+HEgpZlOzLO/nz2EPuDID43TQBuLMve1hjMnSVwH
	pS979xR0RWmxA7pGvHPATB1//wrnjY9FWoXSsmm1rlvnEbmAGx7DOqkntGrssIyM
	C3Jao+UT4G9JvDTHpWLXTJuSA84RrfWbQslUo8pkT2xP8X5w==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqs3xg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:12 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd97f89731so4580467a12.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 01:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798710732; x=1799315532; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m1XOx578BRA3L8zYXWgA99FdOR06Y4CJQlwax45Qcmo=;
        b=EBoC5OTj4sodfOX9vWyNL5SYfp0eabijLcA3dHUyMumSFo2O8QYEwTyGI9vyuNBRdM
         NEmNmHmFwITB/ie5Ntgu794HzjrTAmGhEqHX0KvDeASYByf6vuJ9fk8unlcI7Xar6WTc
         gCfRzowmcS2G6pG/jYTazEXy9hL/Mzw1gGy8Mu0Tb8GC41nqSIlUtFSjwEkDJz5GglA0
         rDaRsegZ4VDfAkMWFcWvNlMtz14NIUZLwHKZwoKQlKhcf46Cn8gqA+ynbvFi0bhn3l9n
         Fp9E3ksFNnkgJ2el+d18SdEVV7oVa5WVOFQGEBVJkqk3Ci96HLeKuwv6OrnVCa3E9NJF
         2tcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710732; x=1799315532;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m1XOx578BRA3L8zYXWgA99FdOR06Y4CJQlwax45Qcmo=;
        b=gKAbvgr7NREo4q52OhTFsDaQaDTzGx0fk6PtWgv4KgpVX14rOBMNje9UYBraGnKt5h
         Fxzqe7bSIARsfDlRoSh09CFVTGh35sV50yCbKfGHxyBXw/gw/LG9PbKmrTKnW/GOk9TD
         1+S2y48FOyaEZQ8fTqkbQpxB4In/XnSJulXof5LGdVxseLnIEJi9pkGiowaJWvzdzwje
         rxqs6wE4qPDPsdoH2X1P3xd4KPjUA14oM0Y+9/ood6TzJ+z44l51WnhwCX6JFkwKA2dy
         3DVj+aG+2AjWmXntqjeHrr41oPdYRbTKgqFIS9fqUnF6dbq6YYErI4Psi3lHlCWU7/0y
         Ul9A==
X-Forwarded-Encrypted: i=1; AL+hErGv3QpnT2LwNghI1Ug+nQ6sUsntvifHHFfzeuvc9xk85z63yldu39jIA/bvP2LFFfH1rChJkaWZrbxr@vger.kernel.org
X-Gm-Message-State: AB4q+uEkdOMikiFu1mNK2a0ilxMs5/R/OJcQvEfoZktMLOM2IJfy/yu3
	MkTzmv5PoknXLeUfaMmeO2B6UMDqzce7ji03jewoe5EvkLQLl+d/pNHx9tpCTneA/n4jt/eBtxt
	6i2psDbk3Xd+li6z/fIXPCi4TPAFj6gQ+WAEqE8xPFAUaMZ0SvmVk5o19l8fQRSXT
X-Gm-Gg: AZFdTZcHroEL5sGhTwkFHemEiJy24unOZFMBbROxyWMfKcXvJs71WRJUri5O5t2ZfuK
	BqmowKdP0sqmRBeg8dpIcPknUWUPJrg50+wbgITDW75aflsrnIo3uakNUm+mDhRr3FrylvXHrX5
	ytUkZAwNeg2hirrADn0Sa2ycKrOJya0F8zP9nActqZ5nkNoDLJPf3lSgwlZhCVkU6xyBS5lhPU5
	NPCQSjJ8v8H00zcZgpIhQFG6xPD+9CFs4wDIw4Ac+q9llTkZtjNiB8AM9DWrwVcFN6TytnlN1Ip
	BhWfDoGUFAhr53b/nun5BTb1LYmnF/W1l+PWmxB0K04HF6QnzrQMQIhIEDLtlIXmduynBN8DOdP
	Hlj3Qt5YGxsFvUGMq3MMmArGESmbl0+J7x1akoZ8V4PDuUUFN6SiLBjwYGWIz26Ub8alrIlSQOC
	APgDw=
X-Received: by 2002:a17:903:3d0e:b0:2f7:1d68:7994 with SMTP id d9443c01a7336-2f7659e9d38mr169369875ad.32.1798710731999;
        Thu, 31 Dec 2026 01:52:11 -0800 (PST)
X-Received: by 2002:a17:903:3d0e:b0:2f7:1d68:7994 with SMTP id d9443c01a7336-2f7659e9d38mr169369695ad.32.1798710731449;
        Thu, 31 Dec 2026 01:52:11 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm239143735ad.72.2026.12.31.01.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:52:11 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: [PATCH 0/7] Add support for Gen4 ADC on QCOM boards
Date: Thu, 31 Dec 2026 15:21:53 +0530
Message-Id: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALklNmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI2MD3fTUPJP4xJTk+JQSXXMzI0PjxNRUSwvzJCWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgDtmQeNbwAAAA==
X-Change-ID: 20261230-gen4_adc_dt-76213aee987b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710727; l=3048;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=/xDol1Nc79YEOu9LHxW0U6O0fMAUvotvHy9prEXJAI4=;
 b=WBAcXXwXH6i9UcJ1y99vXG1Kb0nmthZtW+YaCp1w+S4NwpouPnttVw+JY14NnCEuqxHi99P7z
 QdMeQZ1NhoPCKYbagGltgt8HKMVOdXEPRL2IHbDQDV5e3mfsDClxD6h
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: _MW2aQXxkcrlzIYNcksqBmuYkrHrOzhS
X-Proofpoint-ORIG-GUID: _MW2aQXxkcrlzIYNcksqBmuYkrHrOzhS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfXzIEzA+kFD00n
 ArWWEfHf6CLT7gfTdCriDuw59TJ3EOITrBY3A2b53S0FYFKz8+SyG47MFxReQ/K0/NomBNPjI/4
 I8ek5X0q//YtuySsQkhCJUnm/2Vv68E=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b3625cc cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LxGXP2qWqTv1f_SbipAA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX5pekjau83Fo+
 tasJ5u5thOKvH+o88LjBCgEZ6qSziJM1bf2g+wNChF0qMJSGS+yVHYvL9FoBe4AXhbEC6SZSwIk
 LzWMS4A2W5gmIL0pTVOkwloS9AMMjKesuAb+P4krQjzze+K3sJhXqsna3MYB9c5mJqDB4DsBQBo
 4NIEIiL0tPQKmJ0mSwx1Jo1iS0gRcOW2mz8X8zJ7nDI+z5/s1soWOKGx8x0a6JGWltRMeMqtDt9
 NlMrW/t1tJqhtYtbNzxm/S8Xv6kLmsgsEG3yKoYvqjroc2kgifM6AkAhHVtQppeyoLZvTkkQh12
 kbLSXP44LbAhvS7Yo8XdRGGOaQskODst5ThMwd5M0NkExYhtMjf4UI+CxC4nnV41tFW98Aej6uN
 xaJrlCN9oQTRs0f0mKB/O5n45xwfBHOrQNWeBUmYwJWCHsLdaJyxBKaW1HXIpPPxKieuQ5TZYPX
 7YFmXDjQoM2HRonnaoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310039

This patch series adds Gen4 ADC channel macro definitions, and ADC
support in device tree for SM8750, Glymur, Kaanapali, Hawi and Maili
boards.

Patch 1 adds ADC virtual channel macro definitions, which are used in
the "reg" property of individual ADC channels and also by ADC clients
to reference channels. These are a combination of PMIC bus ID, PMIC SID
and HW ADC channel number, which are parsed in the driver to identify
the intended PMIC and channel under it.

Patch 2 adds the top-level Gen4 ADC peripheral node under PMK8850 with
four ADC channels for the same PMIC.

Patches 3-7 add ADC nodes with channels under the PMIC instances on
SM8750, Glymur, Kaanapali, Hawi and Maili boards, in that order.

Patches 1, 2, 4 and 5 of this series were first posted with the
ADC Gen4 driver changes in this series:
https://lore.kernel.org/all/20260731-pmic5_gen4_adc-v1-0-9c49b2eea6f9@oss.qualcomm.com/.
The review comments from Konrad on those DT patches have been addressed
in this series.
Changes in this version:
- Added common channels (offset-ref and vref-1.25) present for all PMICs
  with ADCs, in all patches.
- Updated all thermal-zone names to match actual thermistor names.
- Updated ADC channels added in Glymur patch to account for PMICs
  present/absent on Mahua, Kalambo and Glymur-sip/crd boards.

This series requires the Gen4 ADC driver support series at:
https://lore.kernel.org/all/20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com/.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
Jishnu Prakash (7):
      arm64: dts: qcom: Add header file for ADC5 Gen4 channel macros
      arm64: dts: qcom: pmk8850: Add ADC5 Gen4 peripheral
      arm64: dts: qcom: sm8750: Add ADC support for SM8750 boards
      arm64: dts: qcom: glymur: Add ADC support for Glymur boards
      arm64: dts: qcom: kaanapali: Add ADC support for Kaanapali boards
      arm64: dts: qcom: hawi: Add ADC support for Hawi MTP
      arm64: dts: qcom: maili: Add ADC support for Maili MTP

 arch/arm64/boot/dts/qcom/glymur-crd.dts     |  32 ++
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi    | 192 ++++++++++++
 arch/arm64/boot/dts/qcom/glymur-sip-crd.dts |  27 ++
 arch/arm64/boot/dts/qcom/hawi-mtp.dts       | 438 ++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/kaanapali-mtp.dts  | 372 +++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/kaanapali-qrd.dts  | 372 +++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/kalambo-crd.dts    |   5 +
 arch/arm64/boot/dts/qcom/mahua-crd.dts      |   5 +
 arch/arm64/boot/dts/qcom/maili-mtp.dts      | 380 ++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/pmk8850.dtsi       |  36 +++
 arch/arm64/boot/dts/qcom/qcom-adc5-gen4.h   |  96 ++++++
 arch/arm64/boot/dts/qcom/sm8750-pmics.dtsi  | 354 ++++++++++++++++++++++
 12 files changed, 2309 insertions(+)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261230-gen4_adc_dt-76213aee987b

Best regards,
--  
Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

