Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024877;
	b=SKIe/RJ9v/p4uREZt3VYi7jOMtv5v5WuxvlZkoOsNrBCP4YvphMLjVaEP5+DtRsec4TF
	 35PK6ot2aKFT3aB6esP0OmrqbfFfRwByCqOCtc+c9WH3EagG/bCJ9MVvkvWr/GcWVGirM
	 abo7aCKLFyLcScs/90M/aR0R9MaIQnW1Qt6Gf5qCqjUnnKKpvTnHcgC0a3ZGV1xPFQJcJ
	 sL6258BUWgkk+3I8I/5eX69/G28ZrVAE4nzCtpLUG65DgmlrFjkERpO7GmK10PGYGVhtd
	 wjSP/KRQSCf6CvYWWgwIHnoT/qOIwz72wlihFw/cLeqhskNsWv8XYn4Myr09HFJw5Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024877;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0UQ5EnTUIswNRt3d2zJGMDBDIrubFGEkdhL+kBIQoaM=;
	b=YmSN7BcHeLuDwRw70hOohcxjaWw+kSZXnJAKKWqo/fP6/+5R8mQnChbcQju3IU35Lplg
	 Ti6AGROUU/UVGK2piwO0cHGVkEu8L8Yb7CQ04GRpHUxc5f46KWqsduegmijLJoUfMwhV3
	 yg5gfMHZSRyeOaQZunNTYnlNOGuc8E3zSD49nRYxDos1IBaQd1bRfqECqx8eWdYNXSrER
	 3JOUwjn/y8ho7wOrZrPwnernAQJPBeTW6vC8lKOT3KQfBVDBGjPo3ORz7zOor2sVlA/y5
	 br7W94q2vUkhDuRrP8hTDSgIfhqVGF9M0K6dBBTsc+REReC3LMFsJBX7mdIPoPOMNuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loL8Xjkb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K0fHMhmo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C4C606A69B
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C4C606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loL8Xjkb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K0fHMhmo
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pHkU1864271
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:21:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=0UQ5EnTUIsw
	NRt3d2zJGMDBDIrubFGEkdhL+kBIQoaM=; b=loL8Xjkbbhx/MdcH3kEKJOyOEX7
	d7RMeaMYdv/auqj1AjK2Y6FIjnfNJA/buXGt+cBr8R4BkrSo18vIgDuY8ehWCYHz
	FodGJdS3CRhocS4mQZU/RkyJ88JzUixSapjJj44BNybBgrihRfisEFok3UmShWPW
	0oS+YyRg6smAvv2qKoBvxTSJRO0qg+HqqBlB0F08PPOMnw2u/KrUyVZvzjnE0WKH
	qxcoNmiJ5BbVd/oobQ7gsqAJX5EM4rnWop23YjlKJ6DO5UxlzyxTfXVyiBVfTdwX
	Chns5roqvLxV8PSIViggjUKsFkLshB0V6vkUbU366JRX9X2sA2bzmjcwABg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bgaqw9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:21:15 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f79fd09dcdso2360815ad.2
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 03:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798024875; x=1798629675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0UQ5EnTUIswNRt3d2zJGMDBDIrubFGEkdhL+kBIQoaM=;
        b=K0fHMhmod6XT3zsD2RTNJs3bOveGNNiRScxWNcIyhxyNHXDy/WE4fYu9yLjv2PR17d
         Pw0dNOZAbYoDdej05gE0E4FCK6dV7k9uDgmuy5u/+cLZtYcLf0Gpv5eEcyGjz8hZKEpW
         C3BFLF8PTYdLlfWXfZWRZE+Iy1nT8cXivzNlS7K6CJvpkACl5b91A1pK2suKcnqC8Yij
         pToWW/Cj8GMCruKiQpuEqp+Ih7PlLcVVlrXIER1LzcbtiTdoRqkhm5vUJXS7UCsGGGOZ
         Jgf8DzsHJCaXfjbU36kTkeP8grpYM20/HlgcACIBAUh9Q/sMVOIAMOsqe3Lep4M0qhW8
         +vBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024875; x=1798629675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0UQ5EnTUIswNRt3d2zJGMDBDIrubFGEkdhL+kBIQoaM=;
        b=zi3iInzEtVKeKbLrtq4LKiwYYTP14k4AGxTw4rEtPFmqG7tc+Fig1vhw7laz8Vb/7c
         JwQc1YuJrokH5gUPLS3lKiul21dN0E5mqW6XmV0j6KfZJTDCo95cGHrWtLPa87/fFGxb
         gAB4JuPf8h2xD6LASRQcd0ZPYnCYaAJxCEK9S+lKUVSF+FXb9LqMyUwGDycneaIPcoi2
         sY2jfF3oaPPoKlzCwn+R5xm5EXZomSG/mh2FVuN8EY7s+5f9inRYX42fFQM1JeKWPZ8x
         ZgFJamIm8AVCrhvxzFer0d67zWDTH3LuCFVh0QrtprmhA7IcYZAMUyh1zKYxWqdqNdYj
         JrOw==
