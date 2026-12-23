Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004578;
	b=be4MXOeRy2O1ExdmsQM8czSD8sVroid/hDmmS/JmguUYT0+fvQJvkDBMPRJJ+Vl0+Ynn
	 Q35lIOSMk6WRh/2kcrq4z9ltv0SirWHE6BPw9BjlcGzf/y7wmTXPIKrX3Hf44G88Zh0h9
	 MgH40yf6RYHUugdn8TORWR8E8f/fvdiUhKfUgbYJEfaqVdkB90wqN6d1yr53tH3k4Cq/f
	 Y4GR+wGls8gHDItA1vbcvsoXo8DyrS59AwyepZVYw24bC1FCXg0L4dud0qrNZP5WHPtFs
	 mcoIuVFtNXX64WO5md6dMTTvdW7mRqw55acYx+3YEOSGCXot2DoonXilqJKZyb40xyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g2EzX5tUB2Dcn0UdKIFwZzt/ubujjE7khHETcx0zc2w=;
	b=37XrGzSGOFAW2Z5+5o9LvYvXyvq6AVMA9idRNAp9oEDrCYjucbUKJxqYgfRuMdy5J/KB
	 pnKMB75b2rM8gEF394yjtSKSoZKp5B5gJLgr4zxc5AgKxyU/93M9RFg/rVD/wYlZfuCyF
	 y25XWmnd5fCCW4BKurFlTAz3VxErvZaRfKZHy7q06E4NLIGyg0ywKYNHKKp1Q2nvhiYHp
	 e1RodlXr7vYNS/WqY7l2+mdCwxqgj7Mf1YeQYn/fG0PYcIPIHBxX4Zxv5yvhrMGX1/8wb
	 9JgfQnrCUKwyhuja72V6JoEBfqcAPtCXc87PPB0BTwrmIvoGeYsp8cMubPhTyV/FEfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zp9k0LCL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9bKHyFK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33F0606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E33F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zp9k0LCL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9bKHyFK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41egd1647096
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:42:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=g2EzX5tUB2Dcn0UdKIFwZz
	t/ubujjE7khHETcx0zc2w=; b=Zp9k0LCL1nKEoAgQd/MCfVl8dlJeE95FD8nKGX
	oiGt4ipCSctaPpBgUoAdCziagVZIzvqt8dZ3AivGEXojqjhP7tey1myf4GLdc4fp
	EIKdAmlxnYdU2PcCUC1Di9RD+iTKDHi3XRgxTqKeanSJayUb1Ic9M1fbHGX85l7Z
	Z2eL1jB1DXmJeXy/FuCEU6wspPE4e0LhCsnwDeNFa2fBRLGTmPjddpc+8mPebOt1
	A+gWigouNuAQtdWxVvitsvWMlNrI0hCqhZy5psCFPNmuMqG5nm5vDG6fSDADmGNP
	hLhBG0OfOfes8zA8/08HGodzI1cKlTWxlmKII2r2VHpN8VTQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww3qru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:42:56 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aae88a7b5so4870411eec.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004576; x=1798609376; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g2EzX5tUB2Dcn0UdKIFwZzt/ubujjE7khHETcx0zc2w=;
        b=G9bKHyFKMS5q/Vi+1R2a7KxdeHuNZMCPotHzahWmmyigSCRnhkUEwoBxiHhjVL8W4O
         bkzZGOXIYUz6Q27T9BsiQ1kahHdGSPMRFghFRxyLPaZw1aYMXCPtllb4evzWg1gvVTRm
         eVJJaYFjjJKnn3VIFH5raUvhcGUi5MblRZr+b66jqCviy0ynKZlcKCztLsM6utm/L4vD
         Hfvon9Zuxtq2kwipMDD8SDfDkA5Yj1SJvYz9KQiybxaMb1udIUQLxloBp9ikr6mVaqIh
         PPgzeRGEaRkvKFoIATKUq4sjRUpHlAciAMR+GlmDLdFc7NnJxWETmfpE/U5waYoqNOwo
         7xqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004576; x=1798609376;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g2EzX5tUB2Dcn0UdKIFwZzt/ubujjE7khHETcx0zc2w=;
        b=cOXKYL7Lo1qp5Z7pr7cDc77r1nsEKxdEuoWdS7WeswVvb0GPos8Ys+SrgZdNprvjNa
         k9R0aMbDE1HRQz7UkOL0wDPdF3E79NFRIymJ3FRjkwDp9EqYZuIUPdOB3jYIpbdMBT43
         HDtQg26bI+fz9jWIsFlECB3VeOuyx55T2taORopxDaGtu3ChkxaEpC4A1W+joaOh6+lm
         VzsT893ZRNWexUUQT2DCdfl1ULB7iIjtBDMGHoi7/MHeZh8A02H7sSHVFCoTskTGa28D
         FtN12YxQo6yyWdn4j5dVFVuFDJfEnLHexY2p1Sch7WRHgDnUJ9qdRWOGMToUVirmnaqk
         tJEA==
