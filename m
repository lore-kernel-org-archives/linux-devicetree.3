Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737566;
	b=2STrkMJHQBP9xLcRgIBmd/cvlNWGZQ/+3BuQ5XH8QQt9smkJuY5sb4MWHkRE/P0IDjwO
	 Uv7Y85bB1WCjLxynCXFhB41n5psvjn4qvnHr4FIL/ZSs2+InWprNfN5aj39NiURlPeml4
	 ig/fdD2D67avBct7hOsi+g+H4B3YlU8a24W7/0dTruqcqP1KZ5YzETJEDHPGoO5Xpch1S
	 OK3saW81ZFo9fPsPvE14eZ6LdFo57awC2XryIZFBRv/DFsd6i78UWkL5sIp+2lCTIskJ9
	 uwS5CaPoNot9BpqGTTetusr8hW4neGP8L0BXm+DKEB1kfDDvJJquTVrCIbqPAFH0CrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7cRxCFF2n8LOyV4RJBqulQrOymHL3bSvWr1zX4LJ5LA=;
	b=dQREo19ywFqXzo9HTuDMRUBeIm+xvs4W0IaQbA+QD0gFMcTTF2A66NWTAsUctSVu7b3i
	 2XDpWWBQMxRXkoYjktjI5exW8OsBLajut/hed1x26N+zPSfZAHgoTK+8t7iIB7b8Vhwip
	 cKuJOIe0ElNgY7K747IABos9Q1gS4/lzA0QyUHT+LJyAHMZwkq8OPITELswoeB/sFzWP3
	 uWxjutA5bImCIw3beWqlqNsV0kqim07NvTgLsWOfovzcPHs58COC9V+3hYiMQet+9FSBd
	 o8xzZyyWxpGk5PFifYFj4O8D3Hjgr/AxjwV2XDvAEtGU/UBxqwPGqoip53XHHGfoZ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YrOiqtwA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OeQPcscE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A0D606A33A
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A0D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YrOiqtwA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OeQPcscE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBGgm3560019
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 13:46:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=7cRxCFF2n8LOyV4RJBqulQ
	rOymHL3bSvWr1zX4LJ5LA=; b=YrOiqtwAWb0BivFuDOWQt/YWEfJL04ApyJDwWU
	TYY5/j4B/a2/qYVzLBDwIplZZBRK+ZFYXIQ+nQxzTtRuzkkEqQ3pAYZ9WvhYIJM3
	/tM9SnD7QWqXk7m4z+9RRexFcQAENe8eXZ9JUzfCVKRqyOB1QSgMOxhdA/DK4UhR
	ffkE/Thu69N2iYmoI26NV9adKswcZetb1Gnu7WpljvBz4vM4HkDYuyrZXhFIqlVb
	2XQ7MP59TWQRx1WVw4Au56xaT0JH2AyRiV95V+1tGDtl1Dx9d1mZRar0NAXHUVVF
	pk1pn7Y4ltcOU9KxmFSibma4t+gw7CyyH/Aphk1HkzbbJ7xQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n94t6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 13:46:04 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1405fb451so1625268a12.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737563; x=1797342363; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7cRxCFF2n8LOyV4RJBqulQrOymHL3bSvWr1zX4LJ5LA=;
        b=OeQPcscEnHh+s1tLVliX0CpbZj/PZ0tEDanU04xFC3QyDc5LLJxYDGX4oTlV7cXRZi
         useUPqvU6G/K5h+1XvZHn/E6mEXMSVg9/apFQRCA326KF3SycYHaut1P92sfPckoQsfa
         n6S7LrCuK7v1yVJSu9dTNq+xfNhT+YH0xHgC/XK/BEzBMkgzsTs/zkqrQMwQcbc5unYT
         uYDWMwSjA3uB4EDYf2MDBJBNho90QFVS71+SMJuJDHVoirWZxIgaDdlmBZEBBLv1GXtT
         LmE70ObxHJtv4z4Tcg55lmt3Rb7UJa0yvAiCVPNY5TTJt12PIbVeSFa9p2WKbzs/qbWR
         qLyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737563; x=1797342363;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7cRxCFF2n8LOyV4RJBqulQrOymHL3bSvWr1zX4LJ5LA=;
        b=KFTnD2CPfw3rBoJGr8S4FZkJW2BS+FQURQHUPHicYxnxyDj17w6iJ3xlShJ9XayITt
         6Hz+PtOcb4x+6yGGvKiLTR7YUsfNWG0P+GQYgr59qgWu94KzjtC3yisBkegaWvx/rK/Y
         P9wn4mIgfvBtsxcG8FpyOwYa5/38JzrFTpvoYdcirOD7BL2u9Q1bjPztQpLTcs6sS0ks
         HQ0VRNKB/nC09xlTiXVIGT4xMDxxOdV8hfCVNLbcmbyStd4rrW8NuhoaiiK03DPjlNkQ
         To8WUPHyBY+NKNfHpcyd4BNXFg3WOXNqkHUKidTX8Hmdx2RNBbWwe/IgEu8MLYpMt9+c
         TyqQ==
