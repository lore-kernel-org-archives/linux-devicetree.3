Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129698;
	b=NRujXRpG3ggzCXSrUjgxjwLHlX4+IbAosdWMxUGhcVyI75QnDoe7muu1fdV2Zv6iAUGO
	 vO8lv3MiXRmsCzZQ8MgFALvfPJGVJPJ2bCURUpdKBE5sGy9VjPB1IpDmq9MFFE/bOxZgM
	 jUKIRzhXHl+5l48ARalSH7C078NGe0w9Kpa0Z59eLpvTULZuaS+tLPWoaTZ6ds1/WArVu
	 u9jsXTlQNqdbSicdkMb7GVg4+qLkmlQkJ14KgSa9SKGE9+n/PxOTZF90SCyg2mWM5zERj
	 aAX6BMfFNOkprFatZbOFdmRQHgiWDuMyrTeilGTaVov44pfoPhZ8RV7CdgCmneiPjRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129698;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ison/NYUvX1FZvJluEIyo46eTu9wPsXeZTymPiAuZLs=;
	b=up8f9sl3alZrAb60IeWJRUk/4ah8LKGZr2PMBCkFqO83dK7VwywIYnpQeI4IIVmLd6e8
	 fz8PMpd+hnFuDC4GApaYQMScglR6uxDeOLBBgwnV71OHrnW/aCG7Z4XyNz4ZXIv6b61zb
	 JowCSoxNcfW8klNFxIZh3cHtyALG1UlvK2rpPIvkMia68Q2SVXWMEKiljhdBYKJtPEthi
	 DPgE6yLUblF1DeK0HxYmG2+ZGtnngtqh4rz5Ba8xhnkh2I4OIQzUAvAwpl1sqN5bvqbtX
	 CHAWasYKhC230/EwCzzIMxjm35fZGiSAGnv9Wl2JUM6uuaCGD7E4PoWgYLTSd/CanCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmKOtKbW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cV4uc96Q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA25E606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA25E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmKOtKbW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cV4uc96Q
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQAYB1722911
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:54:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ison/NYUvX1FZvJluEIyo4
	6eTu9wPsXeZTymPiAuZLs=; b=dmKOtKbWjcNNj/uwEu5YdCJBWT4tAxXOKvP79o
	du/Sx5r8brtfFpzs4czPLi/6ULXfnFl9WB7R6JDQ8URJYgUIlmxfq1U0Hlf5dtEN
	2SLs+Ms0SpJGTw5WxF5VUqBIkyPjFl9uzMvXBM7oG3671i7LCxg13qUAVTB7mIn1
	cbSAeYp5/EQ95VAxY+zIV/ewDwLu19cIG/qUoM0VNQHmK3OnKAG+4MjxtI1VIRtu
	VsQD0+0H59r9+QyWZD2x9scY61QTf4OH4y1ovmMVL2ky1Y7fR6IPJ80bM7wyo1MA
	zD0EHPA4TeEQPWsTWWVDODT7Pu+yPD1loHhQ70k/6aMEnx7g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhgmy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:54:56 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so3713951a91.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129696; x=1796734496; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ison/NYUvX1FZvJluEIyo46eTu9wPsXeZTymPiAuZLs=;
        b=cV4uc96Q7NoZK46y+KEWO87aDhTbYpevsRUpcG7/crWTHPUmZmX6ecpOy8P7nSwk0s
         cxMGdwqvDaPRLeSt2DvozwJ21CVbyhXPlX5HHA/8w6hn5SS24qzgzuXEbe4l2Ea9ZJm2
         a7YDlLLRm2SIOIrAE537hpi53jl+93wHlLdiow8cKNnZkur43rOys9cFsNYAO3SS49xl
         WGDobm6XH1BnFOzt9agE4BiZeuNLIkXte1KNIGiNV2izphECxAusUi8o0mMJt2fAkxqS
         rIM18VqvYkAvWu6IbqizjtKjy+h9ox5IVoqp1Grhbf6VAfzCJIFK5s7HaVOnGwewL1sB
         vVTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129696; x=1796734496;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ison/NYUvX1FZvJluEIyo46eTu9wPsXeZTymPiAuZLs=;
        b=cJkar1EFVqEoE0JmpuOMV1azSXJb336OD3atx3ZptlSPjMZqhPdMCQkhPtAL3stcHW
         XmFgsyo3P2h12qNaUDQeQMiQwTTChzq9cx0zrHp5vJmMQyQACyq53befPsBn+hsmJ1U8
         WIq0RyYuaGAegYuLMQ1SC525ngi7xSFDhMG6zjond8TfBw2sV1Q6Zbf4H6FCL24KC82T
         fLfeUL1wqWUNNyjIJnrqzwZUeJ88HP6S/lO8IOLm11Oiv2Lp6lslOhyRWUWSJQuV0Vyz
         5nGhF/rNF3C930MjF9BQnXcyOgN3b2w4c5D89k6LlkHVWIiR65NMSlEO86SEsZrt/hA1
         RJig==
