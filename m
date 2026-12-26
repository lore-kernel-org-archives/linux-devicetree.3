Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313939;
	b=Ime/xL3vsiST3so+Dw1R812/GzSGwb/oTrygBCpOBMF54RicR2ew8UHL5Vn6kV7uKSRP
	 nxY10M/GV2NoYkQ47tbYe68kCRr+YSAVrGVd8YK4Ep3rEN8PdFDie7gV4Q+17s79oJp5W
	 y728aVBhY2hzRtKPA4+5Ym7FCqfvKrxeZFHyzRKF/IdRA7smJBtTKwQvAAZ2aLNaWbA/x
	 KEcj+R58n2naaDSc1sJqM3khOKxQ8mnO3E5VgBfn+YA8v/td/Vhh2u2tmD4hhDq1Z7vYB
	 1BBkQHdWBfNbedmrBFHLJbD4hLDhyQcWA6JxaK7gAgotTcgDvyzaRgLh8AlDzIEwVTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313939;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aGN2V9KCvoe9OTJANEDUrAV0zW1l9VG/fVNbyNqjLvY=;
	b=WIk5npXaKuDgHkDLr/g+FWKLXIpUFCaAODbewY1gwA6X4CgzEW0ytdgeH+oHy6dLT8yS
	 GivMEJRNiJLxELb7Wd5AqKZMvn5q4wX6k6RiXvPZpleFZb+LTnMRKXcXsML3jzg/c6Eq+
	 jE0ANt0WE3j83tJcp6prlOxGoqJchjOh+i4sj1intM+vLGWULjzxYK2QDSw5YABs2xFJZ
	 FMtQDDrYKh4mLnj5oi+1ftYsGUDgywe+I4ofc8C61b6iqzNA4JD5Y/qWS5BnlWE2CsBDf
	 GVAmVbv+k6LXN271Cj2QODDU8T7kJAfLM1A2A6Nts00fLWRTaEBLEvpH03pRnBau8zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n/Uf5gGx";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZ2DOwej;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADAE606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 19:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n/Uf5gGx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZ2DOwej
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGues24079160
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 19:38:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=aGN2V9KCvoe9OTJANEDUrA
	V0zW1l9VG/fVNbyNqjLvY=; b=n/Uf5gGxtkeo2L8NSGuIS/ZtNJK+UO9odSr1LH
	uNorzfEg/w6TsWdslQRS4EoKwLRVqbed+xAzfSJCdbgQGgoZUTTHiZPsVefOd7R4
	riVe1QK/HezQnMgySuilO9gUDE4CTH81xHFVGSuG0yLky5MxIWfBoL0sO0aScxRP
	3qb1ctC4wpShDxcH3Fc/YcEEgAgwqcb0rO/WGwb/nj51GCm61F9merAv68URpRHD
	f2zDopXiYqfutfAMhyqVUa5p8XmgfKsBleGR+A1o1R4faYhj8O6iPtkm44/eHxmA
	seVaWWj/69BeGgVA+BMMOxUy7iKEaWzeHL7ptSAeX1DlIh+w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjs4x7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 19:38:57 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f775b08b46so35022785ad.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 11:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798313937; x=1798918737; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aGN2V9KCvoe9OTJANEDUrAV0zW1l9VG/fVNbyNqjLvY=;
        b=bZ2DOwejgt8ylAulzs4+h+0+Mycp0QDkHGNfBK9VWSYQHV+x8XfsTsmHAp2zvxfFiL
         dWH5Vz7JqB64tJAXPhm6nN2GXFoR8YtbzIpqCKzWScxJf9u9xefBP9zUyMSyQn0cPB8J
         ylxEJXk7QlqQJaWBbRv+PObdrinMJ/2cFHBom9ISxEyuIhOjsujVCykm+VpC8ZfvfFGh
         3X7sNkeeSHldJaqVCVT4levvckuICnbv0hXUIHHyK3HVc+6eqSFGo+ovYIVXdp+LmcWN
         PGEMmkCP/sMheXEpT3Fqic+sECBC8iR+ksIirHnc9ByHs1cAITj+L6KPrO32Jq84+cau
         PYDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313937; x=1798918737;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aGN2V9KCvoe9OTJANEDUrAV0zW1l9VG/fVNbyNqjLvY=;
        b=qIjNVTDUwSrVljNVq0GanjJdoRy6Y97eer6NuJ/Kw+9kIlz32qdV4ySVqIz+zSvx5b
         GyM16vPbJ033EjJzfz/zniVM/Gx8JuQtoIZgsCqpmjLitOPJuOzy8wI0gKzYv/BqdMnI
         ty+N481LVCTOGWl7Yy+t3n6VoUtI9AWIW/sWMV2pBsplFY+YrF/hNsIAHsox+Q3WFLUq
         Y4hoQN1W8CyxRDZLfhIMMiLkaMckkUFmLOohjLc0HjJAMaYBViFqeq+sWF65YmWoFTBI
         hsg+d4a6/DyyhYV/rW4tXvhiLT4R24Eaz61Vmk6xFHX4GtqCudBJK9dMoSkUhTk0uA8S
         KTNQ==
