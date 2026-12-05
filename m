Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796430129;
	b=ejTLlp5VSP0FXBoyvCr8EMQGW5x3q06/9M5IxTKKlUWEzib+QOLjFJ7dgtLJtH2obNGV
	 ILHTzgqOaraYVW6rWxbl/YOyU4N19KK+a2HTkZWXTDoFG/ImNWfzQ5Yd2p/OeG1t4+r5F
	 +vWr/OaTJ7m9zaOqK01L/wj3oQVpOhcEHU+fZJyP4H3MwodPU48D4tiA+Mxl5h7EXAJW8
	 Rqj2rQHh/FNx9AeT40OUZ1my+39ETTtMvpBQFS3nJISMpqs40kB2UvHr1cvREsenCkeuo
	 sFreYR2NppjRwfhajjTgexxetFABvx5SlIDJ65zjkprNlv9JAYudLx5uRgSYDE+hsUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430129;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/PpaMsb+ArY=;
	b=CbXtMSBq/8x2vgqug7QZA9DpGowt1Yays1rXaxr23O9gTVPKoti3qjH0+O0CTYeoXWXE
	 sZ7E3lTJd74TGgjADJapD1qJy3ii/TLB2c+6gKsTcDIIoaSvpOToT0h+mzxmsVcWdEo73
	 HjUe2EutRdYZWwzNi4kgmEy+dxUAJzePT4YzDTwcF6k1/I2UZA64CeS6UgWS3wDPX4je3
	 NIxgLiQ/yhO8KHXM0QPMVkzuaUcCtg5leEFdTwpvckZuA3gE2OBwVIChAqJBexQb6pjzU
	 MtH2LHPkVWdw+WDNtqv7HXgvoPQppy6Wwiv8MEuk6juHbkZ8Fq2Cv+Wgr1cIwL/ol6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tcwa2TZ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZCcWLUi9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABA1606A330
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 00:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ABA1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tcwa2TZ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZCcWLUi9
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4Lbrg83647195
	for <devicetree@vger.kernel.org>; Sat, 5 Dec 2026 00:22:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/Pp
	aMsb+ArY=; b=Tcwa2TZ1OwHmsTO+2TZMitmAGKxrcaX0YnHaOsGp0/G+CQ5tOBq
	Ru5QKi2tLWkPpBYHbXu1L5tqn5k0ZGqzob4NwTTPTw3lm1hhJ/sqc/9N1OZoqKYb
	nflJdKaGKUdISsbZf9wsX7bpPYA15U6Zb3mAYW6FrAKeJ4ZGRaEANSFvIpVlKrwg
	HHf0BEXG6ODajhQ5i5SAm9P7ZrXVXIkGpOpWmpDXw7Hk+3miKMARsh8RDz2Q6FcQ
	zeSkhKhitFeiGIjZV9Sqgn+TlG1AQfAFnaqszKglzgn7zwlWncqHwaiNugxQZXd3
	cz2Vau37m2BQB6FFcApHVzSVqtn3Nm1h0zg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc3tv8ps8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 00:22:07 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so2708322eec.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 16:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796430126; x=1797034926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/PpaMsb+ArY=;
        b=ZCcWLUi9j6IPOX9mA4ws8xXlCO9CEIh2ZoYVeSyO/NrTnMrWdk9i+nwpPiXfMx4fbi
         pMFpPV0Os96JXgKvgnIFZ6k+FU6r4bJ/aaWreg0BMApbFhhmblgobHCJblOVx9FIQAYr
         dpB4Go2yZ+TvG7pY/45ytLSCMP2wSKuhdQtarfJSHDR3eljruZN7z9jIJYU+vWgsHij4
         LytOn3i8W7P9NxUCJLtJx8HuGWxPLkSJaZ30cNWDn6Lx5rn+AUdGGHZ3ro6ovMCeOIz4
         slkoB34xXTmjADYsSAwxs15ic+9GR1PbIuerC2OYnIn45BvoCXqlwpZ3n22GVqSR8y3a
         htjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796430126; x=1797034926;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/PpaMsb+ArY=;
        b=d00p3rHMieVRAzwdRVeA0ToH0JmoAM01GRyd7Gb95mGm33SlvZTtkFOd+pKHdDwEV3
         mnCqF3SccX5X0yGoIEQH75iQqQ243vzqYw1F6IE4u4xjjY3OrtUDmXxRTWS7bkLjxPPI
         s0RjPYOoeb828fVc4VbFfWZdk3apQn84NtzQMK+CNqrU+iElC1wowYWwz/y3cdKBArmA
         ZwY+dGJd7EX3ISBPKjiTLAg4suY4OM4IykGhnceBbHdhtgBL4EIW2OJuW/ut70xSWxD4
         SQKsV4oJJ2jH5fGJS5N60bjEWOqOJrSIqJ9E1Lyc8b1YPTeZluKOdIakBEYy24Nccbtw
         W//A==
