Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148507;
	b=lfDtj2ZsDRE6EooJ+DC2MJkrMJN1fvFx0KgA6Ww6pT/bY/LTG+LS7GuzlvUCitAPCpaY
	 8l003QXucQohY5sGT9g3CKk2Mdsyfsp6z/TMrg/SqsAXzZEu6ZDpjsuczNIOPVApZ2S1A
	 2qbpMA9nIFkbS4r3N5/nHvG/8XNO3oGgFyjozNIRha3aUgPMU1iey+xr7R+EmRelV+szM
	 BC6A04FdiYSsZ00+hIQ5L/XFNe67SuRD6oHe1JUiXQYEBtcTvQ0GtBLgAQtAh9QgYVg1a
	 w3sOpD9Szg6lBIzt/ylFWWhUCR62MdK0CV/cG2sJMUN/JRY3biXiejPalI8iU+fUGuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7vLrxRfKfYEpz2ofpuH487uXVDVjX9LjsXZZbUB18R4=;
	b=ftx0RgkacRiOHh0I+laQugdXQiJCu31VTOD439Rjv3WrSZoSD+hiQqLusF3wj7ydandB
	 RNJqjjmtNMPEfC+UFcVUmC4jReltRZLxFeXqJub/mzgxG2Z6SSmOccv9XqRpfIPR7IEyA
	 RoqEh1tKw3e5Wy47GLHdJZFh/Hax+9z1xKOhghrez3CsgXdxSLDZAxgd72uHfU0rr7X2X
	 ft/R869I39EtpdXp8n2HoT1cfMG4E7HHM87hNGU2XKpC+or+sk3L4dc9uFjoJMI76iKx3
	 Qfr8CJhPMxyrUBCma0ske/Wnv62wbW5JmyXeDGFABJ9MRefkK6aYheC41DENLkXBQ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CyqSAhsA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cRyLR/q9";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB1B606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CyqSAhsA;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cRyLR/q9
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaQmm864555
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=7vLrxRfKfYEpz2ofpuH487uXVDVjX9LjsXZ
	ZbUB18R4=; b=CyqSAhsAYBBFrLjpv5Jj/SeXfFxgmxP0oel0FBqr/1sNq8y1nO7
	VYEF2sCFtSBKVipPppwxg9hWVZp5qshiYDrMzs3qYx2yjrloOertD0B7QnBJUlLh
	LDqHvbbX6u6h2JYqA6lVTgHco+v2Jr647M4gPQ67bYdtFzvdt0f0bL5igZyh4RMz
	wzJ6OCvWBpioLYTRAnYJuZJRBMzNI9E7CSOaz36ixuZG9BFGHwyB1ARTP/aKDGoY
	LYKChXGu39Lmin80/y5oP5gF2TlUTc31GU6ZbLaxz0CTFWPKbn+HFBMizoiCBlzo
	0IyAjRIr/ySS12QNZnB7fgXPRvABj3rI6VA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykva8ac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:06 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3187225eec.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148506; x=1797753306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vLrxRfKfYEpz2ofpuH487uXVDVjX9LjsXZZbUB18R4=;
        b=cRyLR/q9xP/iN57URqPXcH0eHl8kyyMrtDtqedsqI9bo+8MfbjwdeKePY+U5GcTGB1
         JheumjgTowCB8n0SJW7EWyseOD8OZtaWcg8/vvhsR9S2CYKg8LELmToQF1ICKSSuRYx3
         K7GB/QgCJny50lmyIZxprCBYCwL4koejL7tzKrw0p1xxWvgVz3vsBRrkR8uPmI4/imLP
         d7MIfH56IyvNkK8Hxq8kj1Zb8shr5VJsR4fa7LXZ5bwVaXhL0hCKujSVkhQuh8qWuNL8
         dgwK3USjdEs2Pmd0hU4gvcFZC9cfBgPzwrNOJlGIEGnzJtQeOjkNnT2EMxYKci8tnC64
         ICTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148506; x=1797753306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vLrxRfKfYEpz2ofpuH487uXVDVjX9LjsXZZbUB18R4=;
        b=lqq+Qk886OQptXkg8zmbhcHVQc9I8E1fD2c7XRNw0ulEhO9D1rACmVB6WDSxwVOM/R
         TnS529NcIImDfm6D00zyHajVKhaT4WKCJWb2ZEEExTMi8UqYfoRSyT39uHa56nBn77GN
         gmNwsxgrkm3R3JfrvTUI/ju+TDz5d8Z8WJgUNJ7N2dn48fAz4j0MxWHllYQqKwfZtxnl
         Wf86DtpWJQLQQG4j0XRzJHcHIF5qyU1Rr//6f5i7FCDLQpg20iHQdE96KiFTDZO107uE
         0BPh777q+ciODvYfFKzcLTnjTMW1xxv7XeO/GnNDyx8TEcdjIWtbmRT0Q4s2KhhbUFNW
         KgkQ==
