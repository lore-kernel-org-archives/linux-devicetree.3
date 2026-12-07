Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641133;
	b=eaLbZOXosdw3wjgDcalROSffnKwFoewTC/Tf+AE4sHF2rsTMZZis5VM3RRRZn9Qg9IjU
	 N4qpecLR2f2/GlMYSVvC6tXArpf6s2mvZOQdQERzWaeUetFzvUKpbiyw3i/0wshV4X8UP
	 GTWz40TBxGGCTKdsiqgelty6AoWAJ/1epRhuFTF55VyRv6m8lY59N9AEmGOlSkOKhO/WM
	 qRVwNnOkEDflSzc+JuCVBLxXxpVhgrILowvdLpUW7l+7ZAzB+Y9/2//ZJYcWYCTz2h70/
	 Xj0ueeOwmX6Ya/5tZTiZaVDr6HdPu5V5K3UZic/MfARY4Xkm70BxPX4//g8Me+pOFaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TQEF28UCaxHH7pUjlE7CBNxLbdqBmMvbouKGL0qqIAM=;
	b=s7vLLQ0zveC+A3erXulBWd5a9O8zAJvKBCaney1dA1Q7KeGmVSgXDjtQY+ghxw/4Cchq
	 c8mcCGBxMc2DUMii4xmzvXnsNdvH4L9clrkpwvJb00YXP8RzbTP8Q23QFGVlQ0oFoImfV
	 WC/NaULtcsYyh7MmMlvUHUMKNBQCU2MvJC2tF0JMWGSS9hFTMZciJg7RyjKGSPsQqNSli
	 WkQVhWpwBqvyFie2NOWMizZvlpp0LBe2Y1lY1MYLO4LjjF84lgQTgAEvMB4qjpuZlK94a
	 u8d/MNygq9ioF7pDC2aUt0vV5cK1At0ryWIMuluLW8hlMJxx/eVf9TSy4dLnfyjp0hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tzgu0nFA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZUy7Ltd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6E5606A324
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B6E5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tzgu0nFA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZUy7Ltd
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjRcC3090614
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:58:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=TQEF28UCaxHH7pUjlE7CBN
	xLbdqBmMvbouKGL0qqIAM=; b=Tzgu0nFAgO55dzWWBrcsXHA/4hjSMTmBG3zSNW
	ADXJD33BGZXddo/VAvtXr2j5g7bOJSOH83ZHV/aNwyeT1Syd/55Byl9dT66nCLmi
	Xc3vrdvWDWm5CVmSMxPMl/vIZOq6Sxh8DPZ5HR4RIRG2V3IUiPio8Kct7OFHoGdY
	BHVf9jjaKcoS3/EhLC0fHIDyh47GPwUUUvX3E4J1KTQDnnc2DOkgI8PfNeLa67GY
	PRvgOIQpNMGPOUnpuFqkrAXv4082xpgNR7GRKdhrktAzn+Mu0DcmwASgpqakGzRr
	B1Zk72iQp0ZsDFDK2OSpXIFuYIV7KUX/0AjfUG4LUJh+4CNA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayg1f7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:58:51 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0558afebeso1675625b3a.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796641130; x=1797245930; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TQEF28UCaxHH7pUjlE7CBNxLbdqBmMvbouKGL0qqIAM=;
        b=dZUy7Ltdx3jf1KtbHnDT2MVtBJTmIa4iMc+cY3WGbAnMchh9BFNWa1zBFrjS6Uo/ON
         bcY7HiXv6R11vD2WVBRpbjSVVjcTLKYXxQa3DVEcQ9ooH8wxqvDMM96TMXTP9wuMp1Hq
         CCcjHUw98TNLuj3zjQbWjB7+hHYmsjMDiY6yZSTWFp3OKYiW1I7lVXZOr4bjvh/Uiwvx
         bdJuybSXhPzlpOUzmXODBLboLvFUI8KNi7DsAeRaYGP2ZDKImG5TLjvR3c15jXVAIr7M
         5XQYpyMaIPjPeeDq5Wwj+kiMK8bSNqCdKRMjtpwd4FgDwIkZACXvazA+uJHXHmxSxEUn
         Uc4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641130; x=1797245930;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TQEF28UCaxHH7pUjlE7CBNxLbdqBmMvbouKGL0qqIAM=;
        b=fng+57ODi6/ycL/qOGm/P+dGcgfQQ2U+vUbFTsK10t9Zfs03dFEq/lDbXdmyfmL3g3
         CA7NM6mDDwKSjbkRhrGWbolAhvKJx1tkZc9e7ZFrPdZ65MvDW1wwwmGXk9fpyACxhJlT
         Ct2H1ml5LP9uzTpTBiM3RhtUzU+Qwjl2LjjXRwyh/ooA4O7Yctg/tKSurQZ5gDP58fyh
         +faXmTv52eLwyUcuxSaAVSkW23mWDzG4lrZl8eNGllpnyd1XqO4FpvWPGSyP7NXrzTm9
         agmNRLZNRUz5k23ZQFr0fmOyHIzh6jKPnyi7STHU47lov3BJUG4CuhQOm6QPZKbe7G7N
         xz1g==
