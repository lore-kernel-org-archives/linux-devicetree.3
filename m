Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018694;
	b=pG+uJ5WCuYaq8X7fvTPITP1Rku4W9kqe4b4rRcJrBnABN6TDnLhoCe2k7PTivGYIRQqQ
	 lZYJVe76joGuRR+mTXTf0ufj+OvToMlhN6OJB5ekQx6UPh/7eJpR6BKgNsC9uUoH/3iTw
	 DXQXxvEGlGj/35U1QMKTkNrgvdgVXSYnmpxRI2bxt19KSlyI8hTLrjY/m9nDfVaobrWTD
	 H4PJOAzXeXSUSlvFORIqS+lWilurnV2QH7BdhXnUEUMjgdgef0cF5+4NlA25nmcO9TlhO
	 9zxv9ckW/BW+Lg5xr0H88uzcMoXeDS0J2KyWKUa0TXmtUQZiZNI0ftsUprDKOFZO4RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018694;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g0esm/Qyu0Hvz7DWL15XBTsLfURl526SSLiSR6CYL6Q=;
	b=QjuePwpjU71gvKai43jUPKBeUd6NVe00k0aMZTKLhdu1b2AE4SfsPYYDJkPpHsbiaTNl
	 xMU2qy49vmDyoVUwWdRiQMZSX2OnQGX6LJvD3lG5AI69869WFgpqgR9D8+v1Gy/BUtb5V
	 vlek8njnB5cT51H7Fg5A6wbkVvNHaQYlF3fJ7WBOqshmJeebPFKnWCehUmdbERvRIau6z
	 nAcsXoVJLWpQICqg0gCzvws57YXeORY11OwZ+rCXX+niWc0T2YdGCQuADo2Fgwg5uj3fq
	 TS+HT/HWCABKpm/6UXixfmLxj7zEDaY52M7h99I7iQ/7+ad/qiyhZlUayVHk4u+YeOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MeMtckVc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YIuFDGs8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1F2606A33B
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F1F2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MeMtckVc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YIuFDGs8
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pRK1872385
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:38:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=g0esm/Qyu0Hvz7DWL15XBTsLfURl526SSLi
	SR6CYL6Q=; b=MeMtckVc/XokLK86uPYZk7+M5rLxfgK4fKNNBpAz6OYW4YkqISs
	yBuXx0gqCMFPk0MAI+4Ps2RzlVkEAh6HPuG5g/COYZOoXvU/cwNpL3R3/uQ8pdHq
	HrbY6KvpwoMiMLa2a8AXvdc+7c9LPwp7r34saugue+NVwUjYwNnRU69xaYoi9ja8
	H8sKYdCXxyKndqQi7PvjBeRkQbfvZde12vFN/NFa9JD6dJNEWvsc/YXsn6kk/pJX
	QkHxv9Bf/zHL46GRn3AnRLl81r5tYyxKSgxrpAubrNW4iZ3KXL56oBuy95WxSTXb
	d6S07oJdCdQIgmgGNA40RpI+c2ENc7yRF0A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj3jc2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:38:12 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso3111283eec.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798018691; x=1798623491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g0esm/Qyu0Hvz7DWL15XBTsLfURl526SSLiSR6CYL6Q=;
        b=YIuFDGs8XAm3tiixCoTjao4Pq6XvUUJXZVDtymHdR4Cag/L3iSa69FtlalTsa08x4S
         DrPmaDJ10G56sVCBvrH7CDhTwnLLy/S2+LFsWcfcX/jbPkyYQU1qlWXEs5xOzLXrgFRE
         T6i+SF2W7yRMnpOPPs3Pf6oQNkjBIWvKo/7nxiNiKXDK0Jvu3g+9w948q0bApnLhoO3m
         osOcsTz1aO6wy3/ZEezIaWUSbuHCMMasP9hNjFJcHXmZd8+zGvBJyWlfdEGYrQtiUUtN
         1YEGxxwyJUqqtuj0IG3fGbx1YjMyWmoTctStW2SWEX/VYj8ADlzNgEcBrPYF/4ORddg+
         MuSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018691; x=1798623491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g0esm/Qyu0Hvz7DWL15XBTsLfURl526SSLiSR6CYL6Q=;
        b=FcuGagGLAebPmgHZKExDdLgGt90qnI1Mmc1vmM8OBlZlLXdFyfpe517k3cpG5SabvW
         fcGXQgf8lHX68kkWHfSHpzJese4d+tbr1MC/bFbXz6Iw5oRh8dzHKLzCmrgaPktTb1Hz
         GvcVnAWXWR+bMFLWEj+P9hJjkk/e4KO3YxhZpfs3H7C3LPSABJHwM0l074ZPyRX/Wsx9
         tdXa4VGozmdneFw4x5AJ6hJi44qWwOqh9a4soPJWD3zI9MpE8Fr06x63fBA5gSadFIpL
         2aCBjKVGnXUGgfCjkxYa7/tGGKbk/BQlLv3DwEqxz2hH4MuMM79Ffku9zEWwjOMFMLyB
         44Xw==