X-Forwarded-Encrypted: i=1; AL+hErFzDenJCCHaE99mYRq7fX5iFK692O7Og/vCh9j6BOm4FI3o1UDbgAuKo1LEc58w5peGfQ8PPigLzFY7@vger.kernel.org
X-Gm-Message-State: AB4q+uElUFLG1B1KX9+aDm8fPHozmVojEhYwf1EpCnnb0p5hKsM5HbQA
	5q1qI1YuTfENN/K+MQ1AWjEE2a87EsYKox0EDvEvHtf2M2/OHiNvnSmIsn+Pu64N452ixPH6n5f
	1fjAotLzNTrgGQ2F8q9oO2v1va6RE2VwXPBzmYg422tZD18gK45Si3HorjMqG4heZRq7PJtlU
X-Gm-Gg: AZFdTZcW8yWGAyfScAuCvm1/FK8mhOR3LVJI3C6zMNFIedtBIi07mW6JwBJIE2x+MB4
	Ml5ch7RZQDOvQqY1ZpxNpwGrP2s4V0IepCWOA/PfprVRPQEu75IYBS0iAo9pmcR7a/pcicEC+qd
	Cqsti2N8tZr4QYXiYaxs4ITzHQkNo31lVfnJTyaMZN5m0+jPeL/2J7ZL41OeMo53lWBVJAwt3ON
	4tzpdWTfC6NV/S+vmYWUa9gsa8DpJT5xI88D84JjFXgvLNBgjc9aIlXYetYGq2KvfVYBJZj+wsR
	9frBdJdHJDK0JNbd0NPnLnmthWW0bsIbczdtBRFWKQRqKfyf0IGGRbBglwxJ6H+QPD5yJfnitZB
	4XXQY/iJPbsJNzHhfCnGAHUyWiFxg/I1AyGsHUVP7EW0t/kvnNCfSHFh+R5mA+prFhYLmgPNEtT
	0jS6hdA/jGUUCx4MwnDXg=
X-Received: by 2002:a05:7300:7312:b0:38a:ba87:714b with SMTP id 5a478bee46e88-38b278cfe18mr6225340eec.11.1798004575662;
        Tue, 22 Dec 2026 21:42:55 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:38a:ba87:714b with SMTP id 5a478bee46e88-38b278cfe18mr6225307eec.11.1798004575154;
        Tue, 22 Dec 2026 21:42:55 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:42:54 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Subject: [PATCH 00/22] arm64: dts: qcom: Add OPP tables for PCIe
 controllers
Date: Wed, 23 Dec 2026 11:12:45 +0530
Message-Id: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFVfK2sC/yXMTQ5AMBBA4avIrDVh4i+uItJQg5HQahGJuLti+
 S3eu8CRZXJQBhdYOtixXjziMAA1NstAgjtvwAizGBHFqvQsjWKS2hiRpdhil1CUFDn4xljq+fx
 +Vf3b7e1EansncN8Pr9q3OXEAAAA=
X-Change-ID: 20261222-qcom_pcie_opp-652b2d4e0487
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=4312;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=1/KEWg9Sn834+xjxANbGyJC/qYyBZyPYrsGn4H6gU04=;
 b=dzj04HSySDrN/eiCoGm/hyXYrkS0H2LPYeoRnfsyyAkPu03EoNStUvm5PIpsnzycuU8ekjRyv
 OlKtSwB2aUYDOeMH13Yz2M+ujXVzysUDh02B+iFSxwijciGyPsM2wa/
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b5f60 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Q-TXH3ZJMMgN5rRofLgA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: vULkIQ6C6BV9cTeiMgm0qfi4I8edPbAY
X-Proofpoint-ORIG-GUID: vULkIQ6C6BV9cTeiMgm0qfi4I8edPbAY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXwRqd6LUJ7TPy
 YI2rlqCthHUYVFOhs9x/3gTGQRExSDd8P503cha7Qsp40+qNyAG1kbSqtEoZT6U0sQ9yAkeEq+p
 LXtZQ4A+NYCapmebZkd0z1bBJ7oPHnE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX00LPlTd2PjBU
 lmNw3BMtWpfbXGEF3T1NVLozT2T3GyEr+Fqu05lkKoS+T/y3ClaVTWz1aRH69An0rCbncm/LNrZ
 bdfwrTqscALl6+FtF+IxlIDRvNGQQ4JgqQ0r6FckTKBPGZQf8QHCMfawND/XNbkomaT/fxHydWi
 867uWSN9jVQafuDU2M9KNvPMRJ7NqD2gObX/h3s64dvpwH+NBd5AH2b5dnEy12Smi5/ofRK6Y1k
 kOcdYl+f8tRK3PkenzjHP6ozIQ6mnncCHP8P/SbTEpuRvn6hnRpP/nt3zPDKJ/Mkae5hqKIxQrk
 EAu3+m7KVjuTqlNV5nM6Y7NmTR8VBNxq1hEEta3/IKqEFhDZpU3C0snCrxsl2Rz0bJgl24szww5
 E8QjTzLpqbDrWLIZnsampJ0fpR4/o42te3mB3EC87dfr8Tg1EGWG34tCRhD8A2ZV069TD2axk7W
 gw8+o123im+RZmYeOrw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on several Qualcomm SoCs. Each table has one entry per supported link