X-Gm-Message-State: AB4q+uHb7OaRi5QasrRWwTMWo52KHcUpmtLAFO4voYWpD1mW5bSqIwbZ
	ABxr8mdJ9KHG7r6zjzGZAak7aeXBu0Q7lm+EDhsdMTOwpT1dPMrTaB8JM/STiOoUIl5v7W29/HC
	AcyKvwV8G4pBagllyXYPHiI73A+3fwi0sch0uLrbZsmhnzYHmLruesRGuNnBjJYoj
X-Gm-Gg: AZFdTZd8Oe80yDpnsGWdKlUsrxd60zqLMEnr1voODpSWzx93kjDR3RISicz0frW4I0f
	6b/kaHRit2q47K99nDrVrPzWjvss7nGBzzxZNrZoUEVDRwrLfQrXG3Iq78VXv7Eq6ThpyproyoU
	yBNQPvYMmtx8tWWEYyxyS92aMM5o+e/49OS9UUztWlkMzHfFmeNx5ryrN8xXSGW/Kbp63sJRZGG
	iyRNXKMafGv0PFfYcgx4eHZBXIEkFnstP0O6d8aXRJqXS5MTPQ2CRyJeZNMyLGKfgWLBuA49/im
	/ol2JrDf8F/lP8gKLYzoO9dCEvvDtG9aHjlmIXTVM/643zA6WC8Ew0+JyNNq26UTuUMHdq6/Kbi
	JWav2KSLVLQbTlcG/YJG8MiIQcUS8GKw2DNY21oiwNOMATNpwFLsir93pkJO/W8ld0smC6Y82YO
	vuZy+O7xkhFBA09P5XW7vNevArpBloKn1V
X-Received: by 2002:a17:90b:394c:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b5e0554149mr9925368a91.5.1796641129708;
        Mon, 07 Dec 2026 02:58:49 -0800 (PST)
X-Received: by 2002:a17:90b:394c:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b5e0554149mr9925350a91.5.1796641129181;
        Mon, 07 Dec 2026 02:58:49 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm21914978a91.12.2026.12.07.02.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:58:48 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH v6 0/5] nvmem: add Qualcomm eFuse Ethernet MAC address
 layout driver
Date: Mon, 07 Dec 2026 18:58:37 +0800
Message-Id: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAF2RFmsC/43QwWrEIBAG4FdZPNfFUWPMnvoepYeJ0a7tJtlqV
 rosefealNIcGvAy8MPw/cM8SLTB20hOhwcJNvnoxyEH9XQg5ozDm6W+y5lwxhUAMDqk3va0vU+
 W9hg/qBsDjdeLn3I02HWBolSNRuCaVTXJzjVY57/WjpfXnxxv7bs10wIvG2cfpzHc1yMSLHu/f
 aKgLwFlFIR2NVQOtIHnMcbj5w0vZuz7Yx5kqU18C6sSmGe4UU4iM0xzJXdgsYXrElhk2DAOda0
 q7ZTageUfnEcJLDPMROOgZeiswR242sKyBK7WHxvg2DRCC/cPPM/zN16Ws/xPAgAA