X-Forwarded-Encrypted: i=1; AL+hErGiit47fDzFTzPoElteRMEYcPVqrj7BwtpasFybd/j+6OmgNnOLG98O2HcPMvq2kbjwYtyMTitay9g2@vger.kernel.org
X-Gm-Message-State: AB4q+uFm4ENO/ZVqFvr6zeVBqOldukQHkvTm5fD04vlRFxGnggm5iy2u
	L8LBBtdYx26JN/bhRvwNz2grW7frAKKXz48zQurxE0nNHFm6Qo2dIk5dVHIBG4IQVAZabYD2eBm
	ejrCaIlGADdBMgYqwaldeJwHL+Wh2IpOaBXBJJyMJuPduDt273jobJiup2ZRebZGM
X-Gm-Gg: AZFdTZcct5jiiXhZNmPmoumtFTc2CwjrCUxeh4LuGuMj2qJjpMqx8pceIHdV+pn41Cf
	Xt0KSDpZaiYb1kkBI5hYDb4fN+fzSsBitRY4eiv2Zf3p6LgTeO9989nDLWr1xFlmufrxLHX/L4L
	guNjVMs1N5uyaPSMQ/v5hjkLiW36UIpqrxF2vOH/an80qx5L3qA0veIE49gAK5zB0NnlBAGNis3
	YvfTia9AYINql65qYWkyTe1Ow75CyADMvC9oSYeTwkCEUzFeK7mzV+omsi7yVxiPjhllNPr7NnD
	H4kDRp/ipMnyw53pECsDgAELrZk+yisntOmQDsSClU3XJGkY2bEza38hT18P7cBDlXPG5HHmDBp
	798t6R4HpNh+EGvB6GHavcPMqbPnOziI1bdpElxQ+VpScaI9QR4GzR6oy+C0giORdn7V4ERgEFK
	he62TmDeho6qpAFXgv1MgVuMRHI3z7zi3ZTB/guVMc+8s=
X-Received: by 2002:a05:7300:7312:b0:387:217d:98d with SMTP id 5a478bee46e88-38b2795968bmr6223007eec.32.1798018691169;
        Wed, 23 Dec 2026 01:38:11 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:387:217d:98d with SMTP id 5a478bee46e88-38b2795968bmr6222972eec.32.1798018690554;
        Wed, 23 Dec 2026 01:38:10 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm2902617eec.8.2026.12.23.01.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:38:10 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 0/3] arm64: dts: qcom: Add Ethernet support for Nord
