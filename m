Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649612;
	b=gXPCZqomftPAfADNfir0Z8QQvdTjw7HQvu6cjJIWL2E2aDHooGT1mOuJL3y8H+I14CMW
	 owZC5651pdzqanSAQ7jhv1i9f2AN8i1cZtktLKuMRh/uXdLfOy19G7bq+4fKwGNUAmKha
	 XEPop3bInnTZoaXvY+UJX+rHvw9IQXstBpMbYORyhuhU8nw5G9GqFNDSDPJoE+AqwXS5H
	 nUaMsSgTPQDEebf5CKA75h84GHMg7vFxUky2BRSwvGJImb0ooU/naOBfpN5gPICO8Yh5z
	 YHSMX0VRX0c6JDhVYYGp7meirBD+eunnxWw8kJAdIR6LRneGU6HxDQb9AOPTxOFw5Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649612;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wixJSAWsXpL3oGxi58/JaHDZkddykJmwGF8xAROVGM8=;
	b=IaH2LfTn0O/pIOrsqvVAUmDWmFKPZKSjDOPaS9/3wwmr/jOrgFWUli9Agi0a4NcQb6MM
	 FEqM7wuF2Vq/JckC1f2qlyOWSYQeyX3sOkunT2l9sT8dpPME837OGzojycs17oWjAwGkd
	 Gkr1pB+BuGIvy02yv0/uezQb4A0990CCWpnwhqmxyJzdTt/Avo6NrbzcDDipC1W4JzJBo
	 8zUHLt00hnt3iy5dA2LomSm6gIa2l2En0on9bTNrrHq2YEhbC8y8O/qfA5QLD+EZAZCC5
	 hfF321Ez0yRPNDB0uNi4gTsUgfy1U1lClbPjuF0uTuZ30DRf2BccUsy2C4Qj+Fu0mGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dXh/DhYK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=faGkm2fA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83288606A688
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83288606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dXh/DhYK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=faGkm2fA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqEjV3416762
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=wixJSAWsXpL
	3oGxi58/JaHDZkddykJmwGF8xAROVGM8=; b=dXh/DhYKH0fUER7Pjv96kMF6KEG
	e4ZUJdBMuSlQr+gpbm+J32uDUMk0AlxY61hFhsx3L8JcRYziV8FT71328qwZZOgx
	KEuTSHvVwOSAl1Q5ulP5rO0Y0u+ybi0BCaWZnaM4s5mVfcGJG+S9O6A/6asohT6N
	8yN7h52VVTW1mOLuBvlLavJTwQ0VQLb2rhazHN8WALmqIDRtvM7Iua0mKPjLA/r7
	VXcma9Y7LWMxsbj1qPCsmBzDyWKD/oFrB14h8EsNUHuYFUB3XXc2kP1OSubFMSw2
	1OcJo4JZaXntL7pjwxt/ZkScDF+2tsFMg4iXcngcWAlGxusDHCk76syr+7A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5hf85-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:30 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f747a69ac6so55488275ad.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649609; x=1799254409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wixJSAWsXpL3oGxi58/JaHDZkddykJmwGF8xAROVGM8=;
        b=faGkm2fA0T/e83khI0KMzYWnCkG1ghgISfyW97ZvuiazE1npd0QkFq2G45mvftP1/k
         YD9gQaAy+xnF9+7X2nwl8CsLIRqe5pGAUs0wIbiF8eZDMhNW3FqwBbAcNX4tyABOFg55
         mpHnmaRDtFqRy3eWhSmROLZ3m8cdsOOIPtrVaQ3IwDUP6njpDMNC7Ck8D1GWLPGOBAOs
         z2K1hH+2dCPezNulvHsZu55H3k/oE+wFnWu3ShZ8rMoLMA6NVvGnsRM+4McsBVMjXVvS
         y+lEJVtgputzp/qypVRZlOVKUtrdmQzG0+8tA47Kf2XmF15LDNQnClVk3S2k4Lj1tSRR
         U62Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649609; x=1799254409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wixJSAWsXpL3oGxi58/JaHDZkddykJmwGF8xAROVGM8=;
        b=2guxoAbGxcOwodBZnbqGKBFVE3LMSQB7AvJ5N1B3Cj00rFQLxXElNBSCBhfrTeVWOg
         pEtMcORqhd1nswjVoubf53riAGRkYHyxAgPLGFqrJ5docOQdrKX833YmyVtkXHVc9Im0
         VTbya3kzwD6jKWzEenPoiaAhUh6d7ZefgfQwm5u/PGjt9QHQcVYSQzpFFAjNNvxt9Kyd
         4peqtTYU1ll2F4Z7aY56Zi6bd8Z8PCnpnvM0Z1lpRK7jn0xTw9XtpHMeAM/wSNNAKNA6
         l0jWfMDntG5j2yNWTUScHUAc8itLeS80HaKyNxwPc6hfUO+vyykU+i8n/0PlRfL6UtUv
         WLjA==
