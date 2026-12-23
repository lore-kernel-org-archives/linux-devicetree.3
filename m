Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985038;
	b=WOeJbb+YWUZxXv7c4rGoDFfqNzowzNYMkAruW4pca0Kxes0dHZvulPeG7ZK15QCWP68V
	 FRILrHcXmaWZWaJC2pSAyaPeUQVt5wwWLTB+hPHgD+miZarVoyNqrpIBa9AdOQ8ZUNZJf
	 X+ogu3gXDEvw2nb2Eoz150BP8W9c5GdAZGEUHw/kXTly7gG9u4VvpP3WqJuO844roxxgU
	 5T0FbKmhOLelbwgu6ZIpBnd65MiHcs971sfI+dUW7+aax6mkljo3mW/wGYq3faxBxvG0A
	 ECHhWz3NWsP5lM7/wOy2iLYN4lqFZe9+ZI1VGkJV0BWY/RELNhzgWgVq4gysfJRv+5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985038;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ns+yb5wg2Q673t93utKyMEDSoChx8rn2t/Nd4FuX478=;
	b=Gf644zw04wfVJnpuXnfLknMiOaY2EUqdutaRHswCKGQmrNzzk3kP0TccnwUQmxyx+7uQ
	 xcBqdTvMy0rSSZXW781hIjoc7DuOitPFQnXBWjLDOA2gg0Cy+lVc84lcwcbQn5+gsaSnN
	 iXl8YL0uYlI78N5lcR49pdSBmIXkZraRyWcEJ/o3f96d5NRHD8mNch5h5YN10MBFi9QmR
	 3kdy8BwttEaATRJbJbVN+Dm/uKHRzVvRKWiyl4wzUuqSOKyqp9CwUdX+ygeiWxmnOTNyY
	 LW5fltm77L0pfXzRf3r7VheTHoNtmcaDfEjxi1gGHziMd9YZvJsQeHTObvCdHcvRkjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4xEOkso;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V0FVeOV8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AB8606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55AB8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4xEOkso;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V0FVeOV8
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaMVr133537
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Ns+yb5wg2Q673t93utKyME
	DSoChx8rn2t/Nd4FuX478=; b=h4xEOksoVQO2SXvaO02B8O7l6MWomYGYK/Pk3R
	1CB9wKoDJfA9bkPHTCiq/B4nEcJwui7NPyMU+yxKEDWo/+Qm1wpUWuCiRZ0QCY9V
	+tBVG1X1xe6qSnL6asUwlLTrgRcJPmC4g4q1fVTWbn68/Qhu0/FW/EzfXh4/fRSw
	M+08fHjE26NBtLT3un3DRDE+tX2ZJvpbRZvkIt/d522sJ1enFrZUsdLpHR8rmVWr
	lG+lOxBo3EH/1znmBXeO98nblUj67/hwEVYwL3IPYUG2Ba4Rilag0MGdoHTfPchw
	CGLYkPmHjCQttIGVjMs75EjgeE02RQ15qUCRkkt6REr+u5Hw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb1qrd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:15 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9531089004bso239395185a.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985035; x=1798589835; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ns+yb5wg2Q673t93utKyMEDSoChx8rn2t/Nd4FuX478=;
        b=V0FVeOV8nvzb8Msrol31tU497KTKxfIIBLTvkg9wr4Q//V+Rw9gm/E1LSd0/yxYlgb
         Z8ICblZpy4wgXuEU8JExgwrklaMU1//ufTnMZbRVNRsst99SmpESzvKcIX53oW6qvvL6
         ni2VeZkCR3hL8Uj3Oxi9xSUesj2BoD5SUCWp6ksgytanKxWbaiQk4ee8esyyICGPv7zQ
         ZCw+kBFoU9YwtGXYWYX7O9oKjY/nRs5gK1EzIs5n6LwIodz/s6XzsRk9HYxmPA3kNSpC
         W2bHrFMMBDSulTVgYl5vlD++K29sauCcdMbLGyp+bLg+So2p9IUFhcKIuDSLDh+DPLJa
         uTzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985035; x=1798589835;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ns+yb5wg2Q673t93utKyMEDSoChx8rn2t/Nd4FuX478=;
        b=kYvMb25qpv6/nXVP6hAtaLyYmgWBDXw0WRSpZr0tFebCbk9++Gmo4Z3mmJKxXW0q51
         k2F/i8+KmH10rbEaIFEH5oOXM/EAst+BRV0gHf9yTqUYMSk0uAWUfzpiRRwo/oSQAkpK
         NXDh5lRJsri1jcXD+1VO8CqI/Lws6g5TaDwlBn5N5oncMC5S7jQvVuS7yoiOF0ROw67O
         E/h95Xzha5Ssr9nnxfDGFHbAHF68Hm77Vc1hwCnuXNHTXUzKOXC0Yyvzhr0n7bIvFI5Y
         3GLWQWnGADZfVpkYn4Q2d8oHi3IOF2nWDx5u+eII29985c/5ShsPd4EmPf41r6SojwEf
         4i8g==
