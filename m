Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769372;
	b=Cj6zRzooKLER7OnqkM+j3aN7m9KQRDOq0joJNazUqN8NLp9KXavI5QxrTSdJTB3Uf8lH
	 r3pdTV1pt7lqrfDDUWfFNcx1n2tmIgb4iXQrX4mf51EMpMYGp9dzcBesvjeuHKlJuMbrF
	 QYPNLBJzja/GQK053gd3kEeTuoe7FtY4PCklKrDms019qZgPH2k70jyDmgSFvNgljtIVh
	 S3BDQufdXYDmpJ/iUH9ut3SZgh5zO8pdk1qizp3mCcneJx2+GfDlEWkW2E9Idi1qClzCp
	 +J3R4lcTpFz/5fjXI9SCKB8bSbQ4cmnDBi2oHf4BZxjbZGXC4tonn5p7iPJNfHaM9Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+zskbS3jpN2WxYOxekWGcjbdLToZkyyHyp95JEvzRNc=;
	b=OdztI1TVKHdzWy/6blFhqnZDLSGPrOA+yFFfVgUQT0uIdy1CL5StwP0ydz0O+PhLlx0K
	 yyhytJ/+KPPM0YSDdMyMwz9cvpa/gW6ubju1m4L3+wM9bbwrJxaWgnLC5qcdR8omxhZrE
	 0UcM0y1gRC7kDZroHWxVo8RUo3FFahTTheON0fqm/cBafZauaUDGYI4/jX+jmPhgNfH5P
	 v/Un1lLipUGtd9Ir2fDhDLmDZzKki9SDS3sGLux17xTb3F+6aoNaqVw2p/5pT95aLAYUC
	 hluarKx5H/cbrrSa4cGoUhReLio912VUIiCopmL3E25FkxUeM8bgoKjC9NTGpRxlsmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hHPFFlRk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="At9jcL1/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1353606A332
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 12:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1353606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hHPFFlRk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=At9jcL1/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9plD2761906
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 12:22:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=+zskbS3jpN2WxYOxekWGcj
	bdLToZkyyHyp95JEvzRNc=; b=hHPFFlRkgf0VXdGmpAD3xkhL1P8kFMWl4Bcd1/
	J7xMk/HaptfKc/j0822oxnxBkbLutpyqfNDlqHn+PcF4Vsk/sbp6vu8t/DkjJ/hO
	1eJXTEAmaa9wz/UccdCiJd8ImS6iPed5JXubBUbxeCcj7zFU16A+9Y6ufsuieuAy
	Tn+oA3qawX0AW8BH2vMbpIi8V/Sv3q2ePhqIHu/sJbKZQU+g2sVv4/3jrzuvijN3
	v05GHPRiZAF+N5dzR4gOmtDM0VL0KPckhAM1r73WZaxmJ5UtsuxLJssZDXtD+M0J
	y8LH10qIUUU0SxQjDpIIaaoa61WCwpn9xP/ttxRRpme3adbA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgyk2va-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 12:22:50 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0578f1d51so55276115ad.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 04:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797769370; x=1798374170; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+zskbS3jpN2WxYOxekWGcjbdLToZkyyHyp95JEvzRNc=;
        b=At9jcL1/99tEtWrylno6lII/LlnzOBe5maKAAISytO9sm2SVCgIWjY2Lvs6hwxVAUS
         MHK8YfiOzt1B3sDshbd8p1lvsxVEWMsQ3atFUFxyqYA3WyiCMlNvb6RrKoOg+njf0uPw
         myEXPeF/dsqJma2AGuIAQdN6BnJ2Ho0OKfTraAZEz6bl2xIsW9yPintDT7w1PXrklOyt
         p9KQkJZIks6BuFjPrYk62/TppVkkhVt/DQLf2W4YPCi/3hwuAl5LeAPlu4u0Tw+6iNAR
         6Q3J2tj/g/xbzXpJkHC9NrYdV68BjOohLw10wpMex+yUVFsEc4GW2CE11bLlS/aEfBl1
         29eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769370; x=1798374170;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+zskbS3jpN2WxYOxekWGcjbdLToZkyyHyp95JEvzRNc=;
        b=tulxfzsUibL7XpvdYf32pF+j4QKvRKe+L2QFCCOVfWz4A1x7FzoEcFK8ZhWGvjQeN9
         dGlDhPfFEBpeoDVEX/VesRJqqd+gS28ifg2TMZv+HY5FxT27CTeT2U2uqaahjbJxRrio
         VJkXsrzobU4H8+76KiaQumWgfmlLsc5FUG/6/4p1ri8i9uEemsmfZnfzeQSaBn1SNuqo
         HOYiutj7xNZX4vr8bctzq016FGv4plu/Q8lW8biPq3e6S0PiF9/JGKvWeettYAczADGw
         W5ky12shyltGePr9/vFaW9kGFyyvAr5bdMMen0Iv4kwdXNARhLoQtwkXt5Gd3euUSSJf
         +Mjw==
