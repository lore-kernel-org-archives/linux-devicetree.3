Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871739;
	b=D3Sx8J11QNi25uEqceandOB49hrrt5DDafO/+ELliHWAUEMToh3ppjiQUaXovUO6It+m
	 t2pnRiu0gqNl2nfgr1tKKX1TYk/serrE2SMBfLrRTeJtOw5R5eYitXs2im9hJUjc0laGe
	 NpQar5291f/pWV1sFUk5LFLU5cthx3hBIOXYh/Nyv+UDyg5fT6yY1Rh6Hhjx2a4+Ov2fg
	 kmBs/quIcRd1sfgQFgEyCPNBdRwb+DM7Sucv4SwUmhV8iQKHgp0UoLPTbr2kg83UkADvH
	 TTZyq6O3/T3RwnDwZzetS1L8Jw5dxTh0N23yu5LsgArtn7Bd6ERjhHpdShPdFt1vuhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O+y97euxm5MHK6wNa9vulnIGyMty18ASJYa7k3RNnME=;
	b=q13iDvUONmay/Wcp4eGrVJzUCvqr67E/q7FPX6bI8SfVdV4hYf2ulp8EJXW3inU3CMBa
	 flI6DyXoRZzp+w6sG7RLfkyZqWDuuXnWnlEDnW48IoUJ0LZi8zjR4BRE5KwsR35MTU/3N
	 b45ze8GxA9xtcCujyzKQAUHeWvCugMnGjMmwdn2jxidZ/WVEo3lWPhUuZI0SUZzaswqto
	 mSWlX6z3E0rHOGrbGEJnEsWVBPJFpOQHIjRDjsmnhO5o/aagFEy+/MRTaSCjCFn60ra1k
	 Wu+dBTW8BptFtCxXqImeGAL+gOMcIQdx8e5TvGpM/jH5PX1p+WY6qsdISq1WHHT53XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cwVVZoSR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPjy7eEA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074E4606A330
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 074E4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cwVVZoSR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPjy7eEA
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQVYo2416984
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:48:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O+y97euxm5MHK6wNa9vulnIGyMty18ASJYa7k3RNnME=; b=cwVVZoSRhR0y05s2
	mFecTBpMdqckZDV9FHPCwD2UXngTpUSsko5f1Rw1N9a4c3OP7/FGievqhA4eTO5J
	bM6e8lWOEOimZ2fgWWc/hhcoFh/n1/wtMlX+MIGzYl2xibxDzIZxmghISg/4/Mo7
	ShdK9a7LciiELoN7HPfVpcQiZ1ZbaDcb/wCq5SJnqTr/6AGXxjWL3eUytbV5BcdM
	DKNAkvYI16Tx1sfd3CjK+uKVXAO/4dx1FVF22ck4JscCHzsSWvd7g16Z4qr3A0QV
	vKInBFkosPfjMFhAIib+AeZJMHeTVKARvUQMcJ1+hcHnAUYdRvUSYUZTateetjvd
	9D5K+g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xhjyx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:48:57 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f596583959so17755465ad.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797871737; x=1798476537; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+y97euxm5MHK6wNa9vulnIGyMty18ASJYa7k3RNnME=;
        b=TPjy7eEAV3tezJ78JAyuqCq40j9Sh4LRB1WQvsGvhRCaw8wKP33Ftcb5sRNh0HZTz2
         I0ON6aR8qh4acVHf5nT6ZSI+lWq37fuAiJKojMngbNToHL2F72WCvZAC3UjudTQMBFHB
         TF7xLwXCQ1K3TI7mNQfjTeOuwc6xu1q2UguNyq+MqgfcdEZLqPWhTNTkNJK2ib1dUO7I
         Fu/xvwTh+0ox1yjH845uBAln8fgwsk4tGrD7Wj2k7et9PXHRsMiHM1gY+Vhy4GmeAjhQ
         bV8KdNbhCXxGnPXdeye89chfeUPw0VHRWb2GqscqscVzUbvJ1aHD3cc4qSWzAXTr3HEd
         t2wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871737; x=1798476537;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+y97euxm5MHK6wNa9vulnIGyMty18ASJYa7k3RNnME=;
        b=vmf1GwwSbcKt0aipJtf3ANNSEp4MVdReXywp8+Lxwp+umS9KU5Bdnzl5/PljwTfbBx
         wgluscJQ5unnH8UYKez+6nMF3X46qkUxS1g+/ZVjP4EE4jYNvrujDqf8TE40uwp9J0go
         b7cfCttppRVpgXi6xbe4OJ5KDyw+V/KGvRAs1AtO7gMN+ok5CBCuNu4o+AzQKduCObIs
         ZyiOkH1TO2Ei7RmySKLtvyLkepjqi5DxIHIwdj3teV9LPsubvZvRLsjYD0Xh2L67Vgc+
         bafLsrI4c194NJbe77tasCFrdA73DaRLTrxZn0+hdTeMmx0KvFSqWZ80Fs9iORdaec47
         6IIA==
X-Forwarded-Encrypted: i=1; AL+hErEnZttL0bXnqI79ECvzSc4I90QlNKsTSDhCoZI5hSqsIBpJ1T63aAmx31Msmh3t8n4BA4SsmR1Z/efA@vger.kernel.org
X-Gm-Message-State: AB4q+uE/dHP4zESy9dNEklIqYTrlHK/EPkfCKEmPhWto/3N5/t1K29gW
	sYMMYERNTpT/hV/4bILOGs/W0+M2fHGfb5I/DdclxZZnk8pX5IMiCkQ+GmOqJ3dM2/rWOurCwJr
	cRx4J6s80pwoyTiESXTJsiagGSmBXbEBz8zrolVX6Zj7KjSQjbkeVfhWdakorY4bB
