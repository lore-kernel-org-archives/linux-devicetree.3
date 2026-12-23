Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016351;
	b=aLFOTzB4JHIFiXMFoonhp0n2VoHqk783pID/dtZw66JyWuobhp24PTQYu8XBGpbsgXUX
	 HcbJOtofqy+h0P4ibVgYOLXCtWNQKqtCpjjBJG9nacPG4R3timJ1znJ6RXkIFxq7daMhH
	 QGQaOI+W4yadCs987Nswh5tOxSPJ6XM3WmYwE2oSqo6/17AKipf6jiuWaYk61N+dgGFW6
	 BDcT8f+/yf24VVvoZ1B2DsSmPIBF+FAR50raOGhIu3rC9f/5golJ35s07mkwNzwQRUzXT
	 bE7lWBLrnad+EqDeXvKGZ75+j7t1fHdwjtOWuPFAv9oZ520ajzPwITUw2zB4+8KUGBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=;
	b=WZEKyLiwquYXKx5KxcVk43EMllth9vPj37KH7m6N42mRxGf1n0RWcPhJfp/W/t9/orOe
	 Xy5jsnC1itYOdCVl7zuo3reZIfd/wuOrG55NQoTEtPWouR5oZlCZOVqrv/EtEKOFr3Cc4
	 B3WuzMFRI/sasD/j3AEzLOVlCDnOR7YB13Jp/oqLQrFUfJ4+I3brWxeZreECuw3VkRVzD
	 Kv9SBt3ka5ARE7xo3EfVZif4HJMfYTgt02o706uN/KXKlWCO0PcvbbBrts3HlfQ1/6VA8
	 rz3QB/v5v6rCi9m3zbHz8PVPCzy8/lJ+nbT2b6+uWLGQ1yLZl9ZsgHZ+di1FNVdMbQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A2q0Xza+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="e10Xl/f3";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3254606A68B
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3254606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A2q0Xza+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e10Xl/f3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pGi72100830
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=; b=A2q0Xza+xN4vOv4/
	YCt3YtfM1n0cPYZLElJe1KpVoDtodsQHxTHXP52ER0ZUiOm8+Cs7rcjWf9FQgPDR
	qmrWUj8GVAfFypPVrrp48e6yi9sgMsfTL7Yl/g8oK6T1jaV5p1LdZBQ4rL3aZmwA
	55k6C5UUaO9WOAv6T/oN14Nc9TxFdY5jOb7fyvfNgKaPYw+OJkWDATLNSDidUN03
	0FzPThb6BZMkPDgQ0qH2K8H9+p84Kb9NrEtpYIdpX2ZGm1AMiHAOSJBZux+tGpUV
	KwkiIFyr6n/ZgOf7mtwm18FkK87R9WSa46un44MUlbJBPlCoZ5Q6YtqOMJx/uOpK
	gt12ug==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwacaw00-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:10 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f4d184de76so15419185ad.3
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016350; x=1798621150; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=;
        b=e10Xl/f32uqdItdrC8Ld5sVqG56RTFHFzhHW7Np8nSNW0v40pFVgTzg1zeXsSsQtkF
         wgxGax9vv2XqQNfwI6SeOHVPovoH39IPLf8q0gJTBMOlOSIC96BY4Hg+7Ez/DmXu17CB
         KR4iR5y1FrfM4fN5i1l/NQtcR6wUozXjoVgX6l/NcomeLJWPhHSin/Sf8HMKJUtv4l1D
         8Fpr5nEIv6zX0VHkqK4vV3q4tht1nuCYpD2P8m8ckWjzhwDDwbV/EghHllL1NG85EtVR
         drGdCmGDeLA4mFpTKl5npz9uO+/LNyqW4z+v/xN3olGP2u/WtB65E1cvHxJOxMmXGwwa
         4EIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016350; x=1798621150;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=;
        b=R4hNga9AuJzeE6th8IV5JVlg92bQ9mTWl0qGOCTPIxyVzf4NWFm4HpVNR5w1q5jrdH
         JPcjHPHxmusLJPAsbNwFUEJyNsTHPpNGbepjvwcrPbmUAch5Og1CxBEo+2aAx8Mzz883
         pjtUBr3587IwBOOCAIzZfnrKxU2zvFkyKh/Czgb9ACknGt2lV4Y3TJmxzDMTsy6MkewS
         VcRh6r1v+cpgNfqGW4AG35VWcdNznOPCretu26bBc8BzFUc/3xzFRE6OKUVQFhQVgiBF
         kpeaF9y22M2VRgZUB7Liw5ugc7sOWLcZAfzRVqMolNV6iukq2TiBrbyGGia1Og6cFoce
         fXGQ==
