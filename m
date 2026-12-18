Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603430;
	b=JTkPYqxYENHUG4cA06b3QYVytwEiOfjP9b5K2QEuSE4bz84KlmGHXMOsgOXpxtAjhJHz
	 QTJs9u59qjsbM09/rGThbHGThFrOgnrNrRNUfD6uPUt3tuQTGlYeTR4ZTJwZuHKDVaFlw
	 bZk5CbmMDfLAEfcVxoL0Cnoun8hxciW10ATMfT++oq5UQkrqavViYp9InxwZhVnS8MnzU
	 3PnySKjwQ/CopQNrRf+gdskZbyikMqfQu7mkbmqndb+AMM/Y820qyqVcXpN9sNmlKGvs0
	 e6tbdNirVr33nVS7qBBqGEqyD0jC9DKl1SnDot6yo9HPEZz6aMsD3LL/NHPVzNiZTGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603430;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pBfZZhxSAGnb4uBp+chr41MX/W+GYtAKng3OOa93Yfk=;
	b=cqrB2RkLDrOl+Xx6s0TKYF3m37rdnn/iFarXka20e+k/0TPxoZjOnegeHuqNTTMFdSD5
	 2Gde8XDmNYG1eA7OBGrg1qxzUKe0r5Fqpi7rVnrE/7bA3H3ZI1njHjz82okPpOVtSXOZ8
	 xw9WC8df0yrCXwxnw7zqVw85maYpJBHyoWXOmJMFVmcV70DxWYRJUx0AFa70fK+b8nQEs
	 sxTvs8OmLqDYSL7+vcSVBmMjfwKmU0wKvRbq/4bx2GQvGdYmaSgMZVJ7QxmhMGcxVuFtK
	 8OESVB1palIvR/gZMKk1T2FELd6grTT+tCXnIFUU+/IVg1PwDmEeqPvOoxuM3NNbOuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvijaiW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+yoani+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1861606A332
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1861606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvijaiW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+yoani+
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmcW3727560
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=pBfZZhxSAGnb4uBp+chr41MX/W+GYtAKng3
	OOa93Yfk=; b=jKvijaiWpE6/Se2BZ+m5AKV1ZXcd+rEeKa8AZMlvjoVV/1VqnH1
	yEAOoF4f9EgmKdX8ssIg3NISPB30Qhim3q9KBKYYSSVB/Z0BA4ZTfGMKxPhut8gz
	PNmZb57QYRlB9czET0sgZU520/3Z/jr/VDwQ4jb3Rf5LraJ0j0/frzLoSKXUN+9D
	Q5ec/2R9M5kMEjxZ53y4CJR3Hud0I1kVlGiGS0326fxh2DBKnqraZi5NIO/X+j3j
	g3e4ZjgJ21mXMNXOQcsyvsiHJIE0XK/Vu/HBMx+OJiCG4LshghAucoPgAqREKIGe
	MdGzjcBwKkboVq6SCym6xifOTQi+HZpGKfA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9u13-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:08 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a193c88deaso266960241.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603427; x=1798208227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pBfZZhxSAGnb4uBp+chr41MX/W+GYtAKng3OOa93Yfk=;
        b=f+yoani+J039a/uVu2K5/ffWuQ7TQv9HgQoiPxNa6z23ISTlGD9o0iOXujdcCUOsSE
         Omd3+ZBVU7d3eChZ7up2PMPMbT3nUVLbGb+Fj86jfc33nhmAdF63kwNIqYlWaUUbYLBt
         bYSdAmI2DWQuf++5OVKOzM96c/1hjibnNoqJ+wGBO17rad0LWwXZo/nuYZ025iSEXvDk
         oFYeSI0S3yq0Xfk4w4GWKwZq9GhZZMDOFBjT8JNMsTmPNhYSdQzsBMhDMttVeXWhL3IX
         fi87NROu5cOkox9plANBRClThiO8jBArgCVsLrEbRmQnUAijz40tpH/X+rar+gjiyUHS
         0gzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603427; x=1798208227;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pBfZZhxSAGnb4uBp+chr41MX/W+GYtAKng3OOa93Yfk=;
        b=TU6SVjLTYqdmBzfMASVhYR6OQ2jyHPwhyZaDhvbJI/55OoJw1t/f5fgzUJu8ySpJlP
         YVBpTSDI7vow5B0QxxEdYiG72uEpoW32L1P+B23h5Fu0pomCYqrLPFeHRMQquQEpmLvs
         0a6wextIRJGhsGnAG+vbCPu7771PnLM+q1NoSOBfe0Wv076vJuY6o5gFFmBtw2PffL8N
         PADcuqOh7mq+Cv+RlukqWWCECZe/PDbj+Xl8HBW+OIvpbyniFsTs/JHAxloehJkH80Gu
         CspiLH+TB0OgskG0me3GWvfUobSwztqoHGEh0m9JhlHjxOG8uxfKN3/spQvmamcq3+uy
         LXhg==