X-Forwarded-Encrypted: i=1; AL+hErGLC9npYc1VIFxIfIbB4J/KPPOKcIQRnxU8setejxIBI5cECCHviYDJWoZ85vbLIrIT6TPATIxxXsbN@vger.kernel.org
X-Gm-Message-State: AB4q+uGaQRDq7PKQJKRIWO6EAoaLG4Q8xCo7zvR+3GFYqkcNu4G8vdD/
	17FS4DPwHnjTPWAgR+bcHfW3jolDtnxvwoUbXPFdiuPfDw5DiPleArb3tZUkNUtOuoXG96b/Yfe
	OHdfQgnFRZx5Mz8GRmjDkFmICCk2taeydWoz/LHGQ9JnH6mTwLHmzdcLkXW1L9HBp
X-Gm-Gg: AZFdTZeK1esQjrDW1L1nk7impouq795qJ7LZHal4MhZ018SCtrBMpiC7LHwqmUUgY5d
	mUvdlKKWaEWS6K/iiV3zJET3F+NQkSKv9uJCo8dTJT9l6qJoS0oY/G8bTs9IqHTW3uIiUKreMwQ
	7KidzjOjLEXDojXZzLlL3Ofg0l2H3xBAdmoopMGwKpDeHRkN85suLcCljIJ7SDM/IgCpxjsbll5
	cKJEwKV7B0rMAsvhFaDNJqdmwJAxh65mwFrGoeNR8UZpZazgEOSUr2NouAlUlfB+P1vsGQtr/mi
	nJ8pW1SqVxNU9owjeKKMO3VxoJs60CfcmwgeWOIcLso+Bo9FwoDK+WxU19pWOukSadMdckUCE8/
	E/4/+ytwSej1S2R/df+9bDkOtbBv+fZwKJvnRyFP7lM0EWT0xCfwh1oyzyJTJMibkOHM+4gjrkZ
	9tv13Di3Q3XrsJ6NBqySntuvtbTk46xFZQHoVKW0VIXHWDA0Z42Np950yDRcTyGB21HjRQOy2B
X-Received: by 2002:a05:620a:27cc:b0:953:f77a:d6b3 with SMTP id af79cd13be357-955a15b84d8mr1019470485a.14.1797985035056;
        Tue, 22 Dec 2026 16:17:15 -0800 (PST)
X-Received: by 2002:a05:620a:27cc:b0:953:f77a:d6b3 with SMTP id af79cd13be357-955a15b84d8mr1019465485a.14.1797985034545;
        Tue, 22 Dec 2026 16:17:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 00/19] iommu/qcom: implement support for instances on
 MSM8974
Date: Wed, 23 Dec 2026 02:16:54 +0200
Message-Id: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPYSK2sC/4WQQW7DIBBFr2KxLhEzgMFZ9R5VFxiGhqqOE7CtV
 lHuXoilrlp1M9KXHu/PcGOFcqLCjt2NZdpSSfO5BvnUMX9y5zfiKdTMUGAvrBj4VCY7GMXTPE0
 rXy9lyeQmDkqNQOhAR8Hq40ummD4f4pfXPZd1fCe/NFsjTqksc/56NG/QuH9LNuCCWxO1D2pA3
 YvnuZTDdXUfvoKHOljr2vDHBgh/27DaAK1FITB4YX6x3ffVM13X+jXLfg8bXSHeoLQcO6Nw9Hq
 M4AGD8s72gWRQOnoplTEWpMQQtKqy+zfqLgG4bwEAAA==
