Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985831;
	b=c9Rn/wmbuaYIA+0mtr89xssxID6wdcqGAN7KUnsUwNyA9Xn09TFEjswaDs8WasFrCC/V
	 H9R2WPukge1evToeeDRQGjdeJ61gCZplHdCXCSte+d14eDzASNvWEUNYQrVehlwD1dtFe
	 9ySd+aw7TO01qrEBjuSrCZ/7XtwtOOucjoushD9DZezf3SZ+Bofq0rG351hGzYaGDlrvY
	 tyzREnAnD8rx4ucKnJeQlKqwSHoax+DSBm//m4Rq5aNPHwrJ4qcBzRgo0b5MscS7WY4kQ
	 BWwSGQx9PobaoR8IilS/ESVDbN9H6+mE9+bQjn9l7qhnpp+gDaicyiYOPufSZHTRIPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=F14yY5aQVTgNB5qZwGcSTWsgBEnymKjM/KindYp9+sY=;
	b=ckgRHg+cH7LcHsW60HjJSIENxYnv8OGdEC3H8pYminAldcZYAb4aXN2pFGWWdG/pDCj1
	 Ls0+/02zsCJHKPF1++jOv7uv6J244EFgTuWoRsVG3XS5GfMEkFGCYYd3Yds2835w1wVrg
	 616gfl4pEnGhdVXPtbjMWhl7f8W0qGX9BsePOIUKRCa8spmjJ9EFxchGPtZa3rAeU/evF
	 2TOKGUDcgh888VeBevE/wZ+30bA9dASQPwistZQ/xTtsGnp2eQH8Lnw9BXo/Adj4La3mu
	 5OHtUzPvJCGR/j57H2lNubXQMXLGEbsrDXStWDzXAhMUYyPVyvqBZ2wVJM+YN+kzSHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7qJji6j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fS7R60/1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B076606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B076606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7qJji6j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fS7R60/1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pDq81483945
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:43:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=F14yY5aQVTgNB5qZwGcSTW
	sgBEnymKjM/KindYp9+sY=; b=p7qJji6jwTuX8gH/45N4f+W+LaUOpCdP2hXdpE
	BMEi4+n99I4MnI76QT9P7tynDi+DmqlBgCzJw7K/cJVQmEUnTgFzl6TJ5NV1HFfc
	lADP0NxtmpMONTffpisQlrhljFcZAeG0ZcPwlRdnlPTHv48DPSSg6OATQIlMLSy6
	sbLusnKf8AYm/N36n5xDYm1AZULL6zDuiNK8vk+CTWby09UHeIKy3dZrD0PcY98I
	BxYGbZ8AIHZMFDD80ZVgon0wA4/ViT7i443GsEThW9xWFZv51wDnZrRBZzjZBbpS
	ThcE5UqNB9gd3UjsjfaTZ0wVf5cyOOLMssuWoBKHSc2iHhZg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgwqk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:43:50 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2edd25534afso9710835ad.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985829; x=1797590629; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F14yY5aQVTgNB5qZwGcSTWsgBEnymKjM/KindYp9+sY=;
        b=fS7R60/11wBDwPE3RPCeDwZT6tEeNqc/unmMGpYkunM14OdUL64SK4fjEPTwIaMhsq
         l8eyeKAvtRmVUpoWnx86ybaVWGl1B9oWTrdHP2NXnjlhG7nbjiN3lgmaqUJ/sd45IwLD
         iuJ+IrdQECiiDSCOxYeDMsAEvmCi81O4NgfsjUIaA5zQT0DbmYPbRDm3xb1mk/X6DF/y
         y2hQy3n8U8PdcSei/gZcZR+DvyvZiR7tsK/gdIcz6wpHPUkTfjBV4/9RJacztffRxKAD
         XhOHVxBD2D00Qq/MC81JUQ3xq82ofBkByKT51Ahny3gEGzImrGLrjsCbXsoeJo34DxdH
         KLAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985829; x=1797590629;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F14yY5aQVTgNB5qZwGcSTWsgBEnymKjM/KindYp9+sY=;
        b=TXRQCylIcbCaD/XZSC67A4aU8KShTo+iPI2rzS3Kl1MGFfbiVKhw1mp6PrOPGxCLv/
         zCQfrmfPaC7lLYhJEyWL+3jAeT3SF5R5X1R/bgrPD43Fq58M5aCD01zUH/SUSbfT821E
         MlfPSxhtjOjgDPMoLKkZQRL8kda3G1RTUrmZ+MbH6WPj75a8kfZ8ryaFH+eCauMwFsN9
         pgPR8TXagXllFi9jIPRFtbh/VceftjHQ0u3vsPVcCmEtAsu4b2LgsY34sAmaoH5Ectz3
         6MgnKKgmJPHThJJzr/K/nbW/c6IAPzqkC4/rNcheekUIOR1M74jSIIZC/T2+oVhX9tkL
         Ekrg==
X-Forwarded-Encrypted: i=1; AL+hErEpqrIWjRAS/61AWQOX21RRGWiwajXCg0Z0nrk5lm3my5hR9giD0bvxU5RaNWyEog8JKYar5Rkb58zW@vger.kernel.org
X-Gm-Message-State: AB4q+uE3EKwX3cmrbhSc8OmruuN1vAf8L4+iXJQiv5gUuYD0H0ILQqZL
	Swxo0bT6Y2AzagDKnPEvH5HF8e9r/9vnvFYqMKaeKXvM0QCuru0bs3uov4L049wqZZzZ9UWz95i
	C95Xj5dJRr2cUdJjdlfy/ub7RS/HFRU63Go9CGiGUMIBdCDaXKWsVy7GTrgziS2qm
