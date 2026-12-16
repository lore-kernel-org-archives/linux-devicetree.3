Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407275;
	b=Ryuw48gGZUWAHK75j7IgGlckE/2zNh3p0KiDuuMEuGLMPsv7DgCjRws1+QvRrDBED0My
	 Jrpyo/J7Ur+24eQ3yIyXM7sYmmaTr3VfQ9CaVQhjNK2qz1aZInyKYaFoID8gMq8Lja9Dc
	 rENjzAdejNjISaVKVf+rHw62wcmIbn62uCP/HgRQ+q7mqFW9VhJBnaHfsyJOgNODgeiIQ
	 /HdNjcIcmeJybR59BTDe/LFfs1QJgrk5XXoRYFq8exv23AOPwN6N4TvKTumhKYJH3R8Dy
	 DZ9zdFC+WtNeAInYTohrqeJI1Tw/1avyyDGIbedN2iUkwFD86vBrWuEVU2lbmzxCzhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dwov+BXiQs9TiCa5fseUjDJ5rrhc1QDnnI+jkvHoJlw=;
	b=vy/suMJOgLItwtuDEROlqwAwblaZtEkfOBSSf2UqkA2ZCYMv4hKkpfueGeeLISVjgweH
	 oiSR+1qnFDeDvqRN2N6EKmxfSDWqyKIZFQIrjqjuCxXS7Gu23ZDZ/pUA3kFFzeSa0g2P3
	 +gAeCE+Ianktypzjd8MnPRg5hElRiULE0qz8yrWIUvHyQnEEYPpnfqmeosHfsmi3x2tRM
	 wVvD23/UnQf7KdxkZkpJEJAKW3kDhyuhzsdURhG1Bxmyf9+pMaakfZUq5yUt6e1J+5B6H
	 Bxx0UOdQOi8Ws1yA5t609Cyt/3hf/PyeT3cdcq4Uueuh308u1Q+uAksUF9ss6R48m+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4QP0848;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gqj6UWG/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6BF606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B6BF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4QP0848;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqj6UWG/
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bDp12147776
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:47:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=dwov+BXiQs9TiCa5fseUjDJ5rrhc1QDnnI+
	jkvHoJlw=; b=G4QP0848sdLgBt5//3BDEqE6fHviP6tvbWpONh7MQsRpHD9e45s
	S4uW8QDMKBn7QFLF7qVi80TvFUuOeTnbW5H62bvSMQ9qqmTI6BsuXRzgJYeZ6WbH
	u6vEcmz4N38YQtfzRoXdICeZOWp5WBJby+gS0JTE8lNVehFPK9Vz3s2NAA/T5yrp
	6CKCwZ61316/cdvoXzLNavhL13O9oZuoFapdvONaf18SqTsCBNePaoxXpeMPStPw
	8H+Xmloe1IwpnxNh4CEG0lIE8L1GB6JCbsSnm2iR3Yr/cVnqBXskW3MNEFCO1YyL
	fKnCaLvLm7cA1SNQbMSHfwAcvsm++Z4NVQA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7sm3y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:47:53 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f021f3a9ebso3025625ad.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407272; x=1798012072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dwov+BXiQs9TiCa5fseUjDJ5rrhc1QDnnI+jkvHoJlw=;
        b=gqj6UWG/AgwcYg3YpRNkkpr+IDECKhXzg7xQEPu5WJryvZ/FDaQDeERyWuE4ux+aD2
         Jlo+O4/8KsLifTl410NyGX8cVRAYY7MOZkCmzcOq1PFKTac40MdIChwmkwBfJqT4KIHT
         NA0IHwongypvt8++krEzFsx1Es60aPQpirgIbvCRtGWFPM+dHXLZYWGFuXYhFT1jUoPc
         KHXlz/QJS7q01qAf6k/803lodspiWD8QjmzeClJHNZcL9EQPqiayVkUm5nMKiSaELcMi
         siAmjCeV1Zdnhe6aKvGsTGkvOiKyjz17GQ+pP/uEKUjIMJ2W868D3q8sMjyB6lnW4zRy
         tgxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407272; x=1798012072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwov+BXiQs9TiCa5fseUjDJ5rrhc1QDnnI+jkvHoJlw=;
        b=d1Vw9VfxgitgX8+KNlMs/4IOwNTNlcx9IbwmOucYzUtyOJ+9/Ebhgwpx7ni6uWsARM
         1jtDttu3n5Lwz4Xne8piulzt719/CPXOpYlZPxQPEaG7LgopY8qbh6w2HMtIKn7lhEXV
         cUnt+OT1E1Gs2pmmQtGEM2vW7r/frZlWoOyYm+XXHXbMcV7zTZlx6p9WVM/szngThqPQ
         DxjpMcrgXy42jNZ8f36zmXrslQKygQf4Fly22fbu/MFWAxdbGduHxDdLlEUSk2EEubW/
         PhJ8LHyUnTXW5gLZ7yzF1tX6FB3UnGGXI8QNY1c9DrYpUPY863cuGmJcd2KI1U/qiM7t
         vzsA==