X-Change-ID: 20260809-msm8974-iommu-upstream-144b1e2a15f0
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5802;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xteOnBljlK+oLC3dPZBqZOM43gPbRLZvXchGzzdDshk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL5UhwQ7lzpO1hEe+KQBC2gN8Logg7R+gtSe
 2GX2K0m7uaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS+QAKCRCLPIo+Aiko
 1Vr8B/9ZBy4y/nx7oemWqwVJGN1jQkYaUVNUXRaeVYaLm6E8ak1S04Ax0zojgWIrKEcAsIc0auB
 4suglzyyaW8Kc+SfcJyWs7t1m84zdS1OITB+ZkbEhDB3FuMW37UaTgUtE+XDTaVAHW5lO0IbOBB
 K5Ev5wORGO2p5xxWgiKgi67bUh5iQuZaXlX9vqX38JoNBj1giAtuiI26rgWovFEUenYBvAJDe9c
 OarMxlI+8jkwXvPhebV7tc2Kcsad2MaE2jLdSuPvmSTqDJGNBvhrK/yByjHe/lqCJRcbxlvGlra
 OP7jTDM049U5qrmRYC3ddZDCaoQEUVQ1ObNCUF8WyVoR1HSG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: hxvE0UP2GEUr281fDx9UbjTkIg-uO7cP
X-Proofpoint-ORIG-GUID: hxvE0UP2GEUr281fDx9UbjTkIg-uO7cP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX64lKMM185tQc
 4EklIZ0V9LW5mOToP4uZ/R0W8QWsmSrhVq0STxCJ5hgxtwrpLf/nSAz6UO4S1AWaTxI1nhYwy6+
 OWTIdEYg5oCt/d4iKnyO6uwcfy47SFE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXxSXxCLWsdsa9
 tuK/UmrJYPaV5gyDv1P/KxvLqGPZsEoFkGXgd4Mhn3/n3ert/sAQ8QvZEaXDQbQg402ojiiU8At
 FxEQFarkrSp+Rv706Ww+96KL/nrJE28blCgMCFPuI/jd5AegUKSSOlwj/UKYabqDtyqcskVIRGZ
 27yNZIENg/5PJa4oPKz2g2kHz+j7pQ5g0JB8EjeFpCujtEUiwgPg0P0hEAqo5azMk0mFfrUxgwp
 r0rMHu9x3yCYheCkmJ4oayhVJ8zdY3tfZD3kkzMUaoBVjiv3T39/3ul2FwzQ/KomYzxGIQOOq5T
 f/WN+aqyLaKSJbC0cfe43TdGCgdpPaWNDMcTSvWJ+omilrWa9SBKuzTrep+BHM4nkSpWVAi8ggK
 eQpGK5xJENPU48gwtyDEgD6doUjhU9Fu4CoFoTbqQu9SxHvQUJ3WWUDclk1uDfTzT3/qEF/tDs1
 aqDF2cClLcH09H/hxGg==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b130b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=0OC5EoSKZ6TBP7jt4jEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000

Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
spec, however they differ from other Qualcomm platforms in the
implementation-specific registers and also in interaction with TZ.
Venus, MDP and VFE SMMUs are secured and require programming only of
CBs, while GPU and JPEG require full programming.

This series skips IOMMUs which can't be tested right now (VFE and JPEG).
The secured MDP and Venus (although untested, it is required for display
to work) instances are added to qcom_iommu. The GPU SMMU is not managed
by TZ at all, so it is driven by arm-smmu, with a small implementation
for its quirks.

Five pre-existing issues in the driver, pointed out by Sashiko, are
fixed first.

The GPU also needs the Oxili GX GDSC, left on by the bootloader, to be
power collapsed once before its first use; mmcc does that at probe.

Unbinding a context bank device through sysfs while its IOMMU resumes
can still use the freed context bank. That predates this series and is
left for a follow-up (suppress_bind_attrs for the context bank driver).

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Rebased on next-20261221
- New patch: detach the context banks when a device is released, so
  ctx->domain does not dangle (Sashiko)