X-Forwarded-Encrypted: i=1; AL+hErHuKciDT2STP4aPm7s3qrvo+iBC4bKman0jbmMjK49TbrmVbarUBgdq6ufT6/Fnp3I5FYyt10TVi2Aw@vger.kernel.org
X-Gm-Message-State: AB4q+uFafDfc1zzNR3Ei2aoWEjpzdXtD8lltfq898ocLrEUAJAIFVQv1
	JYsAdV4NopYbhcsoVCxSpsHa/CXTP/qcwkExdC1xutXIBCMPkRBt/CO93yzXVdWULUdz9VH+gaW
	YgqoyhRexVX4gACAIuPA4tKxNtGSRDxfIlemX3+Lm+hULJ5bxrqqqKRIGDEL0S0dTVOP7fvxy
X-Gm-Gg: AZFdTZfBI+jUZgWwzGXT0rq6OhNMIbdoBUe4vfUp19iVhpzp71Q/QQa/7Ovtuwewv0+
	lYu2XUkfteLHBiu5wZChN6REFmobWaQIanp9fc4AXBgDEADlXKuLoCCWOXK4O2LYDcakdf3GCMU
	Yo9BqF4Lkr5txFHCR/YpLtjegR0nnxoZvoHjqSEj207+3pwueVJ92Bgr2BIgR/1QsuiipaTQDHU
	sy2CD8Ik8YyCyk8XiJ2uzUlMRe9XUKTG3yC40i/gadk1JldzPdgUvE177IeBSEsH1BWGsFMoqOD
	Nugrt/0vWPfAmyLDUPBR5ZUEzr4P3MJllrZesLaSAgJb+rxUii7M2T4sqzqM6zAEhsA1PGEqZPE
	vZ6JZoRJKJ7Ys6cO5rT3w0ZIVEohNIDE/QIzJwSmI9//SMqYiOvZe200diupvz33H52RPRAJT+m
	VnkyJLcMSzEX9PUcUg5nyligm30hUesS5LCElWUVIYUB8=
X-Received: by 2002:a05:7300:1911:b0:387:49fa:acd with SMTP id 5a478bee46e88-389f648ef1amr4607217eec.41.1797148505443;
        Sat, 12 Dec 2026 23:55:05 -0800 (PST)
X-Received: by 2002:a05:7300:1911:b0:387:49fa:acd with SMTP id 5a478bee46e88-389f648ef1amr4607191eec.41.1797148504939;
        Sat, 12 Dec 2026 23:55:04 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:04 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 00/14] arm64: dts: qcom: Fix fastrpc compute-cb unit addresses and reg values
Date: Sun, 13 Dec 2026 15:54:27 +0800
Message-ID: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXyheqNMvF2mNv
 UMtpqnYvafWOq4PaPB00lnIP1LZZnM5zSm/p4dtAYeZciSbC3PVmaVRqMpoI9peDIypQa/vjGGC
 vWiww/gF2ngeCQGmFmOohMXxWcvqeUg=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1e4f5a cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=yEyqoxvK__3C4kGJ0ZMA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: MGfzdjslh9WwQeFx0zqvFpmFh5-ken9b
X-Proofpoint-GUID: MGfzdjslh9WwQeFx0zqvFpmFh5-ken9b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX06js8SXcGiP0
 u1dJts4SLL3XexGWcoNGOxHDduLV9y1E6Ik5rd/NEuOGnjKDy2QjUmZFEyHvK8Z1mDhh0bsGd+/
 SlYKtkdsWIAIAtQUgD8sRy3yLVfQmPiqH57DYl23h7SYqxXutWenmRQJPLd00iFewkoObdoo3wT
 wh5FiRZYAKQLOIMoIbcHNJSD4um/SbgYlRmjJgS1x+gB8OBR3rcFQuXZJDyDWIcddm8CziY3PgI
 aNL5RklUjzwB76L7VLgoxwDDtaa0xwzRf2Vo76W5eZ4S9sp/9K7VE3wtN5TV/UTZh2Bx9uBp/XG
 eXdZFJTbGQnmk03Irz0OU8wEW/o4Enrn16C20yDob0cowD+Ipp9Rn0fLjynHdglYrKQBaYprfeW
 CMzdNhU7mTVO3h2IfwG/ggeemFGhfqIa70deqywW0faXE65fswzX/i3pBX+IvfpZBQKtBhKFZEn
 BMSwyHBGiJqLBvyBYYw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

