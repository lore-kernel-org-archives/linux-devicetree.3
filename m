Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329228;
	b=ABNANpJYVE6Vv/ENBsT7S/kk641U4MHo0BrvVMFHN0gmVQZbroHY3qWlwPU4WpTGOXnx
	 ZC3kuwfZ7baSkASc6pCrWGMvRkrkOXcISPn7OPh9XUueUQYghDorHFThrGBcaFSoPm0Hq
	 mZmQS1qjW6ryjEF0ahNhP79IxMd8SukbVDTg3o0pzeFVE1rkolCWJh6zu8cmoYaBMCSCh
	 dT1HMNFzV4GnKRWSIZbSUWfd8AL1XvIs5QwHtFAwMrkT0/797BVPJ16Rc9J5ENHkp+5bu
	 L01JvmKmvIujbh8ZOPKbrLFDFil3vPAYbfPF8hAMEqqdUk8MwmXWubkwfmg3Fe2fC1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oG8s4MjOoIG5OdcmCkGdxBb6XE9Z3F0u46ahKvAco/c=;
	b=1uyay7tpB6uLhQLZv8fTSlKmzVkCIoQLGBHsCKOGVah9+xZgVXmaaj2BAbvGNYno9rne
	 miqa8irCYBacmpzquqfXEGNGXmiK/Mw5wng9NVFF/kb6+IldGvSCWu7ACD82ooKoDwd6H
	 /x66qyn/Fe+XyXIp87Eh3tYdrBLmJMvRVeitmwCPnVZ9zGIWxvdHm3EjNoNTm2vl6EPu4
	 g1hOh+GLZY4r6hmCCg8dFwDteGJtr2bKfGJ1p4bQUZWVFHVIJhIVGDEcveoCPFnIX51b7
	 U1S5kg3fWBKOZwBF5rAQGPckkLNiQHVLil2rKXw5vbCayydmeAWa6O/4uQCycYeJruQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nph86viE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SZd8yiZ/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412F7606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 412F7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nph86viE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZd8yiZ/
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cuNO3917746
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:07:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=oG8s4MjOoIG5OdcmCkGdxB
	b6XE9Z3F0u46ahKvAco/c=; b=Nph86viEShWLUY7XQjF1VlY+2hooWXdrAg2sb6
	kbIea/BQhnjViWlGeffDefB+Aonh5cXWffvkYR9M9b7yBLxUyDT6s5tFAtzac+Hv
	oB6ygLRHVC5Hokakc1Ssj24BtOcVZHYjDSxGrR5V1ubu3T3IGXx6SOQ+Ei76x+lO
	FrlhmDP0h+nz0YYNtFZvyDWODT3A6TQDJyB9Gh3jaiBK2BeEcFcojqON/dWTlsBB
	vXEHWU8qwl6YjWyTaVBtdE2N/AsPl8TU8g5O+FhxqDmlnE+PGOsexsX5aEk7K2oY
	x7Ti4ym93y7OrGalDEkf4atbAYbXtxySb89njY3AOvYP4lAA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrpyc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:07:06 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a7d3639f5so107203885a.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329226; x=1797934026; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oG8s4MjOoIG5OdcmCkGdxBb6XE9Z3F0u46ahKvAco/c=;
        b=SZd8yiZ/2yk1JBZ/yblUP1xJFJzjsTNmJXQDZ4smDBC9Z6teJkBNCvpctx+2GiYvBY
         hvPlSYP8YIDR6HPYefcZ6RgDO4qWeiMWVzLm0/imNXAVZ6cW0noxhM/JncHO9kmjItXF
         u3MS8T1Cp5k+PszTXP6H/1jjL7UMu9vF1ULepFp1WkEeCVyLQt8S+ySas9meUOwiFVAr
         KGao2+AEZypfmpU8Pz/U4Iu7rzLGDDs1h9FBKIO8MTzxOtj8GRl/Clec6B/fTXj5FDzy
         cTei4bsXIPNS2nyCQhVecqR0Nb6DLJBo9rXAoZE1xI6MKE4T4kzVhLUz6G/oYaGTQvDy
         DxRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329226; x=1797934026;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oG8s4MjOoIG5OdcmCkGdxBb6XE9Z3F0u46ahKvAco/c=;
        b=ApnJbYmslLxdh731WLbFGcQqsytXdR9BTXpnoZ/sq00u7FowZ8E8MoU3pxwf0uTfVx
         k/MD1Dp/4S/fU1+QX+j/bwiTgz9rehbv5GJsbtAmRQF50T5PKHoez617rZr5QeDd5P/U
         s9wLm37tC1g+jstCQa1cByAHP5uDeU2hviIBJnG+8YQzstM3TmsqOJemlomULlMzvvh6
         LsVg3oEgZDr+41GVK5dBPe6mMAKVrWsYiYr2sNjPwRjsDhX5lSIN8sj5WlWnA2lLj79A
         ounlYOL8JZZ4NFAxGxCHpfdo5HqxmyeNeeUaySTVK0fmY3XZlLwGzPLZmWiIaJEs9bLM
         2T5Q==
