Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000274;
	b=ZICVH6SymVL78NJrGpJnP9MSa+bS6sOSHv2sbkikvOCgU1gbenrpECMMNKkai4rP5wL7
	 jq6Wdx1LLR9gUjTZ/MziivKAjLkkiUn0+Siveb3ULCeHWQTEiEzYVuzNlezOb7rb5e+It
	 cAvD7tEo5u4pEvxGE7PIxvAyUI6RD54aWExqq67fY1f+e9vS0dSfFedeglgY3PBUsp9hE
	 oIT8sWjnOjiXGSiaj7bfBKS11I7ftY8VlkeyQtfEECqRag8XEPZ+rdiOLF9CopNc+i3s2
	 1oICajRJKDzUkyXsk7IJs5p8QB+qH+WgPmYHBET5n96jAMfqPBPt2emd4hExCKOdveQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q/jpkDCM/yzrZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=;
	b=QloGvtT6tzw/wbzDlbUjPevBBZkb0hPBym9NjcmMFQsB0wo+G9ChGfOzpXvUitUNnzRh
	 1GyxTcrCTIiC+N3eUAA2zjG34yJx8eGK5IuzR4R7kkEVM7icFhpQFomzRn3ooRjopM0zn
	 lJ/zuKroFFhJijob5X2eUj6UQguXmxLaXLaptvMZ98zjX76MHVPpLNHNTNVmWTyxy/f7I
	 zmLyoU5c9eSQrCyJJvAjQa7sDcVbnN57sa2HNEIE37Z8xzosN4v4vUKWkDsvfSkrf8G1H
	 o4XmVQgpnFHhCDJgIUxLAwC2Cd9p8FFGiGYG2tMTy8xJ/Ojogtu0AyzsJLYRW4WUIbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fsNx+m+Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y76DcJOB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1610E606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1610E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fsNx+m+Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y76DcJOB
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pDV92380360
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:44:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=q/jpkDCM/yz
	rZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=; b=fsNx+m+YllDcByYBk5xE8q78bQX
	7xK1ZOdDemwLeOYquN388ML65XiAH545TABhFHzrinNlfEleSV36PYiuq45zsYRj
	eNd7/rReygmDd2AOlmrlR/ww0M1bBZhS5JDu54HawxX9oniVOwLItHtnR8FYKZ7I
	otfYdsKGGP3c5E2lgP/uRA4gtOImgWCv7gQpWBCcp7AXJ/HzEsvaaVCpa/Aw+AYr
	pjLZh/KGq0pdMA0i9GH/uXr7TuS3E+M4uAATzT3WOFuwOQDuUa7DW7mUDC0sdt8/
	9L86Tm7z3xLq89KMNtdGxgQSfG5TUbL2i+DmaKb+SFNeoUtPdzuqrUZyAtA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbath5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:44:33 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f09a37f41dso12218395ad.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000273; x=1797605073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/jpkDCM/yzrZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=;
        b=Y76DcJOBMVWZiAhlpjfNGeOYqOyVIFliIX/IfiEAU2Iv6x9uti0jqF0aTDqj8x7JWT
         MiV8Knp7Iju8ynshUm7JOqeu7isMfo83vt68OuN+E+uXmXR4GSnzazrIX8tHF2S7NsT6
         t+RGRm2qSE0WIth637T56rLd9UMEzJXNqHgoXVfkfMi4S/LXTUd3c1mp7ZykvMlnJH09
         TNOTzhpbWkBFv1U2e3lRv5NTLrhHHw573xsqy+SfIXTUJxWrjNBuN6B6BwtsAtPeglyk
         kKV5PmVH/cTFg+SiHLA8R3lvxNREvRpkJDkFIlsrhhkoEwj6AfiyFOIfMhAI9YGkeLJE
         5acQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000273; x=1797605073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/jpkDCM/yzrZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=;
        b=xTyDjZ1q/MJxVL05eNiFFHKgOaRBqP/EsyeilpqdXnCBa3/laJSDlGwBDbnQPVoCtV
         sj+vkbHYKn9/LjZz+QX7eLjzacWM3bkhS0Mni39T2BfL9mW+1JaDDSILnA7SX8tW4ONW
         eeyyZz2zRft5RBU7U2K9Aprw9UmK2CA0We5F0knmf8zAKUyV6CiNFHr6XIvc1oR3CDYV
         GZM9llijXhpYKxHVoKAu3WQLGjX/kMw4Rmx5uof9bKTaBySRMGppM6dcjrEs4f32sHah
         2FCW4m0m84pA8gG9odgHPcYoer9InvmPgP7MK9KrIdAQ05gHVGFm9fq+uw3/6LBI17a7
         PIHQ==