speed and width, holding the peak bandwidth of the link, the power
domain performance state it needs and an opp-level set to the PCIe data
rate, which the driver uses to look the entry up. This lets the PCIe
driver scale the RPMh votes and the interconnect bandwidth with the
negotiated link speed and width.

The RPMh vote for each link speed is the lowest performance state that
supports that speed, according to the frequency plan of the SoC.

The series does the following:

- Add OPP tables for the PCIe controllers on Kodiak, Lemans, SM8250,
  SM8350, SAR2130P, SC8280XP (also used by SA8540P), SC8180X, SDM845 and
  SM8150, and for the remaining controllers on Hamoa.
- Add the pcie-mem and cpu-pcie interconnect paths on Kodiak, SM8250,
  SM8350, SDM845 and SM8150 before their OPP tables, as the OPP
  bandwidth values need a path to apply to.
- Switch the existing OPP tables on SM8750, Monaco, Kaanapali, Hawi and
  Talos to one entry per link speed and width with opp-level, and fix
  the RPMh votes on Monaco.
- Replace the x8 OPP table that Purwa inherits from Hamoa with an x4 one
  for PCIe3.

The DTBs of one board for each of these SoCs build without warnings. The
series is not tested on hardware.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
Krishna Chaitanya Chundru (22):
      arm64: dts: qcom: kodiak: Add interconnect paths for PCIe controllers
      arm64: dts: qcom: kodiak: Add OPP tables for PCIe controllers
      arm64: dts: qcom: lemans: Add OPP tables for PCIe controllers
      arm64: dts: qcom: sm8250: Add interconnect paths for PCIe controllers
      arm64: dts: qcom: sm8250: Add OPP tables for PCIe controllers
      arm64: dts: qcom: sm8350: Add interconnect paths for PCIe controllers
      arm64: dts: qcom: sm8350: Add OPP tables for PCIe controllers
      arm64: dts: qcom: hamoa: Add OPP tables for remaining PCIe controllers
      arm64: dts: qcom: sar2130p: Add OPP tables for PCIe controllers
      arm64: dts: qcom: sm8750: Use per-data-rate PCIe OPP entries
      arm64: dts: qcom: monaco: Use per-data-rate PCIe OPP entries
      arm64: dts: qcom: monaco: Use the lowest valid RPMh votes for PCIe speeds
      arm64: dts: qcom: talos: Use per-data-rate PCIe OPP entries
      arm64: dts: qcom: kaanapali: Use per-data-rate PCIe OPP entries
      arm64: dts: qcom: sc8280xp: Add OPP tables for PCIe controllers
      arm64: dts: qcom: sc8180x: Add OPP tables for PCIe controllers
      arm64: dts: qcom: sdm845: Add interconnect paths for PCIe controllers
      arm64: dts: qcom: sdm845: Add OPP tables for PCIe controllers
      arm64: dts: qcom: sm8150: Add interconnect paths for PCIe controllers
      arm64: dts: qcom: sm8150: Add OPP tables for PCIe controllers
      arm64: dts: qcom: hawi: Use per-data-rate PCIe OPP entries
      arm64: dts: qcom: purwa: Use x4 PCIe3 OPP table

 arch/arm64/boot/dts/qcom/hamoa.dtsi     | 210 +++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/hawi.dtsi      |  59 ++++---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi |  33 ++--
 arch/arm64/boot/dts/qcom/kodiak.dtsi    |  98 +++++++++++
 arch/arm64/boot/dts/qcom/lemans.dtsi    | 172 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi    | 120 +++++++++----
 arch/arm64/boot/dts/qcom/purwa.dtsi     | 101 +++++++++++
 arch/arm64/boot/dts/qcom/sar2130p.dtsi  | 108 ++++++++++++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi   | 240 ++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi  | 294 ++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sdm845.dtsi    |  66 +++++++
 arch/arm64/boot/dts/qcom/sm8150.dtsi    |  99 +++++++++++
 arch/arm64/boot/dts/qcom/sm8250.dtsi    | 160 +++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8350.dtsi    |  98 +++++++++++
 arch/arm64/boot/dts/qcom/sm8750.dtsi    |  34 ++--
 arch/arm64/boot/dts/qcom/talos.dtsi     |  10 +-
 16 files changed, 1827 insertions(+), 75 deletions(-)
---
base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
change-id: 20261222-qcom_pcie_opp-652b2d4e0487

Best regards,
--  
Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