X-Forwarded-Encrypted: i=1; AL+hErGyFoslpqUPsBp6s3sHUi2R3oF+PCgyDSS4o2pI2GDKF4ylQZhK28iPbUWT6Afeqdi8CSTiCvWvVTAm@vger.kernel.org
X-Gm-Message-State: AB4q+uGs6fUPLlU9kbMIA25hEdhjapaVJqF9uc/yLllHkyNtLS8X0wma
	mH7YLI+WqqQpBkkg4gkUIpoNKspjrCStfb3za4QZY9Ml8jDQ7yOJQ4LGv9I28TfjW3/2MhL5IJv
	oIsbv2Ga5iiTeCzI1D6zloySC5jldBTnELMFgtCcozdIfeV7KkzKE1r3ksGitdQmQ
X-Gm-Gg: AZFdTZftAFnUmeqFguATWF2pomNk5f3qQ1zH86OAoNIAaNLm48eyfQo259SWz4TntAO
	YZlGEHy/04ydHy2zma2u0qUcQ7uYCv7UxBQtal3P9P+W37WBYi7122pquibGzQ86bQL5c8au7Fi
	nQWRFzUm/z7C7Z16/QRVGNvPaHzfvBbOljM+ImVbs+35cVMrnFSc0l3xuYkU6KvSePEuYUZxyIR
	MlRXIGnGlVdbYEIOH+VXPgZrk8gqeLEUAdwX6lP4ffqk/GRe1bwmtr04ewj6U4fNguwdwzEF6kr
	p61f+ruaA+udDtKI8VILHhGPkhMCth9nqSSwbP3SRXN9oROE3Jbp8FFHDPXOzN0kCNxvWpRa+jH
	06klxXjKy0k3OHXIT/vxrcZO51ZVIeiyYR67IzVm3q4PnmwRyJNl7kPwo3++WKXut6NayTisjLw
	Zg/8HO733Y
X-Received: by 2002:a05:6102:3f45:b0:7cc:285d:4df8 with SMTP id ada2fe7eead31-7dd6c18b682mr2517730137.12.1797603427249;
        Fri, 18 Dec 2026 06:17:07 -0800 (PST)
X-Received: by 2002:a05:6102:3f45:b0:7cc:285d:4df8 with SMTP id ada2fe7eead31-7dd6c18b682mr2517652137.12.1797603426571;
        Fri, 18 Dec 2026 06:17:06 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:05 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v3 00/10] Add the Qualcomm Titan camera NoC interconnect provider
Date: Fri, 18 Dec 2026 16:16:54 +0200
Message-Id: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX2q3AIox/EmSE
 JxAL7DUOCQ8EdlbzS5whWnZbdmBPgUTjIomDi2AlwSciVjAZ+amB7GTCi1ANCPtw8ww2gm4H6sh
 1tYoPJnbHMKAOUAbtSRjASPaIrm6lNVYqupUnRXoExW5gK6QhwNczLJpSWSE0RDup1x8MmxgUIE
 SyzxSU8XCuAIOubHvj6bwpPyfrDUXMN3cu/QuI4SgejcY5VU+/ISNCDFpeviUWrZk1LGGU9boUg
 jSeoiL4DczMPaM5GyUDOJtScibMsn1uAVkrasJ4pjwFzmGu2murdHJwm5VgG+esSUDyXsN7Ar/W
 tqyMRypADXEC7EKSD4itc1g/u4M2Ixneu5cJgMIgcxkmZiaBt+SxZ13Tx61kNSg4RLQenyNDtQJ
 izIbQ6hZocdQysSPzKyw9VkAjpwXpkk9PjySf6cpencQA0wdUlg5OhqhDzNzaxD4ny/JXthyFwG
 d63GhiPky0oyimCp6ew==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b254064 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=_pcIHWUoZRUQl-som4UA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: y6gDBVeOYdESm2imBnOEt7dhMoetwJVC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX08G3YFH+fFMg
 TG5nokumoOxksHeV6Unf8FW8ORCyb1PxLLLh34Kp0Laox99HIdpkEFmk7yPICgCryMxaPEHPXDg
 GBb8Z0bKLq+momhrtwySwbUtvFPdiNw=
X-Proofpoint-GUID: y6gDBVeOYdESm2imBnOEt7dhMoetwJVC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Camera drivers can set a minimum rate on the shared camera NoC
clocks. The interconnect provider lets clients request bandwidth on
their camera NoC ports and on the camera AHB path. It uses those votes
to set the AXI and AHB clock rates and select a power rail level.

The series supports SM8250, SC7280 and SA8775P. The AXI rate follows
the largest bandwidth request across the nodes, divided by the bus
width of the node. The AHB rate is one fixed rate. The provider uses
OPPs to vote for MMCX on SM8250, CX on SC7280, and MMCX and MXC on
SA8775P.

