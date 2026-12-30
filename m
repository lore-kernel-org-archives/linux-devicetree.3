Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613541;
	b=gad7UeNrWl/q2lUY5aoaFmpZKb2lkYPE2JAlbzY6TZdH7+u79gQGBcGDvk/knJEriv/p
	 iR6X9792gX9aDaOtQBRd2iGfUlNzzaCr5birxRogmA5mJyWXAhVrmUoTxQkvHX0yaiI53
	 NJy4rD8AXgfNKVHP/HlEeKQ6s/IkSs4tohU51Nm3ZdYakdBKLgE0QN3r8/iKI5EPjPgx+
	 FEfzeNBzuQiIAD/nDGYJvF6w8TtIkk8ApXPDovD+/hnKNgAj+HFoYBsvUU1wcorT05PL9
	 QheRolB8HLrDkLMcFgk6vFEJk+9XqhHGzf4SG5marZm3B0NxT7g5xmOjJKCmiaFE3WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YR/f1OhLglr7ZEJoyf3Po5kWMxWPDyM5zPbwQRxisHI=;
	b=moev8c5Fve/Uc/DO0K3OP4ccLs4aNRaVG7OXiimr5D+li1fm9/BJ/KOBk0suQzrD4vaL
	 DbQ34IjWz2Y0NFk4Fk5Uyot3nqf9+4iQbfhrhPAQX97pyzSI2Uoq8E2CCTuWVrdiQU4kB
	 iPsHORKyQnASL/77rLwd+9pAmDrn3BS09zwH0jJpmQcGv+WLWbVfqu3gU/QheAY4saz7D
	 2VIITaE32gj3dg+LiSr4lvLB+J2zJv20b2VfcroDO8nypgOX+SwVdS9xte7UlgnVGi/a5
	 wwj67t0AkRkU32DPDGpHpQf/JNaywtWvskUyqjlQ2SwJXWDtLHguOipExSAphvhKKyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tmnoqw1Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H5MBFxdQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0AD606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0AD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tmnoqw1Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H5MBFxdQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aEXT1325366
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:52:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=YR/f1OhLglr7ZEJoyf3Po5
	kWMxWPDyM5zPbwQRxisHI=; b=Tmnoqw1QuYUwaULwWEBGhvSPbVoqN6/eD9h79R
	hEqoMD06SO0QGfG88VJJZNVPk2sZtzR64FtPsS+xGO+3Ksh7rO/hSUnjI8vS+DVN
	J/ZVhrFg0szo9IokYGh2bBPCy4wVul1eFFy7E8rqP5cIsfQhZWrDCOw3mAGReJdg
	LZRH7gqPTn2xy6yhDnPd8JCUD7ob3uaE5xXNJHuXlYiwE8FdPkkXHOBOCsZKyjzf
	2SKjgUkDhV/IFWIrq4Zael5PjMfl9nwZNSyvgx7CsAPVfsnQIHK6aKcrMekJWwYY
	d3oBMUL888KyGTEZAGRSLsIkVqCZ2pU768WTqLUKUXPWhJUg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm1sgp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:52:19 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso6052457a91.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798613538; x=1799218338; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YR/f1OhLglr7ZEJoyf3Po5kWMxWPDyM5zPbwQRxisHI=;
        b=H5MBFxdQGRDItpTsYI2bg29TNHuvpGlqWzu0R+jpKtpPgLCD7ea5hDIB3YnKnPVLuT
         UcDnAD25t//uJqOFWgCPFhA6iFSWGAHdhIXg//M5mWDIXWUg8ymoyc/+rvwH16/JWTSO
         jKquca/eszNVXSjA7Aw3zNjTHFvmfbYQbh4U6teXaxrWu8TtptmPk8sqlNtkrazARmwM
         zxITwU2rYxMMHr2VzhhVBjBvWqgZ0vmXnwwpMOCPtpPHC7ZyLNV/whEAV3Vn/IkNJUea
         dv9GsjPOBEqvi3ikP3Mngxsd9Wn5+0E2TMfNwh0SY5N3elCiAEDty0CQa5bJC+ynpwYf
         ce5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613538; x=1799218338;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YR/f1OhLglr7ZEJoyf3Po5kWMxWPDyM5zPbwQRxisHI=;
        b=t2fKEVi9F0S7DC2NRrWUzq2J9GfImi4dNkqEDWLQJ/RLyCnG1CcxDl3vQodKjvNHpD
         izJktR1e3O9dLl6HFwvyBG4bBdW9TrdKJbh/XPyveSrWODq3yi2+jxq2hJDU929TwH+F
         6qlcPyP/rXmH+BjI6GesZGDhJvChHfom1nyqw3ApLDxm+BYDCbVIjbop78PIgOvKs5v+
         +swgDX3P9x6Q1zddEtxYu0ZrQosGai969LKae6UYrYZyCaARML2UApS5S2Z0sSASWsH/
         tlOo+6eM3TlphLFfpWULR1r1tEFAX398KGnxr9HIW57ckSVBDCIUL005F68FkNtS5ZGS
         TXVg==
