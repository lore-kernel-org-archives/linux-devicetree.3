Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608592;
	b=xErX/UN5qkmvuPewDqDEwcjtH0/aw/WjeypcVOqpsdw7og8h+za7odeOnP/LSAsWM3xw
	 3qH60wDoHG86VXCAq4w+L/3I89tUYA/x5mh2iZwed0SxzCBR/yOyKStcom+wmuUYufUln
	 4a3iaTDqoNgPw+VZh9ts19s1nYAQNLTym9Iw8MIsG/SU/ef7JacLfGPslAY787S6T6XUM
	 BMypyTrfpRe1aJIhGcn5RWs5EdvytzHUgbajK8oQWsFJokPww45HjhgFS5QHSIIRADk1I
	 /YzNPEdKdOkA6PqiyJisQCMYgXt//YpP80rg/5TF08awdVc/L+IVH5wphTkz4OUTJOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ajtzek1gC1GhiAS0pxnHUzzHUZ07jM0ELPQun9DMmok=;
	b=QJlh9ab/DRN6oeQJchv3k20Djb92m8MH+m7A9wvvbWMMLOFhW7FkiagGd99/PlTDNj+H
	 GR9OxOrPJpc32yCr9YUsBS6gmhiN4CJvSnQv4Nhu7F0mlZyDSawp/4VZtWE2PMFoZF3XB
	 Jhv0u7Rg04biFgqMNliYtIBnJtw3XA6vjhBLZ+4EsKVi8U4uR0F0lLEy6xupVwXDPp/a7
	 OmKvI8KTWpDyIsETRM7FypGnTRf9yuu6p9Ql0Av5ozjYGvsesgDZ1lrc+yhhs2jhhkKAi
	 i38CmKPCt7/qdamZY7O4y0SXsDQu907bfXuZ68vj5XhDcbL3kChTqQsCZcB09kHCJIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hj927/Jo";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EixDUKdN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3F8606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3F8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hj927/Jo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EixDUKdN
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEc5wb4130252
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:43:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Ajtzek1gC1GhiAS0pxnHUz
	zHUZ07jM0ELPQun9DMmok=; b=hj927/JoiKApxsh/jHSQcXU13veAinMJmyWVbn
	zlPDebZb30Ssuotc+6SalSpghNxzX9APFaCqbnN+hHeLnWnoW5e3wthPW3MRd7xQ
	Gx5iYmxQoS46UwcrYCtqI14ixCpYWRTxKmQhNCxdexihVlCVyESLJC1N7INCsGM9
	1N84jZelAXdvTrZZSQAGob7VDf440fuDS7gGxuYgVariyzF2+suDcAsWfbs13Z3J
	g6NOcM6imjTWoNTwCkoKBSZ7kaBu46FiNO5uPWVKPlqfUibyJHBXIaKJc65pqS5A
	zzAIVnHyEe3G72cDwxQXqprMUaHfIDZUKm/Jh5BNspMFx28A==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyeaa5gq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:43:10 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e119cacab1so1476175b3a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797608590; x=1798213390; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ajtzek1gC1GhiAS0pxnHUzzHUZ07jM0ELPQun9DMmok=;
        b=EixDUKdNUZT7Ys5P58IqvfOnsG1x/2Np3QPWWrAA+I3PV5nnmZYYuC9fheFwUoyXNk
         pmN9XiZWa9VKs2PV9EXrzrhKkYWunjV9yQYWpgR7+j/f9TInnv8305dP2l4dVnfWFbxQ
         lVmxxd4JP2C8KuNkjbFwiBDY2ZVOaZYI7uwuqFeEGTVH+p3Yq1KzXnKFpMNb9de+Ey3X
         jsBrdkHMtsSGxQ9uommhi4ZgyuYb7C0HratV9Tn6evTzUH/QCHypMdeGbCpY+/lOP7/P
         aRN+G+rM+8nSIQHmcXyPPj52FTxMpYq9DmpscyI/PYsN7IHmVroa0KC5mSluuzLkcb7r
         +IwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608590; x=1798213390;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ajtzek1gC1GhiAS0pxnHUzzHUZ07jM0ELPQun9DMmok=;
        b=K0/lsVOeA3h9hqpbQbN7gDaYORIFOES5ddWubHSC0VD3Uc0TAWVxe+VED+3hJe1xaG
         TA4F5AMRO7DqykWs+q8M6sVb1eXlA3hoaETRNTYmcrt10SJfrluREYG0VUGB4j4UfBSu
         tpRYSFyAQRTf6qtHFhgAmQjnFosA7rL7PZXyNGZW/oBK60B24kLTEUzPnMgbOHsNlk3l
         GJeJlsyfdms82Ok5T8meWYozon5xlbFjDEHSB6iDQ2r6TghkduzsettaS5YBRzhAaWQA
         c2AjyRMsTW1WoAQveWX+ota9rrNTErI7NdCEhtuCMdBB3d85VQqzQib5vPxnL39QjjIE
         1aEQ==
X-Forwarded-Encrypted: i=1; AL+hErG7TdxY0Bn3Wue0uBWrs6vMFuwMCwFg3hwHDIBjFV/OJ5EB4Cs3rUKmlykftVJsWUUg1Z0qm8UzbWnh@vger.kernel.org
X-Gm-Message-State: AB4q+uFhkHfu/0Uxks+DEQeT2Jy7IvJrL9xzSW1AbVWKAh4rl1+Tz6ZX
	F+i7GA2QplBg2hcmca1T47injX/9FJ1nB3OKGs8OPPm3PlvuiwIOEePQnTNYMFnqtcpDkrsshuF
	G2l0mFLU2+sFW0f2+OIXyVzDt8qIiWsUGTm57KjMU5ORy5JNo96nFhwLG76eYm8RS