X-Forwarded-Encrypted: i=1; AL+hErEOj7HEkCPV0saokV1YJAtqYk+F4wT6kUBgOIKD8DOINd4tJ2zd8EsOVCNJ8FLWDOJYVv5Xqb2E7Y2L@vger.kernel.org
X-Gm-Message-State: AB4q+uFjvqtV32+lK2rfb6+9Mo+JRRTsMkmmuuAKWHt9+nxlPd+vbBhw
	6vTlJcIzjUolvbWcG43Ej/RqW/SuxMM197PNd4MRW9/sZ5SRzng270uHa83N5+Y5ZCHJy/bVd7M
	6kFB7FsweokkuiC/hyxCoft0s6ICrNe4GLwVyYyYntyXxC0s30H2zqDQGZD3PZe6r
X-Gm-Gg: AZFdTZdYVIzu6IlGm/hwfmtE68QmVzzqglu5puP+SRb17vTHHxZUGRul6DlcISonBJO
	A3rkf+ADMSCMGUD8KIgVbQGdqfwSkfwrAuGvXFw87RWwF6XaB+FiXcBNo7cF4xc9L5OQEmN/VDr
	45PIlPcIYhf1VeN9WqVrZWCn8Q6lASZktnhsP1CHpfHBw/urqR6nsRKrm82roZQKulIrn81mLqp
	jToB8P4zLyR4ESnHffnHxwoLGSEHZ3CD2BUfbnRJIIiPcI/UhAwCKJat7cPenTzcTHMKa9071Cn
	Qxhpmt6thMsi0QCBdSznzKocfCHzfcxsF4H41v8QNR3CUdEzJhWV6SfhZjn5jLyqCCwSJVaMjz5
	2LYXA8P2t+NQGykENzJcrFIeJLsxeymr8xvncjugkzt+MbygZYcK/ZwX6NWyIH/3LhT5uNSDLeX
	CY1rF66HIV7zAEzpGXPQztNuRggQx6f8syb3IwwO79J04abLVKgg==
X-Received: by 2002:a17:902:fc85:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f77237b279mr36253635ad.23.1798016349616;
        Wed, 23 Dec 2026 00:59:09 -0800 (PST)
X-Received: by 2002:a17:902:fc85:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f77237b279mr36253425ad.23.1798016349143;
        Wed, 23 Dec 2026 00:59:09 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:08 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:07 +0800
Subject: [PATCH 6/9] arm64: dts: qcom: kodiak: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-6-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1235;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=1yhf8QC7o8tlNADRSdAQXsqSxsdgzORWMT20EgHDgZ4=;
 b=jee2VO6dvXVfQtf6ESIAbfswnUwk6mvQtoasHbgoMy5KQgk0onTTVQQOSgZR8bnqf3Ux0r9zL
 ICN8rcNiyL7DOhbCj66W+5/uzVyCNZSKTkBDF4+Ql+b5cPto/YdWrGF
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-GUID: Xlnto7lJooZBQzyL0QWU4wS2_uQ8SBUK
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2b8d5e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=_ihAXnlH0_1w6S6cXgUA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX1cCNGjpbPl0h
 DCkR03x2JyWruLbAO2eWUhI9rYS4wQTD88nfL6RvVDGhUzoWwk1gKIlt6YK9eSELqPA8ixPSyky
 pBoFZrmuc0p1IU9Ao2IdDNa0OO5FfRHsJCgvcXcNbCJBMbZZTiK1ln2L5oL+do8tiREBfTBl4P1
 v4ZbHHz2AvIYxzQqhF7sBk6ssUSpNA7gshLSf+ub+D13+j4cCS/MPmMWZMbK76PIR3X4rJb7eTU
 /EhAkQzCpjUccW8PBJblyFE1pZtk8KfMpn1qvJ6/65iaqb31KvV6Hl/J2FDaUjxdFui3gO1kTPq
 2eKciXUsz5EhL3IcZ3oTRPCGSwD7duj7jCYC0Ot7oth8cEnZZx39w3Myb7S21s+DcQROEP34iwf
 e98nscJ8SfqFFjdlm5jdmw7jUrCE2fyOWo1QGrzbZO1BST0gM06ULdkeokYjy0N1iOzwvgAQ9rI
 GJZxBvMSDosS279fnnw==
X-Proofpoint-ORIG-GUID: Xlnto7lJooZBQzyL0QWU4wS2_uQ8SBUK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfXxPYiPkakiOCi
 X8hZ8/OUMkq7PRTsPuzU0VuZkvz/2yrHwkqWxjIdwAMPElQodomCWdAW3qWmIFPxHiiCTCeQYJx
 2wTS+Dy9zBV/BtTiJ979Swqr4WSpMHg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1011
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Kodiak firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e..f15a9f71e94d 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -6797,6 +6797,13 @@ ipa_modem_tables: modem-tables@3000 {
 				reg = <0x3000 0x2000>;
 			};
 
+			dump-table-sram@5010 {
+				compatible = "qcom,kodiak-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x5010 0x8>,
+				      <0x5734 0x8>;
+			};
+
 			pil-reloc@594c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x594c 0xc8>;

-- 
2.43.0

