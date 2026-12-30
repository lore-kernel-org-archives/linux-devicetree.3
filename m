Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612383;
	b=Ij6g6CJJi3oBkKEU2Ll6BWQZv1r2shkfsmsN9ApzvnPwbgQEtDR/KXGt0RRA1RqznWfq
	 MVtaUaU8E2ALiQ0Nm598I1er4mI1GJVELTFoLNgmcku3VPKAwwNvoWrEWZQgl4bof/WOy
	 V/XjHrEYmK6pC7umHBhv/VBzbqxuoWryc2OCtt7maMBmwOGEvcgbvhaUL8SDWGKLD+agk
	 6w4aEovycDTAkKsxqAMc4hXisy+RF/ES89CDxwmLC25834X6LQkiHJxFk0PYNq4lWMvyK
	 4TJkmD8EyRla1m3cwSOEarzatB+PQPTV1eZvgPtrCpcKf5UzzR/lEULYagz30iMMNYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dBLNGraIUjqgWKFdc6AEzpBMbaj92a0zVsqqGNjqW0g=;
	b=QEoLjPXihwDcyTNIq09vqYEFLcoe90yhNjD+kdg+CPOTPPWcuJ9M5Y1RLbI9jBjbrFTk
	 veuWpwLXcQ291Y+LcVb9L5UZEDWwrquXmXvtRLcqYe88n0z/BIUclwhUIVBnWGifbn8t8
	 vmj2y2r9WRHlPlXSTt+ExGa1oVT0fb2JM2l/GKdUzd4QyGw8p3tFNf0z8OhmF3SUWE+KJ
	 TiNCo9x9IRIR4/Fc4DDAjqyKP8tpvP5JZm6sjkKdTBtMsnPq5cXfM108zQ5rXvRSkvFDW
	 +FzqV1xmKpp/3sS6nLv6y713lkZ8LOD6iqLAFMBCPCKdBSE9P+is7fTYFYGcLiOABVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pH95DVsI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ScUErF5d;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B05606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5B05606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pH95DVsI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ScUErF5d
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbNe01366752
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:33:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=dBLNGraIUjqgWKFdc6AEzpBMbaj92a0zVsq
	qGNjqW0g=; b=pH95DVsIiDUNxfFPBQMRvHTCHcFLBMin4Qm6pWlDIPy4V2e6roZ
	S+Pc8oOFL/A1naj7kh+Nd+80QCiSW9Z66N0xFD8A2U8KY2lInMQyOVTIFFncx/QI
	j5wyrsXpX8r0fCNi4Rs9FklK74FTnobmStseNwXPXStNQov6KnvC0wvOeqYKJxut
	WUTjCxAYgJiiSaIAHzq0Yk6ZlGAXtr69lVML48mP8f/mOSLJeS4Dm4h/acyK9tMK
	48Kk9c4Uxp45nBc9B9QeB+WVbw6uUBbYa6s/NIP/i3P5lf9CKKCRWSfxwm4mefoM
	svCuwBq0Qr29hHhFHsyNIXys+UMFtcmAnUQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89jawr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:33:01 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso6913679a12.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798612380; x=1799217180; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dBLNGraIUjqgWKFdc6AEzpBMbaj92a0zVsqqGNjqW0g=;
        b=ScUErF5dqf15gTEMuVIGoT9YU6dIhMpvtXF2CHTT+AXGk7l6BCJBN1A24YQ/iznxId
         eQ6Fn3E5iHwjnlsoLUTschIMnDCJuFjRX5QpvCMJdVqbsf0c5r7oSIBNj7q5CuhCwbpE
         /dwffjvr1hFyGlvi7a4iqvaJBSPY9w0iNNURL1WitnXAPNpbodXIQEW3bN3pnbmk6x4b
         NMpOJ3Zna/tfqZNfo3bu2kZaQ1RVPuLZZinfS9TYDqypl7nbFfm5UTi1r1BgGf+c8XXd
         UlMmjhH7/vImRYjR1WPtX3PIWj6g6hzOC97xvj41PZozVz1OTkcSacJztqnzdY0jmCvT
         722w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612380; x=1799217180;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dBLNGraIUjqgWKFdc6AEzpBMbaj92a0zVsqqGNjqW0g=;
        b=utpIGN1Fq0rYjnkLXFJYTwMreREgQZ55l/yresSC/X1qLNKVNZeSi1XOfUC/A31ELq
         M59GzhDvJrJl/0Qc5LOtx5/Cx7O+g8DElA0PmzU+CNAp/Rl/RteTUofdAUDR3GF/4k7u
         swNeWnGiK87cmS/ujm726o2jHe/XJK5badb1I+uBhfmzHnuEd7WRuE1ceSBkoD7Vm10P
         mcneIebD/Ai8nZpayovXH/EDnGmDx/tgaanG29tiR7suG5y+VCSMlS31lwMQX09FWfFZ
         oS7lT0nJT9cux/e1gfeH3Du/d6Rkif1soaIBFKdXjih6jajqBNjqP9oh/moroHj/H5rD
         oI/g==