The fastrpc driver uses the reg value of a compute-cb node as the session
SID. That value must match the context bank encoded in the low bits of the
node's IOMMU stream ID. Devicetree unit addresses are hexadecimal, so they
must also match reg written in hex. Many Qualcomm SoC dtsi files get this
wrong for context banks 10 and above, as Ekansh pointed out in review of the
Nord ADSP1/2 series [1].

Patches 1-2 fix real bugs, where the reg values don't match the context banks:

 - sc8280xp: compute-cb@9 is the content protection context bank and
   duplicates the next node's stream ID. compute-cb@10..14 carry reg 10..14
   for context banks 0xb..0xf. Running fastrpc_test on the CDSP of a
   Windows Dev Kit 2023 triggers SMMU faults and CDSP crashes. The patch
   removes compute-cb@9 and fixes the reg values. I tested it on v7.4-rc6;
   details are in the commit message.

 - hamoa: compute-cb@10..13 carry reg 10..13 for context banks 0xc..0xf.
   This is the same bug that was fixed on glymur in commit 59cfafdd4261
   ("arm64: dts: qcom: glymur: Fix fastrpc compute-cb reg values for
   cdsp"). Not tested on hardware.

Patches 3-14 only rename nodes. They change decimal unit addresses such as
compute-cb@12 to compute-cb@c, and write the reg values of these nodes in
hex. The values themselves don't change, so there is no functional change.
Values below 10 are left as they are.

The hex node names need commit 05c781dfb322 ("dt-bindings: misc:
qcom,fastrpc: Allow hex digits in compute-cb node names"), which is in
linux-next, to pass dtbs_check. Backports of patches 1-2 to stable kernels
would need it as well.

[1] https://lore.kernel.org/r/e6bf5680-24cf-450c-98e4-cc37f891e41d@oss.qualcomm.com

Shawn Guo (14):
  arm64: dts: qcom: sc8280xp: Fix fastrpc compute-cb nodes for cdsp
  arm64: dts: qcom: hamoa: Fix fastrpc compute-cb reg values for cdsp
  arm64: dts: qcom: eliza: Use hex for fastrpc compute-cb unit addresses
  arm64: dts: qcom: hawi: Use hex for fastrpc compute-cb unit addresses
  arm64: dts: qcom: kaanapali: Use hex for fastrpc compute-cb unit
    addresses
  arm64: dts: qcom: kodiak: Use hex for fastrpc compute-cb unit
    addresses
  arm64: dts: qcom: lemans: Use hex for fastrpc compute-cb unit
    addresses
  arm64: dts: qcom: maili: Use hex for fastrpc compute-cb unit addresses
  arm64: dts: qcom: milos: Use hex for fastrpc compute-cb unit addresses
  arm64: dts: qcom: nord: Use hex for fastrpc compute-cb unit addresses
  arm64: dts: qcom: sdm660: Use hex for fastrpc compute-cb unit
    addresses
  arm64: dts: qcom: sm8650: Use hex for fastrpc compute-cb unit
    addresses
  arm64: dts: qcom: sm8750: Use hex for fastrpc compute-cb unit
    addresses
  arm64: dts: qcom: monaco: Use hex for fastrpc compute-cb unit
    addresses

 arch/arm64/boot/dts/qcom/eliza.dtsi     | 12 ++---
 arch/arm64/boot/dts/qcom/hamoa.dtsi     | 16 +++----
 arch/arm64/boot/dts/qcom/hawi.dtsi      |  4 +-
 arch/arm64/boot/dts/qcom/kaanapali.dtsi |  8 ++--
 arch/arm64/boot/dts/qcom/kodiak.dtsi    | 16 +++----
 arch/arm64/boot/dts/qcom/lemans.dtsi    | 16 +++----
 arch/arm64/boot/dts/qcom/maili.dtsi     |  4 +-
 arch/arm64/boot/dts/qcom/milos.dtsi     | 16 +++----
 arch/arm64/boot/dts/qcom/monaco.dtsi    |  4 +-
 arch/arm64/boot/dts/qcom/nord.dtsi      | 64 ++++++++++++-------------
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi  | 29 +++++------
 arch/arm64/boot/dts/qcom/sdm660.dtsi    |  8 ++--
 arch/arm64/boot/dts/qcom/sm8650.dtsi    | 12 ++---
 arch/arm64/boot/dts/qcom/sm8750.dtsi    | 12 ++---
 14 files changed, 108 insertions(+), 113 deletions(-)

-- 
2.43.0