X-Forwarded-Encrypted: i=1; AL+hErH1wgUjgXSRMVift/k1YkqXgTBA0YO89O96nz8Lw5ZYpysZ2Y4ake4NfvUcQNzr/vzPKpMc6bMoLuoR@vger.kernel.org
X-Gm-Message-State: AB4q+uFAis2P0hCipZPl3WZBfUZ9MPgv9xnTMj+DubEB8Zj7W5V5YCSs
	CfGyI4iMH3JdNiLYDyEqlVfqEv4mT6vbig/9zzhVcy30kOPu23kODccgVKaEeJ2GJjQS8Iea3ka
	JsQoMXmP8xtv6tP+jxqcDCx9l6l1LzghPVSm85SehwBohlO8wDrhm3jXNl082779n
X-Gm-Gg: AZFdTZewojTVMBU8edRqSICNCf7s2Wnrmh0Dyr4eGFouXwmD79ZPMdyAApAeUkJBdvT
	UX4gxmyYkWdWzj0j4VVD5eKC/wGVcaenmdniEtZ/okI6hqfiTiylSPmbMVixs7zZzMjgCFEoxeP
	DtNnz+yxGbZIit4YesCxK8Crm0oYastIJz5ZWVAhH9Ob32XA6k8ErulT4wMjMBipwkDaINy1ZIB
	c05Ge6fHvwn33ICiDH6+9F7CRF0dCxKbHR4BJy2ElnEHoBkfK5IbseTFyOoKUUN+Nd/HIGpn+lN
	NWu80L/+LyO1c8xgUtX6/X05LvA5Brp5dgI9hWG/3dqi12xIjS16hmdy+/xqU/dHL+fGme9FoSJ
	QuCuvLo8D5grwv7/HN/xQun9xJC4Ujb1ETvpNNdRsF6Zxfq42CYnEYnfU7yGFgw4VW9ixCPnaZr
	MD6xqMPvPCS0W86D7SJA==
X-Received: by 2002:a17:90b:3843:b0:3bc:99b0:8906 with SMTP id 98e67ed59e1d1-3bc99b08a99mr6041709a91.25.1798613538362;
        Tue, 29 Dec 2026 22:52:18 -0800 (PST)
X-Received: by 2002:a17:90b:3843:b0:3bc:99b0:8906 with SMTP id 98e67ed59e1d1-3bc99b08a99mr6041694a91.25.1798613537834;
        Tue, 29 Dec 2026 22:52:17 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm51135838a91.14.2026.12.29.22.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:52:17 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: [PATCH v3 0/2] arm64: dts: qcom: Enable DCP on Maili MTP