X-Forwarded-Encrypted: i=1; AL+hErGcxRvXXUurZtpBifUY39PYP9YskdhQu7lRfKI6AaUmRIZj1Ey8f9gOY+a7KZX7/pVO097RIHKg2d65@vger.kernel.org
X-Gm-Message-State: AB4q+uHhM/7Gtc+97q+quJb+juVcCOQytp05fzIyiTLvz8hHbRL50bFZ
	K2tu/+9I69iZG+flqX3xKfZkeqdTo5sKMMAD1amc98iJFRZXhP5mU0wUduE2wPGm8f/67c4P7nt
	NaSZcWm9ukzEUxtJz/IwCKkllb45v60ANwa+c0xXJYUrgjU4DlJc5Z1eoSnhCjJRAFVQrcgoq4F
	s=
X-Gm-Gg: AZFdTZfktX852eQrij6wFlzx01Sa4QE+Cul9K7LF7wHK8TD5eadlaYksRVvlUQT52aH
	LMynGkqZ9R6kRxU3EUHbWxsWK/dz+uMWF3jvScL+ZMz+JxJ0xYO/Z1pl18GpdmrGpMX5QsNwmaT
	bBl47vlhF1YgTPLD/Xs6Lpu6OEwItVWtXhZS4bk+RvRQgjWK4u9fKgov0b07VAe+atUuaufufL2
	T5tjGQlxAMPGySl0wMFPN9B9G7tJPMYZ4dKrP4TtCYfuMl9p14RaCTnCV6v5OcdcwFfUmDQDOz5
	svHT1OeQ8PTwndi9U8X/I0lZXBdGnBmak/aNcDd0kZBfQJHYArMfKWCx2FLkzjvsiO3cRFCMNAw
	bCfMKRkPx24TYl65i91J3YAdEwSbu1TOxRptYpkcN4Ryv6YIRXBwVCNNNjamjDIWudxki3dPig1
	AV5KcBHciyByB9efXcWm4=
X-Received: by 2002:a05:6a20:10d1:b0:423:8c6f:1ddf with SMTP id adf61e73a8af0-430df1d1389mr26886110637.21.1798612380488;
        Tue, 29 Dec 2026 22:33:00 -0800 (PST)
X-Received: by 2002:a05:6a20:10d1:b0:423:8c6f:1ddf with SMTP id adf61e73a8af0-430df1d1389mr26886085637.21.1798612379981;
        Tue, 29 Dec 2026 22:32:59 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm23037014a12.23.2026.12.29.22.32.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:32:59 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v3 0/2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
