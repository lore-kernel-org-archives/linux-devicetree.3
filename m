Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042174;
	b=HdOsavT79p+rM7kSTwUpJ7+hYswaSrsyGP0MAKqaq49l1NtK8PT282CYjKtu9KLVOcXT
	 cUIQiaO9A3CYkL5RhNraZIKfSniIQLIDbB7kKBZWpeJLRZA4UwIuCtl2tqZCUV1vWz7Gh
	 OMk5Y+t1ba/GlgAxbILPI6N5oQXnLFnCv7Mjh2cSwOoPw6hUK3OaHucri8ek7Mf6MGTj3
	 2xjLKOStGIH/uAD44kd+eyEpQSXGdpQry2NS36q8NMbEPNb5Wb8PaGdYMZ/ilzsGeqMXe
	 Lm8MmN4A6sRnAh1aQB3Ph35Qu8Cb5VZr2B4PkalrjvS5V7nq+XtnE4hT7OuclvMWA+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2Zc/dF4fyqFQ3ZriYnhInCkS2afyQp3WHwuq0MPj0Tw=;
	b=CSbFOUBSEdqO+T1quT6sS+d3t7IpadCOcLQ/q4EszTMB3W1a1EpUk457U9r4m/IWlKZf
	 GUmGW7WCi9XfGKoOfC7MpO3SXhDSwn0jNq09AkxQ8m9sXJ2iU6lGpN4ASklCO4CdzxZ4/
	 n1CO5MVUkBfbTkLp6IGD07OpS3Xh1JFq4gCxZe2UFHG00Zw5zGZv7v4goex8RvK441tv3
	 GzTaxXbtRO4T1AXq2ZblB7n1ROAfOnQWgrIEWenLzUCy/B2r9lKes4FSu9SeQGhmNxtOr
	 zogrNaHs/zoaZZHi3/HPJa5ZAqB2/He3yJI8MvOQGvPZaU4ePR6CuSJeWBVaVyEJhAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jf61f0KD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFrdSwFy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1986606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1986606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jf61f0KD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFrdSwFy
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Xegs3935037
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:36:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=2Zc/dF4fyqFQ3ZriYnhInC
	kS2afyQp3WHwuq0MPj0Tw=; b=Jf61f0KDLDdO90SGwKsIRBq6ozONrmhDLo7F4V
	/7hzo9x9ffTR/VDRj5ZApl6o0WzFH41C0LDkyy53a81fjIKJ5giiRlK+Bvyq4frb
	sqZaj7buMrPmTwV3PEJkiACle3m7+Gsbh6B+OGBqwRgnjG2Ir/H9G+6hUjmIXPDB
	bDActShZclefpu7aCTM2n7V/DU42HlgJ/ACEm/FSpOK1d80x0CIZiBMv7jqy2OWr
	y1xIqnaCxy1pfS3xkxm8CnbrHQMHpes+axZNP2wHpnSF86aKWkEKHN5UTT+0wjR7
	cw3xxH2HiS91jRBZ40XxaSwCDPmYJ2qB5KFuDG6yTlHXQ0Hg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjt8r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:36:12 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b58410c467so893865a91.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042171; x=1796646971; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2Zc/dF4fyqFQ3ZriYnhInCkS2afyQp3WHwuq0MPj0Tw=;
        b=HFrdSwFyIJNUfI8NiHQUg59C17KeJNoBWUqSNPDfBwJbDOTvQJs0Vdo0Snsf3V49Q8
         WoA6wYvfKGLgw4oh6TsB8PTL4Gn4N7uWzvevTYuG+VAhfQLssHgA3O+ewabwisAxOdb8
         OrnAVJUze5J/YgHHwTwlGqp+9Fgqc8xBls4MsBsHFrvnazucUPLQGaeWmrLejQlaaqtw
         ddiStPqsrHcFOJdnikPDZ6SUzYjw1eBgXhmFT0xEGwUZysMgmimIQVQ2IrBiaZkehjdM
         zZLPPNGUAcU4QlpWGScGwCqqbRpPOoqjQ8NPgCNRINx2KJRLRNDI4nJfEgKFyoCXGZ+k
         9fAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042171; x=1796646971;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2Zc/dF4fyqFQ3ZriYnhInCkS2afyQp3WHwuq0MPj0Tw=;
        b=ulOmad3Cnk32CCX7j7z3cXv/y6qHK38HmCyBeA+RH5u+fVm+gNWGz45OkUnEkhgZ3i
         gqsyuZYQC+veasbe+gwB9fOQJLfMNMIxxdjtTKw4WgxZFc/QLvdwkFudZoCGC2yP+dQS
         KeDXOuLBWqkroU6QDwEAUoELXdb7quuR471I7MVrdXjtPNAwquLq0O4ITbXmVHif8fFC
         s35eDsTL6w3iiGug5033nP8e/Vk1RoEizaQim9Y+DmjH1suGO5zgNRbcABmIwMzO6cZw
         7pzPNrHR18x4u1ezmYoPTmFNHspwpyqupLGgrIu5GS6gTyBpFNmVmXKJfmf7Pp8MJ2c6
         5MAQ==
