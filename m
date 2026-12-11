Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984748;
	b=Ki98KEDDdKHtAwytLjsxT90g9ECAVzTWpfUNVUbpEbH12SwXFivq5x0WQhsylSsr7Ejt
	 Gj3lUl5H8HmVWWVOOoayrww825E0miWa8u+Xoxp3omgpcF7g0CKXI3YTglaHw/mozCAkB
	 zpXBFkgBdXggySdTIKqGSytwfQgVv1z1IAaefdr4ts19FbtINN2nr31yNIVR+YzlgPqA4
	 BZCyfVesXVRJIh+5Tnk1bhIRewW3YBtXTNxLzfwBZ9iJRDShWhv61VQ7xGFbTof4ZgVsa
	 2ulfjxShu5/xX+70Q8Rkjs/fNR4w87rO73jOhOKMMi5QW20mYmC2an17tsTv8pZriYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hIBTL6fZHAzvmxwH6LoXQEXQxWRb3mCfkbGAXRcV/Qg=;
	b=Tmi6OMt85GXPIOYY34GtipSJaaTDMWBtCoko4FNtXAXUysk5P4QMEyfevoxOsWAB6CUr
	 JmNeK6l6qkrXjrcwg1XZZCCnypfKS3KXSV7RKMRryRQQmlwKlMdUzxqBB4ZhDnGkLnV1L
	 um77Djt1/Qq8xptqKVGlkh9r/hIZflYzpeIpfB0o+xqCRoCA4oYveMDQJ2vf9319kQB9L
	 GLKPmIbuPwc3VbPMBh56CRVFNj2PJpMLZjxqD0OtHJBouT0FOQYgeQCC/thZxL8f9Cp+C
	 N9+CzcUJwXhPh+9Tc1M1+Sd9iHfMZlKw/aK9pxGTEmbvM7lJ3xcXhlRA8gyi6AQCHvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZogqjho;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J3lMdMOm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8DE606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A8DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZogqjho;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J3lMdMOm
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p7M5130775
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:25:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=hIBTL6fZHAzvmxwH6LoXQE
	XQxWRb3mCfkbGAXRcV/Qg=; b=aZogqjhoZ0DwR2fYwSCNmVZiSaC69qml23sRrh
	pHxA3B+Tx59TwWZMsIf28HUFZVe2lZqX5AU9ftOPgrzti2CS3qpQM5yMID2epls3
	jRFojsD0Y44aAzfCAJiSbv6PBLuRbkar/SDi+q1o5Q5dpaN9miuOkkZ8eGog/jcM
	iWpxDMe+CZpFDXtAq1Yo5e32fRKgYo8doNWJPWdIAU5hak8HF80OBHWMIDc5qONW
	I8hgJIsMshlfWJGCc6TLFNzOm11L0vRI3JpY1yJh7uS6luj4tUyP8roMeZ3+Qj9Q
	30zYuk1vAp25zQ6jwMRgqMMD4XY6HAV7wPOPD5WsWUk7jHjA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8gv89-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:25:46 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923d08a0c21so885936d6.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984745; x=1797589545; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hIBTL6fZHAzvmxwH6LoXQEXQxWRb3mCfkbGAXRcV/Qg=;
        b=J3lMdMOm5rrqATt8jPluEGR3tbpNw3xbTOj6u5NBDnQl/Wu15AhfdX6kn+hdZJzsCk
         wVYzci347T+uAYIaola5MK8bOcFXtkhxMwDG/rn2XpuNSiquiQd1OKiY2w8+SC3sq145
         JiAvRqcc1ZmkGX0wmVSasJi0eYtyXyI82Yf5VFdRWHyDgkCMOILtpq2jFABfIG0O3LxV
         8q7sb4j7PioOvbn/FX2luVRI5P36G4Z5WUYNI2O5oUTMmHUxyb/T8mTfJlADz1JCtTD1
         H1AnnlmRbZFOJqtRIpdmIGZUoxt/53IVsM3KiYrtDUzXAbBa3y5e0FJLXp76HWb04TjS
         gX2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984745; x=1797589545;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hIBTL6fZHAzvmxwH6LoXQEXQxWRb3mCfkbGAXRcV/Qg=;
        b=rUgsRgBJ71aScwbMzzNd5uQ8M+GGgdlmMyiqHfJ+s3d8auVPWDE/YDhAEisXFbMHBt
         4i0MkGON2vaqwvABcm4EPTRjQ4gQZIyA8S+8aJy/qEJVR+H9VU8wucPw2qfQ4ppefQxe
         Kxeg56eeFGZBJYDVREDE9Gx+WQDitRm4bvZ41Nf68QH0u7Q6WbFdangVAx6vyevsLUmT
         kxEOSiMJP3y/fEl6tYIOde8njDADk+xQcojoOP+H9Bu8iPR2BvafaLInnRGKleehTh+f
         W+xml1f5tVu7v92w/hozp30V3VEHUyu+nFqVq3ZTkb4uEBSgXTqm546kkchCbMKVea9e
         a2MQ==
X-Forwarded-Encrypted: i=1; AL+hErEPLZIDIpM7U+nbdDb24Sf/8o21e8vq1QPYt99Kt8damr3mxdFKzKUXPXVIB3swrQAzrZK28ABViF8z@vger.kernel.org
X-Gm-Message-State: AB4q+uG4shmatOiuiFMCCd0bLrbmbee0z0dSxsfNZV5lTUzCqbMlpS2g
	vKSn2JK5Hzz9QW87IZMRwazzFs7GlenxYoz4YuuF75SEWmzlin0L8IuITg3ZRyE6RkxFCvCroZd
	cgVvbStJyZcrs8gb5ktGdR/olhA1WFEi6t8T4Obzra0gqlgyOwmvvdy47D6j6XSMd1HSyllEr