X-Forwarded-Encrypted: i=1; AL+hErEEl8LRHrxeRyh44NiBcHQq8P6iEQVgt4Ucj8O8sR06gxlUOHHzRqRW+F+sjavN7oDUw9nYNxyIb8+t@vger.kernel.org
X-Gm-Message-State: APuU4Z9N5LkO3UH+obOhChbtdSStxZd73LOa2mSbbye5wmQxr6CXIsuX
	RU4kBlEq9XVUtiCvsSg2gxHDIHeEDIYxbU4bxIzg+hpGbj0gFXlaz7Pm0VmzxjhOopDCJ0pWDsQ
	o0Kis6iPyn3rWSFeGhBfcp/2CHUYR62O2xe9jnWZ2YZqokqWr5/EBHC+cNo/KPMn8
X-Gm-Gg: AZFdTZdWzdI6lUTCKGWHno5lHATroiw2njA1D1WZbYLn5iLrNoXgp7TLQbiGfQ1J5TG
	pUwt6Mya1SypcW0QlluN+NtKr0yRS7ZtDLFP7Crc3SUcC3eDfmOrtXHYJmi821RWvr24pv/5OI4
	oMS+nK5Gx7kZMftWyEh3QJLxdvlL8+o5wK6YMOPxzuHiQY+Milg2rAKpot4CTZwUOOSo+zOoOhu
	PEHMltdgNiPJdoZ7wkTx0SB0qxVaIdsIjXl6hIJvxqpkkca+s8OinK+BDyvS/fCwqUmd0eL9DaZ
	cR6Y+3zSkEg2EXmuVoCSXBS1nRuMR8hS6ghxnXm13coIqEXVX4OCosGNwRpLxGMj7gg8x5cnexV
	h26QuhdUWArNforzVAN1+yHjpL0wKN8Xu+/Tx8h/+DKW2AW7QvEz8ljlYrl0Atwmpl8V8ZOdjrw
	Gmn8C6EitLM27R49DMSDv+oXQ2cFWJsaxgFIt6WxmR++UMUTeWt2okkrw=
X-Received: by 2002:a05:620a:40c1:b0:947:7f5e:2b63 with SMTP id af79cd13be357-94b003529c3mr1808469685a.34.1797329226093;
        Tue, 15 Dec 2026 02:07:06 -0800 (PST)
X-Received: by 2002:a05:620a:40c1:b0:947:7f5e:2b63 with SMTP id af79cd13be357-94b003529c3mr1808465985a.34.1797329225577;
        Tue, 15 Dec 2026 02:07:05 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d6111sm7282006d6.7.2026.12.15.02.07.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:07:05 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH v2 0/5] media: qcom: camss: Add support for Nord CAMSS
Date: Tue, 15 Dec 2026 18:06:48 +0800
Message-Id: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADgRIWsC/zXMQQrCMBCF4auUWZuSCca2rryHdJE2iR2wiWY0K
 KV3N1bcDPzD41uAXSLHcKwWSC4TUwwl1K6CcTLh4gTZ0qCkOsgOUYSYrGg7M+gWjbeNhjK9Jef
 ptTHnvvRE/IjpvakZv98/oH9ARiGFknbYo2k8en+KzPX9aa5jnOe6HOjXdf0AIKrfdJ8AAAA=