Date: Wed, 30 Dec 2026 12:22:10 +0530
Message-Id: <20261230-b4-jshekhar-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABqqNGsC/42R3WrDMAxGXyX4ei6247+EMfYeYxeyLS/umrSN0
 7BR+u5z0kEvVlhvBJ8QRwfpTDKOCTNpqzMZcU457YcS6qeK+A6GD6QplEwEE5pzoamTdJs7/Ox
 gpD2kXaLBHygO4HZI0QmPuok+KkUK4jBiTF8r/u39mvPJbdFPC/N3YsTjqeydrmPkAJPvyta2Q
 vQxaA1KORuFM05Eb4LRwXIVwXtg0jaBsYXTY86w2rbV8yoranYzXRxnSWdFGQVWa85kUM7F133
 Om+MJdn7f95tSXh6ADVNtLBN0rgtNhmBRGyUY2Ps0Bxnp0klTW5noDOOorfYg6kZ5xxsN0hQlI
 5tGKRMYKu3Jcq4u5Wk/fq/Pmfl6ncf+MPNi5rR3wF2DQYs/Zit/FjemEPIfpijM2FhplYJSwh3
 m5XL5AZu123ZSAgAA
X-Change-ID: 20261126-b4-jshekhar-maili-dcp-enable-eb2ce69fcf55
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798613534; l=4168;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=hWGQzuNcyagIijewgbM0A/t5I1OLx72UgdifcoNjWiU=;
 b=w0lCdaacEPPsNqXCL0G/sx7HBCckgDstKcs/g5Ow1ALJjDYLCaFQWJZCD1TF6NjwkiMdYXaHs
 ZBC6o3mxxoOAgyd2IbAvTtQIT7HlkjmHOAloGFYdgTpFBTrBzGVS7UX
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfX3MVAbBFrVJUn
 d/Dbc/+8x9Uyx4KFaj47vnuMFh/RaBCa/PN2rTjI1Po6KQvSLYHXlR9xeqMTfJuQsDbYFO8b5Y5
 Ys5pF32whbYUgXK6bAmXM8WkDPquw8Q=
X-Proofpoint-ORIG-GUID: pgUqcqY56mmsCjU_F2zEFiQEDpR9_CoL
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34aa23 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=W-wPvvgMs-5w7CyUUkwA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: pgUqcqY56mmsCjU_F2zEFiQEDpR9_CoL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfX7ZI/pEuaeJBa
 eqKU02WPVPuKViMEFzoqubexULDtYOeoLSahK7EBuOKPccuvrhhTiB2Be/3Fsg0xrpYzixp0ONT
 mvXavG3c+3jlFKMfdm6IhNfH4gO6Ik3mLxp+sCBKAWItVTQ1D5mmzrj/+J9x55lvUp/V7Q15Dlu
 /nUkwbaoNCU0AtRedeiJf3S52BPr0pSOd2/GK92wJWnSfu9EP32DOEyJiq40PRBP8gmxTbM3wUf
 TCt1X35+hFXVWZE/7kKuHmz3Sf9fFGfuJNadPBh2ws9xgkdL0HhP3zQxnnv8QQK0SLg62PR3e4F
 8pTLP5RdBeihEIbOsI+PFKiZUI12qLEiP/0UtIIS785NQRfPMdevwrRtj19f2iBB+WJY7uZzhb2
 WxnQQFwqUp+C5+5/XP2hV710A4QSST2iVyKQ3EWML9Buj+8nDOw3OgJJAagDPeYKBJyJysYGGyv
 QQCh2zE3f/Cfm57Lb/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300027

This series enables Qualcomm DCP display support on the Maili MTP.
DCP firmware owns the display hardware; Linux accesses it through the
Qualcomm VirtIO host transport and the MSM DCP display driver.

Patch 1 enables the Novatek NT37802 panel driver as a module in arm64
defconfig. Patch 2 describes the DCP transport and firmware display
subsystem in maili.dtsi, then wires the Maili MTP panel to DCP
interface 1. It adds the panel supplies, reset GPIO, and pinctrl states.