X-Forwarded-Encrypted: i=1; AL+hErGpB9qupVyDHoeWa1srgmnWuzNleflO1k7A7rPnXgZHFPqdRgCSnZMWhMIx6bn6Vlkq9Gmu3QYPJt0+@vger.kernel.org
X-Gm-Message-State: AB4q+uEWj7N9JS4ikk4FSPZ/inRvm0wv+TNl+gp0eghjRvvf2fqIML1/
	QXS3lkcRCMW72UKKUv8o9uYPlzGd76iamRXuNGX13HhE/JD8GfyVzg/HtoCAp35XBGGma6DbMfq
	g7JcHMQ3y28aI+OPJ1AOl1bV4ZbZ8Teeze452Rj8Lt/BIVBRk9PglEQZjfXkcxwJO
X-Gm-Gg: AZFdTZccvLMC3EPoFP0Qj1Z+K1tDgcRtBY/oIb3mLWCldBSVM8Y2AtBV7UUj1auqg24
	phRZYhaiGifbB+8XtFeK5usNOvMiYeBvwPLu3SKTbxxBEFKSPJCKfEE/nDlhm/5aKcSEhDaN/uf
	UXHgA//RTNL3CBQwdpFQF3jmWdrCRCzlCKZPhdzu568wvS+Rda+KhvwUJg1Jl2Yf3kOG/iGZVSN
	dK994LTbZ9DfFqhm8cw1qZF62BpBW9k4GGcVrRjNMC78dIWjO+jP4CrfU3lpZi3ok9NdMd2F+pU
	FvTl2EpFGQCwxlPQYG3X2mkGR+OBnl7TCfdtq/NKIaGIehXB4CsdFyVeGV2iGoX8zEciDpGRIjY
	r5PL91ubbYwyY63HI3X977Wlo3gMro7BXK54aevmBaBJaZWxXI8kKy9zubfmJuGTQe2ZCe9QhTe
	KgASnYQKgt4IUNIHRiq14SmGa39rdbsEuLfCV+3kZubpjAGKd6RjV7kx+rzvcQkRQkmoon1Hr0x
	iL0Vg==
X-Received: by 2002:a17:903:1b2b:b0:2ef:ef37:bc50 with SMTP id d9443c01a7336-2f51f2e9d4amr28475185ad.2.1797407272122;
        Tue, 15 Dec 2026 23:47:52 -0800 (PST)
X-Received: by 2002:a17:903:1b2b:b0:2ef:ef37:bc50 with SMTP id d9443c01a7336-2f51f2e9d4amr28474855ad.2.1797407271566;
        Tue, 15 Dec 2026 23:47:51 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm38976095ad.26.2026.12.15.23.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:47:51 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH 0/2] dt-bindings: qcom: Update SCM and QUP wrapper for Monaco SA7255P
Date: Wed, 16 Dec 2026 13:17:41 +0530
Message-Id: <cover.1797397676.git.ninad.naik@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX/FgRl9k6fgdO
 Umay2s3G1ZhP0tfoTLk3Ae4/hvzU1MlvnhIe2nXhdtdzIt+AGhPIX1oqmd8wSZvchTXnt/yjIV8
 pQa9517pzE+JI8LvgJLZ7TVzXQxwDezcXqNxSrB7CTmZvUdYt5Ps/1G55NdJNwNkunaFhtmiZCc
 iXX3nfePiDiJZrXYUDd4zeCPA4BseLY1dDRT1Tq81rNnjBMuw/07T2+ua5lekFP9qwQ4AoW0y5L
 xVV64fP6nXXvyrCAiaaAv5RXmGV1fxITjcg1Dq4afbarxdsdtoRvqjt9hM2BHmEPuYOuTW2dWN/
 2dY+YOozirer3/gKLVTebwglxY682Xi+V6w142Ars2c8aM3Gd2dfRh/ssxkKQkXC4SJsmKhVjKK
 97vWwvIoxxr2I5mlpMInnFn7L052yyUUOd9HasEJfLkUudAu4Y+KvSlZxzWepXJlVpBN3kOgDMr
 TjdwueI398Syh+W2IyA==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b224229 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=4SZzpyAzBhDKghsSNT8A:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX4aLUsG9uqBAo
 dh22RXEInJFxwq4W8hjEIZ7doDcTVd3xpI9DPgQCeywaEEjqxLg6HsGJm0bFToROE/n+HXGkESO
 NLZZgThTeVUjx/c9TenEpT7g3Gj70Ug=
X-Proofpoint-ORIG-GUID: -SUu3CxmTD2VqzGbbkbqcD1MeZz4RHS_
X-Proofpoint-GUID: -SUu3CxmTD2VqzGbbkbqcD1MeZz4RHS_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1011 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
where firmware manages the platform resources over SCMI.

Allow memory-region on the QCS8300 SCM, which the GearVM firmware uses
for the shared memory bridge to TrustZone, and document the SA7255P GENI
QUP wrapper.

The SA7255P device tree using these is posted separately:
https://lore.kernel.org/r/20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com

Ninad Naik (1):
  dt-bindings: firmware: qcom,scm: Allow memory-region on QCS8300

Yadu M G (1):
  dt-bindings: qcom: geni-se-qup: Add compatible for SA7255P SoC

 .../bindings/firmware/qcom,scm.yaml           |  1 +
 .../soc/qcom/qcom,sa8255p-geni-se-qup.yaml    | 20 ++++++++++++++-----
 2 files changed, 16 insertions(+), 5 deletions(-)


base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.34.1