X-Gm-Gg: AZFdTZdXZmE+TZnesaU/OB8kAMEFJ/hBXYW4NgGjCcGnuVz6Tllkernuxbloucv2ujy
	mdJLyRJMaxvsKNmgGqec+ZRw2lwJKStRJcGnfmPgS3sBSVbOtdqqft6zVttPRjeVtZabH4X/NxR
	iSZl0vAxOwRkEfwKWP6+2op355I1nWF9/xBdAar1vD66pQ+1M90qjMB4/JL+8b+AUQfZB5TxnHN
	mCH8I9RBb7vaU9J//0bjVrEC+i6wK9EbS3Luru1HMOJkFJyCBnhmLyuk/Uk6A431jr2szRs5zbG
	ogieywfq14Xti2mbpSyNF1tXdy7IRgrDY+X9U51OzBxjl2vayZLwhob52fk5bWb3LKgEu/6UbaD
	FWHBsgfblkbXpuY24BnBbM7g0Z0tOsVUELTEWt1RKeVddW0cXuATDdViJtPKyKNoLZdMCv41eQJ
	csdCtiulQ=
X-Received: by 2002:ad4:5de6:0:b0:921:d284:4340 with SMTP id 6a1803df08f44-923e52c60a8mr38283586d6.3.1796984745582;
        Fri, 11 Dec 2026 02:25:45 -0800 (PST)
X-Received: by 2002:ad4:5de6:0:b0:921:d284:4340 with SMTP id 6a1803df08f44-923e52c60a8mr38283146d6.3.1796984745095;
        Fri, 11 Dec 2026 02:25:45 -0800 (PST)
Received: from KDYBCIO.eu.qualcomm.com ([2a02:2a40:15fe:b200:21bf:2c0c:798d:29ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a242sm4641578f8f.25.2026.12.11.02.25.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:25:44 -0800 (PST)
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH 0/2] RPMH regulator support for PM6450
Date: Fri, 11 Dec 2026 11:25:39 +0100
Message-Id: <20261211-topic-pm6450-v1-0-ae42ffce37d0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKPPG2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3ZL8gsxk3YJcMxNTA13z5GTzVHPT5KQUwzQloJaCotS0zAqwcdG
 xtbUAwAKViF4AAAA=
X-Change-ID: 20261211-topic-pm6450-7cc7e75cbd1f
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: SignKirigami <prcups@krgm.moe>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796984743; l=614;
 i=konrad.dybcio@oss.qualcomm.com; s=20260604; h=from:subject:message-id;
 bh=Z32nCjS7TcDbqDqqhhumWZ9d35rNCrTd6IAgGgtvHKs=;
 b=Q5a0AiIrOaiT//JTaiTs5VqDsWR6kqfmwwxCH4tZEIIeFt4FsWyNNnnhyjIe/Wo0WxqDWz4b8
 DjGF/dNsIKuCRM2rwOs5RTQ57ZndtosdTq9ZExqI9CMgkDHmBze8Fxu
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=SGRRMmlLTuP/lGKdQ0f4KPvxn8VVsXtXaTpdGc8i82c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX1pqneiuICkgD
 8w0UPk3+kjP70Tgxo6MWy5KAFDyhuK3suQmO7gKI/BrL9QXqWk2ve80tOsc997HpLAa2SU97ExQ
 VpfiSn0TyGPyU5SbfHu/5rNuV9+u8q3MAXZrsoTiNMN0KFs5WgZCaBicBH4tfWGnkXuf7RSdbBF
 SY/2Ju67LpDz8JaWX3efUBSUvJUfGZs9VNgEDBH0lpHBlcsryi1w6MJ0p8H/pSqwEltDWhp1Bgq
 bJ6GYeDPCLRgFgDl8CWFk+QfJf3U11UmGSskAqxMIbM/+wEyRx24ffMkxTqTNYgCc/hQiIAMEQu
 nCvpNsiOT+fW8GNu9lmnFvVdOdmvw7DJs+PIrLnj513UK/uXz7peHNl42Abp7i/PXM1P7CSF7mM
 SlzUscGFOUdINICpv/G6bgguAQNlc4tEISZO3FdFrVTi56jr2FWhs/DW6HJ9ML5lJoPEhNjg+sH
 /oWeoizH4LRXzgMS47w==
X-Proofpoint-ORIG-GUID: lKjJKU_JYyiVRa01XbuJ8ImWpHoZmLAD
X-Proofpoint-GUID: lKjJKU_JYyiVRa01XbuJ8ImWpHoZmLAD
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bcfaa cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=8XeYG28C-4iSAZ2U9e4A:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX+bg9TXtGygzy
 wP/wcFXKXhsHCDNlkEwBHipPEhl1MMlc4uRF5NzTELKviQ0clIy1plaD1LjKkjsBxb7mFl9EQ+4
 5aZLaQwLH2irCmG7+ruE9M092e6t+5s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110041

Compile-tested only, validated against the datasheets.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Konrad Dybcio (2):
      regulator: dt-bindings: qcom,rpmh: Add PM6450
      regulator: qcom-rpmh: Add PM6450 support

 .../bindings/regulator/qcom,rpmh-regulator.yaml    | 25 ++++++++++++
 drivers/regulator/qcom-rpmh-regulator.c            | 45 ++++++++++++++++++++++
 2 files changed, 70 insertions(+)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-topic-pm6450-7cc7e75cbd1f

Best regards,
-- 
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

