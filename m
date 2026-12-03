Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309619;
	b=Tg7YxtZZy4492JDmEICRKKQfTMo+M920nP97Hml4l/62D2m9ceiDjcSjAOdDQ8q5iGHX
	 Ps8OE2ACw4UrvhuSD4Go38sZh2Pgt32rRSUtIEtFSaJwYt8UP/viFTTMc+cUjtGD+6YCa
	 On1VW68eS5ji0yw1UNVUx8m9uhUkBi4+AQENDlUTxSZB/Z14Jr7dVBhniaMO7z3J0D+zF
	 zx4Vhy9guVI8mIFwDZInwSVb7zpMXqCfdLpNrMHYgrocPxQq07DdblP7hjKf85HiB2yzt
	 Pe/uDJ+zfv5UZtzXqj9Vf/9lfiq6SGEwTRkdS5wyqlSwgXBr43ofs7H2G+wwl1MLiHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KnnG26L/+GDmTnXhdXcC/9iOiD9cbUWaU49YCeTmuoI=;
	b=LGLHYfzdrIIrw/aCC+srcQiOsUy5XD44oEA9Puyc6OBfXlZCmJF3B/XrUdk+xoKcC7s7
	 qAhuoak1EIeUHVBJU867AX4r8juX8JPcubUTVb1KtCgHZRnz5njaiiyV+UCiz421mBrJd
	 SgxZrdVhepRSEze4Npa/QZBT+YpNiYkprN5cAjnmli6cNPVzAzlDdNxOSygFiU5L4fz5O
	 0Nadsw3BELUosA8M0sXN90zx2NQDq2h/RgbBv3CvXwpJ2qWW7B+lV02FeRLcte6Brq7eM
	 7dATAkj5JZyKHp9kVoYHCj+WA/J9xPsVSeiOgunCWwJko2UghZZ0b9qeH4VY9FbM3Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JTb2KmHA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D+HZ61lm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF79606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FF79606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JTb2KmHA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D+HZ61lm
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EYNeE934810
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 14:53:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KnnG26L/+GDmTnXhdXcC/9
	iOiD9cbUWaU49YCeTmuoI=; b=JTb2KmHA0MlRmmbg+dEmu3Qn4Chvgn54LovchA
	VwXY7UF1n82Bw+oPraUYwxiCdoNuoUL8k84nGtuUNw3oHtxzGVcutxHokefg8GKO
	KelbpXGXrq9JAk7OBNQtSqTrhbt/6R6DEnAovvv6LH3l2U/y1mtkQ8fuVmA26Dlp
	xTl4H8d6TQ2ihW8IlE5Kk1Gb291RpLezLmOd8FD/Nyi8uEcXG9fXdH8k/Gxs0sN+
	VcVIvnw8LRG6IPMlr2Cg7HX1wjTgCpS7L9qYL8e5b3MGWOaqsMJ+dokZezSvRlHJ
	jRYyp5vTIKjaPuOF9/87wlWrRHFZuAxTa/FPIFzdyXt+4xbw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqj6xu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:53:37 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f022026e60so11681725ad.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309616; x=1796914416; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KnnG26L/+GDmTnXhdXcC/9iOiD9cbUWaU49YCeTmuoI=;
        b=D+HZ61lmwl8q5s4BhGTODRiPFZmyFpGmqTTMSF1637yCayBwT2DovGrquiRnwoKnQ2
         zwH7djY29fRhyIhEbg5lRyWY+l7ScomFkLJmelGhUP5j6zo7vIjFiL5Oo51ne4FBGgTo
         7/RzEKo1m7jJ52gyJ9OKAiVDWZwuNR5z1t5P3n36pXs9FIZWEd6nz1Kj0NaaO80+pjSm
         a84e7YD9+dv9BJnnmUoxZBFJeYRQGGY6S9w72lnGQETUh1kXseYA9StqEiGuktkXLaPe
         XzfBd+1zVpgGHta4Rc7KGLb4mvRlDSMGxUTDipgP5giZAG32dR3WwuWiKY/RQcXFyBk6
         rI2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309616; x=1796914416;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KnnG26L/+GDmTnXhdXcC/9iOiD9cbUWaU49YCeTmuoI=;
        b=bZNO/47RTxKuD7hK5/ZKfUt5SukT2r3fV3zZq6fesQUMcXoHqGwzhZqETFcloUaP4l
         AOtGmAMbli3Mu6r7whH3ZgNadI+Qx6HhiOzW4BMBGYLqWqsct/z+B8r/3RnMtJyoafAm
         EbKcbhqsBYFZ7+fGpZ3wLRk1BDf7cFp6xKGS8/9A5YVMiDuYEw0Hrrfbfr4wkVgtQt9J
         X4sgC4g/Lxe0Pi6aR3U5jTlxCfgRuYDo3spG85quYx74YEdTlLNwKZc+oTJ4rtCcYafL
         k9gwB9NgogfgHCfoObpA2mySPRJ6cMGz6JwLd2ThrTawiNw1ZM9VYhm8/6C0yAiyaN9B
         kGkw==