X-Forwarded-Encrypted: i=1; AL+hErHU6qVLoCnL4OwY7N0k69R5k/g1e0XpeprX8v1jIZDBS0YyA9mrzGneiAGxzRMzsbIyfRRlgyLTwyZQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEdxBKjOYtNzXB9Abk5wPsYJPGJa8xm2OBpV//kIKjH8JwBRqXD
	1zIvMJGiwT32EH4NjvWHDGswjznQF7DRFPFMRmNY4+rfd6SrAKVDZd+H/ivXn/VhSM3NUF5VcG2
	mgNlLeZD8eUaTrIKke62LtbiF5MCal4F5Uk3KI1q4MAuCCaIiY2dOas/DIxwybM05
X-Gm-Gg: AZFdTZcKwzHF3KyJaoqFIoymQJ/GBxew5Va9rfbLCo34F5lpKT0fvLlrkVQPXtiLj9Y
	GirMGCjp9wL+CxLFPdSxC6vKuwxGwShKmkia720teNQC8U0qItqAcvnEJkOaNW2Oaqdap9zOOfk
	c47YPWl8capu38XgHn8Xg/MQuk4QLhJ+Nw8sas/jUCqV+FZnKNGN487e/AEtn6Rz7StmKLq/RC1
	k1W2qRoFWaNKcilxD7bUvaw4+FxciKpIu0dKe9rB6Oz0ACjscB5J/1JX3H4AEWtSvSgFjEDB2JS
	UN6pEH7kWd8e05q9b1OeSQ5Sm3ZIvSjxaPvdp7Ikqu3W8pWNtS8wqiqFv8KODbx/RoQafkMZG0S
	bxpd1xzTHF+tqGqn8Q2EdBGSvFUv+KSDJg/LeWhSmLyI94f4n0lvo90EkgKqUQLtvN3A51mTC0Z
	KKb8ilCws=
X-Received: by 2002:a17:90b:4ec6:b0:3ad:1b31:92d8 with SMTP id 98e67ed59e1d1-3b5e066c4fdmr11949608a91.60.1796737563281;
        Tue, 08 Dec 2026 05:46:03 -0800 (PST)
X-Received: by 2002:a17:90b:4ec6:b0:3ad:1b31:92d8 with SMTP id 98e67ed59e1d1-3b5e066c4fdmr11949581a91.60.1796737562745;
        Tue, 08 Dec 2026 05:46:02 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd406afsm4692217a91.12.2026.12.08.05.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:46:02 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH v3 0/2] arm64: dts: qcom: Add PCIe support for Nord GearVM
 platforms