X-Forwarded-Encrypted: i=1; AL+hErGCyOd9AQGIteTj+g+M3FauuokiIS3kyuOq01uraqlZLA2hQylQ8iT23qfsOnv+Psn4gLl0T51OwwTO@vger.kernel.org
X-Gm-Message-State: AB4q+uERbJpIftcRSq2v4MARkXkLx9UyNiI8PNKApmTQiuguw2jGIYtj
	sFQ1ua3BGYigPuPKkSMWlHF8e/f8c8rb4ekAxndvdtIAUtlJCawVB12vPN+afwoZI45EihPw7c3
	PBKAHjfYxF49nPUyy60SBWwbPAx+oadRKqNdd67lBTQyktySi7ssMQPnKRJibxziw
X-Gm-Gg: AZFdTZcV+Lh8/r3xFc7rqIwzSmyH4uQUSnieFIQgR/+WibC7cEGw+Vm9GzH65xbhOdC
	AUJF43mDDobgkMqaF6sz19KuwQhfeMZzj9BYffir4eJRvl7k4fBsskmZpE32kljPWVM/Du+RGyH
	ogswrhBZ20+A5pCHfOumE39D+uuLyQCGmQq9XiROVvj/sFzzHVjORx8NmjxpPUWh6yj2nivNeXQ
	YD5pLuXO5X1X+b5YJKU/Ali/HHDFUvXaH6otd4AjG/vilRz6KR8LwTnFGqAbfFd1D8Lj/3E0F/c
	we6DPhixsHOW1psCQ47gZjxZh0KEVX/95o3Lg+xRQEVJccwu9ITXGLoRRiT7tD6JnkNRqX2SvbD
	4ZFb/6xhHVX9REF5Rv8j3Sn2yrPqI3zeyu8yl9DOX1twvY43S9DCg2kR9HXodAGJYpLL3jB0JxL
	8g
X-Received: by 2002:a05:7301:618b:20b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38751fc2c36mr3045254eec.3.1796430126084;
        Fri, 04 Dec 2026 16:22:06 -0800 (PST)
X-Received: by 2002:a05:7301:618b:20b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38751fc2c36mr3045227eec.3.1796430125444;
        Fri, 04 Dec 2026 16:22:05 -0800 (PST)
Received: from hu-ahari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm16370025eec.10.2026.12.04.16.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:22:04 -0800 (PST)
From: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: ulfh@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        adrian.hunter@intel.com, anjana.hari@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        shazad.hussain@oss.qualcomm.com,
        manivannan.sadhasivam@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        ram.gupta@oss.qualcomm.com