X-Gm-Message-State: AB4q+uFFAJvVp5ciAeg1kj27O5Qq3ppzJyB7ytIMZxZOCF5AdSMbTCQs
	D6WDMUEFWr4221UBaChcXzWp4EsvhMKBkli3LZvbUBjdDYjfvUOY/ywukuQ5sFfQKyKnA2JJeAm
	5xqXo0E7xWSGw5Et4eB5yrxDk6f6l4JEZ6iUxuhAYzOS9ZfbBOQuu/PUOA+QzfasiNDh/rbx4Vi
	c=
X-Gm-Gg: AZFdTZc/t7dCd8JIKU6Rejld1vIdBLV9cfhrIu90c0atAj6P5nliHV3YAJ2geRBopPZ
	kan9xwciPRS+KMbyIKTjuyNkFdxZFsOElYbtY/c5eMY7T/rluvasi9an85qyUV0ED2jcMVqzHBQ
	UHR+YbBIjZT6XEXe07aw+s+nV705eWVIwABfnBLqBqXVzQJimpCeyvCGF4h31/051G8DngJskdw
	vs7PopcU6hH+AjvB4sKM4ES48PihtPbagZUCqjimK42rkkMqbS1axgf3gpqXCGhDamMyvXkKJp1
	892u/GZINAlWIcG/Fs6cWw0F0SOqYiEPmzmZuyDZfAUoOkxu8WjMxXUiw3PH+jj98OYXOeUDc4p
	a71xRtREQ/qnkpfQ4qmGnVuUGWBXqQDTGe4mVE2amnbcb+6pyLScHEY5fUNQ6RBVUOeru7PSlpZ
	fzNRu/nk7v3O9LP5Mm29++uiB8srky/GoGmXRFfpsWNg6DfP6KaJdKXsmoWUI831tTsvjQkVJy2
	nA=
X-Received: by 2002:a17:902:e54d:b0:2f7:5d3d:43c6 with SMTP id d9443c01a7336-2f77210a41emr239448305ad.4.1798649609382;
        Wed, 30 Dec 2026 08:53:29 -0800 (PST)
X-Received: by 2002:a17:902:e54d:b0:2f7:5d3d:43c6 with SMTP id d9443c01a7336-2f77210a41emr239447985ad.4.1798649608866;
        Wed, 30 Dec 2026 08:53:28 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:28 -0800 (PST)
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
Subject: [PATCH 8/8] arm64: dts: qcom: monaco: Add APSS shared interrupt unit
Date: Wed, 30 Dec 2026 22:22:39 +0530
Message-Id: <20261230165239.3626774-9-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-GUID: oVs0l-9nitfbAE7PUvJlzyHM7znrX7OZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXzD+/9zHDPNBN
 2QjgRfVioTLnDFnJ1mnMYBljOlbYv5vzkWBh6VZgqbNZaNwTm7N0Lz8STRXwDzfo+r5C8Kq9+Vy
 dR+lXW4F/RROK/cqYsAD8LNwFRZTU2Y=
X-Proofpoint-ORIG-GUID: oVs0l-9nitfbAE7PUvJlzyHM7znrX7OZ
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b35370a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=QiB73tGq6AciPErsXrEA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXyRzNKv63h1LP
 ERagiNgooV5HdM2D0MSQJHOCYzYdO7WoCeCKcZiIHDsC+9x5XW47r113aMjt7tbkPHWp60EzksT
 gTXtX133e/CQCDIGbikjcLLu97CWF+G45O3Jz2pKmYiSzI5arygqpeMhJwUedXUy8vtrBgeGDzj
 1cLTJwxY9tyUbos2mvR0v3IylpsSL68ECx7LSU0brun7xd4T0BzLUWtZ42ZTm7b5Aw/fSjKBKN+
 1MCxIgN1LrlfjsX3vdlTY7X0anJ4fQMYL2F3puxcgt3/XOOfgj3LN3jf18nXVW/qPYr1wgfokVE
 NP2UemAQJauBH4UurTadYITMbB4Yh0qFN4hFCEcVGIc1DNMlfG+1nkIiyf+jBN0hEmTTRuysGsF
 Nv9Do1cQGaoROvyCEfd8sb4eUHNR3LoPWygN/otQFSvyF6QWVx7jU+4sK+fhOrEsWon1niykrJ+
 kToQiHCZ/W+qB7KMaow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The monaco SoC includes an APSS Shared Memory Interrupt
Notification Unit providing doorbell notification registers
for communication with other subsystems.

Add the corresponding Device Tree node to describe the
hardware block and its register resources.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a5423d1be517..7463ac7f29b8 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -7507,6 +7507,11 @@ intc: interrupt-controller@17a00000 {
 			#address-cells = <0>;
 		};
 
+		apsshm_shared_intu: syscon@17c00000 {
+			compatible = "qcom,qcs8300-apsshm-shared-intu", "syscon";
+			reg = <0x0 0x17c00000 0x0 0x38>;
+		};
+
 		watchdog@17c10000 {
 			compatible = "qcom,apss-wdt-qcs8300", "qcom,kpss-wdt";
 			reg = <0x0 0x17c10000 0x0 0x1000>;
-- 
2.34.1