X-Gm-Gg: AZFdTZekOtHH62OcHIObp8nKWGswRlvzaf3EU5w6B15LiTFRJalj3ZW5yXxUl/xk5ao
	3Zf+QZJyIyxQA8qdyIZRamJa4eXsigIIamwXaDX8qpqNRK9i/nqRiizGUZEnTLLoXDEwsfEBMMq
	6HuurGZVSj/cVf68UCBJ2078Iv6+HmzMhFY3zQLwkKSDbjGAbcgQ0HhKGRaY0lU+GIvM//knOGU
	j/iD1IQZDKgdWtfanBeXM/1Tjvzkn5d67bJ9aa1LguzwuLToxig2HFphOBtYbvmBVlTVufuM1tP
	w8CHuZddP+E+JE+J7yfdbkd4hjTHhwJTfS2UOIHhLK9HwDRBABW1MwtmfNl3CWT4Bj0L6lU90kz
	p/fsh8jxogLMcXPr9Gkq274mZIKG+eioo8jGanZkNAo1UOzrGKqM+mvhcAHnX6J+gSHPwDw+TaQ
	Wo4SWWaTd2x6G5D6Vuew==
X-Received: by 2002:a17:903:1a24:b0:2e2:dfb8:818a with SMTP id d9443c01a7336-2f590f09aa6mr58128995ad.62.1797871736841;
        Mon, 21 Dec 2026 08:48:56 -0800 (PST)
X-Received: by 2002:a17:903:1a24:b0:2e2:dfb8:818a with SMTP id d9443c01a7336-2f590f09aa6mr58128765ad.62.1797871736364;
        Mon, 21 Dec 2026 08:48:56 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm48988945ad.37.2026.12.21.08.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:48:56 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 22:18:41 +0530
Subject: [PATCH v6 1/3] dt-bindings: PCI: qcom,pcie-sa8255p: Add optional
 global interrupt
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
Message-Id: <20261221-nord-pcie-fw-dt-v6-1-373b2dc73f48@oss.qualcomm.com>
References: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
In-Reply-To: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871724; l=1187;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=Wkw0GjcT9C5EaD4kzwgGfBqTlQ0ilA9dEqxWq2tcohg=;
 b=xQkLa8k77e4M2Ym0ZM0vULRVHrzV6m7NmT8iS1jwIZ2s2exvgYHfTcblROHHlLoOW1vGOMuiQ
 m4ltfAznvcnBimNOkxUOSLbzHtpaHQ/x9NPAVMQgtMxLJKp0Yxk1Upl
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b295879 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=vJPkbW-hM0J7YKTAkuwA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: JRBTaM7K-GqukHnBXzs22rSmpiiNZ4Xd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX9roIuT9TQn4I
 dK0SAWd+EDfZV7GSpHTpZUE9YsdZc6MzT2TRTaJ+cDiaJ4OGVTShBHPm5QAB/ihJEKOecpn2rSY
 vXPHsBHQQp/mDWKewhOn6PZR8LVxKGQ/f7HIAKmG5u2w+x2eN3jUK/VKiRRMgYOVWD8K5wXM1KY
 11Q2v3xpgtVgi18w2Mk0jP8V2G+sHChNOesfOld3jUfrMif2qIpDfKCOXZsVDGgkytx8JrXs8cd
 39TZjzaUPMy6g7Zp14o+hGcVc1VxpKEwGlnVWxGZGdtLesEtPbBFIWRlkf4GREhf61/Px51x5bf
 bNw/LOTEmbkLe2Re0r1WCWtR2aFLb8WIhiuSEgFX3eV1xB2F8ClFlO5s7yhyHIe82BxdFnkBmAG
 D2WPrLmYAWbYtNXtWcA8xkhlST6HjPSK8/AnR3d5Nb+QV+zBFY9DyZTDelMgbUQ7/0oWvBF5eRz
 t40SR3xsNf8TDfwVuiA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX/zczNmV6Qcjx
 79lKWLQu3xI1lI4GfS4KAhn/JGWM2vDsh1ViN7wuOkKjNgUQzhrMByewm3wNwrNkHXURecbnLF4
 HiQV6X2jf4wd1lTScxA4Gnx5w6NLams=
X-Proofpoint-GUID: JRBTaM7K-GqukHnBXzs22rSmpiiNZ4Xd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210040

In addition to the eight MSI interrupts, the SA8255P PCIe controller
provides a Qualcomm-specific global interrupt for reporting controller
events, including link state changes and internal errors.

Allow an optional ninth interrupt named "global" while keeping
existing device trees valid.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index 1f2d098b8638..fb99741a1e88 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
@@ -36,9 +36,10 @@ properties:
 
   interrupts:
     minItems: 8
-    maxItems: 8
+    maxItems: 9
 
   interrupt-names:
+    minItems: 8
     items:
       - const: msi0
       - const: msi1
@@ -48,6 +49,7 @@ properties:
       - const: msi5
       - const: msi6
       - const: msi7
+      - const: global
 
   power-domains:
     maxItems: 1

-- 
2.43.0

