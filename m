Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214634;
	b=z3qrpe18yEn/o172D4co8tWM9RazTHeFf/msGElwmQdv8gLvueGOpO9AcR56FgU24jG0
	 qqWd9Yn4jYKj7t8O3udOvdTK0cJyrudq/v5lMEXiRRpaxPUeLyff/kJPcGuGiTbio+0AM
	 ZipUMUsiuTT5ccZctj/P6ZHs2N8/Rb41KSBsNhCsJiY2+Yf6DODYfvOMgT4PyVQLrZQBe
	 cLeuVW/2+9WJp1Nz7a7oa9MAfOYVNS5PiARxWWMmim90Ut+5jxaZ1sgv/XzztXwsiZGSm
	 LO97JvXNtywh0eTNIf8Js/DBKfURxu8/jpTF6Rus49Z0F7zWMb6iTr9AfYfq4skSClw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214634;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uJfVmVUtqs1yTzmqGkS3Me0uW5h6bjAzKdfVauLebpg=;
	b=2BzqctPmT+7lkgs3nCI3vAYdgcEiu1LejDWwk2zm7A6VOpAr4Bgm7rxd6jYfUYfWH06A
	 xQr1+ND4RsH/2haAeDFXVezNfyUBBRXXQoy5z2TVoFAI3+nSwAMItRCJW01/f9ZDKckw8
	 LUk6upwRv5J9E38iNJrUKXNUkrRD6GxY3LUajDubcz5KO6CbdJGCuM+y4WvNDGurckKDj
	 SESX+DrfurvEWXEVPtOYGn3WOy6iQbCc2205UtegfIkPuMikDsB8ibOzNCi+UNSCiu7GX
	 lNBFX1F/7vPvYIyX87NkFLE06Z197ckjyQ2mPwH4AOTcvx7pz4iuv43yLHr931fH/OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UL18Xe4M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IvQpc/Bz";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD891606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 12:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD891606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UL18Xe4M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvQpc/Bz
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Bs4RF1545302
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 12:30:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=uJfVmVUtqs1yTzmqGkS3Me0uW5h6bjAzKdf
	VauLebpg=; b=UL18Xe4MfXayiHmMnEvPRplZ+dzVyO6QAhFT55ApKNlX2gJ/7rr
	4NJKkTlQXpMQoLmIFPUdHpvgK46mPWMZj+FeixV2Q3gVy1t1+tGEyPuc9oAujPaB
	ODXPJG5nDwlLYE9OlodH5js18fWmpk6Db2yl7RWv6XYav7ea+dDvMxLyzhzscxQY
	YRwvqL+d4A1iajH6aD2AKCA+fkhDU2WR2K47A2O43gatOH1qVqbHXt7RCIbvBXYU
	QH2/PILfbVR+PNDIpfGKIX+YRSJggRPmVYGqy+z2RSbZ2YtrD4Eks8cSZaG7LF/r
	C6+BVrlj7PTILr0L8XfpaaR3Pg8Qm0lCyWg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq04m8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 12:30:32 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cde02b50dd6so9070224a12.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 04:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796214632; x=1796819432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uJfVmVUtqs1yTzmqGkS3Me0uW5h6bjAzKdfVauLebpg=;
        b=IvQpc/BzFgwuteWp8VKEbz+yk7ZsSk+qp8d9muXWUrH431x67QbM3HKuFTvDeOUMox
         fEUycHnvJSWAhJBoa3PIwpTnbFs5g3Qwjia+FXsoVwJTh7twFrWmtMzl2/t9MFSdFYqP
         cTi2t6f8/NHac/4PG4CWnTT1UkcDDcC5Keh57dVc/2ve1qtJGFhX1x1X1qyPtw+djGni
         fLAgYXneyg/FtXDEhtQe/NIoI4nEsslINPmHWdA1++z4NVpBH0V5QVC+oM7O6ca9ZvTI
         UuvD1ncKBsJn9aPYkaS8JE8AfefghMuS7yRZUp+lSe86326FW7FKA62nNtBttO1m6Dcm
         zT7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214632; x=1796819432;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uJfVmVUtqs1yTzmqGkS3Me0uW5h6bjAzKdfVauLebpg=;
        b=2HhHh2pcdLefx5R8hhgrFD9rlzDTJXhdYn/x+NGu5x9IS1OWz374qEC+skQVEhMlt2
         6O7woTE9cN0pph49SMM+7yMqQums3Bnx93ag2OUnlL6cQmae0E/AxLw+xnD5vbL+wHGR
         2u8iSq3kC30naYv1kQxOFhtGHZMPlc5Fgth8Af2T2K85ucw5xT9+UXUA/1wgOhYsfKM6
         d3izakPU/7529x425lgYAHE2kBiv32qfs8JIQviyce8LdCAmEdJ6mwSLJFsdRdhXKvyS
         VTmY9S1getKUzyjlhZTLUmkAwpt49tYthw3a+PsJnP2nWQ2bBQEWjQ1iOPNr+Qcnx0sl
         rL1w==
