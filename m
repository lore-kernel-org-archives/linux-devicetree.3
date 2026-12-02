Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211391;
	b=ZxMQseprP+/NWaU0JRgZokNi2Un8l/k7fyOcDJ/QfNkASOQTLD2UQ0s4xlWnLayMxWiR
	 ONVc4RWSu7K27pCe52C+YHd4iguX4cZX+BNDWiIStos5OL+V34lZySY376lhaGIFuqrpf
	 GmYqJHXxwPDHpXyic3TIox3YhZDLjSAsTla1/jtOvzqgaoLjS3U894lD5lye8EfE1Y+Ku
	 CqgWy4yGAIp89w1OB2q9cySFeDw0Lckcf4+SPldx/Hs2A3YLNxsX20mzNnZLzxtxLWP4+
	 iRdvS24SkF9EfuCe42T9CnzB/Wear8fSYQynRm4Kmrh9fiOscrFkcvZayxFFh1SnHOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WkCK8qQe1XuX/v/k0kDUKDDHWieR1NqKdfMEahjbaa4=;
	b=2s0ebcZ8cWj7Wvl80eQg2jPXfUN345VT1nrqSazd0e3kW9Q1z6hSzdlHsm7oJBH6IB/V
	 zmbLqghUyTeSvinw1/3aXc97pxaM77V9GtaQZWL3eMUIPPkEf9I0hWMc/M7ttcrfOjA7C
	 aDZOEfWwq0hXPjupNb4QB+N3rapB4LkLr4hvRRMgPRcAVpfZJmuExh7gfvQDY49YAW0LQ
	 ke61n1DL8rh8DWTyGW0tjP34HMpukXlY4jWK6MyGKmPF6kDzy8rSemZiqRh9MVztmnDVQ
	 7ylkBOXv/F5D4E7ea0qEWJIUEwpoOkkHV06v+UtVVNC/RW3MTpWL74EGIPPcy4bH1ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VVh1Ufiu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iyz7PcQy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B88606A329
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B88606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VVh1Ufiu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iyz7PcQy
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AmmW0459723
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 11:36:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WkCK8qQe1XuX/v/k0kDUKDDHWieR1NqKdfMEahjbaa4=; b=VVh1UfiuQfnSHdYL
	B5raTmnaLW5TfI9OpDfW3UVYe6alA91VCcXTxxNzynzMz8x+jKy9kbesgxc22V8J
	yOtciUkqQC5yhBxlCx6GLgG17qgp1W4ih3+D6BSwAkM2lXT1XpxTHBNYBGfI5/8V
	d9GhHG2Ns51aTAKg3GfkXZ/Kd0CGfGDQaqP2Or3Vsfo6e8SYzJRPVQZ9sehnsW43
	5QQZyv4RponfQ32fRu+X2RBN0sfG+VY8YjA5bl/3Tm+R4/G4BzSnHdAZjIW6wubd
	2fsXyuM8awyswVLMEstPRU8Vwpmba8lglktvnsKZD+uUtW4ZQqaU5DaIWO0LSAEs
	31STbA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjr60n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 11:36:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso11493924a91.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211390; x=1796816190; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WkCK8qQe1XuX/v/k0kDUKDDHWieR1NqKdfMEahjbaa4=;
        b=Iyz7PcQyhcYadjO/iSo76pIsAYdhx+zZqSAJgjXPeWM9Jn5tNFJk36Pqm/HbDYljy/
         Z5KXfRv+wh8NDpPVCI4bQnfpuRi8HZ5KzJ4/6cZB3MsVjNWFAduPNZcCU4wuu1JF4bL+
         SjmkhMKSdKoH3UosXpJa94ULvRbILQNSYm/QaD3rkl2kw5Gl2XWNzyVqBiPuH/8W9bol
         I3MLQNI9CZ9Y5vWjEgtNDxAmiOS47GfDSgacXohGJgoU/tcfw301ZvyDl0xKQHJ0h0C9
         kpDupkWE4L3IQTHY0z3MgN55wTK7IWFxZbMPFBdNjtPdje3gejqfOeh0bfEmo2F6AFMj
         snsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211390; x=1796816190;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WkCK8qQe1XuX/v/k0kDUKDDHWieR1NqKdfMEahjbaa4=;
        b=dNRkx+E8osJFCcH0j8S3yBTfUFA3lnnXrEpvnjdlxhSOYNLY4zoYzBMWro4KWyishD
         0GT4G9RpP2YWGbrOXMT2N698+XJ1eT//B0waUcZJEiSouE7tLJg/W8/zdB87tj5S2GcM
         4SAmzpfrrzYNJv1h6k+aPUhEl55nmpu8MP2wWLLJ18Jfsef9qlEW05vGCBD2lX6TbIF2
         McW7RrKMJsmYoxl6KF/4DMNFQO4KUngvPB0x9Irr4oY1MFwz6PJ4IbYt434NyPP3XfJd
         Uz3d+rubkPCabs+l1qc9LJygWh9nOhhmustrGz0nDwAO9DpdBYabezmox9PTMgGriaUa
         9+fg==