X-Gm-Gg: AZFdTZe7U8p8767ZAc0CBzgd6UeduAzxUnDxdfTYePVunMF6vKGX+exXJQGDzQLuL53
	8A0SdI1UW0Ny86pJs3wdeNIQzOwiPbQ9XHRTJLbXMXzpBX4YjEQWoMkuiDx3jkGNosmNR6LKzJg
	34mVWJ0rimbRrQF3/Kwoh7vJ3qSNQpvyCxmTLMUNaoiVkV/oJ/Ur5oyYxjxSjzYw9tRo73v2hQQ
	+40H5QYDkQ0Ih3Ig8dOQWegjX/WYxEBNZOZjsJ23FpE2HSoEYr/WJ81clwZOuxuPA2zULUFYjil
	geuKRJrcW/wzrHTSbr/Xp0wRPRoWDqwgs+sdpTskhzQv81y1zXh3UDrjm+eBhulPNi72eKRvKm9
	IgZCO8wHVVrsg12dpmMMDwVwRl3/ahnpJo8JZDMQNXdyifb+zA84wQ8ueiOnvqXJpFWURYO9BjL
	xPt9fKHO0Ix2oxnXe1YQ==
X-Received: by 2002:a17:903:1b0f:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f47bc8383fmr20636995ad.55.1796985829195;
        Fri, 11 Dec 2026 02:43:49 -0800 (PST)
X-Received: by 2002:a17:903:1b0f:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f47bc8383fmr20636695ad.55.1796985828719;
        Fri, 11 Dec 2026 02:43:48 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ab420sm14648575ad.61.2026.12.11.02.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:43:48 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH v4 0/2] arm64: dts: qcom: Add PCIe support for Nord GearVM
 platforms
Date: Fri, 11 Dec 2026 16:13:13 +0530
Message-Id: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMHTG2sC/3WNSw6CQBBEr0JmbZN2+MYV9zAsmA/SRhicBtQQ7
 u6AazeVvKTq1SrYerIsLtEqvF2IyQ0B0lMkdNcMNwtkAguJMj9LLGFw3sCoyUL7AjOB1HmZGDQ
 5KhRhNXrb0vswXusf86zuVk+7Zm90xJPzn+NySfbef/uSAIIqCpNKVWZZhpVjjp9z89Cu7+MQo
 t627Qt1xTo0xwAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796985823; l=2444;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=uWqoArdK17v9MFpO5XNz3ageHYLhKMs7XnsHECD3KM0=;
 b=sQ8JYlQT5sCxuyYypnkwL/qW5UnToKb1G/JD0ZNNaf+02SMFGQSExHVNY2nIr9xws3aVBcCQt
 P5twvYBg/9sAxg8xeNx7G3RWbWfIivWTlMOzn1MQ0JC22F5KMEM8KIF
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-GUID: oqcRiGVT_sTDnl7hIRXZ0hhG7JE6IsE-
X-Proofpoint-ORIG-GUID: oqcRiGVT_sTDnl7hIRXZ0hhG7JE6IsE-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfXwRzDMPY4vQRE
 Tz6+tMaL07MFNxCe5rWsDaolTxJZL1RmDS7/hZ/qmSmX4+9mEW3DcSB4C0Co3Mim+9rHGMlET7j
 d3vkPSoGYsfsqoYeTcPWoHzEYJggofvsTP8zDK90sWAJIF979kYVGVsR5GTmIMQeiK25bVlaQO8
 nLplut8tZGR2kPkEIk5cUXY1RguRA3Eossi8vGbsgI/KYGXy8obHO68goeCVIIcdtmKscuOvU1a
 kAEPcJ6O74HKfai6gmgcBs0gTrAeReiror/t2PxspzWJ5wJ7fOtP3f5n3HTWtzKYJ3SAr2NB95O
 E3NqUGKZfLmCmAHnUto+b34kl/P+6TIWBIlyDY7v5F5B6WivVS+a9nw1zk7N3pyZLmZdQySmFAl
 UOdYDQ4EZ9aUPaTI5oJwJhQYLszQfAGU2CKVqBTjWQU98/eN4SqO/QgC4rMd6mBGwUmL4VhnxSV
 Gge9DXOyvbvKmWlXTZg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX6u4vOndGtpGO
 rfc2NaCEHwL96cd4p3oBCQDDgsWX2Xmiqz6wz43YeOu2qK5tOzMQ3PUc0DzMbPkOgU4X/2NiXqy
 YG7tsDiEBOm1wXGPni3sDEz5SV6VQvM=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bd3e6 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VQxoK0paFTOsteqDeRIA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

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
Changes in v4:
- dt-bindings: Use "qcom,pcie-sa8797p" instead of "qcom,nord-pcie-fw"
- dt-bindings: Reword the commit message and update the subject.
- nord-gearvm: Update the PCIe compatibles to "qcom,pcie-sa8797p".
- Link to v3: https://patch.msgid.link/20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com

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
      dt-bindings: PCI: qcom,pcie-sa8255p: Add compatible for SA8797P PCIe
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