X-Forwarded-Encrypted: i=1; AL+hErECicB83rIRg+IF/+pKxrN7A71jWtH8SKiyg0lD7KgpFHzbeNjYYR+LD49x5Lf4JIuQtDtw0aiv92YP@vger.kernel.org
X-Gm-Message-State: APuU4Z9J0yk+xmpITfzAllcmwLYaXnNOj2r4jMMSWcdXKxpv2SZRZcXv
	Df8BBEkBkFXWC7Sq6QnGQR99uK7cBTYF28HSDUTmo4r+e4frXoC7hwEcalIdQI7UHIIrSsQQ1XK
	ioNP+sCG4d/DptcSx1ABNDTI+81bl9JeB0l5SD39nPchKAecUOwpT6qvDfT5DjZgQ
X-Gm-Gg: AZFdTZdOG/MlU48hkMTHiytgCPVhJqGv1GdZ24gL5aD3YsKTWS6gTjU6Bzle+y32QFX
	axNlF0tQkFdnHPIgleE+UoG+q+xf0Aq/sj5nZ2Nz7qFecDP7VZJj4DXi9qWfqd3UVKGMgsZXrHK
	1Rai9tsL0vNI5WbGQ9BPNb+nt9SlmgOmrkuAJ4krpQVpgK0TLV670Skk68jFiinI9zsxKw4Zsq4
	WMto/s2U1cfARrJ5/Lmyq0SDtcnvnnlADtx15JEcqT7NDn7xAo+4WFyZMW3eOXZGcIpU/xJuMU9
	GFXZmsKMDTD66dgkicd4m284u+4pr+PV6DvYAELTmd/JSic/6SDb87M2v1ouwpSNK4rWUy47EmN
	+AGEhxlUwRGReSnyk3FmkaSfDnK41ilezWa4svmkD8AaQiATm17E+g/AxEvTQ8sIMptC2QVPMeN
	yQk1JLqMwzVZkbgBNFVwdaRwnPC7c4xHii5T50dXXrvbEH2t0fvLvhQg0=
X-Received: by 2002:a17:90b:5350:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b41c93b4admr26235012a91.27.1796214632201;
        Wed, 02 Dec 2026 04:30:32 -0800 (PST)
X-Received: by 2002:a17:90b:5350:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b41c93b4admr26234986a91.27.1796214631541;
        Wed, 02 Dec 2026 04:30:31 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecb486sm65451176a91.16.2026.12.02.04.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:30:31 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: crypto: qcom,prng: Document Seca TRNG
Date: Wed,  2 Dec 2026 18:00:26 +0530
Message-ID: <07d2545b5bb6bc292ea394e1683ab3c5b757fe94.1796214626.git.yadu.mg@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b100f68 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX9Z4eMZNQBtEz
 bJJPBV5vq7iqKLXGu6ZwM06wbtqmRx/7QfFdWovEXTpoo/iTZqZ/EaS6ipafk2yMdttjktowzcU
 mciEh205cnmgw37CBnqEecRyk/PP1KI=
X-Proofpoint-ORIG-GUID: MsefS8lx7dEVQKhU73nNCyL1BEkiwBXX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX3sC+/6SHAyqc
 xhyxpqY2NtpZu0pbIEI9oxAiukBUGawjt/xnl4Cb5kEDVjYMlvqmUDXdOih+LfqSeKvSsr4807m
 Gs3dvzE1cz6EY+HEIcdjjYeBUm4vp6mw09/FBZQisVXlGG+UiZmjA08tvovP4HiwtvxwBVTRLhy
 I/fqxuHdwSPJOWtPvEDWbpXPl0lTUFgaGtncHLBqXm617G/Fr33w+gM6CRI3MNYAxMQzmFeKzfU
 ayhe8IcNehH2jKZj+KQ+GNsxWCOBkLSDhNljuz4WhcKsqiNuStI4Vfx6APG7PlyUL2oQlmLyCUK
 0zK0TAjKEN1YRs8xMPPUge2oOh1DvXUBQPbX2chTWlVyYxn2bITvcweAfDbBdIzNg/lJewvy+9B
 UJaFvyP4qQCHYSXEM1e8d6q6KHL0qkLCwbMtZm6rO29zmz2GjlauMb5RSRiGsKaXmJFwKNahLlC
 eF1FMpUFwota/b/p9xg==
X-Proofpoint-GUID: MsefS8lx7dEVQKhU73nNCyL1BEkiwBXX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020049

Add qcom,seca-trng compatible string for the True Random Number
Generator on the Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- No changes, resent with the regrouped postings

v1: https://lore.kernel.org/r/b13bc8fa6aac6e9164ce9ad0ab202d0df491331f.1795517666.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 Documentation/devicetree/bindings/crypto/qcom,prng.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,prng.yaml b/Documentation/devicetree/bindings/crypto/qcom,prng.yaml
index de323969fe64..cec847c52f8e 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,prng.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,prng.yaml
@@ -31,6 +31,7 @@ properties:
               - qcom,sa8255p-trng
               - qcom,sa8775p-trng
               - qcom,sc7280-trng
+              - qcom,seca-trng
               - qcom,shikra-trng
               - qcom,sm8450-trng
               - qcom,sm8550-trng

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