X-Change-ID: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796641126; l=6625;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=zbmM5PN2rX62q2am9rtqPvpn4WZnZ9VGoODlVUMUICs=;
 b=NQNRSwFJQwYs2GZeoD96My5TkDOJfT3s6BJ7rAm4d0mJLuIncGQGqbM3HTRp/7l8Nv/wUpEDT
 Z3qV0qY2mYkDyAhHKi+Gl4pTvMllACwEj0YHwsjSH0HcCZbLVLYxaOq
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX4dd1u3NVg5vT
 N5SVs/7ywgpsCWW1ouYCWV87QF6TzZqhHdhA+3qmyftvbVrrw9S4CM6UBoBLN9VbS3AzzFmcU+C
 T6WDEj4swck/mBschyyGPPRCa8AcpBW7UvcgZ/s+6kVpzs8duoBAioUn3lKSzCvV1powV32rZpf
 aIuuulfdkwCjk/te8NEXQ0fjKyw3IlZgShvfCQd6vWcdRlvko9I8naHEdyUGlDMJe2Z4ySsTn19
 FEAbUDP1E7ATXf1XR3eiHddxH0eFjHj5REoN2xIk/Hxyu9Hl+7YqgWAKtEO4hHrYl9oPVlm5Nym
 zLECH5UAHVF1lHJ0w8lxNBQoqRpnHvkuTaHS9DjYXeCeyc5eiP81xxmXcEF901rk6loBzoVYt2I
 WOP9K7qwMy52ZPhLFyEIilXzNatcrIxXiDVY5lT0tgu6/d1aEpvXy+d3vIwX9bG9qbv6ZnRmLwa
 IoeVySueT6XkQedmQag==
X-Proofpoint-GUID: b2GIajTp-1pcgwNs4Jshxepp6lu3bpoY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfXwcIGsPZKBP4z
 KlBMqL1dDS4++esjVLG9XR1lDmnBOnVYnb4DFGdkTQi9RqUBxyZNMy5RqKGcMb5H7KAYp0kbGHo
 fBGd5v9HBoTGOkkS6/HrPp4wdzV5MrI=
X-Proofpoint-ORIG-GUID: b2GIajTp-1pcgwNs4Jshxepp6lu3bpoY
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16916b cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=k7RDWn3of4RUgN19HO0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033

Qualcomm QFPROM stores Ethernet MAC address bytes contiguously, but a
given MAC address may be formed by selecting a non-consecutive subset
of bytes — for example, bytes 0–4 and 6 of a 7-byte region, skipping 
byte 5 which belongs to a different MAC.

This series adds an nvmem layout driver (qcom,efuse-eth-mac) to handle
this. Each cell node in the device tree specifies its physical eFuse
offset via reg, and an optional byte-mask property selects which bytes
within the span contribute to the 6-byte output MAC address. Selected
bytes are compacted in ascending bit-index order; unset positions are
zero-filled. Without byte-mask the cell is read as a plain contiguous
6-byte block.

An example: assume a MAC address is assembled from efuse registers
0x360d4320[31:0] (bytes 0-3), 0x360d4324[7:0] (byte 4), and
0x360d4324[23:16] (byte 6), with 0x360d4324[15:8] skipped (byte 5).
Map the efuse region as an 8-byte nvmem device and define the cell
skipping byte 5:

  efuse: efuse@360d4320 {
    compatible = "qcom,nord-qfprom", "qcom,qfprom";
    reg = <0x0 0x360d4320 0x0 0x8>;

    nvmem-layout {
      compatible = "qcom,efuse-eth-mac";
      #address-cells = <1>;
      #size-cells = <1>;

      eth0_mac: eth0-mac@0 {
        reg = <0x0 0x7>;
        qcom,byte-mask = <0x5f>;
      };
    };
  };

  ethernet0: ethernet@1a00000 {
    nvmem-cells = <&eth0_mac>;
    nvmem-cell-names = "mac-address";
  }

  With byte-mask = 0x5f (0101_1111), bytes 0-4 and 6 are selected
  (byte 5 is skipped), forming the 6-byte MAC address output.

Patches:
  1/5  dt-bindings: document the qcom,efuse-eth-mac nvmem layout
  2/5  nvmem: layouts: add the Qualcomm eFuse Ethernet MAC layout driver
  3/5  MAINTAINERS: add entry for the new driver and binding
  4/5  arm64: defconfig: enable NVMEM_LAYOUT_QCOM_ETH_MAC
  5/5  arm64: dts: qcom: add eFuse nvmem cells for Ethernet MAC addresses

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v6:
- dt-bindings: rename byte-mask to qcom,byte-mask (vendor prefix required)
- dt-bindings: add minimum: 1 constraint on qcom,byte-mask
- dt-bindings: add $ref: qcom,efuse-eth-mac.yaml to nvmem-layout.yaml oneOf;
  select: false without this reference caused the schema to never be validated