X-Forwarded-Encrypted: i=1; AL+hErFYaw5QcYyIUQeXFgSmV4cp5mPDL6kGuA7qgy8LtEVSHbdten1koGmRkqsbRvgE7fEwD3WM/lQ1b+nV@vger.kernel.org
X-Gm-Message-State: AB4q+uEWdtqCgq1OOD8HiEJhre5qraEgHSXEwAiW4rWr0KP5+3CY+Isz
	qTXrtJ4/t04A+vpi0QVvkwh9fXkuGOsfXY7aTjl+o7bqJoBxcwEkoQF3zcBUh5Mtf/WBRh4s7Gs
	IFVhRkuc36dP09+KEq8wKokgme7W/TMp/qxe6MSnfXfLhStXEbsw8IbT7XtaXjKdt
X-Gm-Gg: AZFdTZf7SXc39RYqhCrtM/omWH5tETH1noECS80nZUhlcm5k+C/rdp4aImlxUmFKu7r
	I4CpxPmk4UPsRvR1A7NxXfdMI0MYENI1AcyacpH614lA6upBuFzS7KKkWENgWtahn0dulPdl8Oq
	mpmVFwEJiy5CbBJPZ2pg4D99MPl9jksVpBBmQWHXEsM4GMqHvbZC5iGLkV1Vk5mrUjz8+AcPnG1
	/dtyornj5wnxUmbL98SM6FU4WIprW4vna7//r9btd55/vSKFWghehZXgyS07moa/gj8OqzY1mo5
	ANIDee6Q7PRpIk+S94JAgAJtgQ63PEIeKwOJqDg27SunaUEzBMwb4YR/MiJlBuVMD4I9zfd4ioV
	+knzWNkI9OCDicCIIiVvcJ6yV9m1kdfWfMYCKKgYOLpTWSuajOBdqu2bldMm+6P6S552HXrr1ND
	LQlBZC8vilAUpWK38WxnFbtFXYk+Zu6ysdq/eceyJUWZRN6x3fs7YpTds=
X-Received: by 2002:a17:903:18e:b0:2ea:e084:332a with SMTP id d9443c01a7336-2f47ba0da36mr31615205ad.56.1797000272752;
        Fri, 11 Dec 2026 06:44:32 -0800 (PST)
X-Received: by 2002:a17:903:18e:b0:2ea:e084:332a with SMTP id d9443c01a7336-2f47ba0da36mr31614915ad.56.1797000272155;
        Fri, 11 Dec 2026 06:44:32 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a9524sm19905865ad.56.2026.12.11.06.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:44:31 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: qcom: geni-se-qup: Add compatible for Seca SoC
Date: Fri, 11 Dec 2026 20:14:25 +0530
Message-ID: <20261211144425.1253079-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6e09e1ce0d9250af78da72e464b7f99f942e1d7d.1795517657.git.yadu.mg@oss.qualcomm.com>
References: <6e09e1ce0d9250af78da72e464b7f99f942e1d7d.1795517657.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX9wJVGIFLBVP1
 e/COXIJrePYepZVq+h5AvcEcrIE1A4p6ie8or6uOiMQeFSiAG0WpzBqA4LttmvOvciNy02Qt9sF
 wtXVoTmCmJkVAfHJ+jowhs0FdOw9tls=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX3owVGOUtlQyv
 +0EkXqhdhRlUeG35d01p5MUxnJThOy6+kRhiR48uO2Rr22V+g8gF8wzqf3LC1gTINA9UzBHLcHL
 vH41MwCWyLV1W9mT7hVAuIuLJGYV5HaXEzPNHCdvUqwyBlrC920n+k/+c6tOy689qXbypb/sgHC
 VfECe+/iU/HhwJ+OGOaAFEE7J/6mAoXUBNq/9MnEU74UuhSB5rnmjBiG8s3988ty59v3lgCMF0M
 9qoep6rrxn+bCkaa3htbELKvg9Glk9TPn3iE+BbaAmwsi5oXajofh0V0+gbdU3LTowmEGa1yFpY
 RcDR2izDAN2NOEyzaYwNbUz3t5jN6gdWMMjQje9b1FG77iXRFGFsFSp1aiTblTThbaNumIDn7wW
 y2kDl40cs1gRxiBNqs5wu9vjHDxwruIrWEnHH5IHWXJkGdXoc1EDaQcJR68UXmcSobb2kmfXGhV
 rUx60uBI19YgyyZ1TEA==
X-Proofpoint-ORIG-GUID: OGC-V11eSVWEK_s-g7Y3E9DWmXEgIq8x
X-Proofpoint-GUID: OGC-V11eSVWEK_s-g7Y3E9DWmXEgIq8x
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c0c51 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=AkbIz93ZNI26Vmb_9L8A:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

Superseded by v3, please drop this one:
https://lore.kernel.org/r/cover.1796846406.git.yadu.mg@oss.qualcomm.com

Yadu