X-Forwarded-Encrypted: i=1; AL+hErHT+6TLLdgccUB2VBsIw1t9Z5sGm15I0b6yibvzzNMICsyoEbbI/ivcBc7Zq0PxR2bF+mn5LbPDvyG0@vger.kernel.org
X-Gm-Message-State: APuU4Z+IcLbLq8a4PFmQ3rK5X+Xv+EhDqb95bXqvs2bgqB0Hjej9jNrV
	xPtUqiqBUPGwFYdK+52N9ubKp1B2mCNIqL4SNt4a184NHORMOIRVgg34yK+DnxPoY+NjayBJOul
	kfx7ThsPJiOt3kY/nUhVIeHoXCvw+64gOKbIFRlJDiw3HCSmESz3lTo7Mvg09i3Ja
X-Gm-Gg: AZFdTZdl9w1sgyUwYQsxKAyp+3Ofz/2a3BeGLVdW4ijBfaIMKZwimjlRMtZBihnmZfK
	OquhhGJ3FJVmgLvApf25iF10Ef9Db2OvnaUJgx7ysXq0BC8JCtjtCMUceNn4gafzVk4lIVDzvck
	/QzjRS+moBPWQGzb43jb/KZpFyIUHACpEVUXiGn7NmStf5aJObE1udUvzGML7q3uelVslmtmm1S
	0Ofy2iX7akA38tjmK/iIpwobleVLTmG0eH37cWwRcT+J3+QycUpUWBS52uykGkJTZXv3d5eV0mI
	HYWEX8TQXod8R9nAip3J96+XDkLqaxuc6oebPNrzxFxTxYv2DCU0RIB26ZIHtv4iqj9dxQ4pGUS
	PDT7rPvpWefOHw4LR1tHhaBp0ghf/iz2JxsTnWt+t6LvVNwwAYg9YI0I0RJdaNmG1W78JFJ2NzI
	snnEophAI=
X-Received: by 2002:a17:90a:d2cf:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b41c9e46b9mr34119778a91.26.1796042171400;
        Mon, 30 Nov 2026 04:36:11 -0800 (PST)
X-Received: by 2002:a17:90a:d2cf:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b41c9e46b9mr34119738a91.26.1796042170906;
        Mon, 30 Nov 2026 04:36:10 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25665550a91.0.2026.11.30.04.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:36:10 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: Add PCIe support for Nord GearVM
 platforms
Date: Mon, 30 Nov 2026 18:06:02 +0530
Message-Id: <20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALJtDWsC/yXMTQqAIBBA4avErBtQC5GuEi1Kp5oWFtofRHfPa
 vkt3rsgUmCKUGUXBNo58uwTZJ6BHVs/ELJLBiWUlrIQ6OfgcLFM2B/oVnSmlYa0KbtSQaqWQD2
 f37Fufsetm8iu7wbu+wGNQtT/cwAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796042165; l=1308;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=jIuVJoTQa9gw5sfhEigAYMbUp53ewhZuvx3dPWzEfOw=;
 b=8YM1kUvoAaUpZ50GyLBB2Uq94AkEsBIj0I5/RZ6ffku01BZoY08RgLdff1jTVaUi9PePFLyrR
 FdnUkcrr7IMAy7EkhqhWbMwgdwG7vHtk/oYNB0BSubHuKqKsRCWbA2Y
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX9ioIz+MUL8Kc
 UlYArDL9DUBfiWrHb/YmGLJFb/X/3nYnCubCZs73Ic7SpXlcAFkEXIKlgs79uCGljzRmgUOeQaI
 y6K7pgxxCd+bdfvyNX+idPk3q8y6U09SlV+pkCOKl/HA0ALWNslL3qgfz65DSXyk8DD9kDQ6Qdu
 VGwwmwhJRIk+wPE/FEcJGOK9Uw8WN0VsM1brKx5vUaFpgD+1eND+j4aWjAhvmoJ4EdVg7qz79FR
 h+SrKLmT3DOmPi58y0FP7eqToGIh8MQABDpbJ+mZJ5cswwHEenY+5UdI2DLyjFgRYLZ+nbFYd1x
 I5VKQVu4p8+iNF6UfPJNx/HaRWuYlaLLFnh8/M/+UIIsjmHLtZvhBYCT0DgKJzir67JfTauRUA3
 9n3f6VKqOlFdr1fsMZpULsQyqO2Zx3NxNb36hdXTfOmM74Jk8rAaYXyqlsmAJSE6L/8huJoOPU0
 BpQhDOqK0IWXaDtViTw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX2ZOnqcEfJoAU
 GfvHYUviGdkLcH9ab+/D6Et39IVdjP+gye5kOBpWoBlElqphlxrT89ufhbHD2Ojb8S12PNQK7Th
 IlzaRW0yEUt8XzgXbVu8gA1x7atn2Q8=
X-Proofpoint-ORIG-GUID: HEgm7_UkTR5xZMNKHK17ATsJ2a_DwyaT
X-Proofpoint-GUID: HEgm7_UkTR5xZMNKHK17ATsJ2a_DwyaT
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d6dbc cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=E5eVi-bR_aSOTfPJQPUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1011 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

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

