Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215838;
	b=JK9OEO+oMm7xRGRlx0o/xTLSnVOeirwxAqEE0c0ObniVYf8Ncpt7d5rRkd/0LUK2CT4d
	 Pg2tUVkpnviNRKPpwjvqw9hCV9Eqv6jO365JuEhB37Tweg0UB5V9yXjlyL2xG+deDH1hX
	 YqXxftcACcAFheEWPCLkVxxWryk2qiQCJQaUjBISskyEqujGNKDyQ/1bnpGW0bU2wTFk3
	 0vtDGHfoUCEcoWnvStCRubuDWj1gU1K91Ov17bj7Y76h4Qhmmf9aub+zFIdOvuy69uRDL
	 eb9Bvw4TSTH3TPj+OhUplKmh0FQ87c/BZbxfdoEysz4EAxHZHCcrvXxvSxERY9LJb8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X/OG3fmKnftaKuCLymm/v+sXFwwFBK8c7nYL7ocK97w=;
	b=Em3Jd81ZiqtZO34ecIggKKB57Jkf9jjsR81lSFGugVonGlscxHFKe3La91rscZ9jeVsW
	 jI6RDczggQbCDo6JVT3werB7oTCqWQj/zaP1dJcYoc6kCglm45FPNS3GF01UzF806v8U4
	 ipJRwuBVvojHvNUCT3+IfUwGOgEr2oRzdrHzyWPUDHfzdNNA6IT79AhiYcAaiX8Pe6g1F
	 juy6Av7kxgdWxS27aQvAP+jJv/YYY9tgHok5Z/a5tGCAYNetMNCegRAMVwE1A9u+QUlh6
	 mrx9TV0ZfV4v058Bh3tYZRSKPJ5z4/qbvwPEFd6wizocAyb74ERwdlMn7csT75yUGjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ilNlbRQq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fI60xl2P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57ED606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 12:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ilNlbRQq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fI60xl2P
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BrDcY1543876
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 12:50:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=X/OG3fmKnftaKuCLymm/v+sXFwwFBK8c7nY
	L7ocK97w=; b=ilNlbRQqtWSc7i81CAcgzBsF3E+tBV/nbnBCVcvFaA9aEagzj/g
	13TpfiHWkudaVDbPYlKhD7VQS7Kmv8iPk2DAOYNstYX1TIeDiVtNARtUfwqKqavZ
	ZiNuhXyVG8C3DlB748MxHtNVE4ml+SQ1u0bHBQw3bkIo1F+MFHLChbBlqEub8CGk
	7DXrmqElA2C6KZJSGWIPEklia5u/+UX3qH6cdCDgvN2bFrYpazZTWMUcF32JKnJy
	GcziSCrhrTiL03/joRx365ahJU4npA/bkL/3cpjwCQI33QVM5D0UtPpDVCGakBK3
	UspBQfGN9BpQoDP4vVaFgZBtqiSXiSHbbAg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq06pu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 12:50:36 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b60129a46eso4916295b3a.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 04:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796215836; x=1796820636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/OG3fmKnftaKuCLymm/v+sXFwwFBK8c7nYL7ocK97w=;
        b=fI60xl2PcimZroskasRU8JZ4YZq4daQOf6XKoZGTjLMk3jO5v1TwVDEeGyuTzv9/Uz
         Ft2jC0VWo12SBX0cOF82WZx3MqTKuGlOY4yyCVGiL0dSxTdPvYdmmLyfxqgH611uSvsq
         B8PImyB+KsjkBLhtlKOvv6Fyhqh8QC+xLnsaM1oA5MC+4Lwzw7xIV17elC4QHG5mQ30h
         8BCTYsLaOlms9x0fmYpMi6cNhriQpyKlSWyeDgs816sH7o7i08aZtv/kh8U8BgqZtZDM
         4Nwtt+ug6UvxbIGTGFxqB0Qyszagb5MShq30OhI15h+mq5UJAxXVi5QfF9UGiyjfl4eq
         vf0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215836; x=1796820636;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/OG3fmKnftaKuCLymm/v+sXFwwFBK8c7nYL7ocK97w=;
        b=c2rJj2YPl99bLzxt53zW1Mgvs0wWuQsQQMWm/FkGzRxnvS0xy9OeI2SpWkLHT9vU7j
         vxRfKKz29n5ZcV+j94McSyFeUtlb7wpWdqz/mMyfSReaPnbavOcDQqpOAG/zDA7aPKBJ
         4p69Csr9OcQ3PCG0mzk4TTLrC8gOoo3yFwo9WsIBYZS6LBTTDeVGeAOi0NTSyFrfYkhG
         EQvv7NEmhP00G1n8kRQAGkdb1vhEmYiS3k9tWEJzs/ZAY6D1QtCM3fxRUzTyMDRL/ZjY
         MBIGiwqSXOlqdjxfPx8ETqaMKlLdnF7Qnd+5E/NCvGyvTEp4ohkfEcAcrD5N8VSb65GJ
         EJ7g==
X-Forwarded-Encrypted: i=1; AL+hErEMRTCy39BibUpEpzjPSzKuExw0KkjfyPzpzszL959OLphWeocIvz2KtrBFK/oSUyMDwGMaMR7lLxUw@vger.kernel.org
X-Gm-Message-State: APuU4Z8/XZPlpU425+Yg+KZ/tTdKLWscUtQWS4YfAF3BLsyuuhQLoPW7
	2pVxdx4rMAhXfWsiDhJjTLBIwU5/n4eYyBhoY4oGMTudL0z5gmURvDv1dfGMn/zSHescm46Vo72
	Uz9zZFq7zQPCeNRGNYEPAixx0NCnHZMNEnVY00JVt+CNBmxymNrrfRmqUChR68ffk