X-Gm-Message-State: APuU4Z8IPMqzLnw87Jzu+0KifXAAQVEKDxN96DF/MhC0pEaOOKgCwGup
	YPXicz/aeDjrxFM5zf+yZsHJ8+nOZCnbdKRcxF+39LfK8M4NOSoaLIIPlUGwpNXhKN+9oZGO6NK
	6FtIeYY6vz3yqUR8c10t2oJiXZQjGj4h8kjoAKWOBE17mZRe2M5H5eM4I1DDuqtvq
X-Gm-Gg: AZFdTZfJs2CxSeKduqoQK+q9KbD67LQ0Q3m736FpOQJtE2lhgzsAUG+0U7BDP+FxMqZ
	8PndkSrBr7V/gnUmh/a6cHLeKZL41yITy/TbACY9Qq6bA4uhWnlbQyLQHCrg2V995ZVc9pGRI98
	ZiM1u2l3Z1CgXsSzQcYk1QAC66KddMibK7bMeajkMd7XLaOy9Xf8MGFMf3C2KVO/RXtmiZYGv63
	aXy9VmlJDiPQqvlZYYSurnRTDwn1EXZ2Uzn2q0GOE/cSiUkuBM84Dhs4+HUVHjn8h+hhKrffKDR
	8wSJl1QjLX/ptI9vDfDqqYHYzWl0ZEQZ+xmw9duNsz5c92ZUBIU2Sq+vuRcv9imG8Td8Nekz0lj
	4UHIAgoZ9X68enYPhdYv5vVwDLEoEfOq250Lg0NzRgPHjd9WLdky5yMDWLNWol4k9fniZKUBikm
	WJpzE65bNYrBdCUmnYUB9H7rMmY7mNmMl7
X-Received: by 2002:a17:90b:4ec5:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b41c96180amr37831896a91.60.1796211390075;
        Wed, 02 Dec 2026 03:36:30 -0800 (PST)
X-Received: by 2002:a17:90b:4ec5:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b41c96180amr37831866a91.60.1796211389404;
        Wed, 02 Dec 2026 03:36:29 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b73b2b3sm31078342a91.2.2026.12.02.03.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:36:29 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 19:36:18 +0800
Subject: [PATCH v4 1/3] dt-bindings: nvmem: add byte-mask property for
 non-contiguous byte selection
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
Message-Id: <20261202-nvmem-byte-mask-for-split-macaddr-v4-1-039f1b0afeca@oss.qualcomm.com>
References: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
In-Reply-To: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796211383; l=3216;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=2u1uEgzDWcfNViCcsdSWPZOo3nRVJySaO84VUGiRupc=;
 b=3pOmcO62pXKmB9wdaZXgbAGtRlHcZ93kldcYqYtxHt8pfseDEg6YvNFGsaSyjeuazZ/8PAP1v
 pY1eUvXr35wCeg9obN3alBHs3wmTYJhnEPQhOBTybOSkfQxMBDz0cuO
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-ORIG-GUID: EIk8vb9PHS2-sk390IgkouE1X-zalmgb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX1cH2SbbGKVTs
 90Yt60iYyorY1u4uyEv4gRluBpwCEU4n1UI/MxFJkao/P8sPkRIUoGlHfiNJ2AlvceG/kKhyZr/
 SooHAHHMt344LGHejBw9nOXbkoUiX9M=
