Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365354;
	b=Z0bUT/YZLvPQumr++Tlzuf9Jdc3f6TsF6Gb3OHV/UcCBZBR3dHzlsE8LK7ZoeMVmIkz3
	 PsC7Wp9eEuLlrC/Wp6yjuzqTaMepHqXpKGdqCbKT8Ai3shfUgha0ONlSLx2AR33d7z5Z6
	 sMfDjGA5Z3ccvXbdk+QPL+ODmVzH2s9GdB7T5pWcvRNDMUO4WhJmVuoLIdefSAbpgaIKr
	 OoTi2BVfYPKuIz5lfRDO9ngiz3u1qzi97p++lyGkqClbWQUGJx1JOSxcezc+ZwTDOq300
	 UBHS0yBR2BBXAW69mFauchDOqv7oXz0SbAtJ/yfqKTVl/bY3Odoh5H22yXABxVSf4jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OovYQsjqKaBgaLwm7xz3uA/zSlTnuAdaOqAcxFs1eEY=;
	b=rpcTtZzau0Ye/fBQ7/oHI4KaKPPyewmTN/jGUbE1P/B1/GxRe/5kWmaSUwAqe6zvdWK/
	 AdrAZNN4J0XE6i62KNr5Vp3OixWmEVzNCSMISQQzDh+TufQDDxFK6wUSaWhvJr1SpSoYq
	 MJ7bBKzci0k/HpF2jF/kFZttjjZfC/k4fupN6QGVud2d+K5Z8olOnRfNMkaRJlb3JDuwc
	 7UNFAT/DXcP18NrCLaWec/ycPr2YjN8ix54vaPBBG4QzuiJ9z/GjwBUSBPkAtZJLyPVKa
	 RJqlLfzhz0YTrMNCvc1SBdYIVbtC95SHFaVm/6KmvmLyK9LN0cj1E7tA/6cGDU8ZqMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ci6i8uR6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eShjKNs7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438EC606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 438EC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ci6i8uR6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eShjKNs7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45H8w03647530
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 06:22:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=OovYQsjqKaBgaLwm7xz3uA
	/zSlTnuAdaOqAcxFs1eEY=; b=Ci6i8uR6Gh2GCdWxuqZ+/Cdq3JYoKCvQYPIFwM
	LOwDEf7p9nfDK2jZlBoVKYqo+KXaO4BwAG4pB2k3/k1VviTwd1HtTYwk8Cbv2VLn
	DislhXl1oSQsd1a8Zo6G2j//9hP8kpJiced6NussjXKovB8AtEsnoFgzTLx2lElD
	I6LNzKC+3CmKMPpChWKmrQ83e7x5mh1NMIoUCgDo4eTQR1JfRH2cIbrsAODzcrEk
	ebX/X5N9lsfVrhhK9VJYVwrDJf5dhAY5ZN1W58mm2M+QhM7FOmhdD7MNaKLNOlE1
	8u+rfakkkw/xEYsV4+xUiheDfJhzHJlaHXbrOxIm2GsURivg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w87cd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 06:22:31 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a0688a43d3so449019b3a.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 22:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796365351; x=1796970151; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OovYQsjqKaBgaLwm7xz3uA/zSlTnuAdaOqAcxFs1eEY=;
        b=eShjKNs7ADUiFY0ta1Uz8HYjJ5J2vYAI2RQz5UfGRIEfuFspKeMoR1AMjo0LLcYBk6
         4eIxlPmd37H5KviCP7NGCEDkK91cRE1FRH57UqtKUqPazRywhXl1cGEIspqZpW0A3WfN
         AYbFtncGZOwICHcVY2aDM7HFaHmEUeZYgsX5e3KAMuJNKRG/60RP+lG2rnWUlOXSx6kw
         hQd5wAyLIO0FaZYTvyrG2QDl5miSTqxYXTVijk9FpHDwT9iEMf/CMl12omYoZhGrGgm2
         +DlhJM59Za0aahEcMEpTZsIeucHU9yqkrtdaYQb+7C/UT61D9Gr6oY5VK5rkTexjH8k9
         FhEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365351; x=1796970151;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OovYQsjqKaBgaLwm7xz3uA/zSlTnuAdaOqAcxFs1eEY=;
        b=n6S5kx2DYc6/iXC5OyspTy33dSNexJ2NQ2fzxI6HV9JJN2z/au13Aq7zDhbRd125pU
         UF6h6DKt/YWVU/x/pr44jbpBXTNiWXD/tqHs9H6db0tiby9gll2WrDArUwKaoZGh9ZmN
         2jm9+28RUHPqhaQxMkkNnAEfO103sIrxF+jf2pMvppK93hNWv1AGIjKZPtHepLgstH6A
         oIb38ulaGwmMrsvjaH/I3AZ6lviUxaVUPw8YaFWMVK5PFIgJ/bg77laT+gTMWM3OIXgP
         weQmBsrzHRRCDSXyd3yDirqhiRaXuEkyIuI6qNzr1wPpS9UnXiW7GdfdiOyZBkycBAPz
         SK5g==