- dt-bindings: update patternProperties regex to ^eth[0-9]+-mac@[0-9]+$ to
  avoid duplicate unit-address warnings
- dt-bindings: remove labels from binding example
- driver: rename byte-mask to qcom,byte-mask in of_property_read_u32
- driver: add fls(byte_mask) > reg[1] bounds check (highest referenced byte
  must not exceed declared reg span)
- defconfig: change =y to =m
- defconfig: move entry to correct savedefconfig position after
  CONFIG_NVMEM_LAYOUT_SL28_VPD
- dts: rename cell nodes from eth0-mac@0/eth1-mac@0 to eth0-mac@1/eth1-mac@2
  to avoid duplicate unit-address warnings
- dts: update byte-mask property to qcom,byte-mask
- Link to v5: https://patch.msgid.link/20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com

Changes in v5:
- Moved byte-mask handling out of the nvmem core and into a standalone
  nvmem layout driver (qcom,efuse-eth-mac) instead.
- Dropped the nvmem core byte-mask patches; the layout driver is
  self-contained and requires no core changes.
- Updated dt-binding to describe the layout node and its properties.
- Link to v4: https://patch.msgid.link/20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com

Changes in v4:
- Add nvmem-layout eFuse node in Nord dtsi to expose EMAC0/EMAC1
  MAC address cells using the new byte-mask property
- Update cover letter usage example to use nvmem-layout style
- Link to v3: https://patch.msgid.link/20261117-nvmem-byte-mask-for-split-macaddr-v3-0-c02177658f66@oss.qualcomm.com

Changes in v3:
- Align cell->raw_len to word_size in byte-mask branch to avoid false
  unaligned error log
- Remove redundant nvmem_validate_byte_mask() call from
  nvmem_add_cells_from_dt(); validation already happens inside
  nvmem_cell_info_to_nvmem_cell_entry_nodup()
- Fix DT binding commit message: remove misleading "multiple reg
  entries" comparison
- Update cover letter description for bits property limitation
- Link to v2: https://patch.msgid.link/20261116-nvmem-byte-mask-for-split-macaddr-v2-0-96f4a0c08264@oss.qualcomm.com

Changes in v2:
- Move nvmem_validate_byte_mask() before the nbits block so byte_mask+nbits
   is rejected even when nbits is set (mutual exclusion bypass fix).
 - Run nvmem_validate_byte_mask() after fixup_dt_cell_info() in the DT path
   so the provider callback can adjust cell info before validation.
 - Set cell->raw_len = fls(byte_mask) instead of nvmem->size - cell->offset,
   limiting the physical read to only the bytes needed; avoids large
   allocations and read failures on providers with protected trailing regions
   (e.g. sec-qfprom).
 - Tighten the device-size check to ALIGN(fls(byte_mask), word_size) so
   word-alignment cannot push the read past the device end.
 - Zero-fill output bytes beyond the last selected byte with memset.
 - Simplify compaction loop guard from i < raw_len && i < 32 to i < raw_len
   since raw_len is now bounded by fls(byte_mask) <= 32.
- Link to v1: https://patch.msgid.link/20261113-nvmem-byte-mask-for-split-macaddr-v1-0-138f715f18c1@oss.qualcomm.com

---
Hongmei Xu (5):
      dt-bindings: nvmem: layouts: add Qualcomm eFuse Ethernet MAC layout
      nvmem: layouts: add Qualcomm eFuse Ethernet MAC address layout driver
      MAINTAINERS: add entry for Qualcomm Ethernet MAC nvmem layout driver
      arm64: defconfig: Enable Qualcomm eFuse Ethernet MAC layout driver
      arm64: dts: qcom: Add eFuse nvmem cells for Ethernet MAC addresses

 .../bindings/nvmem/layouts/nvmem-layout.yaml       |   1 +
 .../bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml |  93 ++++++++++
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |   1 +
 MAINTAINERS                                        |   6 +
 arch/arm64/boot/dts/qcom/nord.dtsi                 |  20 ++
 arch/arm64/configs/defconfig                       |   1 +
 drivers/nvmem/layouts/Kconfig                      |  11 ++
 drivers/nvmem/layouts/Makefile                     |   1 +
 drivers/nvmem/layouts/qcom-eth-mac.c               | 205 +++++++++++++++++++++
 9 files changed, 339 insertions(+)
---
base-commit: d26955e57475434b59d43ba372b2a50d33d5e0ed
change-id: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

