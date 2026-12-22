Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929488;
	b=1I5PG2gfA2K+CObP1hKOMPOgRreEf9ZvVb2XlSCPkKcICMsDcfyTrN3vaJwLEm2ADnTM
	 AUs0dxlBTHlatCBdj/0maPLMfYbsEvWcI7QZ3qKFCQXoqmRzutFmQc4/LA+m70cGS4znn
	 9khpFQnO5y09aIDA31IV2sYCQEiGtOX6DkjyI/EWuIJWMZpFQMNPRYJOCZRVTUt2x4Ez4
	 agifey+2n9mZ0zpn2uLmrXNHtXwiXTpmAVTms2lCulIeeUUP5AMx60Jmn0F6ZcP24fkW8
	 zaupTy2WzKealSbn2qflnV8pWv26JMakIIp17JjGNCgeiiGVo2NNGGzqZe5ZtiyMIow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Lj8cbvbc6vmcn/IB1TGADaQJ63LiLN4M4strxItKG7Q=;
	b=kQswA+587asqIFui7we1NgG6F3LquG1NogMqyabYIoov76lgsvUM1ySy8vbmi1+rB/QX
	 caKtTbTN/T0OE0lKFdF0mj4L4j3/3h8kp41uS4g/6lYOeuPgDwUrXNu4RAPUTs9f8M4+3
	 V6mwP+Ezw/DFFHjWUC4R/nAi2hKJDaxtOS3RFuUh/VrNocggwPRaUEDexlrN6/eQcuZDt
	 +i1volELnKo0DRGOwscpdAqzSw5uRMcUAT0KPCtJqNc20YhP83OCJtKrEEflCwZL+c2jj
	 b460H/DNXo61ys/FYIoVtDH2qpkFZD5CunGaNdXGfjHYpS+6e55DOwy9qEAZG1mfhTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vob3o2Z1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=THJDhgoU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C1D606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4C1D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vob3o2Z1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=THJDhgoU
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VHb51682219
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:51:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Lj8cbvbc6vmcn/IB1TGADa
	QJ63LiLN4M4strxItKG7Q=; b=Vob3o2Z1DisPfqJt39NSe/OWvffYjcUx2Ud0rz
	9nwIxkSe4eGzp7wM+oL/2FUL6RfHN0KTeSqhQ2wWpxHCopCdOHblWIAi2Z5JcwcK
	/kh4xIMaXnEfcG9uSd78Jy9POlYmh3gszgg992dLSL1GW/B/UpZ04DiZ/FXXSAh4
	k/D6SEtg3xmzbC9yfg4VD64VuekhvU8X7gFNp0t01tyyYsSmzcI2oK8ImxXvRngX
	IvXrcbwSeFuo8HsqVEh+COHhGt5nU5tJMs5A43+hVpD027XdZ4jbESh8GuzlZnPm
	Waz+3aJRFGLGXZuqxiKmbWrHu2O4RarxEkJ0UYOZgqsSo5Tg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wym6ry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:51:25 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso541608b3a.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 00:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797929484; x=1798534284; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Lj8cbvbc6vmcn/IB1TGADaQJ63LiLN4M4strxItKG7Q=;
        b=THJDhgoUgOhyLypp67nOqJdr/7sPUdJlA7C6s0A0WN8NhI0wXbTamRl5DrQX9F68Dm
         ir9wSuxL7H4afRWzN7GnHFFLiQif5jcGnNv9M4J42hsjxWPuGzEr8IdLwnZXpI6UyJc0
         1VGJO4tDcbTpROy7PzlJ3jxDeayu0OwT8gvr7p+Yu+C2O9Cj56fWluJomtwci9sW5FEf
         Udmb14RjGLxZjLXcXB++vUMQ5DgVfraKFzT/DBm+MPZn7fgdgZ8xwDvJ3hyI04aJ8E4C
         /oKJBw6QwL+AVP8c6bGOuXu43YROqxOIaELvcrZ3hihz3VCQ+JKr1T1OxKCvavVELQTz
         JfdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929484; x=1798534284;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Lj8cbvbc6vmcn/IB1TGADaQJ63LiLN4M4strxItKG7Q=;
        b=DRrfKK8qPW3PI0Z08UVE8oUWySLD+K+h0gTTsKj+BXRA+PX9TWOnQuzOQdJF9Ub91V
         wcdtVtnAVv6ZG5JKo5E/nG12RsZLnDUmIC+iJwTwaybodEJB+vKEhbXhb10XkQ/5FrOv
         HUN8kEbVNbLNO3r5w3Vk+Vpx/rXqtUyuHkO1XrhGswNudvEkzI2b9ce/6NAlXgCqIa9I
         2AtvhDz4etXaVmt7/CTTYKP4MiExCSoLOGk0lVaznAK3UC6xBQPv9eYhbA/dmzuMmPu6
         8V+x24U/SLwPg96cxwlNN6XtJ7O2QbuBzvgeH1odj1bNnbUlnB1DyQtmUpoJZaKeGQ0P
         Q33Q==