Dependencies (in application order):
- VPU IOMMU iommu-ranges support (patch 4/13):
  <20260926-vpu_iommu_iova_handling-v5-4-0322ca5dc10c@oss.qualcomm.com>
- Qualcomm DCP DRM function driver (v5):
  <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
- Novatek NT37802 panel binding and driver (v3):
  <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
Changes in v3:
- Update commit text for panel enablement in defconfig
- Adapt DT as per DCP driver

Link to v2: https://patch.msgid.link/20261224-b4-jshekhar-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com
Link to v1: https://patch.msgid.link/20261126-b4-jshekhar-maili-dcp-enable-v1-0-b6cba1b9ed62@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Jayant Shekhar (2):
      arm64: defconfig: Enable Novatek NT37802 panel
      arm64: dts: qcom: maili: Add DCP support

 arch/arm64/boot/dts/qcom/maili-mtp.dts | 130 +++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/maili.dtsi    |  54 ++++++++++++++
 arch/arm64/configs/defconfig           |   1 +
 3 files changed, 185 insertions(+)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261126-b4-jshekhar-maili-dcp-enable-eb2ce69fcf55
prerequisite-patch-id: eecfd66a55b8f2b7b2fc7d76d815facca0489d00
prerequisite-message-id: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
prerequisite-patch-id: 08ffd8da137637eda4fa6d64a4a7fc5a24ea80a6
prerequisite-patch-id: e2a122366ef9eda62ed553b67ad7456abe62084d
prerequisite-patch-id: f326e012f03e2fc429cf89f48c1a98c0e3f38bcf
prerequisite-patch-id: f8ba8209c71597b55f5903168c5871256b6bfb4b
prerequisite-patch-id: 3263d4ca08492441a2f3c4b7d7724ae97535de29
prerequisite-patch-id: 54c7c8d04f11036d716ec23976e94f962d261750
prerequisite-patch-id: f6e5093f779820655cdcc0f8d5693c040873a823
prerequisite-patch-id: fbc5791f188252671c214a7e89d919b96b8a36ba
prerequisite-patch-id: 3b339f9cdd16347091689138cf48cdb57d6b7b5b
prerequisite-patch-id: c69076156fa94acdebf2cbc20a46fcc86323544b
prerequisite-patch-id: 5fbf45d65ce634e1decf81268f469f07c51b8444
prerequisite-patch-id: 070af0f6d326ae98b3d23c60fb292c1338a55f4e
prerequisite-patch-id: 2d500d57840df2ec316af19364e0e8f66ef7c47c
prerequisite-patch-id: ba50ac2a451d2fade705b098b18642d8c5577213
prerequisite-patch-id: 824412ddb416d43256347baa0dbd47ca8485f6e0
prerequisite-patch-id: 9ab51ce01aedcb3c0cd0eafe09200ef517d3fe4e
prerequisite-patch-id: f29a37d75edec1f6a3fd20d02fc7b438a4922e55
prerequisite-patch-id: b8d1053c74a7c9378e00a8551b94d00a88e49854
prerequisite-patch-id: 55422bddd11f48b55d4d8659875a2fe510574a5a
prerequisite-patch-id: ab1785a727dd02b39afdedb0e0623e5c0c35f241
prerequisite-patch-id: 5b449de279244a3200fa570d5e746807d194078c
prerequisite-patch-id: 76c233ae762f28cedf5e3d6e0c5e33eb76b02d02
prerequisite-patch-id: a036601e6280e82b4d8f1ba0afdbf04285e76f73
prerequisite-patch-id: 529aec287f758d98fdc7760353a50297b737e87f
prerequisite-patch-id: 25c452b7fa03689f57c027168b513656fffa528b
prerequisite-message-id: <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>
prerequisite-patch-id: 3e049a8a6ef8ba6dd748d88d60c5c76dda51e308
prerequisite-patch-id: 62646bbb7dfea704529f259ba3eac7c835ba0c7f

Best regards,
--  
Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