X-Gm-Message-State: APuU4Z9FnHZv3g7/etdlUIRO8+DVSV3pv/p5tRIk5abVbs/pt9yIPKvS
	d2paDZGT7TW9SJFNNn9furgOAxiVfom/2nGJ5XGz2e9FHHo0zdh6YxrhB68IKr4VRNoEReaGJ/x
	mdKHnmgJHWlYCrH8tWQCNh8F7o26YZ1P+EzsuuAn5mruBJHUpqwGfAlDprS0KL95P/7FM+WBZ
X-Gm-Gg: AZFdTZcqAQ2uvNtr78jBSfxKnRBuovkyPNN56KHtS8dfoQRf9pnvjGfw2qP3aGkQomn
	l4sxOC9fFZHWFon1xicRXs/U4WeMlYfkxXgC7C9KktmtoQPCSiHnVR01loXBKgCxIwFb1Mt+Q7J
	tIss3Bq0TA/hZVrrMhKKWtcV45sr8L3RgvbzgzOZejBG5JmyM1gC1Ky9zHPA0nVqnG01tIfYhDi
	eTnI5lh8NYP2xFqrT2wmax1M25Lv6dQNYTm45Cwm8Uq4vL17cxPg2cWXxvrR2MMvt8RVxmIEO1V
	fQXPfm3iUwfsimfJrp0ECoz//ESBNDJn9/jDPfzviuELsSvOAL+dIcss3WBSuBtPi4JBtjbqiLI
	RjiZuV698zh5pMIQ53dberttLDJf34YiMoggmtWR092Asdkfbe4LAlx6JAcoL+0DAe4XUlwCI50
	WbouOpui9ecqxVKr2w7CxnOrx9YuaVWxg7
X-Received: by 2002:a05:6a00:4c91:b0:89e:8242:f35f with SMTP id d2e1a72fcca58-8de2cd41141mr1207349b3a.13.1796365350810;
        Thu, 03 Dec 2026 22:22:30 -0800 (PST)
X-Received: by 2002:a05:6a00:4c91:b0:89e:8242:f35f with SMTP id d2e1a72fcca58-8de2cd41141mr1207330b3a.13.1796365350277;
        Thu, 03 Dec 2026 22:22:30 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1397d865sm806197b3a.56.2026.12.03.22.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:22:29 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH v5 0/5] nvmem: add Qualcomm eFuse Ethernet MAC address
 layout driver
Date: Fri, 04 Dec 2026 14:22:24 +0800
Message-Id: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACBcEmsC/43OwY7CIBQF0F8xrAfDAwrUlf9hXFAKI44UhUrGm
 P77UCeTcaFJNze5ycu5746yTd5mtFndUbLFZx+HWpqPFTIHPXxa7PvaESVUAADBQwk24O42Whx
 0/sIuJpzPJz/WanTfJ6y5aJUGqkgjUXXOyTr//djY7X97vnZHa8YZni8OPo8x3R5PFJjv/vbYg
 r0CmGBgykloHCgD25jz+nLVJxNDWNdA82yhz7BYAtMKt8JxTQxRVPA3MHuG5RKYVdgQClKKRjk
 h3sD8H66xBOYVJqx10BHtrNEv4GmafgCfMgvi9gEAAA==