X-Gm-Gg: AZFdTZcdzKRqyD0eHLBDDRRtVhT7VNDnftvWVrBsIIYnrrVIIGtQVTc48A+pCOK+ZyH
	sm0pCh4NZFlEIYWn1S1f7Atfo3lr0uhSNUFhhZvsUWfU2jvhu2RwQYawGpt9QBXLHusz8sc7LVP
	n2y0Xvo5uqT5fPtUq7T+bAHDrDCptCVpvSd3vgtcOUunBqNJzpl/GBOVGeiWNvo/TeP7SCA2Pwt
	r/y3aYQ2bAIcIs4pfJ5t1mIjGMOnm77jgIK3UQmF6zmEumpcsbJEhAVBPn47G+TB2BE6bjR27FZ
	QkQIOY/IfYI3KRYPb+Ocsqgb95XqlAvKDhRQpHKJbOqq6jruH03olG36bggGGjRH+IcaLDF/ARg
	KH9RY7DoRx/seNUBRsEXLkw+EcpvxjWZsvTQqqOtkcVKduh0uJ2b8RY1TAmy2b8smBMe8kFvjgq
	q1GvIJBDxWuW92NH7TyFg6y9S7WHLHPkdHKFwMyPicdU/ArfoFZMUI6j0=
X-Received: by 2002:a05:6a00:a417:b0:892:e080:4ed8 with SMTP id d2e1a72fcca58-8d3c1929d55mr13083875b3a.47.1796215835928;
        Wed, 02 Dec 2026 04:50:35 -0800 (PST)
X-Received: by 2002:a05:6a00:a417:b0:892:e080:4ed8 with SMTP id d2e1a72fcca58-8d3c1929d55mr13083854b3a.47.1796215835466;
        Wed, 02 Dec 2026 04:50:35 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cdfbe269b9sm16048667b3a.20.2026.12.02.04.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:50:35 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2 0/2] dt-bindings: mailbox: Add Seca IPCC and CPUCP mailbox compatibles
Date: Wed,  2 Dec 2026 18:20:28 +0530
Message-ID: <cover.1796215830.git.yadu.mg@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10141c cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX2M7T14FmME/w
 /PAFkZs96wegMgEvTMWavqz6C4xt0cNsLuDPMhr6QPQfhH4yJrobm5OQ4zL4Y336PZCOWLH6Ztz
 zVv1NIOuZyTD0HK1dIJG2vvmHCAQuY8=
X-Proofpoint-ORIG-GUID: UuaN78pPAv6EQ8VsDzpGnFoDuFHVFmlf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX9R8J6MMqzxgZ
 39/jTGI0qewzqvuBvf9kCIbRfxaHotpawSskSAyhVQXOuEylfqa24UtIMoVJQW4IZQI3IQ5n8Y/
 B0MVhNl5twLkxGVDiLd54NlTZpbpc+iAv54yB4rHkY2ruZ1B7w8mZnoq6fgEJ5PD+bcBOMx7uQ+
 ntnM6N2ci8POYE3OTfEB5YuAzC1d/8vOGWxi0J/VtTQLsJvhk/b6FX8vqcqekKFK67oTaWRye5I
 oPOmtEiHLMYnJ12OI9TFKS/hWWqzPGdseR+StQ6lKCsFoQAor/eWduGp4kWqb4MVcq3RCqYWDos
 zVAAJ0XpdjNZ3GoO0pIpfYtXZfd63cLPiHHAfIzMzwpOrOkXpbioiBbVfrCQLd3UyJ/Bh8CutdI
 2s6sw7i8Vyvlz2E0x1S0C1SQgCDkjehEX7Ha/h1nlxwe3QuY2UwE2pEWJ7sDGd2bK0BraqvMMug
 cilGeAhIXi3S6KW9Lhg==
X-Proofpoint-GUID: UuaN78pPAv6EQ8VsDzpGnFoDuFHVFmlf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020050

Seca is a Qualcomm automotive SoC. On its SecaAU variant, resources of
several peripherals (clocks, regulators, PHYs, resets) are managed by
firmware and exposed to Linux over SCMI. Those firmware-managed
controllers use qcom,secaau-* compatibles, while blocks managed by
Linux use qcom,seca-*.

Document the IPCC and the CPUCP mailbox on Seca.

The Seca SoC device tree using these compatibles will be posted
separately, once the bindings are in place.

Changes in v2:
- Send the IPCC and CPUCP patches together (Krzysztof)
- Use the qcom-ipcc and qcom,cpucp-mbox subject prefixes

v1: https://lore.kernel.org/r/1a2010d7c4f4ae5d4629d2709157d7d47c20b3ea.1795517600.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/5bfd311f596ea5945b7c2251199d2d0ccff41133.1795517617.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.

Yadu M G (2):
  dt-bindings: mailbox: qcom-ipcc: Document Seca IPCC
  dt-bindings: mailbox: qcom,cpucp-mbox: Document Seca CPUCP mailbox

 Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml | 3 +++
 Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml       | 1 +
 2 files changed, 4 insertions(+)


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