X-Change-ID: 20260911-nord-89ab581afd75
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329219; l=2764;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=eq1Q2N+Q9g/loUMoRSWm68kRfwELPnQYlC7nhc3TRD0=;
 b=TJwyrFkbmNvu4aS4rbM4Uv0zfIRW9b5rMBqw4lOc7t5RG+l+wJjKBzDeg3RYIRahey2nTgffh
 AkutuT4Wq3ZDMWFjOvUxazUWliloDgCOt27kL/j29NMrOm1+YYrA1t8
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: LRps-2JIaFoZpUOmCHGKiYP6dQlrkT5q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX4WwbBLwHb0bg
 IJELUTEwNZF83Q1zVUwGKiD9x6zsliKgM8mM7jQ/NBlG5pNbEmKBAXcVFOboWl3aFv9e7yoaloE
 6ozZIq5d64hZp2/TXd1aVRg2qxNjh5U=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21114a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=oWG7lWK_nZrhxgFQcboA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX4fHty9j490Np
 qCYdBF2DGvfyWtQQyp2wJYjGjXLRw0CH5GJ2NAz0VbShw3TR906Czd9kCwoGlK1Pcq+hlGdgwOF
 lP8kT4cjqo0x82cfm+JbO+BpJ0G4tKspNLedHsEKDZGvjQPN3RWg6WPyyU2aOGJ1VVQ8EPnQKUC
 PfY2iBzT1CP/JVEfcVOXQluKez+DHbWr179LIPeUPY96tYS55lXg2K/SEj1XVaRMU/triIRPMmZ
 LCp+9blHowCvxNA3YSKteRbIow1qgvqxH+5ngU03O6yOLMiXboSlRg+em0+RH2ntNEIkYN1UUpP
 M7amNJt/xI7uSAvYcRREGRIGJgRGmhpQSOlfGFp6drBMN11PZyvxn+LuIe6PrlI3Pehkk89Ov0P
 vGkApbwaBAVdS6Rz7WYu5L21UG9wxAKKMr+qVSqmrIDJHqi6+Nkqi758/AfiGhA3UNip7YkIAfk
 SEAvXavJhIKYsdCt/BQ==
X-Proofpoint-ORIG-GUID: LRps-2JIaFoZpUOmCHGKiYP6dQlrkT5q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040

Add camera subsystem support for the Qualcomm Nord platform:

- 5 x CSIPHY (v2.5.0)
- 3 x TPG (v2.5.0)
- 3 x CSID + 10 x CSID Lite (CSID 900)
- 3 x VFE + 10 x VFE Lite (VFE 900)

CSID 900 and VFE 900 are added as separate files. They are close to
CSID/VFE 1080, and only RDI0-2 of the full VFE and RDI0-3 of the lite
VFE are exposed, although the full and lite CSIDs have 12 and 8 RDIs.
Consolidating the implementations and using more RDIs are deferred
until the IFE/PIX and multi-stream work has landed, as discussed with
Bryan.

The CSIPHYs are not part of this series. The CSIPHY node was exercised
on nord-rrd with a C-PHY GMSL camera using an out-of-tree PHY driver.
As there is no upstream support for camss cphy yet, this series was tested
with the TPG.

---
Changes in v2:
- Add the DT patch with the CAMSS node, make the CAMSS ports
  required (Krzysztof)
- Drop the gen4 VFE variant, add VFE 900 as a separate file on top of
  the upstream VFE 1080 / addr_update support
- Merge the TPG v2.5.0 support into the Nord patch, the v2.4.0 code
  handles it
- CSID 900: program DT_ID per RDI, drop the unused lane_cnt and the
  anonymous union (Shawn)
- VFE 900: program both CGC override registers, use byte addresses for
  FRAME_INCR (Shawn)
- Set .csid.id for all CSIDs after the upstream index/id split
- Fix the CSID and VFE register sizes
- Binding subject and commit message fixes (Krzysztof)
- Link to v1: https://lore.kernel.org/r/20260915-nord-v1-0-20db41a7f1ff@oss.qualcomm.com

---
Wenmeng Liu (5):
      dt-bindings: media: qcom,nord-camss: Add Nord CAMSS
      media: qcom: camss: csid: Add support for CSID 900
      media: qcom: camss: vfe: Add support for VFE 900
      media: qcom: camss: Add support for Nord
      arm64: dts: qcom: nord: Add CAMSS node

 .../devicetree/bindings/media/qcom,nord-camss.yaml | 394 ++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi        |  63 +++
 arch/arm64/boot/dts/qcom/nord.dtsi                 | 146 ++++++
 drivers/media/platform/qcom/camss/Makefile         |   2 +
 drivers/media/platform/qcom/camss/camss-csid-900.c | 428 +++++++++++++++++
 drivers/media/platform/qcom/camss/camss-csid.h     |   1 +
 drivers/media/platform/qcom/camss/camss-vfe-900.c  | 210 +++++++++
 drivers/media/platform/qcom/camss/camss-vfe.c      |   1 +
 drivers/media/platform/qcom/camss/camss-vfe.h      |   1 +
 drivers/media/platform/qcom/camss/camss.c          | 514 +++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss.h          |   1 +
 11 files changed, 1761 insertions(+)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20260911-nord-89ab581afd75

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