X-Forwarded-Encrypted: i=1; AL+hErEkQk54MedNfOIntUUCOa6HAfZyMvwynPWPvzhzpeCVh0S8qvna5K7ahH+NuF7xVt3xw5mmqfEHDxUy@vger.kernel.org
X-Gm-Message-State: AB4q+uEb5NtWC70QBu6HCvCn0qBMhxyll3N83vfST9FYYsAx96qhAnXK
	VBkXAFEzehL5vJeaCXB23tF0PLLqKv+0Mqg94j8GC/2qAP/II9RuDl4TBt39iCVwDVfL4WrhycV
	lgTpKEB9L/QPn/hXY8lj74syD6DhtRVCzw3D8tMJYYA87N3n76dx+rYnJb6aahKAq
X-Gm-Gg: AZFdTZdcgjh049+6zex91czs9VK7f3FMrHBJuL5znnYblTgy6yu4yw5OgKEggpEvx+M
	2Qb8idzk8J9k3GxG5Knd0l+BnXum02OHqLdKumBCrLuQCip+VmlBK8OJFFSMu30gPQRIlwknBbT
	yl8Fb9tjNtEqriIWBeeVIwe4PzIzQq6WD1EdRQNIZAAkj/uG7X7gBUIzEGFhub6xRUzCjdrjTx9
	2xJ1OPVnPKl/av3KR/mQR6/ko9F7m0BD+ZFLUVa7X9r4GFzEeVT5NtUOKAmWxLVwTVsSCvXDrSX
	aQICgo4+RIOl17jbIT0mciqnhwsKu4Gz9VpNiPJ72RvJTlVvnR90frAZ10nPNaTpp929OSUi2nt
	D/DAAKV8q5x8oq7clzqbLhXM8600wwj3HoTIPAEH8Mnz7CAhknb/wOhtJoJFQ9prJYT8k+cxUHj
	pY259SU2cfTo7kR+zysS3o
X-Received: by 2002:a17:903:40d2:b0:2f0:3b8b:9145 with SMTP id d9443c01a7336-2f590f09f9bmr30420895ad.55.1797769369530;
        Sun, 20 Dec 2026 04:22:49 -0800 (PST)
X-Received: by 2002:a17:903:40d2:b0:2f0:3b8b:9145 with SMTP id d9443c01a7336-2f590f09f9bmr30420555ad.55.1797769368611;
        Sun, 20 Dec 2026 04:22:48 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm17384065ad.70.2026.12.20.04.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:48 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 07:22:16 -0500
Subject: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and MSWI
 nodes as reserved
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
Message-Id: <20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHfIJ2sC/32NzQ6CMBCEX4X07BJa5M+T72E4FLrIKlDtAmoI7
 27Bu5dJvmRmvkUwOkIWp2ARDmdisoMHdQhE3erhikDGs1CRSqWKjnCPwYwMzC8CQ6yrDgGxME2
 eZRhHqfDLh8OG3vvrpfwxT9UN63G72hot8WjdZ9fOcuv9N8wSJOg8UaaQiVR5c7bM4XPSXW37P
 vQhynVdv03CMC/PAAAA
X-Change-ID: 20261204-k3-dts-sswi-disable-ee9df877e306
To: Yixun Lan <dlan@kernel.org>, Junhui Liu <junhui.liu@pigmoral.tech>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Alexandre Ghiti <alex@ghiti.fr>, Anup Patel <anup@brainfault.org>,
        Inochi Amaoto <inochiama@gmail.com>, devicetree@vger.kernel.org,
        linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org, Guodong Xu <guodong.xu@linux.dev>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=3605;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=HuzHY6jARUf5A3r+tgIfRXhyYhzTPxXJ/M4e/XXl2f0=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz1E837XawYlidnyCyra9rMdHrNhTXclm9aIlbZWzzii
 k76nvK1o5SFQYyLQVZMkeXw0Zbsra98on2fc/6AmcPKBDKEgYtTACaycC/DXxnHv3sPTnYtZfsk
 sOtnZadQD+fbTzPzW2Pjv5x/EqW17ijDL2Zmp2DdH9k7jbqfOqv/dDd1URc4n72YITvrhPebJOZ
 EXgA=
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzNiBTYWx0ZWRfXyRWyujCWRV7M
 f2AJxuQQ8HllTn73CWt+qIfJ1OxG6YeC7nL2PXdCf9s0VXV0faJjmvJgOn4SqCWpbW/esJRovbb
 06vcy29tT5eA4y7gIpZhk1nV0twd544=