X-Forwarded-Encrypted: i=1; AL+hErFpt6l+n9ncLLfGAEN+v6siOo2lD6id7AIUoFRA2Hrq1BJy5aNdx0sp75rI9ch0N9fz3GFUIiMAKNo2@vger.kernel.org
X-Gm-Message-State: APuU4Z+AP8kFPqgj2OZ91KxWJz6Ijh2rAGsXX0XVdp7Zv8bdVgn3K309
	pk1mlIT5V5f8m8yQxuI+YFe4P5KHQuDgvcZzczXUu0gqiD6LIDLlRc9rmY7l01I0zc51O/uhRb2
	NSTvNIJtbZI6YjZHAKoDiHU9+lhHAITMm/Y5bC8GwoNJVTlrKhQV6S6DW+63cXxp4
X-Gm-Gg: AZFdTZcRl430ynIc5+9TukKztqVnagbpSN56NXCzgXA/9feLX8A1BTxShsJaAh79U88
	d30DPcvVkzbt39pJKhn8UpGAL//t/z830oosbO83p/UjpbL+WxerH0ddmPCJmVCSQVaisl4VsyF
	QUxMYMSM6yUuoA2w0G/+39mi7S69OCZz7H55R29JnuK2TOAnLylSrcfUCKqPvbM6hmE9F61GNAX
	JfJ62BdrFBfs0uGjyHZGlODo5HQPnOoNK71yWMUv5qGpU1iQyPiex/5J2zuECybtiII4jOxTcZu
	KJK0fL8vqmEzVxtC/thOkDWNNcTDdWljQoGNr+DDcgmJh+sxLnYZLgEYULCO2PUMmLnkXcCxxsT
	wEQYbN3tkanZy1gnLXkRq4EG9THxVs2EcD7U6x/r5IUdTrEwdO1BBdtibQUNNbqYIHGzlqfLdJ+
	1ef3Bct18=
X-Received: by 2002:a17:90a:e7d0:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b41c8d5a52mr35102114a91.17.1796129696131;
        Tue, 01 Dec 2026 04:54:56 -0800 (PST)
X-Received: by 2002:a17:90a:e7d0:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b41c8d5a52mr35102097a91.17.1796129695623;
        Tue, 01 Dec 2026 04:54:55 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb1b66sm59601135a91.1.2026.12.01.04.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:54:55 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH v2 0/2] arm64: dts: qcom: Add PCIe support for Nord GearVM
 platforms