X-Forwarded-Encrypted: i=1; AL+hErES5hyXgj7/qiu0UpxyBjtqBDD7pktCGHQe0fmuWXc19Wru8rHvYvRc13qUqg+j93B9cnDcafnv9R8H@vger.kernel.org
X-Gm-Message-State: APuU4Z8AWHPusXJmy653Gz49/tZnxtnC+/DhM/t2f7704xcA8wabioEK
	r5+vrd25y8GQZdl/FKdisQNm3EbPufXl2RV1+BHysQ8auCEMhIaI/mPcL6QPf0X9ziFW6UiArUs
	4SFLo2DjPCP6PaHQ+Ex1E9ikS5Eaz5jpivO+LYGp3mlxOxeKjTV41B/0Hc3LD31Hy
X-Gm-Gg: AZFdTZeIqR4Jjv13k3emuSr8NYkixaIPS66s2a2IGyC+Hm71qUT/9MFa9a9ET+tXUt6
	p2NbPp1iTNQDXXkGXkMQbCbnBjJR2f+mZzjKgnJcPFPbY/qQNR0xG2EvjN1+AwMBLy2YFvMHfCZ
	iXJpn2zS//wanI16idLuBnvSc4ZMp6DcdcUf71KV7tErUUIEJlh2Nrt3Wv6TmaEXmNY70y6LQA1
	rkSPjHV762v976fChJuGzMXxWmG/FaSa+l4wJ2+Ekv1wfCH3T3t5sxl3JWuJ0CCQAKSaw2U4JcH
	1Z5xVH11RCA4IB/1WK++eVW1SebIhLIxXiycATCJblbND2yqwXRZLUupEn5B+xcwn78p4VcYlaP
	fDKCuHwTb26zEwjxbU5ZK9gdvpPgv7EfJs/2LaCzXb1gSkDtrSoVyCyeWVYGPZsKxUzLXEObvdN
	mLNjMb2MmrPQ==
X-Received: by 2002:a17:903:22c3:b0:2e9:569a:214d with SMTP id d9443c01a7336-2f19711402fmr17524425ad.43.1796309616435;
        Thu, 03 Dec 2026 06:53:36 -0800 (PST)
X-Received: by 2002:a17:903:22c3:b0:2e9:569a:214d with SMTP id d9443c01a7336-2f19711402fmr17524165ad.43.1796309615929;
        Thu, 03 Dec 2026 06:53:35 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b5647b94sm172307395ad.14.2026.12.03.06.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:53:35 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Subject: [PATCH v2 0/2] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
Date: Thu, 03 Dec 2026 20:23:23 +0530
Message-Id: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGOCEWsC/42NTQ6CMBCFr0JmbYkziKgr72FIUzqjNEGKLRIN4
 e5W4gHcvOR7eT8zRAlOIpyyGYJMLjrfJ6BNBrY1/U2U48RAW9ojYqF6H1hHb+2gpSPNo/7lGpI
 DFchimh2k+hDk6l7r9KVO3Lo4+vBenyb8un+MTqhQkamMKUs+VsxnH2P+eJrO+vs9TwL1siwfF
 ++W38cAAAA=
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX2urmbd00B757
 GaildzmNOm5xqKvGO1WCz/9TR2CKgrJZ3IXh+AKfCqHbesrJQJ0vr0eGDBsq8q90lfJGXz+kmsp
 X3UIqLh8nqls2XqD0NpTpuNTUx/6GoCk3PTufskvyg2ZXp0Xkn/qYdhOelnI2fYMBYBiW5CYJ7k
 RICmKHUljD74AZ/JzwvBS2GlDTzSM49ZPWj6DF4roftWu2zNSXhCBWN/7rlIBBWGNJUJw841ze9
 OXANWt14RZyW6/cU+7wVW2p556Wd707Be8mEGstlXnAlq6VkYgcsPFqMrkIBV2CuiPYVUopvkH7
 E9LyEL5ElzsVcjevP55mL+8bjtsesQAHDCMidq+f66A1IiELtrqAlwfBGDcJuPVb8Q/O3q5D5tG
 5TIrMjA48UV+ZGCwQiixvGXgp5CR9UdAB1LpoAo80IiG61D1WPAb1ywUNKCBokk0JAMmeN55Et/
 VfxcR29hD3c8RN7O2Ew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfXxVycfCuFbx8a
 wlxbfEugzQjU09R2hA2lZI+nIFPfvAuPMCmMx96ZjJRoDjfdTK0QD84lccqlQI0wmNUgbIi0MQj
 D+o2IUmMYB0h/IFVxFe8WAkHxZm1b8w=