X-Gm-Gg: AZFdTZcc4tGdEmBQ+1OEuvB6iaVgOIxGFdNCtWRQdguylys6Ge2WrUKKE+4DkvmCrRB
	IC93Sr/UeT8DUyGd1UzIdGENx/mSkergsJetDgrSRz99LSKorLQjZONU+0ggTZuoO/WPHDttycD
	yBNQuwKc7ZQxoBRtaOzXS5rnwfOqShe58R/03D+r7ZQoHxRDO8RGNabRh3zIPyhUq7B913d5hEv
	nPBzQrU5kUDP5A1pgusWyGGjujnTLplQJgX2Vpj67yRkwSEftxjoXXdIwBMr3S3LKeoS9tFQWOo
	+wse71rnujJ6uRYrG1zUSsqIGw8JzWm3cdrpjDX/ooaxH+hM7nep9l95uFVXuuK39FU39Zy04Tf
	KzIG3IBe9LE13jv/ZixcUya7lokGQfiU4qNuRhVbGq4a5kwWtRLjEBcS9AErsuSc/aIrSHfrURD
	VgYA9u2AqjEJno9z+HDA==
X-Received: by 2002:a05:6a00:4c90:b0:8f2:37f7:ddf7 with SMTP id d2e1a72fcca58-8f237f7e08amr1541204b3a.19.1797608589601;
        Fri, 18 Dec 2026 07:43:09 -0800 (PST)
X-Received: by 2002:a05:6a00:4c90:b0:8f2:37f7:ddf7 with SMTP id d2e1a72fcca58-8f237f7e08amr1541181b3a.19.1797608589032;
        Fri, 18 Dec 2026 07:43:09 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm11012414b3a.4.2026.12.18.07.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:43:08 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH v5 0/3] arm64: dts: qcom: Add PCIe support for Nord GearVM
 platforms
Date: Fri, 18 Dec 2026 21:12:59 +0530
Message-Id: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAINUJWsC/3XN0Q6CIBQG4FdpXIdDELSueo/WhXAgaSkGajXnu
 wd201bdnO3f/vP9MwraWx3QfjMjrycbrOti4NsNUk3dnTW2EDOihIqckgp3zgPuldXY3DEMmCp
 RMSAgiCQofvVeG/tYxePpncMoL1oNiUmNxobB+ec6ObHU+69PDBMsyxIKKivOOTm4ELLbWF+Va
 9ssHpRGpuKDyfNvpoiMYVRCIYzcAfxglmV5AZsWSS0OAQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797608583; l=2638;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=QXlJxd6JrXd9xRTZKTSfA23KAUnOL8Ei3PKP7LtEANE=;
 b=CixlTZuUGJE50oYM0psWnJStW5NxePkzfmye/vwu6eicf00KGqvgMHgLEner6Aj9irdnTWnOa
 iWkZ72TxAQoB+YhAT8BqEPdTCFjCh5KM5yszYlKek+jffeoGcpiYtzr
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX0+3PZ0FnAew2
 BnLIl4y0MAIrIwFZVS6JiryqHnIsY5bkYImxntbVGaycmmBPUpw5O8xeJNTR4UzNP0chGYEnYUT
 IgxGRlD/NR93MzeoKRdkR3xw34RXFXojWCHn34E+X+HaejXfURNk3jDjIObzAZ3jA1wNQTTgBkA
 O15SKbeIKACDYpGJeHCBB4tifCyvN2FbaQCSD/B3a5TOPRbTdTFJOBHkBrNsj/LVQmaeSv46slX
 cQMQZeYI75fJHNqGHkY1OXdAZNIzBCGq6ncIbJtUw3MQ9pnunWsrQrqvTag63ofLGgbeZ9mssdR
 5LsIPcYtVvW/8SjeXCFSJxgUeh3ksAzhLdD7EKwgzxdlQQeRjpP0Qi2D7I21W5LXPRdDPL+6hLI
 YsCU3GcEuw5z3yN0LnCMAwgWCL2Xu0eqDadhG4lWSqC3Lv823fDk8F/3bWUNi32Nj6KCWbAWaC+
 eYSKHXv9sAzJDlV0fOA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b25548e cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=SSoX4p8rAKpyAt0p6LoA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: 9fHKWOgJriMaX5-SBkZUd7GcEUuxyATL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX94pAb5LeXD1G
 WrLJqmsRNP0rUnZFA3mkRDzniD+Y7EOEBvu/gCsCNDS3VehlBKkWUQ8a/FdgV5oy7qnbB3pYldn
 W2d0pPE+sEMbOpDLRNIb8bkNqGHH5C8=
X-Proofpoint-GUID: 9fHKWOgJriMaX5-SBkZUd7GcEUuxyATL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180062

This series adds device-tree support for firmware-managed PCIe
host controllers on Qualcomm Nord systems.

The firmware-managed PCIe implementation is compatible with the
SA8255P PCIe controller and is accessed through an ECAM region.
Update the PCIe binding to describe the Nord-specific compatible and
the optional resources required by the firmware-managed configuration.

With the binding in place, enable the PCIe controllers for Nord
GearVM systems.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
Changes in v5:
- dt-bindings: Split the optional "global" interrupt into a separate
  patch.
- Link to v4: https://patch.msgid.link/20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com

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
Mrinmay Sarkar (3):
      dt-bindings: PCI: qcom,pcie-sa8255p: Document optional global interrupt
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

