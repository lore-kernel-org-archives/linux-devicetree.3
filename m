Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095804;
	b=GvrVo6W+PJZT84at4o3JFHI6N/SHbiEdcZXfe6hQG4YF/lmVH1Ot6zGuLAF1d5djgWaw
	 srOKzrDX1SdG4GY9aRgJbMDmmvMuVoWUmiQuqU6fs92yOmNN1MGSgTPMQK37dMQP0gbLB
	 ZQdyx2Jlbh8b6N9owdaSRPDGWezq7PpTZH/o1FELeHz7nObQ+tKNvavgWKNzTJv32AfAG
	 kanX131RRXJIPWxNKdFwLPz+dIOjs9zxpbDkLaPex2hAfjVmpDclxdg4xuhdsSPhmWcQ7
	 BecZ4v7vcf4125uMFk+cHYnd0mrGY891JWU0RoI5cHrXZfDNSyBfxnK8xWloM8QwtLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IeQnP/flilVx0OKpJwwnx6T2n3kQhvkl5kvgRPRIlW0=;
	b=WJtPIodvLFtvh1gmn4aY/gwKbmghBUVC4qQF9Ck6Dqh33dgtgt2PuWjYTdNXq+XCUB5a
	 QNPQSN7eHKpUcOy+0HGJfX6MQtwhBhTLWcEsq7O7L9p8rTRbjQVLxtMTRE4FvhXh7WbsD
	 sTo3B75258bpO+103qsYnVNzUR9NR84VJI2VM0Kj4RWxUrIuHUoW7+abKYxhnwVBocX7r
	 zyrWnkWPrJ4WlnqJa9kqlloX5h8swmF2ojGFFq2Oj6H8WGrKO/HcHTL+14Io6exA42Pp9
	 Td4kiAmXvN4RgFkEatPnUCpdqHDc1dofeiLv1tZAVXYszaGXVImoGxGUqHP8VKc8xjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PKKCWnvE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NrbWp/Fi";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC71F606A324
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC71F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PKKCWnvE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NrbWp/Fi
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SEwJ1695752
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:03:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IeQnP/flilVx0OKpJwwnx6T2n3kQhvkl5kvgRPRIlW0=; b=PKKCWnvEK5kTica4
	4Z+maBh060MtkIt9kAfcFgCX0Qs8jLLVdpi1MWRfA5T3fbwoxvKClqFQ3uZwmr4l
	nCYNqJvWUwQlBxz2Z1t2MLbC7tPR/T/6TADWyfuiYu3OgYdbSgsCe0DIvO2+4Qhc
	hRxdlEznDedU0Eo2maJApwzV1VP8uwu4v8BN2OVzBP/uIev9oxVAPJIIGJ+dhJa/
	gjgvlRNnYs36L6pZHQ1OMSEtp2EAe4gZi/odDZlBz1e4bEuMdQcnrT7GTa8/+DzB
	p0pgl+VspHQhoq2jHB1a7yAlvNRYQyBfHGy/krLOrkhtpgsDogYGMzzpaFGG/nWn
	JpvqZA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yunn6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:03:23 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f72c98ec39so26302905ad.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 23:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095802; x=1798700602; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IeQnP/flilVx0OKpJwwnx6T2n3kQhvkl5kvgRPRIlW0=;
        b=NrbWp/FiMsQlny++6HZof/zvxoi4tE7gxJ6JCKoa0F2LZFuBXdVl60Xmz1cg+SeIYy
         JoFqumnvTB/2GGP/S6C9VzPWfhtj6ymfRapAbfNuMEQpqn+6jKzndrSt4udAnmIXl1Fe
         WyX7h9671sIo+edjBlJUK3UHY3wihiXU5c4M3PozXAh4m/YNis166abN2LMtTpZ/ujMD
         JtMs1jjohaxaF8Jp+Ft8J9g09FPOzj1fE2Splo9QNzbWb70zKO/JonsCAS7WJAEHbm86
         v2hv+atMttgbpvK0p0PerlzpM05HnxjlKQazE9oPTneIRDRguXLEIDe5QbYe6CswU9u+
         Pe4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095802; x=1798700602;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IeQnP/flilVx0OKpJwwnx6T2n3kQhvkl5kvgRPRIlW0=;
        b=ftWJhIeMZ5pDp16ZX3LQkfID6ZD4UY4wlRW1yDhbP9LACesPXw/8pF8VgRDEsma1iY
         Z1P7MnMuEqSfvW3xbFTY49mYFShh/ljeoNKVc4g7DxKK/MpX8+5m8sHretIAMkFif9EH
         WI10jzuEnkV5cpL39iYagyQEuqM5a8QZ0UqEpMxBwY7ez/m5UkmAhrN5WPXaTBsoYmbB
         CRz2WwRJ8AS2y+QvX6c09QuwFGyisxqg8zRsZ3R6y/K2etTrKLObgEjozPa3rjd12MFz
         0lWRZxuN+pqcE5fxGmvKYco5kxYXZFCAJ+AKX52EYIrDMm4W/Fq9fLrSN4AEnB7Efp6b
         A80g==
X-Forwarded-Encrypted: i=1; AL+hErEmbeg/4nGHIh0wNSsUM1SusxYHuOVnxzBgjplsbAEKKpw+KPwKuN4jUneMlyiCcqEQ6ls8QDsA6okv@vger.kernel.org
X-Gm-Message-State: AB4q+uHOIxRK4RSs4wbsBBGncLVb4RiASY1YX5nCNDMfdgzxRVXelW+7
	uFlikvggjWDW7IOMUpa2xmsZf8MRi5dMabTQr6UKZbp67wsKPo268teln2/8a6jVakqZoH9iDe4
	wqtUTOBRLZMfZPXeN859SbWJ3pY2RpeWL2hwVgCgEWMp0hoQrz4uy3/RW1OW5JUtOhMiMAi38