X-Forwarded-Encrypted: i=1; AL+hErF9SdQ4xMVpyvQPj6l1TILeU5BxyFHUtWMscYTx6nfteboZSilbcDOO3v4XBAdXagVT8yDB4hw0n3Mo@vger.kernel.org
X-Gm-Message-State: AB4q+uGQNMQxQJPBiSHNb6xhyfIIiXiT7wBbypUV3MY6V/o+HsL6gWtX
	4BkP4wdBYS/fkQK2Y/WPgTmNECxMJ/8L83pNbzr0nOfdGAvdQQPYisw5ICPtP+9Js/7B3Y0p0GI
	Y2f0waNAqrazp2/6thZfAM5ck+poCMknunk89uWHRF+lsjZe0MjtRtV1YRMC5MeSV
X-Gm-Gg: AZFdTZcfpA/TAU6hi7nCp0xCuXCcHmCFIuxVEJGO68/L8XRofU9XTTijiqpRHHKPoP6
	loJpd9FZOjs6b3Tq9FfovFl2LvRs7v0D8IZ/+Up8zk33SN1RJ6/hGnzoRpNPm57/7vdWj9E2drg
	U1z5WgVNrsa2Ybu6Vp4xXxOVaN/bWVdbvzgqzLdLqvBOzXodUngWhy1Lyx5AJlTBy6vuPfaCWau
	lMtZm0iaODYLikMUBzTU+/NzlUDLUhO0j7JF4AuwP4FZIzAaqD3Lz9GSIVpxVChO0ECUHuCrEVV
	fDc2r6hQvRF84ee0KUxa3x7Ap7ehfQpvyYQiRQT2iGczpAXicwlt40ki2BCEgodNtYTQXqbK9Mb
	9sEuUaci3MY2/N4b57MMK/r/S94I3/yjtflh09lcFnFt9gvREkB+vuyQCX+ppp9BmgVIYmvG8yW
	VjH4/t4wxOzuxRbwtqUpeQlO3f
X-Received: by 2002:a05:6a00:27a1:b0:898:22b4:c8c8 with SMTP id d2e1a72fcca58-8f274c0c3cbmr1408097b3a.2.1797929484519;
        Tue, 22 Dec 2026 00:51:24 -0800 (PST)
X-Received: by 2002:a05:6a00:27a1:b0:898:22b4:c8c8 with SMTP id d2e1a72fcca58-8f274c0c3cbmr1408075b3a.2.1797929484052;
        Tue, 22 Dec 2026 00:51:24 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm7938876b3a.35.2026.12.22.00.51.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:51:23 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Subject: [PATCH 0/3] phy: qcom: qmp-pcie: Add vdda-qref supply for Nord
 PCIe PHY
Date: Tue, 22 Dec 2026 14:21:16 +0530
Message-Id: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAQ6KmsC/x2MQQqAMAzAviI9W3BFVPyKeHC2ai+bbiCC7O8Wj
 wkkL2RJKhnG6oUkt2aNwcDVFazHEnZBZWOghjpHRBhiYjxXFbyZF7ySbNh7bhsZNudlACtPk/r
 812ku5QNlmsnfZQAAAA==