Date: Wed, 23 Dec 2026 17:37:39 +0800
Message-ID: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b9684 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=JYa65rC_vMi4O3EB8X8A:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: VVD_UNBin2_AUoAQwvUk-pmD0yQu_Z_s
X-Proofpoint-ORIG-GUID: VVD_UNBin2_AUoAQwvUk-pmD0yQu_Z_s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX6YtJEbiijpOr
 IKJVYalACTDOeWhB8Xz+296TkTQZHXW7ltvqzP9mX1PEUPszQhRm7yf8EHj0Z5NHsB2l4BD4lke
 FKrrrLzBYGaWhEVpVMDBo0W/S6TfpGA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX1BY03HkpusgM
 yyGRoXDUZoJhJ+Yy/BJqr+310osIhi1Ywtu1X2PIHomhne809fv6IxoWmPr9XVFaE1x0gwOtnBF
 kk4YHP1gZhPVy/8bcTgoFMWwLwhgthwf2l8E1IQ+8j/HdTO7nR90Yxy+2F/UtHTzAbMtExbA3RU
 FkRDKatKzjrLi8vqFOOsveBEXoWTQsk0T6asB7msmUbruzKIOofVBouGKN6hyi2Avp1/dKIIyiC
 Crd8WsLYgdT4gK7OuvISjf9COW9JVFnQsr24OqjWs4iG7FwRSp7ubWLxkPAW9Cb+DE+/kW5YJr/
 cDrGXLzssHlRklsxQhUpiKgdfQVoPofqjAaGPd1pSk2yHPpKboS6HeZR3oeCchdC/PFp5ll/Bh/
 Hq+j39mEjQPR9W5Sf5d2Thk7H7NxtfFLwixZ3nA+6fLXkBhwVze3MSbOdNFnZnmenkxcXOU2qSB
 A8LFdZURHefac8hyVjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036

Describe both 10-Gbps Ethernet controllers on Nord and enable them on the
RRD and Ride embedded boards.

The SoC description adds the two EMAC instances (qcom,nord-ethqos) and
their XPCS blocks, plus the SGMII/USXGMII SerDes PHYs they use. Each
controller gets its clocks, reset, power domain, interconnect paths,
SMMU stream IDs and DMA queue configuration.

Patch 2 enables both ports on Nord Ride in fixed-link USXGMII 10 Gbps mode,
for the onboard firmware-driven Ethernet switch. Patch 3 enables both ports
on Nord RRD, each connected over USXGMII to an Aquantia AQR113C PHY on the
controller's MDIO bus. The PHYs are described as Clause 45, with their
reset GPIO on the MDIO bus node so it is released before the bus scan
reads the PHY IDs.

Dependencies:
- [PATCH v4 0/5] phy: qcom: sgmii-eth: add Nord USXGMII support
  https://lore.kernel.org/all/20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com/
- [PATCH v2 00/11] net: introduce Qualcomm XPCS support and add Nord Ethernet plumbing
  https://lore.kernel.org/all/20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com/
- [PATCH 0/3] Nord ethernet followup
  https://lore.kernel.org/all/20260923084921.3942100-1-zhangfei.gao@oss.qualcomm.com/

Changes in v2:
- Move the EEE clock from the EMAC nodes to the XPCS nodes, following v2
  of the Qualcomm XPCS binding ("csr", "eee").
- Drop reg-names and reg-io-width from the XPCS nodes, which the v2 XPCS
  binding no longer has.
- Move the SerDes nodes and the EMAC phys/phy-names to nord.dtsi, as the
  EMAC-to-SerDes pairing is common to both variants; only the TCSR
  clkref clock stays in nord-embedded.dtsi (Konrad).
- Enable the XPCS nodes by default in nord-embedded.dtsi and drop the
  board overrides (Konrad).
- nord-rrd: Describe the AQR113C PHYs as "ethernet-phy-ieee802.3-c45"
  instead of by PHY ID, so their abilities are read from the Clause 45
  registers rather than limited to 100M, and move the PHY reset GPIO to
  the MDIO bus node.
- Link to v1: https://lore.kernel.org/all/20261101080413.1428016-1-shengchao.guo@oss.qualcomm.com/

Mohd Ayaan Anwar (2):
  arm64: dts: qcom: nord: Add Ethernet support
  arm64: dts: qcom: nord-ride-embedded: Enable Ethernet

Zhangfei Gao (1):
  arm64: dts: qcom: nord-rrd: Enable Ethernet

 arch/arm64/boot/dts/qcom/nord-embedded.dtsi   | 108 +++++++
 .../boot/dts/qcom/nord-ride-embedded.dts      |  36 +++
 arch/arm64/boot/dts/qcom/nord-rrd.dts         |  80 +++++
 arch/arm64/boot/dts/qcom/nord.dtsi            | 302 ++++++++++++++++++
 4 files changed, 526 insertions(+)

-- 
2.43.0