The provider programs static QoS settings on runtime resume. It logs
and clears camera NoC errors.

This series depends on the interconnect core series that adds an
optional commit() callback:
https://lore.kernel.org/r/20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com
The provider sets the clock rates and the OPP from commit(), so the
clock and OPP calls do not run under icc_bw_lock.

This series adds the provider. CAMSS and JPEG client conversion will
follow in separate series. CAMSS still sets the camnoc_axi and
cpas_ahb rates directly. If a board enables both CAMSS and this
provider, the last rate set wins. A follow-up series will move CAMSS
to votes on the camnoc paths.

Validation:
- Ran hardware tests on RB5 and RB3 Gen2 with next-20261210, the
  interconnect core series, this series and the separate CAMSS and
  JPEG client patches. The tests were concurrent capture on all RDI
  paths, JPEG encode, and both together, with repeated runs. The AXI
  rate followed the largest request of the active clients and went
  down to the lowest rate when no client was active. Lockdep was
  enabled and reported nothing. The kernel log had no new warnings
  and no IOMMU faults from the camera.
- RB8 was not tested with this version.

Changes since v2:
- Moved the driver to drivers/interconnect/qcom/, with one data file
  per SoC.
- Renamed the compatibles, the binding files and the headers to
  qcom,<soc>-camicc.
- Reduced the clocks to "ahb" and "axi".
- Use icc_std_aggregate() and a bus width per node. Dropped the
  margin and the minimum AXI rate.
- Dropped the minimum vote. The slave nodes are linked to the
  mmss/config NoC nodes with icc_link_nodes().
- Dropped qcom_cam_icc_link() and include/media/qcom-cam-icc.h.
  Clients use the standard interconnects property and icc_set_bw().
- Use qcom_icc_xlate_extended().
- Set the clock rates and the OPP from the new commit() callback.
- Restore the old AHB and AXI rates when the AHB step fails.
- The interrupt handler returns IRQ_HANDLED when the device is off.
- The error logger is mandatory. One interrupt macro for encode
  errors and one for decode errors.
- Return -EINVAL when the match data is missing.
- SoC data: register names from the hardware documentation with a
  REG_ prefix, sorted by address, and named SBM registers.
- Dropped the Reviewed-by tag of Krzysztof on patch 1, because of the
  compatible and clock changes.
- Rebased on next-20261217.

Atanas Filipov (10):
  dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
  interconnect: qcom: cam-icc: add the Titan camera NoC driver
  interconnect: qcom: cam-icc: add the SM8250 data
  interconnect: qcom: cam-icc: add the SC7280 data
  interconnect: qcom: cam-icc: add the SA8775P data
  arm64: dts: qcom: sm8250: add the Titan camera NoC node
  arm64: dts: qcom: sc7280: add the Titan camera NoC node
  arm64: dts: qcom: sa8775p: add the Titan camera NoC node

 .../interconnect/qcom,sa8775p-camicc.yaml     | 127 ++++
 .../interconnect/qcom,sc7280-camicc.yaml      | 147 +++++
 .../interconnect/qcom,sm8250-camicc.yaml      | 132 ++++
 arch/arm64/boot/dts/qcom/kodiak.dtsi          |  59 ++
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi |  39 ++
 arch/arm64/boot/dts/qcom/sm8250.dtsi          |  44 ++
 drivers/interconnect/qcom/Kconfig             |  15 +
 drivers/interconnect/qcom/Makefile            |   3 +
 drivers/interconnect/qcom/cam-icc-sa8775p.c   | 107 ++++
 drivers/interconnect/qcom/cam-icc-sc7280.c    | 131 ++++
 drivers/interconnect/qcom/cam-icc-sm8250.c    | 127 ++++
 drivers/interconnect/qcom/cam-icc.c           | 605 ++++++++++++++++++
 drivers/interconnect/qcom/cam-icc.h           | 129 ++++
 .../interconnect/qcom,sa8775p-camicc.h        |  17 +
 .../interconnect/qcom,sc7280-camicc.h         |  21 +
 .../interconnect/qcom,sm8250-camicc.h         |  21 +
 16 files changed, 1724 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-camicc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-camicc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm8250-camicc.yaml
 create mode 100644 drivers/interconnect/qcom/cam-icc-sa8775p.c
 create mode 100644 drivers/interconnect/qcom/cam-icc-sc7280.c
 create mode 100644 drivers/interconnect/qcom/cam-icc-sm8250.c
 create mode 100644 drivers/interconnect/qcom/cam-icc.c
 create mode 100644 drivers/interconnect/qcom/cam-icc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-camicc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-camicc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sm8250-camicc.h


base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
prerequisite-message-id: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
prerequisite-patch-id: 5a0d5879ed92306e36f8c38abce15c91a602b1ba
prerequisite-patch-id: b36d818b7760053d4178c3b1b16fd3adf314a0d3
-- 
2.34.1