X-Proofpoint-GUID: xYWKuBrNDbNU19VM2JMqoPN0uJi5lM7R
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b118271 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=dGrySytep3mQsOnFAcYA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: xYWKuBrNDbNU19VM2JMqoPN0uJi5lM7R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030059

Nord boards currently boot Linux under a hypervisor that manages the
IOMMU streams of the remote processor firmware. When Linux boots
directly at EL2 without the hypervisor, it owns the SMMU and must
describe the remoteproc firmware streams itself.

Add nord-embedded-el2.dtso and use it to build nord-ride-embedded-el2.dtb
and nord-rrd-el2.dtb. The overlay describes the firmware streams of
ADSP0/1/2, CDSP0-3 and SoCCP.

Patch 1 adds the overlay and DTB build targets. 
Patch 2 adds ADSP1/ADSP2 mappings. 

Dependencies :

- Nord SoCCP binding and driver support [1], and SoCCP DTS support [2].
- SoCCP EL2 binding and driver changes [3], which allow two IOMMU
  entries and map the firmware carveout privileged-only.
- Shawn Guo's eight-patch ADSP cluster binding and driver series [4],
  providing the ADSP1/ADSP2 compatibles and coupled boot/stop support.
- The FastRPC binding update permitting the adsp1 and adsp2 labels [5].
- All three ADSP1/ADSP2 DTS patches [6], which define remoteproc_adsp1
  and remoteproc_adsp2 and enable them on RRD and Ride-Embedded.

[1] https://lore.kernel.org/all/20261014-soccp_driver_dtbinding-v2-0-09d9c1378e9e@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20261112-nord-soccp-dt-v4-0-af6e44e9f397@oss.qualcomm.com/
[3] https://lore.kernel.org/all/20261113-nord_embedded_el2-v1-0-48f717e97066@oss.qualcomm.com/
[4] https://lore.kernel.org/r/20261201070137.360878-2-shengchao.guo@oss.qualcomm.com
    https://lore.kernel.org/r/20261201070137.360878-9-shengchao.guo@oss.qualcomm.com
[5] https://lore.kernel.org/r/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com
[6] https://lore.kernel.org/r/20261201091727.415871-2-shengchao.guo@oss.qualcomm.com
    https://lore.kernel.org/r/20261201091727.415871-3-shengchao.guo@oss.qualcomm.com
    https://lore.kernel.org/r/20261201091727.415871-4-shengchao.guo@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-remoteproc@vger.kernel.org
Cc: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

Changes in v2:
- Add ADSP1/ADSP2 SMMU mappings along with other remoteprocs.
- Document and apply the ADSP cluster, FastRPC and DTS prerequisites.
- Collect Konrad Dybcio's Reviewed-by tag for patch 1.
- Link to v1: https://lore.kernel.org/r/20261113-nord_soccp_el2_dt_change-v1-1-2a7aa55d97dd@oss.qualcomm.com

---
Anurag Pateriya (2):
      arm64: dts: qcom: nord: Add EL2 overlay for remoteproc SMMU mappings
      arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings to EL2 overlay

 arch/arm64/boot/dts/qcom/Makefile               |  8 +++++
 arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 40 +++++++++++++++++++++++++
 2 files changed, 48 insertions(+)
---
base-commit: d79881de56f29eb605b879511981fb0965d40695
change-id: 20261113-nord_soccp_el2_dt_change-b2e8231deab4

Best regards,
-- 
Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