X-Forwarded-Encrypted: i=1; AL+hErE+FFFJYtLjyjdWHUGfpOkjK+suTOfzDpXljkPYXQZtmHt79tQ00Gj4a5G23pRZ688HNYkRIl/o17mK@vger.kernel.org
X-Gm-Message-State: AB4q+uEUJFuVmQLtsqghjT3i9Tknl0/36xeC4ZVdUN45H/FmxtVwJtT0
	sz+L7lTOmN72KMeOXue3ThVICtuBUJdc9zk3220WzTMJYr2Jnv7wmF2iV8Y7CacSWEIt5LTOmwc
	BV2RtqCYzTwQ2p8SXDKLz+c3KP2khjPaaQ9GMFE4JuRg9v13tbwAa47OuPNILSuez
X-Gm-Gg: AZFdTZcm2eQ8vCHB5TqrNj4OIu4hpQLnZI6C9X2AQhxNMd7R0yFhO+1ULHj1TJWiW9o
	C2ptFECaek0aSUGhLuIq8ORIs4oHwvUbKDrchsLsvw8AKrdYnnBD4sS03l0jmbci5GFniQm/byp
	g3JljuuoSkgFlAmxhxGRB9CiDysUNR0y4ggOlzQhJtUjeZVBla4MBs/IwwQoht1WCpclU1yN52W
	+HWxfAZ2IoijJT/67Hq2OgJsgIqQSJt00rC+c0FKJirsNQ8yaZyWy9sKjU2miXEKtzTvPDP2f/K
	ba+CNj4PU6OuaP3sc6TSdYA2q1yy2LzMMeTRBheeFAzQpcg+7JgdWMPGK8UTPrcVNuHi2bl3ajr
	xp9puMF6bWtr67HNs5K4Kb7tUR5H17UqDE7bej93aWIsmQQSeqUWkF3/QWZN1vMkHIcqfj4EeB3
	g4k5kV9XVcIHF3a2x64NwqYw==
X-Received: by 2002:a17:902:e74f:b0:2f7:130b:3e20 with SMTP id d9443c01a7336-2f77228e462mr50894645ad.13.1798024874959;
        Wed, 23 Dec 2026 03:21:14 -0800 (PST)
X-Received: by 2002:a17:902:e74f:b0:2f7:130b:3e20 with SMTP id d9443c01a7336-2f77228e462mr50894385ad.13.1798024874454;
        Wed, 23 Dec 2026 03:21:14 -0800 (PST)
Received: from hu-rrevdeka-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm14242845ad.71.2026.12.23.03.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:21:14 -0800 (PST)
From: Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com
Cc: krzk@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        avaneesh.dwivedi@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: qcom: Add Talos Lyra EVK board
Date: Wed, 23 Dec 2026 16:51:08 +0530
Message-ID: <20261223112108.3594719-1-ruchira.revdekar@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <8534b8e7-b367-44dd-b995-79a5950a9bd1@oss.qualcomm.com>
References: <20261125-talos-lyra-evk-v2-v4-0-73d768714a5a@oss.qualcomm.com> <179560833166.84329.10422429006005959147.b4-reply@b4> <8534b8e7-b367-44dd-b995-79a5950a9bd1@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: orCVQwFHK_dFM9JQ2tZ6-NTK21m7dLAk
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2baeab cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=Ma6D5AZRJPGj8rCtYogA:9
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: orCVQwFHK_dFM9JQ2tZ6-NTK21m7dLAk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MyBTYWx0ZWRfX2udp9vOdDeD+
 MjoHgfl4w6EIT/vM0kSn3eWzi+GefqpPgbJeU+fh6ohp2gpVkPnzeGOu2WjwOatsaF7bA0+aTc1
 gu3sFWjePz5U5W/2tjYSymWQ7yfrSUM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MyBTYWx0ZWRfX2R8F5L0qF8uP
 n/as/W6JUZGpfU4u1a818n/moh7r0o6/bVmxg9dX8pTjZ3Cb5ouPpmBuS8pB/sIgpsMLRIXoQDJ
 2UUg2ZyiFSW9vsUsnKkjJ1dJzFwPI6MkOP/z76vnxFLoP6nvyJR44+HBVsYfLDGaDdshx/wEsFC
 dCLjej/PJ8ATS+mRXQ6SbATip1HFN1LMC5nJnUdc7VDliAA3yT0rttZI2NjZSZ3Z6dnJXC7DWGr
 Jju4dRP8fx/ZlhcPT1xOKr1Bk8/8Eco3R/jLoeCI27zjrKtjTYhfIzBMdJIpAN1qpv8nwyMCoN9
 LRt5yNqsB+HBqo68j8xNypMwamXl47DDHXl8fpxMp2hzssHHRBxW4oV6HySpcjwiXmLcr2yPIf7
 CbtWTV+8Id/E2E96Llu9FE0io9G2cxnACy7/MM9tJSEza55qIFMUmEtp1+agEsQ4a78qF0YWO3k
 rf9GX6WFkf4y55xz0QQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230043

Hi Konrad, Krzysztof,

Thank you for the review.

The commit message incorrectly cites "same QCS615/SM6150 SoC" as the
reason for grouping qcom,talos-lyra-evk under the existing talos-evk block.
The actual rationale, from Bjorn's v1 review, is that there is no value in
the carrier board claiming compatibility with the SoM. The commit message
will be corrected in v5.

Regards,
Ruchira