X-Proofpoint-GUID: EIk8vb9PHS2-sk390IgkouE1X-zalmgb
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b1002be cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=5TMzOpQYC2VvOyLUwAsA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX83u0kSW+A4oc
 gaXT66a64H2sMezEt4XkAr+helqQhz+71RAlHgMC5I+F4I/B4xmVTR/DgNz4eGbraN/+Kq6RhLi
 y/ap0SNo8OFPmnm2hDKl0tUIAC/Z7ivEscKo0xusDyU0zeaQLbaLI+MkoGe470rGcgQb9fjXADt
 65JOtc4VG+Fhf60B+1sv671QYlLeqyNG+Gsr2HgqM+VwbqaruCUxLYzND6LFVrOOX+mWf+1pvlB
 hYzPAEekkHr0Z5PVFPGwmDrF2bQjicaOxELaUsUe79i4fb0YNz0jBpt+4L+ByJ2Z1UyKNA6kbhs
 1stIuXHGkkSyUAmVLFcWCsAnPXl5bSsw2H4onB0o2Bx9tgxX2TjnWeeAc2NJlM/xCscNl0HsygF
 i6iMoiBLFjxCdcRx/6/0rRmuG1Q4JKW5+fxmlzLSik21dcLZ0TI+quk413eKSc6+EIm/huOWzHp
 Cqj6/6kAsrE9uNcNSLA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020046

Add the byte-mask property to the fixed-cell binding. This allows
selecting non-contiguous physical bytes from an NVMEM region to form
a logical cell value.

Some SoCs (e.g. Qualcomm efuse controllers) store a logical value such
as a MAC address across non-contiguous physical bytes, with one or more
bytes in between reserved or unused. byte-mask lets the DT describe this
directly in the fixed-cell binding without requiring a device-specific
provider for a common pattern.

Bit N set in byte-mask means physical byte N relative to the cell's
base offset is included in the output; selected bytes are packed into
the output buffer in ascending byte order. The number of set bits must
not exceed the cell's logical size given by reg. byte-mask and bits are
mutually exclusive. Cells using byte-mask are read-only.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../bindings/nvmem/layouts/fixed-cell.yaml          | 21 +++++++++++++++++++++
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml      |  1 +
 2 files changed, 22 insertions(+)

diff --git a/Documentation/devicetree/bindings/nvmem/layouts/fixed-cell.yaml b/Documentation/devicetree/bindings/nvmem/layouts/fixed-cell.yaml
index 38e3ad50ff4f..46e1101ee98a 100644
--- a/Documentation/devicetree/bindings/nvmem/layouts/fixed-cell.yaml
+++ b/Documentation/devicetree/bindings/nvmem/layouts/fixed-cell.yaml
@@ -34,6 +34,20 @@ properties:
         description:
           Size in bit within the address range specified by reg.
 
+  byte-mask:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    minimum: 1
+    description: >
+      Bitmask selecting which physical bytes within the NVMEM device region
+      contribute to this cell's output. Bit N set means physical byte N
+      relative to the cell's base offset is included; selected bytes are
+      packed into the output buffer in ascending byte order. Byte positions
+      are relative to the cell's base offset and limited to a 32-byte window.
+      The highest set bit must not reference a byte beyond the device size.
+      The number of set bits must not exceed the cell's logical size given by
+      reg. Cannot be used together with bits. Cells using byte-mask are
+      read-only; write operations are not supported.
+
 allOf:
   - if:
       properties:
@@ -48,6 +62,13 @@ allOf:
           const: 1
       required:
         - "#nvmem-cell-cells"
+  - if:
+      required: [ byte-mask ]
+    then:
+      properties:
+        bits: false
+      description:
+        byte-mask and bits are mutually exclusive.
 
 required:
   - reg
diff --git a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
index 566304ed4c78..d7f48d4ed1ba 100644
--- a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
+++ b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
@@ -42,6 +42,7 @@ properties:
           - qcom,msm8976-qfprom
           - qcom,msm8996-qfprom
           - qcom,msm8998-qfprom
+          - qcom,nord-qfprom
           - qcom,qcm2290-qfprom
           - qcom,qcs404-qfprom
           - qcom,qcs615-qfprom

-- 
2.34.1