- Did the secure init before programming any context bank instead of
  unwinding the programmed ones on failure (Sashiko)
- Read ctx->domain once in the fault handler and waited for it on detach
  (Sashiko)
- Replaced pm_runtime_get_if_active() in the fault handler with a powered
  flag under a spinlock, so that the handler cannot race runtime suspend
  (Sashiko)
- Wrote TCR before the TTBRs and used 32-bit TTBR writes for v7s (Sashiko)
- Serialised context bank programming, detach and the resume replay with
  a mutex, also taken around the micro-MMU halt; halted on detach too
  (Sashiko)
- Invalidated the context bank TLB before enabling translation on resume
  and ordered the SCTLR write; dropped Tested-by from that patch (Sashiko)
- Fixed the FSR clearing description in the global space patch (Sashiko)
- arm-smmu: hid the LPAE format from the core and selected ARMv7s page
  tables on ARM (Sashiko)
- mmcc: skipped GX if OXILICX fails to collapse, cleared the HW control
  and SW override bits, fixed the Fixes tag (Sashiko)
- Bindings: scoped the qcom,iommu description, fixed #global-interrupts
  to 2, listed the interrupts and required the clocks for the GPU SMMU
  (Sashiko); dropped Tested-by from the bindings patch (Krzysztof)
- Link to v2: https://patch.msgid.link/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com

Changes in v2:
- Rebased on next-20261215
- Added fixes for the domain init error path, faults without a domain,
  the shared IRQ on a suspended IOMMU and unbinding the IOMMU
- Required reg for the MSM8974 instances in the binding and reworded its description
- Split the AFE quirk out of the short-descriptor patch
- Fixed hardware access with clocks off on the resume error path
- Serialised the micro-MMU halt and slept while polling for it
- Wrote CB_RESUME only for stalled transactions
- Fixed the instances commit message
- Added the Oxili GX GDSC power cycle at mmcc probe
- Moved the GPU SMMU to arm-smmu, dropped the non-secure qcom_iommu mode (Konrad)
- Switched to the iommu/qcom and iommu/arm-smmu subject prefixes
- Dropped the note about the MSM8974 MDSS fix, replaced by the MDSS reset
- Link to v1: https://patch.msgid.link/20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com

---
Dmitry Baryshkov (19):
      dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
      dt-bindings: iommu: arm,smmu: document the MSM8974 GPU SMMU
      iommu/qcom: do the secure init before enabling any context bank
      iommu/qcom: don't report faults on context banks without a domain
      iommu/qcom: don't touch suspended context banks from the shared IRQ
      iommu/qcom: keep the driver data until the context banks are removed
      iommu/qcom: detach the context banks when a device is released
      iommu/qcom: extract context bank programming into a helper
      iommu/qcom: support the short-descriptor pagetable format
      iommu/qcom: allow disabling the access flag check
      iommu/qcom: handle the SMMU global register space
      iommu/qcom: restore context bank state after power collapse
      iommu/qcom: halt the micro-MMU while programming context banks
      iommu/qcom: allow faulting transactions to terminate
      iommu/qcom: program BFP (prefetch) settings
      iommu/qcom: add the MSM8974 instances
      iommu/arm-smmu: add support for the MSM8974 GPU SMMU
      clk: qcom: mmcc-msm8974: power cycle the Oxili GX GDSC at probe
      ARM: dts: qcom: msm8974: add the IOMMUs

 .../devicetree/bindings/iommu/arm,smmu.yaml        |  40 ++
 .../devicetree/bindings/iommu/qcom,iommu.yaml      |  29 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           |  74 +++-
 drivers/clk/qcom/mmcc-msm8974.c                    |  26 ++
 drivers/iommu/arm/Kconfig                          |   2 +
 drivers/iommu/arm/arm-smmu/Makefile                |   2 +-
 drivers/iommu/arm/arm-smmu/arm-smmu-impl.c         |   4 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c      | 147 +++++++
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |   3 +
 drivers/iommu/arm/arm-smmu/qcom_iommu.c            | 424 ++++++++++++++++++---
 10 files changed, 683 insertions(+), 68 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260809-msm8974-iommu-upstream-144b1e2a15f0

Best regards,
--  
With best wishes
Dmitry