Date: Wed, 30 Dec 2026 14:32:44 +0800
Message-ID: <20261230063246.2151156-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfX9XtqDWQip42z
 xsXIOyHYcjAmMW7VxUq0UL6/M9X3exQ+cyv7jH/qHUvnXVx9T6LOLLJ4eBKyBThRWWHzdGKukxQ
 hce0nwp6om7Dp5CrPDqQ9/uxvsgTcyWKaN11JsnGZt/4yOmndl+HdINLnBg6vLF86ObwtxYEOWI
 lkKNR2yTNZe123Qbsbs/Z7Ko4WhKjFYg/M7DO99ct3dbfVH9UpR8a3vdpsOwvFtcRGE9bi13zCf
 +DXA6prsDHeCvey2epKPNs0GxgNZJeP+SDneIa5gTwxV6SMT7teONlzyhzpK7RUff37XpMe7j74
 qcpFwq3xlPGQGiVhQBhp/jeNo1yattJbWJY02K6AIF8XadCm0aXQcdMdOcOh3tglU5VubwjJF+t
 8MHOFzkETK1shP9J05gijPwjH8dyLl/p6JXsNP0mVpxzZXkyq6R/3Wm021eDgyP89FWN5X3iRlD
 s+Vx1rPm8z1gPdMCn/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfX6t0tycJi+pTf
 1wEbMeNf5LqX5dhYcwJO+T7tepHSByv8SoS4XxUa0W9Y6u/z+HbEQxiV7GGGA4ecUAoPbunS4EG
 DvFKJpVGAchpE7V1PuURWbZef9icrsY=
X-Proofpoint-GUID: O6aI4wUaFsumvEf82xjkdFOuKsXJ_ZVx
X-Proofpoint-ORIG-GUID: O6aI4wUaFsumvEf82xjkdFOuKsXJ_ZVx
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b34a59d cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=-acTPLJ-4tNwGxJ_MIcA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300025

Nord "AD" SKUs, such as QAM8797P-AD and IQ10800MD-AD, have NSP2/3 fused
off. Booting them with the full-feature DTB results in crashes when the
kernel tries to bring up the fused-off CDSP2/3 remoteprocs and the
NSP2/3 CoreSight nodes. Both RRD and Ride boards are shipped with AD
parts.

This series adds AD variants of the nord-rrd, nord-ride and
nord-ride-embedded DTs. A shared nord-sku-ad.dtsi disables the nodes
describing the fused-off hardware, and each nord-sku-ad-<board>.dts
includes the board DTS plus that dtsi.

The AD DTs come with their own board compatibles and models, so loaders
that pick a DTB by compatible can tell them apart from the full-feature
ones. One example is systemd-stub with .dtbauto sections, which takes
the first embedded DTB that matches. Patch 1 documents the new
compatibles, and patch 2 adds the DTs.

Dependencies:
- [PATCH v3] arm64: dts: qcom: nord: Add EL2 overlay for remoteproc SMMU mappings
  https://lore.kernel.org/all/20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com/
- [PATCH v8 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
  https://lore.kernel.org/all/20261218082531.536405-1-shengchao.guo@oss.qualcomm.com

Changes in v3:
- Add dt-bindings patch documenting board compatibles for the AD variants
- Override the root compatible and model in nord-sku-ad-<board>.dts
- Link to v2: https://lore.kernel.org/all/20261221025509.555162-1-shengchao.guo@oss.qualcomm.com

Changes in v2:
- Rename "lite" to "sku-ad" (Krzysztof)
- Disable the nodes for fused-off hardware instead of deleting them (Bjorn)
- Add labels for CDSP2/3 SMP2P nodes to disable them by reference
- Add AD DTs for nord-ride and nord-ride-embedded, as Ride boards are
  shipped with AD parts too
- Link to v1: https://lore.kernel.org/all/20261211074334.988348-1-shengchao.guo@oss.qualcomm.com

Shawn Guo (2):
  dt-bindings: arm: qcom: Add Nord "AD" SKU boards
  arm64: dts: qcom: nord: Add DTs for "AD" SKUs

 .../devicetree/bindings/arm/qcom.yaml         |  3 ++
 arch/arm64/boot/dts/qcom/Makefile             | 11 ++++
 .../dts/qcom/nord-sku-ad-ride-embedded.dts    | 12 +++++
 arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts | 12 +++++
 arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts  | 12 +++++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi     | 52 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi            |  4 +-
 7 files changed, 104 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi

-- 
2.43.0