X-Change-ID: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796365347; l=5532;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=xTHVGcDpXPcqih9pML8e90aib2KDPKif84W4wu/SyvU=;
 b=iEf2CmzrGOVK+aAVuaX/ksXkLnItRm2GuFcQHBU5l8YB9c6GMYWg4a6nmoOZbfU0PctIX9gRt
 KMWws+1LmHuAYiki9jjgHjqjtq37+N8KL1PV9mVbotZfsLgU5p/XFX8
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfX8PPEnSQLAply
 WD1YV+DP+B3GJJiYed7ym4jAyMX/+zAMPSlqzG+8si7tzvciR8DHXiQe3UKZYnzFJdyvqAKv28M
 xUJW//mFa8A+NZxSBTAwWjKJBSXHWruS2HGN3b/f6SpUijyVDjU/023dhL1yyKNrcWIml2Ps2mw
 kRi081KrR+HKinFJFZfxAEwxuadgh+AOLu43t8UCJHdv+gz/pTQaNyBqGgPYbFS/oX1utCEm1o+
 T0QEUvTIz6AM0NxJJWabKRKxDc2xR4/lHgDb5km9sIZK59Z98rRxPczLB4QCg1+pArWUHbQA0AH
 hCjihg8iMqAF20kBMg1+ePXKWiEzcGN2NEgOF2x+4ESvqk6exEtRvNeXjIDWinNtcCt06jduJ4B
 VBTXpLtUNr1ztLu4F5M0dOGz6OtLAa5vQJnzQhdFrKX8L0i0uNka7LSS0VGmJaW2OP7maymGI5X
 hJ6ZZUiKCUNgHwj2MxA==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b125c28 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=D4hZTbpjKzgbeJz4Ar8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfX7gG1bsTN1dui
 tC0JobhPkAd2/7Icbvl6DHaGz2ouSFQZf54EPXLsGqWJq7oT1qikvuvgWbRKAPwj+uYOeNA96cY
 z3LSoRJyLnr7CuZ4lnUF51uPbwGU3Y0=
X-Proofpoint-GUID: HRKxViDlLgaDG1q0QG5J9TUYXc9CtBef
X-Proofpoint-ORIG-GUID: HRKxViDlLgaDG1q0QG5J9TUYXc9CtBef
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040025

Qualcomm QFPROM stores Ethernet MAC address bytes contiguously, but a
given MAC address may be formed by selecting a non-consecutive subset
of bytes from a larger eFuse span — for example, bytes 0–4 and 6 of a
7-byte region, skipping byte 5 which belongs to a different MAC.

This series adds an nvmem layout driver (qcom,efuse-eth-mac) to handle
this. Each cell node in the device tree specifies its physical eFuse
offset via reg, and an optional byte-mask property selects which bytes
within the span contribute to the 6-byte output MAC address. Selected
bytes are compacted in ascending bit-index order; unset positions are
zero-filled. Without byte-mask the cell is read as a plain contiguous
6-byte block.

An example: assume a MAC address is assembled from efuse registers
0xFFFF4320[31:0] (bytes 0-3), 0xFFFF4324[7:0] (byte 4), and
0xFFFF4324[23:16] (byte 6), with 0xFFFF4324[15:8] unused (byte 5).
Map the efuse region as an 8-byte nvmem device and define the cell
skipping byte 5:

  efuse: efuse@ffff4320 {
    compatible = "qcom,nord-qfprom", "qcom,qfprom";
    reg = <0x0 0xffff4320 0x0 0x8>;
    #address-cells = <1>;
    #size-cells = <1>;

    nvmem-layout {
      compatible = "qcom,efuse-eth-mac";
      #address-cells = <1>;
      #size-cells = <1>;

      eth0_mac: eth0-mac@0 {
        reg = <0x0 0x7>;
        byte-mask = <0x5f>;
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
      arm64: defconfig: enable NVMEM_LAYOUT_QCOM_ETH_MAC
      arm64: dts: qcom: Add eFuse nvmem cells for Ethernet MAC addresses

 .../bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml |  87 +++++++++
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |   1 +
 MAINTAINERS                                        |   6 +
 arch/arm64/boot/dts/qcom/nord.dtsi                 |  20 ++
 arch/arm64/configs/defconfig                       |   1 +
 drivers/nvmem/layouts/Kconfig                      |  11 ++
 drivers/nvmem/layouts/Makefile                     |   1 +
 drivers/nvmem/layouts/qcom-eth-mac.c               | 203 +++++++++++++++++++++
 8 files changed, 330 insertions(+)
---
base-commit: d26955e57475434b59d43ba372b2a50d33d5e0ed
change-id: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