X-Proofpoint-GUID: pvXth-YA4T8F7ggtjS12IKCG11uJ7Yy9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzNiBTYWx0ZWRfX8+5Oo+uXG4Vc
 NV7iyguNcMb56ij20w+2+Ueccb9cnpUSU6Wtj1cv9+chCC4F7aRR+TOmmMaetHoXR5dUXhH+1Fo
 8Nbun6q89XwVHCmTi75ozFZ9Xiwko4g5bVK0pAFP5kJQOEkRbWaGOO7E8I1VdgEsSV2UHpTLi3A
 dQeHHjbsSowDHZuw3P/7ul/CNCmqwBQ978bUr4VBsciWnn6Z/Hk36m55tHa63Jz2w5ago9xeEuF
 Aj99TBJTR61ZJg6MLcgAj1e5TMDk5n5jzVtKkcdTbZS0E1geBq/iGQKcCLpnnJoyHTzKuro154Q
 /rwRZt/5uxcz2Cb7D63W0+pVnPpNBvEKQb/1ILbBEJbug8yFLJutlbl0fnd3eBUibjrBfG1bhax
 9usRwu9dMLr0AgMiSDGk1BQP4qCeicBx9ku3usO8awK3gmOBVsaLPcclqMqlSqaXpcqnae1Dwu9
 v/9PaPovcH1M3puOHTQ==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b27c89a cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8
 a=TjYpR6QoLnGEfGSRbukA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: pvXth-YA4T8F7ggtjS12IKCG11uJ7Yy9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1011 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200036

The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
the ACLINT SSWI or MSWI [1].

In S-mode the kernel uses the one whose node comes first in k3.dtsi.
Today that is the IMSIC, and with the SSWI driver built in
(CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:

[    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
[    0.000000] irq_aclint_sswi: unable to create muxed IPIs
[    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)

With the two nodes swapped the IMSIC fails to initialize instead, and
the devices behind it get no interrupt.

The IMSIC is the IPI device of the ratified AIA specification; the
ACLINT SSWI specification was never ratified [2].

In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
MSWI enabled OpenSBI reports [4]:

  Platform IPI Device         : aia-imsic

Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
device in both modes. The MTIMER node is not changed.

Suggested-by: Yixun Lan <dlan@kernel.org>
Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sLpwwFOXd5cg@mail.gmail.com [2]
Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech [4]
Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
Anup gave the same advice on Inochi's RFC for a priority among the IPI
devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.

The MSWI part is not tested on my boards: they run the vendor firmware,
which has its own device tree. It relies on Junhui's test [4].

[5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com
---
Changes in v2:
- Drop the RFC tag.
- Use status = "reserved" and add a comment (Yixun).
- Mark aclint_mswi as reserved too (Yixun, Junhui).
- Commit message: updated to state that the node order decides which
  device provides the IPIs. In v1 I mentioned an access fault with
  irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
  is gone since v4.0.7 (Junhui).
- Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8cc..93e10c15a6cba 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
 					      <&cpu2_intc 3>, <&cpu3_intc 3>,
 					      <&cpu4_intc 3>, <&cpu5_intc 3>,
 					      <&cpu6_intc 3>, <&cpu7_intc 3>;
+			/* Not used: the M-mode IMSIC provides the IPIs */
+			status = "reserved";
 		};
 
 		aclint_mtimer: timer@f1814000 {
@@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
 					      <&cpu2_intc 1>, <&cpu3_intc 1>,
 					      <&cpu4_intc 1>, <&cpu5_intc 1>,
 					      <&cpu6_intc 1>, <&cpu7_intc 1>;
+			/* Not used: the IMSIC provides the IPIs */
+			status = "reserved";
 		};
 	};
 };

---
base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
change-id: 20261204-k3-dts-sswi-disable-ee9df877e306

Best regards,
--  
Guodong Xu <guodong.xu@oss.qualcomm.com>

