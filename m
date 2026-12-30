Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649569;
	b=l1fkH1RVgsoKthPhHAbWE3itnCz0fSostAsRKls4gXN42ZZC8HsOXridwunYbB1qo6KP
	 aTpBI/YqgLcj/Ob+NMCd7L3MUeFDcWbEJ9ZyHU6YldiryrOIAS/IlLRP3JY87Mik8oFvx
	 gd57wBNTRF0xB/XQixQcWTZsxmN3mZPK2vRAUSoPrfqt7A9VhfimjuS8im2FnOoiBSpZ5
	 Ya2IAQG8i16+CECvY5wV3kCBRcGe15qaSVNhi2wXNWCe9nnWLuh4WLX1g15IOlv9kUMyI
	 8alr2h4buynbcMM16WjHg8v8iCoBsxjzSgF5etroXPT72kr5WbKUsnQxXWj1l/PI7Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649569;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBEUGFx5joE=;
	b=aSqUqYUei9/iORNTCd8b2a2fo/0D/BYwAA6M/ebAVv2v/3/8afDXYm2uL1fZkphKnO76
	 pKRVYbOGBEey5pENZocHdsvbZi+IIf1jJ/JX+NH14eOcXaGWxZ9867XyF/HUxAf3tOTT/
	 WHDL2bpLljeKbNFYk2Kl+DWwZShfvbVNc0Vs745ImUWEcDp8+hp4alCyB6gLgaCFLjNRi
	 0C1pdvGPVow0MS885B+a6lqS01qHh3rLNQI4kVQTpHZOrObzfUP3xPJz2CLrwSUzPa1bx
	 8xNMqZ//COZHvYSfBjnU2yTuKSeCi5IxUuLVJN4MwCXdD1RRcUPLyeyMZ8MEJFFTV3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qkr048uc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Es18W+ke;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56D5606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B56D5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qkr048uc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Es18W+ke
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqKPB473864
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:52:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBE
	UGFx5joE=; b=Qkr048uczpDYbD5WA/fp9QeVQvrXaAoejTccWgQcyycoQnuJAP/
	PEUYTCXN109H81zm5wB0gg+hzWdnA09iO3LUSvdnwJGIkeM5GJI8wP3kWDZps33/
	kMBwlHN2tow/OhlAGIFl2m5PKcsuuH9B6KGTBr8meu/cvusgkT9r9cCCz2Io938s
	Vj8OQfLCZG8sHXFPSgQVvGCCgs0Fj8fg/u2z7GWjzjIlA8T0H7kVkjHwm56C0zpO
	iUWLwsNCalvhRpu0p9iouKxlyV3OWsZa078omnbKFB5oInjTCfaJLJSQfwCYkgOE
	bHW4rwWpamxRLpVusNTewRWUvlF2AHiU0Dg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevud5a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:52:47 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so5719802b3a.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649567; x=1799254367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBEUGFx5joE=;
        b=Es18W+keZwZ9TR/AN+MIswM7Eha+5EES+5+mHB7VaV9pD7Wpeo9U3SHjkkMfNZ2/BY
         Es7ia6tBe/yapkXOt3Kc7HnQ7MTiALDN4pkLBPGEAQhbCPuJWbJEk0OaTvwrPWloO3qP
         3viIBUjoWi04X+IpTbjZMPfFjv/ZiWF+TkhksI1iX3nTLZmmuUzc8K3D1YpMnB5tj546
         Cq3lg+sDlO5UzD6B63cpbRoWy6x5r2BqyIzJ2dB/GMmbUVHZ6ZIOm6+vbspigAYHBrdz
         LWFWUdZk2/kM053yiIEOrUcqzCOoOrjWrqqzHjGix9JHB/hzAukmBNO6UX2UIwZPwPEE
         WeSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649567; x=1799254367;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBEUGFx5joE=;
        b=UFmCS/spjoWpIaE/npjVKKTD92txNouS8ltr3k+SCWTvYCxwgALtWxYjU4mN0WbcP6
         Jcbo3WutBth8dvtKy3Amo/OSeii987kW1f1Afl88t2zXgscbvizgBmnshjSEsnowufun
         KChosfHRGxDd4S6VJhbnxH7ShVng7BivLX7u26qh/og1IizYopetyiVw0b5VtN9LrGYJ
         x9uZpGZGDkt9ckjNMi47rcHhnqBixT3KoIQJzFLmWpd8cFVU7mw4u1+knV5t+kJqADft
         Ysw9wfH+psniqzmIYZaiBryGjd7Bkeu5X08kyGJSkjakmD68+4anO9A4t6CBhwjyLJDS
         437A==
X-Gm-Message-State: AB4q+uGWqE1FJ+1XDhHXg1z084nfw5Mz7hao6cmPqBY8Q2TaDCaxGxrF
	DqobN6Gi9djxFdcc0wQZLAvzbOTCXBqlvd2QBo6MOZzsQAiBc0zhC7+dyhvm5Zx1T9GI8/LyeVv
	WWl/zTbLNkjX8ic+V3GlOVQeOL5+aSfv2d1CSCqqduXqLOOTO9v8G/zgmsu+DE3gsi9TgiHh3u5
	7i8g==