X-Forwarded-Encrypted: i=1; AL+hErGkjVfT70f1D7UEas19DM8dgkHvPOzAFKxXVei3X4HVhCHxfdxgL0Gm7qWuYlwEINQ14jFbpYU42vm/@vger.kernel.org
X-Gm-Message-State: AB4q+uHZiLSD1byL18Qhr96XE002xwVxghzX2MBUlMAor/HIPQRPLqbX
	pr9ujBQiMBcfl0N7xHHMi6mQRY0dBgBKTxZUH3XIQn7lboXWQVxcIkC3tjGHYeSpoFzoJ3Bs2+1
	wZr38/+0p+LYD25zTQITTQ0iXeLkbanv3LJEJ2gr9sU+MryAKpaN3H4O0maNhY343xxkFJE/q
X-Gm-Gg: AZFdTZcCuLAYgiGWlFDRZ3Xe6S8nQkHooYL+ZACDxZ9uXeHM3x73GSnd2rfPsglO8Js
	b1Jwp9ZjtlBLzJTwiIQxqHzwlTfx5P1VV+7N1urJbROu1gocK+xWpTYSWYE7i7SDaZpt9z/B7ur
	UxuBol3XPZ5NuloGSstz1M59S20pQo7TjfxowgF9n477UOLNSmLKxH39d9ToZTiTXuLZOtqPnuS
	W7r3fE15eKBz3KudCJ2QPAU3Gd8CZs4e+bqMOAWckri7cqGrfiphI0oEElMObFLpL0LGTzjLgkT
	l0RJ/gK5rw+gxaJVYVboRje7JRr6ISrvsAKzOLVW3gIf6SoSqmcyFicbAdwANLMzw4SbSgxQ1Mm
	qZeka5rO7RrrxKUqT2RlFiVeGmauSaFjG8WDJtkrvfBezeyXW1v4+JsEoyN0VxZnj8klHZ09Oyl
	MfFjGQvCQqDwlPldmSO4c=
X-Received: by 2002:a17:902:f790:b0:2ef:e97a:917c with SMTP id d9443c01a7336-2f771d46ab9mr112794605ad.5.1798313936622;
        Sat, 26 Dec 2026 11:38:56 -0800 (PST)
X-Received: by 2002:a17:902:f790:b0:2ef:e97a:917c with SMTP id d9443c01a7336-2f771d46ab9mr112794495ad.5.1798313936078;
        Sat, 26 Dec 2026 11:38:56 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm73418445ad.47.2026.12.26.11.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:38:55 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Subject: [PATCH v7 0/5] mmc: sdhci-msm: Rectify DLL programming sequence
Date: Sun, 27 Dec 2026 01:08:48 +0530
Message-Id: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMgXMGsC/yXM7QpAQBCF4VvR/LZlVz5vRRK7s4yEdpCSe7f4+
 Zw67wWMjpChDC5weBDTMntkYQB6aOceBRlvUJFKpZKJYDNoasw0NatDxo1F0plC5q21cZyC//n
 d0vk1q/o3792IentDcN8PkH24hHUAAAA=