X-Gm-Gg: AZFdTZe4sNnqGfpKkcqNGGlrqevI/ZudjqcA/Ec49ypG1nKPPAJ44DKGCHLxnXp6Mrx
	T9Gcv59+O8c7BHhidnm6XSoAbmle7LnRwO2rEeHfAlovpYsKgxIJxvyMVG1xzHoEzPKEEOyvOqE
	ev1DUe0yozqsxXV+beldqybcbeS3ZzgvkiFVHJobWF9dsoFYRZbLV9KwRzHr9fKw2SMQSm/9K3D
	ej7eO4Hb/+vyZnA4f5DgpVhGgqFg8ub3gLuEgvLsYU9uAg6CGmXh2I9ZYG8UYQfyLCmmUeRcwdk
	gK6EpXBbizKbqb2DD3I4IEbbqDZ7xpkC/vhnxQHL+HXE5yJGoR88NsbpkZ+xtrMsYttuTRv+3JR
	w84JtwMwDGEbeS5KTKDfwdrcKDJ2BbDCTW6uc9lL4aX/GZ4maefRzv8a1tz+pVOmvOHMB6bG0uL
	f6teWhBi/2ODOrUw3WZ40=
X-Received: by 2002:a17:903:244f:b0:2f5:3650:b60b with SMTP id d9443c01a7336-2f772325ebdmr73470955ad.26.1798095802387;
        Wed, 23 Dec 2026 23:03:22 -0800 (PST)
X-Received: by 2002:a17:903:244f:b0:2f5:3650:b60b with SMTP id d9443c01a7336-2f772325ebdmr73470735ad.26.1798095801911;
        Wed, 23 Dec 2026 23:03:21 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5963a6ff9sm105701325ad.23.2026.12.23.23.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:03:21 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 12:33:04 +0530
Subject: [PATCH v2 1/2] arm64: defconfig: Enable Novatek NT37802 panel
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
Message-Id: <20261224-b4-jshekhar-maili-dcp-enable-v2-1-f984855a485d@oss.qualcomm.com>
References: <20261224-b4-jshekhar-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com>
In-Reply-To: <20261224-b4-jshekhar-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798095794; l=775;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=NzjA1fmjCIrRuSbANTucoxH9WjvESyc9Eu5o83u/ZgY=;
 b=LkHMm1Gmh6HwdvQ+DmKZGEBM4T0/cB0DMPR08KsuffbNWtHXtt/GCesCW9puy8RqB1DOx1iI1
 hOxNNa/u/pJCpHro6XUSo0I9C8UZPKnR2HpxeMFqAj19iandSl0IBj7
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: v9L4ID6JJd157NG-mkVOo49KlHZprcTa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX29iFjNOdy4zx
 7j+DU2bviI3QdFZw1xtolOtt+cTs6zP4gop7mjsv3LnkCf3cVUVWLE0Yf+i4OT5CRH0e7Q+YYtZ
 Dy9oo3/0f7hd+wnb6eYYvawL9HBErfaFV9pW/9BdIf6a9svoya4Yv01OsaqlMDFJH0JYCcXgk7V
 HLmu8mZpHfB7VRMLTdaMMgEaXXp+yVrJru7PKsxwa/c1verjW6hcQskB0zJ2zHfvgbxRJ4kSLlF
 rRXd//FlugHtfJWt97Xy7FC5lTxDeA/OJwmeHH4d3YBQCUGW+l5mAT38uMlUgsr3hVgLndoYbIg
 sXfLiRbqqiBvy+JCLuRc/kCYwKK+dGpt9niYLNqZfWBoVXzA9PEZOH7WZOiS0y77cugfH7HUVEm
 HXLNVQA0C0paLA9CpvdufyJWH+50bVsvYaocIGI7XO2uaaUiZZVW0vZ5sHSHeW2LZgbQEVghdKe
 XK0Jxo8K9fb2m44fWig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX6eWvAXuuNWD+
 ijZ6jH3I1VcgrVSXoql9+GVN32sEead5+BMYG8Md2BcVOShiv/8KFrhZjAW+IZLbgyVZ1FcPe6N
 dXeMiHfsVtkDkKVlWrgA5/9Q+N8lKfQ=
X-Proofpoint-ORIG-GUID: v9L4ID6JJd157NG-mkVOo49KlHZprcTa
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2cc3bb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=XSeZUAT1QIYi88P3lk0A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240027

Enable the Novatek NT37802 panel driver as a module in arm64
defconfig for use by the Maili MTP DCP display.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 40202afc5e83..7cbacfb965a2 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1048,6 +1048,7 @@ CONFIG_DRM_PANEL_NOVATEK_NT36672A=m
 CONFIG_DRM_PANEL_NOVATEK_NT36672E=m
 CONFIG_DRM_PANEL_NOVATEK_NT37705=m
 CONFIG_DRM_PANEL_NOVATEK_NT37801=m
+CONFIG_DRM_PANEL_NOVATEK_NT37802=m
 CONFIG_DRM_PANEL_RAYDIUM_RM67191=m
 CONFIG_DRM_PANEL_RAYDIUM_RM692E5=m
 CONFIG_DRM_PANEL_RENESAS_R63419=m

-- 
2.43.0