Date: Tue, 08 Dec 2026 19:15:54 +0530
Message-Id: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABIKGGsC/yXMQQqDMBBA0avIrB2YRgjBq5QuamZsx0Uiia1C8
 O5GXb7F/wWyJJUMfVMgyV+zxlDRtQ347zt8BJWrwZCxD0MOQ0yMs1fBcUVe0HjrOia2NBDUak4
 y6nYdn6/b+TdM4pdzA/t+AOYyFptzAAAA
X-Change-ID: 20261208-nord-pcie-fw-dt-2c683d0d60b0
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737557; l=2125;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=aSwxSfVl79B7MqFFr2ATl3CG2dJnaJInUPxd42MVZwE=;
 b=5JOHjcT05L755r8A8JVSs/4cLGwN04Oi10gou54+KhPZE2xGKTYHI7nwIC2x52u9dkUadQI4h
 NdPa/g291NZAg5G6X8KyutA6VT9f8aHSffYOsKsFtx+Ki6lB82CbvTj
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-ORIG-GUID: jpGFKIF_liww5GlQ9G4_1fLHtU8caiwK
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b180a1c cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=QN75CjHGRuF__t6-RjEA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX/Al1Lk2w7Kze
 g5LfOBvRAr2suRtR77DoHx4dQR9ZJ9EkK5Q3ehx7RnPe/lAGjK/IGjKI+MI8Ir5lle5/9uo0e4Q
 KRHAIAym8VEtJwCtZVk0tIBjyDQiR/k=
X-Proofpoint-GUID: jpGFKIF_liww5GlQ9G4_1fLHtU8caiwK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX2qzs+usuFlG9
 9aW0NWE0avqkDrlJA98gNl2VBXQ9RDkS6//tjtG64SdWBroRaO6dXea0Pg+jH7KkRyjFiOJwR6D
 Rcy/qNdBG4qJmb2c2TkX45b7upc63CXkvLqBfGtqHEI1LhRu2T2NGee+bLAd4igqbcCwpSuc79P
 zj5m6wfM1s8XiqTRHeV39KZnSsCVSl7fWUhfYoJIPUJwehVGmKZz4UiDtjY/XpFALypgvRd9SRB
 GYeEg5s7gmcKheDrbbWyztXY6ndE/XVX3G3VwSFhmQhX0Z0OGleyEVcULniiUCbgufW08gUKQZw
 tF+yXZv1avSijVnvYiPFwKU8DvdhDty0Cx/mG9XgqlQxXZTVFn1yvvyvvnkaM5RnUNDTybbxbEY
 cXb969w8FzrEBlwYYP/VX0VSHONEjPGDky4//hjGIY8u2v/XA1eC4utN3JGdJ+2e+a6A3Rq9zRz
 jCBME9WIPN6w343sNsw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080047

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
Changes in v3:
- Drop the per-controller "ranges" overrides from nord-gearvm.dtsi and
  reuse the "ranges" from nord.dtsi for the GearVM variant.
- Add the 64-bit prefetchable memory window to the PCIe "ranges" in
  nord.dtsi, shared by the embedded and GearVM variants.
- Drop the soc@0 ranges/dma-ranges widening, already applied in
  commit af534dd07eb7 ("arm64: dts: qcom: nord: widen SoC bus to 40 bits").
- Rebase on next-20261207.
- Link to v2: https://patch.msgid.link/20261201-nord-pcie-fw-dt-v2-0-fde9a08b1385@oss.qualcomm.com

Changes in v2:
- nord-gearvm: Use PCI bus address 0x0 for the I/O space ranges of
  pcie0-3 instead of matching the CPU address (Sashiko AI review).
- Link to v1: https://patch.msgid.link/20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com

---
Mrinmay Sarkar (2):
      dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord firmware-managed PCIe
      arm64: dts: qcom: nord: Enable PCIe controllers for GearVM variant

 .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 15 ++++++---
 arch/arm64/boot/dts/qcom/nord-gearvm.dtsi          | 36 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride.dts             | 16 ++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi                 | 12 +++++---
 4 files changed, 71 insertions(+), 8 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-nord-pcie-fw-dt-2c683d0d60b0

Best regards,
--  
Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