X-Change-ID: 20261215-sdhci_dll_presets-5bd918aff336
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798313931; l=5358;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=M0PeyS9nb2YKiJXPJ//dBbbC7tJmOYY9uavj556Zqus=;
 b=A7E1PQE7gWaHhz163WbfnGPZ7ycOVx1mxn889e2ZO2EnHtrugXxOt570gqNOf01U/rhKp01Te
 U2GpjSxR+hGAg60BJ7SuKRyLe1OG4zn/3fOGTXvGPJg/zqSZiTnRTwL
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfXyQjX9HxU4CGM
 Q48OsqL8uFgxW9nGWvDmwEGxXpAJupo4z+DHqlQb+jWEYH2NRFDShjegLPFEfDF/mddwCVhtj5b
 RnoRwxDanJhqv9SRuIRbY6RwP1T/Q04=
X-Proofpoint-ORIG-GUID: N_E-hGmSdNmcCXqbSe1L_zdjgmVFSJIg
X-Proofpoint-GUID: N_E-hGmSdNmcCXqbSe1L_zdjgmVFSJIg
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b3017d1 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=v7ZrGHLYKIxG2ym819sA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX+Gy1gl0OWw6Z
 Gd/fAbcirRiIMPQzpfLt+ODW3tVufsyHCBou4WyXXHM44QdP0tpxoLk9Y07JKPxb8jVz3p4f2pn
 Yqxb6FAzoCoJVZe3jqt+3p6HJhMt7zdnX3eOEnhIf8cPYKVbQEA77hJr2eGmgsEd2rXca1F3o2i
 iFl5BLjL+pJD67zURMgwyjXw7bku5yW9BLSIFE3HhkcsTnCq4mmUCrDlLoOqyUHg96+j3Fs0rsV
 Dgt8OmawPK1OSRvhplBjqsb2/FwrEk8LMXwGQ6EUcjTzx/F4AUDqLxFud84XB9sFEfsh4h9FXgd
 BVSisUlNvi1e1nsWFtmASNs66G3EwO9s4XlT5n+CWGvmWOscIJ7lf0wyvAvMnZmvgCLo4ldjFN7
 NQweOPNW6XA2MxwVRD/nAoL46m6lNsArNmUJBwr14b4JlqSbBagCtdYrv7SZDOKyD4pjMN3MVNw
 fSPVO/uhvh3zamAQO+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260078

SDHC instances with the newer (artanis) DLL need a different DLL
programming sequence than the one sdhci-msm implements today. In
addition to DLL_CONFIG and DDR_CONFIG, the DLL_CONFIG_3 and
DLL_USER_CTRL registers have to be programmed, with board and instance
specific values that differ between HS400 and HS200 modes. With the
current sequence, data sampling on these instances is not optimal and
CRC errors are seen in HS400 and HS200 modes:

  mmc0: cqhci: error IRQ status: 0x00000000 cmd error -84 data error 0

The artanis DLL is not specific to one SoC: it is used by the SDC2 (SD
card) instance on SM8650 and SM8750, by SDC1 on other SoCs where it is
supported, and by future targets. As there is no hardware register to
identify it, the per-mode values are provided through a new
qcom,dll-presets DT property, and its presence selects the new
sequence. Hosts without the property keep using the existing
msm_init_cm_dll() path, so currently supported targets are not
affected. QDU1000 is the first user.

Validated on a Lassen device.

Changes in v7:
- Rebase on next-20261221. The binding has since been renamed to
  qcom,sdhci-msm.yaml and sdhci_msm_host gained new members; adapt
  accordingly.
- Patch 1: describe qcom,dll-presets as a uint32-matrix with an HS400
  and an HS200 entry of five named register values each, and document
  that it is used instead of qcom,dll-config and qcom,ddr-config
  (Krzysztof)
- Move the QDU1000 DTS patch to the end of the series, after the driver
  support, and use the "qdu1000:" subject prefix (Krzysztof)
- Use lowercase hex in the QDU1000 DTS and fix whitespace (Krzysztof)
- Patch 3: rewrite the commit message in imperative mood and explain
  why the change is needed, how the artanis DLL is detected and that
  existing targets are unaffected (Bjorn, Konrad); shorten the probe
  comment (Konrad)