X-Gm-Gg: AZFdTZdLHVoIvJy01iqihZ85sEhOwi/9pFDLAf8eBt9by+6d4PKyAchMA7YyITDeiHp
	lee8UfcE+0Z6LeUUeNzTzjjreonodrINiCaBk+SOkf3SxsOQ2EGSUdhLpdGJaKXVYXCpyg5P4U6
	SB/bYy7ogwAP4CBWjeBbEzIS5KslcA1T1SJabrNXtMMTYPkJM3wk0lq8X/wCrHN4f3yiDf+M9+y
	exHj92Sy/ewtK9wpl8EoJbELObX2EKPk094+n/8/79JPW0Nmijji4SEvnYTf2B2OiAJKMrqE3Ud
	k7UQhIY6OEsiEuDIchNy1X9BnlVKfjdnaYYNnZP/86QNXdjv/Gri5rZXBDCiXSSSFO9pn8fYE+a
	qopsuvTMYbIvEIEw4PITpsxmQzNpE3B1f8pbIGDKc2ALv9gBxWhwvk3/cRfIxLxHpVqtdPWZPaG
	Rbp1mSqCIdEv5gWYsjqM75TwrCzKk5KBcPruEaxFUnRfFHx/b5Je/bjQ7CXJOkFKcziAXrQLOwn
	ro=
X-Received: by 2002:a05:6a00:600b:b0:8f2:39ff:820f with SMTP id d2e1a72fcca58-8f274d806e0mr19891865b3a.15.1798649567177;
        Wed, 30 Dec 2026 08:52:47 -0800 (PST)
X-Received: by 2002:a05:6a00:600b:b0:8f2:39ff:820f with SMTP id d2e1a72fcca58-8f274d806e0mr19891851b3a.15.1798649566682;
        Wed, 30 Dec 2026 08:52:46 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:46 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 0/8] Add RTSS IPC Device Tree groundwork for Lemans and Monaco Qualcomm SoCs
Date: Wed, 30 Dec 2026 22:22:31 +0530
Message-Id: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX/WB/IK0s6jKk
 QGrFKP0hJwuRASRCbcVpSMMgVE8pOldxJ4SsceLwSmHIoIh+IsVyIjtBUmYCTi8SSCa8mkCBvWu
 0BYqf88mlPT9ekZD6vSTRzW6cujvFIs=
X-Proofpoint-ORIG-GUID: 4YYMqNn5h87Hr71iF9rUDHWCsPrTnwiZ
X-Proofpoint-GUID: 4YYMqNn5h87Hr71iF9rUDHWCsPrTnwiZ
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b3536df cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=SY4-wZqyWy8tLEPKpYEA:9
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX/S/9UY+FeN5T
 9PFisVPGEfdZsfKJKpVrZOd7lcj7DQWjDFimuXicZFsm66XLRwjiheYnmlAIVovDL5Dq/gjJGI5
 djCfAo/DANJCm6Gf79zYri6TtPIzlQj7DMr5IUrAxkcYZyiVgnnx4iczfgYNjnQe2Kj6KTXYHUX
 AkrLfV89b+IE19QcmLDpL0+KGiLR/Q45DGKWJiMYm3qMu82XrSUbv8cvbsC0ZVSJ4XSt7BVEGBV
 ZxVFcDUDCoV51RpHT/B6rXzIzMsMQeTyCNBrmrBpoi5gLocJpjCIJ0yIe26KFYycpqCXftOBEtv
 bsytRyJySfYeMqDJvbJ431RJM+i5zvlgCpCoPmU2ruQGPLDfYXucwBWML2ntsO4xAWTt4IhkLgL
 jhb0coCEitlAUHixQy0nDUHIPeMoLGbjHU80NEM060xspnT1gkuIJCSgekF10X1N02dIsV7G+mn
 w3t4LdKsOeD+XAO02iw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1011 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

This series adds the foundational Device Tree hardware
descriptions for RTSS IPC support on Qualcomm Lemans and
Monaco platforms.

Both platforms provide dedicated inter-processor communication
hardware resources, including subsystem-specific IPCC instances,
APSS Shared Memory Interrupt Notification Unit registers, and
TCSR request/response registers used for milestone communication
between the HLOS and RTSS subsystems.

The series introduces:

  - A Device Tree binding for the Qualcomm APSS Shared
    Memory Interrupt Notification Unit.

  - RTSS Cores related IPCC client IDs used to identify
    communication endpoints within the SoC.

  - The RTSS IPCC Compute L1 protocol hardware instances
    (ipcc1-ipcc4) on each platform.

  - An extended TCSR syscon register range to describe
    the additional request/response registers.

  - Device Tree nodes describing the APSS Shared Memory
    Interrupt Notification Unit on both platforms.

These changes extend the SoC-level hardware descriptions
for inter-processor communication between RTSS and HLOS.

Boot-tested on lemans and monaco hardware with all the
patches applied, no regressions observed.

The series is limited to Device Tree bindings, hardware
definitions, and SoC-level descriptions, establishing the
hardware description for RTSS support in upstream Linux.

Ram Sargar (8):
  dt-bindings: mfd: Add qcom,apsshm-shared-intu binding
  dt-bindings: mailbox: qcom-ipcc: Add RTSS client IDs
  arm64: dts: qcom: lemans: Add ipcc1-ipcc4 mailbox instances
  arm64: dts: qcom: lemans: Extend TCSR register range
  arm64: dts: qcom: lemans: Add APSS shared interrupt unit
  arm64: dts: qcom: monaco: Add ipcc1-ipcc4 mailbox instances
  arm64: dts: qcom: monaco: Extend TCSR register range
  arm64: dts: qcom: monaco: Add APSS shared interrupt unit

 .../bindings/mfd/qcom,apsshm-shared-intu.yaml | 38 ++++++++++++++++
 arch/arm64/boot/dts/qcom/lemans.dtsi          | 43 ++++++++++++++++++-
 arch/arm64/boot/dts/qcom/monaco.dtsi          | 43 ++++++++++++++++++-
 include/dt-bindings/mailbox/qcom-ipcc.h       |  4 ++
 4 files changed, 126 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml

-- 
2.34.1