Date: Tue, 01 Dec 2026 18:24:46 +0530
Message-Id: <20261201-nord-pcie-fw-dt-v2-0-fde9a08b1385@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJbDDmsC/3WNwQ6CMBBEf4X07JJuIUg8+R+GA3QXqVGKXUAN4
 d8tePYyyUtm3ixKODgWdUoWFXh24nwfwRwSZbu6vzI4iqyMNgVipqH3gWCwjqF9AY1AZY0lF2X
 e5EbF1RC4de/deKl+LFNzYztumq3RORl9+OyXM269//YZQQPikXRGTA3asxdJn1N9t/7xSGOoa
 l3XL5mNqf3HAAAA
X-Change-ID: 20261130-nord-pcie-fw-dt-d8a18e684b42
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796129690; l=1567;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=4R/HuXwsAO4pkd7veN5cBdZvmSBjY7UMPoHnuxkRkCU=;
 b=KTuxXUDnoj5BV2uK8+CzqKkdlYuFgRF+kJB1FKD3Baa+LZfifnBS12JmsHTc8/9uRWOss6ucw
 4MPyBAXK7xMCCmGumyjyr8nwG38yyJdVeFnaz/PpILfgKRJHUlbDZY1
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-GUID: _vHRQuyOlcLnngYjgwAJNJt2z7tqV2m3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXxz7kD4Hbag+s
 wM8ePMbs1nGYRjZfj4fGnALOqyByRm4/nhjarRyAxBHSG/m68A17woHwcH75fohjyvHfEydVufK
 FaQe///77HJdCQlpG9ugw768qba0FFReDc599WV3ycphqOlhDDIRIQkkPAG5D4mrb/3cQDbgoJw
 gVZYuX8jvp9VNR1CtDGmMe/V8t4iq5yVKu+3fXcPmBdzTZnzaDeHEUSV7ymw+cEG0Me7krHGYRa
 U+mUL+Q7aeot2BbX7eZZ4OLc2pgfO1+gJ5TeTkZKvDPfpo0U9OpuJiu1bfdFbPZ/diXY1Dh3/f5
 cmCkaw28nA+iTBOwPP0DTfcq76OXxOS0BWaKpEcstPA4waZ044qBSptI8RoiumMobCjzFyhZIWc
 S9MjtWIMeeLqCoPMvuVcxPDyIkq1688l8NG/zGlWDi4a/2DPVR/OJiwBrQtS8CdbqL6CaxM2Kkx
 oAG3r8h444q7ba3wh0w==
X-Proofpoint-ORIG-GUID: _vHRQuyOlcLnngYjgwAJNJt2z7tqV2m3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX+KPW1EpR0/Mu
 Dk8EbtiS6TFhExR7qWWTNpsIhIOUJjrs/6x1dnzdxz5EHBLMCjKsq/tR0/Hv6K7XWHYg8azQBw3
 tRqlAv8Ji/J2w4vPQjzRkmr9aGRTlQg=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec3a0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=E5eVi-bR_aSOTfPJQPUA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

This series adds device-tree support for firmware-managed PCIe
host controllers on Qualcomm Nord systems.

The firmware-managed PCIe implementation is compatible with the
SA8255P PCIe controller and is accessed through an ECAM region.
Update the PCIe binding to describe the Nord-specific compatible and
the optional resources required by the firmware-managed configuration.

With the binding in place, enable the PCIe controllers for Nord
GearVM systems and expand the SoC address translation window to cover
PCIe host bridge resources.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
Changes in v2:
- nord-gearvm: Use PCI bus address 0x0 for the I/O space ranges of
  pcie0-3 instead of matching the CPU address (Sashiko AI review).
- Link to v1: https://patch.msgid.link/20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com

---
Mrinmay Sarkar (2):
      dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord firmware-managed PCIe
      arm64: dts: qcom: nord: Enable PCIe controllers for GearVM variant

 .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 15 +++++--
 arch/arm64/boot/dts/qcom/nord-gearvm.dtsi          | 48 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride.dts             | 16 ++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi                 |  4 +-
 4 files changed, 77 insertions(+), 6 deletions(-)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-nord-pcie-fw-dt-d8a18e684b42

Best regards,
--  
Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