- Patch 4: rewrite the commit message to explain that the sequence is
  needed for all targets with the artanis DLL, not only QDU1000 (Bjorn)
- Patch 4: take the DLL_CONFIG_2 MCLK reference rate from the XO clock,
  as msm_init_cm_dll() does, instead of a hard-coded TCXO frequency
  (Bjorn)
- Patch 4: drop sdhci_msm_get_clk_rate() and use mmc->actual_clock,
  which already accounts for the HS400 clock divider (Bjorn)
- Patch 4: drop the SDHCI_HS400_TUNING flag handling changes in
  sdhci_msm_execute_tuning(), not needed anymore with actual_clock
  (Bjorn)
- Patch 4: drop the single-value dll_init_context enum and the
  init_context parameter (Bjorn)
- Patch 4: rename the mode values to HS400_DLL_PRESET/HS200_DLL_PRESET,
  merge sdhci_msm_dll_config() and sdhci_msm_init_dll() into
  sdhci_msm_initialize_dll(), and rename sdhci_msm_configure_dll() to
  sdhci_msm_dll_init() (Bjorn)
- Patch 4: use dev_err() instead of pr_err() (Bjorn) and fix the format
  specifier warning (kernel test robot)
- Trim the Cc list, dropping internal addresses and lists (Krzysztof)
- Link to v6: https://lore.kernel.org/all/20251215120009.3877889-1-quic_rampraka@quicinc.com/

Changes in v6:
1. Addressed Adrian Hunter's comments:
   a. SDHCI_HS400_TUNING flag handling
   b. Use of readl_relaxed_poll_timeout api instead of loop.
   c. Reording of variables.
2. Krzysztof's request for DTS user.
- Link to v5: https://lore.kernel.org/all/20251013145316.1087274-1-quic_rampraka@quicinc.com/

Changes in v5:
1. Addressed Rob Herrirng & Konrad Dybcio comments:
   a. Regarding naming of dt entry.
2. Addressed Adrian Hunter comments:
   a. Regarding parsing of dt and storing variable in driver.
3. Additional change:
   a. Changes in patch 4/4 according to parsing change.
- Link to v4: https://lore.kernel.org/all/20250929113515.26752-1-quic_rampraka@quicinc.com/

Changes in v4:
1. Addressed Dmitry Baryshkov comments:
   a. Regarding clk division by in V2 patchset
2. Addressed Konrad Dybcio comments:
   a. Renaming of parameters
   b. Memory allocation
   c. couldn't address __free, as didn't fit here
3. Addressed Krzysztof Kozlowsk comment:
   a. Regarding the dt binding
   b. commit message to reflect the need of dt
4. Additional change:
   a. DT parsing logic
   b. Maintain backward compatibility

Changes in v3:
1. Addressed Dmitry Baryshkov comments:
   a. Regarding TCXO frequency.
   b. Regarding clock rate.
   c. regarding checkpatch.

Changes in v2:
1. Addressed Tengfei Fan comment, added missing semicolocon
   in sdhci_msm_host structure.

---
Monish Chunara (1):
      dt-bindings: mmc: Add dll-presets values for HS400 and HS200 modes

Ram Prakash Gupta (1):
      arm64: dts: qcom: qdu1000: Add sdhc dll-presets

Sachin Gupta (3):
      mmc: sdhci-msm: Add core_major, minor to msm_host structure
      mmc: sdhci-msm: Add Device tree parsing logic for DLL settings
      mmc: sdhci-msm: Rectify DLL programming sequence for SDCC

 .../devicetree/bindings/mmc/qcom,sdhci-msm.yaml    |  22 ++
 arch/arm64/boot/dts/qcom/qdu1000.dtsi              |   4 +-
 drivers/mmc/host/sdhci-msm.c                       | 254 ++++++++++++++++++++-
 3 files changed, 270 insertions(+), 10 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261215-sdhci_dll_presets-5bd918aff336

Best regards,
--  
Monish Chunara <monish.chunara@oss.qualcomm.com>