Subject: [PATCH v2 v2 0/2] mmc: sdhci-msm: Add firmware-managed resource support for Nord SDCC
Date: Sat,  5 Dec 2026 05:51:48 +0530
Message-Id: <20261205002150.2655647-1-anjana.hari@oss.qualcomm.com>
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
X-Proofpoint-GUID: BINx1EwQIV9PNln3nSeNSqBi4C_AQeU-
X-Proofpoint-ORIG-GUID: BINx1EwQIV9PNln3nSeNSqBi4C_AQeU-
X-Authority-Analysis: v=2.4 cv=avAnmiZV c=1 sm=1 tr=0 ts=6b13592f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=-G20AFQS6myY4aoz9Y0A:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfXzyQioObGxdyr
 xRUYulE6dX5FIkypeuimxUCPQ230DTqIZ+5Uu8rY9PBA2ThfAxHjp+za/ql4qA+WAH7uHWKChkz
 OQB3aXMq2TsEsC582+O1b7y5Tq1veYA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfXwvVOGdLuPjlh
 0NyZ7AYmtkeCQSMx4YWE8m8QFJH9YWHsoTId2VVawk5Cr+5iGbEVA3ezYgSd1ybVB7c2brKYgJE
 b745Z2tqRbO8P73lrkxQWZ8zwZpFPTGu/Xz0M/MNAjKcXG++gqVc0CKSb3rAmfRNhMSuXILbBLM
 olhIRKKq+Es8eTVxToFqUjkIwcdbeNgqq8pvY0jyiCgmOSJgrVZS/NusPfjzTEURsSEclIIzmc4
 T1HSywu2IF6ehoqJPvg/qxdBh20CzNcGWjvcfxcOl491i1PPtDiFS2xEtvDZD4+TozBdjrmM2sc
 HEjXY0hpfTdweqE0im0xYwa1YTZbbve642ZC8a5VBrYiOKjoaO1iXciwsmdVMK0GDd/ON1UMV/z
 f1C80MU2hDb/yBWtyyiAeXs2OjQUjOtBiBdmwFxSqROpfzbCeHcCkrIhQeZcE/yuQXXMLxpGjY3
 vj4M6ezu/AKVWOQtQJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 impostorscore=0 phishscore=0 suspectscore=0
 spamscore=0 priorityscore=1501 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050001

On certain Qualcomm automotive SoCs such as Nord, platform resources
including clocks, interconnect bandwidth, resets, and regulators are
owned and managed by firmware rather than directly by Linux. The
firmware abstracts these resources behind logical power domains and
exposes control through the SCMI power protocol.

This series extends the sdhci-msm driver to support this
firmware-managed model. Instead of directly programming GCC clocks and
PMIC regulators, the driver operates through two logical power domains:

  - "power": controls the SDCC rail. The driver requests power state
    transitions via pm_runtime_resume_and_get() / pm_runtime_put_sync()
    on the domain device, which are forwarded to firmware as SCMI
    power-state messages.

  - "perf": the SCMI perf domain driver dynamically registers the
    supported clock frequencies as OPPs by querying firmware at probe
    time. Clock rate selection uses dev_pm_opp_find_freq_floor() and
    dev_pm_opp_set_opp() on this domain.

Patch 1 adds the Device Tree binding for the new "qcom,nord-sdhci"
compatible string, documenting the two power-domain properties and the
absence of clock, interconnect, reset, and regulator entries.

Patch 2 introduces the firmware-managed variant in the driver. A new
sdhci_msm_fw_v5_var descriptor is added with its pd_data populated;
probe detects this and selects firmware-specific platform data and ops.
The new ops implement clock rate selection through the perf domain OPP
path and route suspend/resume through SCMI power-state transitions
rather than local clock and regulator management.

Changes in v2:
- dt-bindings: drop redundant "bindings" from subject [Krzysztof Kozlowski]
- dt-bindings: remove driver implementation details from commit message [Krzysztof Kozlowski]
- dt-bindings: document that CQHCI is not supported on this interface [Krzysztof Kozlowski]
- dt-bindings: drop redundant description from iommus property [Krzysztof Kozlowski]
- Fix host->runtime_suspended not updated on fw_managed runtime PM paths [sashiko-bot]
- Fix NULL deref and PM refcount underflow in sdhci_msm_remove() [sashiko-bot]
- Remove redundant pwr_dev RPM refs under PD_FLAG_DEV_LINK_ON [sashiko-bot]
- Fix unused label fw_detach causing build failure with CONFIG_WERROR=y [sashiko-bot]

Signed-off-by: Anjana Hari <anjana.hari@oss.qualcomm.com>
---
Anjana Hari (2):
  dt-bindings: mmc: sdhci-msm: Document Nord SDCC
  mmc: sdhci-msm: Add support for firmware-managed resource platforms

 .../bindings/mmc/qcom,nord-sdhci.yaml         |  89 ++++++++
 drivers/mmc/host/sdhci-msm.c                  | 192 +++++++++++++++++-
 2 files changed, 275 insertions(+), 6 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml

-- 
2.34.1