X-Change-ID: 20261222-nord-pcie-vdda-qref-7bd40e8f1be8
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797929479; l=1699;
 i=hariharan.sreedhar@oss.qualcomm.com; s=20261127; h=from:subject:message-id;
 bh=6vxcw40OKB7n0BMNz9QG3NifiPavvhDIu+DD5T3SgDM=;
 b=pj2hiDESURK/dJIZOQSpuNpiSAwg5+KDfB2OKpDH4OVe+/vxBvqmkaHK/ZrL7Eyh+ntZnX1DS
 q77SSi6Y7zJDtV22Uzj1TVKoaGTTimI739/R9UPHwv5pbvlLdgxteHq
X-Developer-Key: i=hariharan.sreedhar@oss.qualcomm.com; a=ed25519;
 pk=IQIpQ+cgN/94LwyXI6ZP0PWPyUZmrnRMQYkbY4j7yhs=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfXzetu4IifEmHu
 yLwedEoqVEgbHKu4L4YZlRZGmU6OVnKwoGMT7XHlY6TqagaP+dXfcubP97U11YmlPK/sEBuepD7
 6lG1yUbJLcrtWypTEFItsUTg5FOygA8=
X-Proofpoint-GUID: xjsyJ6D9VDokhbWB7W0y2a43FlxNNEy7
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b2a3a0d cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=on1cPaJY8-k0UdQV-yoA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX6LTSVVsuAU5L
 Jhzxf/K/osQIzZ97LMv/dAkVfPOOV30SeWcrGNxRfoMpedCvzQthcnXUoej9qGkqSAxyzIg2lmg
 oYr0i6XAXrBIhfwoMBtbMgofF/Fow7LV8pHSgJFiqQ+ALGXkvUht/5z8rC3wIKlgH8EhQKLXNZZ
 hcw0vssK8aQUreuWkIcKAXBjwY/6oScvxgLbcQK3rgiRcnZrIh8NuaDzgBVfOovUZkrmXgzX95i
 cVHTd6O49rYctFHU4ykwwjtlJjw1KV94RKDvqV4xhCmMdVwnHlzEh5WV/+CBpEVCAF3oh049h2Q
 n2Y5fpVVrtkiQGVAS5ogwYtAjRWyPs5Mgd/JWquFipyy3DjVqoOFQIqy+pHxz+kM8OO4p8Jeytq
 YjfsFhoc88clGyHVUpJIaTw1etvNBnQ+tI7JTvZoow2MOdoOCl43eqlStp10Y2obiq6/V4acH50
 Fd13fqDFjnSO5w7qK8w==
X-Proofpoint-ORIG-GUID: xjsyJ6D9VDokhbWB7W0y2a43FlxNNEy7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1011 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220018

The reference clock of every Nord PCIe port is routed through the shared
  QREF (refgen) block. This block has its own supply, vdda-qref, which is
  separate from the per-port PHY and PLL supplies. The supply is currently
  neither described nor voted for, so the refclk is generated only if the
  bootloader happened to leave QREF powered.

  This series fixes that:

   - Patch 1 documents the vdda-qref-supply property in the Nord Gen5 x16
     PCIe PHY binding.
   - Patch 2 makes the QMP PCIe multiphy driver vote for vdda-qref in
     every Nord port configuration. The QREF block feeds the refclk of all
     ports, so it must be powered even when only one port, such as PCIe0,
     is in use.
   - Patch 3 describes the supply on the Nord RRD and Ride boards, fed
     from vreg_l2e_0p9 like the PHY and PLL supplies.

Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
---
Hariharan Sreedhar (3):
      dt-bindings: phy: qcom,nord-qmp-gen5x16-pcie-phy: Document vdda-qref supply
      phy: qcom: qmp-pcie-multiphy: Add vdda-qref supply on Nord
      arm64: dts: qcom: nord: Add vdda-qref supply to PCIe PHY

 .../devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml    | 2 ++
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts                    | 1 +
 arch/arm64/boot/dts/qcom/nord-rrd.dts                              | 1 +
 drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c                  | 7 +++++++
 4 files changed, 11 insertions(+)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261222-nord-pcie-vdda-qref-7bd40e8f1be8

Best regards,
-- 
Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>

