Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349334;
	b=P1CFv2ZXn8CYCdvO1QH8jC32ghHxa1WVZCApNVTPE3Z7R/OxtKegmq2asrezxZnLFtoL
	 jqqXIA7J0s/AvW3rp/qcxVRrSCnLTkHvJssqgTvP6S31Kh9ZfgzRRff6TpJW87Z01cmbK
	 BB0VmHSKZXb8+h7pweIAmsEPe2G9qy75bv/Cv+TX0ofYy2p4+o6EQCcuPJRSy4EyK5e/7
	 jpcczjlf9rEGKyWoaGJWXljJLcQMpF4x+xaY9gXDIFgK/Cpr6d9nLHywkJFF8kNso/ZSZ
	 DQqAzcqDir6D6QNTkgljZcMHCsyNRIfLHm41u4KP84kLb3IkE2jiGoFUTWPe/iId5Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=;
	b=02O8j6ByHI2I1M3wHIOzhZQ7R0sS/PTl+KKxNPFFdL+Y1GEycq423FH6eb4/pQi9+gJE
	 /2onQs7HzwtiC1Xbr429L2q7sgOJSfNh2zrb/c3+nerjP3VQ2hZ2Z0zK4Bsjx5kiLDbHN
	 w79x/AIR2Q6yV5o0rH+32Zz3TeKPMjj6wSkhU3GM94WbLuh/YTxP4MfnInNxe3JrSzmrp
	 bIGlch0OqfmoweFor/+OirKs0opFd+x4oxD8aDbAfhoxGR3qKkmGtenL76eAPWvu/gHuv
	 R2yWAbx4x/rh6UQYJtNTC0dFbr8/zqLVmtYwtTM6Msb5KaMQ/UZnWmcoD1cw4Lf6rhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OeKeR+Nb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KHzCPtLs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA9A606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA9A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OeKeR+Nb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KHzCPtLs
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1urD3493873
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:42:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=; b=OeKeR+Nb6TVEJI0c
	O4ZIA/4TyKc0I6zc3mn6NwZp2zei6XII7J/pJ522F573oJO3BtTq9KCWKlZ3t7Bc
	Kqh6hzJ9uTlgiwE0jVvTJd9VB11vxsrzAz9hTHFX4RuFVFuNeWvOPRPOxoVJhbGx
	XkQ4EqnhkPOOl+5n6J/Gal7TOU2VvJIRtAnfXmQ8Stitod+X9PNpIfdP0mkKjfrM
	9qcGBGRztzIonyhPbMrTs39PXVXQQ0qzlr1oQbQaomKczKCiy7hGf6bpPXRpgmcv
	p2JAW1VvGxUzWhICyzyGiVmbFQr8KCrB5Yfk+hi6f3TFeeLjnlH95hzNNXDd5hgq
	ARILmg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab78a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:42:12 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f0282786c5so56924e0c.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349332; x=1797954132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=;
        b=KHzCPtLsDnw5DR8SSoyo1F3s7PvskYqBb2drjJT7VVfOjOOUcVHnQAua19nWvkXnjO
         lF/dGym980oNNXRhP1kYWtAoDaN51xI41r6dfni8hWrNZSZ19gCz2OOoN7fElpHC8azq
         /7E5XDpPlx9M1cj6XN1IhkS+uJo1a1F3LNXoj3BfcIKBIkGt7jgBzuUvFEm3YIAq5qEM
         lXgtLezl0XKgW52rqxNrozh93p9BsHgwWZY3pwEIoHHo5BQlOz3kkHSxK5tgGlMBdgMQ
         225phS0Y/7OUci3zyfsBxucTh6TGo0Os+NJtFbhqn2zXKiXTxESEz8GFghf7ZhPhirmq
         OGfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349332; x=1797954132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=;
        b=SERF3+hgaBErwG4JXXkJ1Cl631qCIc2mtU4fmFwtSleXsHrWEOQfa7G6adjUU0u7X+
         GWZdkbggnMkIbUsVPDe/3mhf/CYkGpVTA4pcdcsoC7wyJ7bNGmqpeQ+McrU8SSNQmPU/
         VnDlJrW4F00kwRcS3K0xlkwJwOfnemLqNl25X1xQ6VXJIKyHsS5RoJbQBh7vTjpU6j1/
         OZDMw/la1wB5qRKazy1ZezfWuvnv7N1Nod/7A0gYI3WBWBLwqcHlEViyVTNwRsvTG/CG
         am8eDenk7nubsRphh2wEsbUXa5HDmhi+PXLK3B8QP4DNlskt7b+acAJBhU+33e5RPIB8
         t/Cg==
X-Forwarded-Encrypted: i=1; AL+hErGGveUj2Zwql7GZu3zxengDi8v9RFE5pyusD/SVMQEnJUTI/JeoU+UsXQpiED7l8wrdTV/u3zXrtlpj@vger.kernel.org
X-Gm-Message-State: AB4q+uFYdhF7KnZPyZO1BVWmtmJl+ElA4H60xmk8lznCmdWckbb31DsA
	1Vi5uX354BCzxq3Oap/CQlIFt88eGoNEsk0rFlqrNyBY880cm9ciMu700HxQKi4qSPHAhYFVwK7
	MjNJPbXY27YlZSXKzcpvI1fZe/qV7KxB/ir7qlE4ZuHZtzerGzsyI8/FqSxD6F8vI
X-Gm-Gg: AZFdTZfVOeFJaxe2lQ+eqgiZYO8NBUm6q0JLh+/NMXfTRe8phdTKdsRp3WbKeperIZw
	p4OyZIited3eUyOYyLLuASpj6yAvFmDrf0IGBlU6DD6IKNYefJ0/RNC4gfj8UOwZGgBEF8RfSYj
	Jg56xZPrZCFwcDK6cJ1Xh2+vpflS5EHEFR4YZgReYqwmV9sqV9gTS2anQhrNHNADA0qw71MzmsQ
	46awanhP/MisiXfNQlBXywUrhDKN7bo+v8QXfEooSBnAwrJzBpfpuh4S+GEQGdSJ/wVOXamqV5T
	/ti8AGn+LeBpupkwui1yvKlW4e/QwwTQkUH9fxCqEETOcmKiVyePuu7TjPeeMCYZNYrERzYzBt8
	x3JGKtw36GQe/3PJtV8rEGtzF6KLPudSX8wLC2Igm6hMKqOYCszLu6olJki/RSWSWmexb7xg=
X-Received: by 2002:a05:6102:6219:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db7c0ce964mr6837818137.0.1797349331693;
        Tue, 15 Dec 2026 07:42:11 -0800 (PST)
X-Received: by 2002:a05:6102:6219:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db7c0ce964mr6837797137.0.1797349331216;
        Tue, 15 Dec 2026 07:42:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm838625a12.28.2026.12.15.07.42.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:42:10 -0800 (PST)
Message-ID: <78d5ee66-9747-4138-8f7f-28091310d19d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:42:06 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 15/17] arm64: dts: qcom: maili: Add GPU support
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-15-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-15-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfXzsP4R+a5xC3/
 UFXNJ0MEyYaHvtMfKw6WvM5DUmc5H2qKNxWwuBCE6nwdABM94/fOcV2+znEvhpbT2i/SNLDfCsn
 lud6sZsO+kv4MnzkSAH0kbMbWsI0ysI=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b215fd4 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=vvAB8UJDfwUDwcetaRYA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: VDGrHjrKA1-TIpN-wIYmWA65CnmMZJK8
X-Proofpoint-GUID: VDGrHjrKA1-TIpN-wIYmWA65CnmMZJK8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX5DR10xs5dS5Y
 amsLOWKKmEgeWEAq3XvmfAKtCEt2xO1q7LgFREkRHJDboVM3F8KMp8fb4oiGaGRuhy5C4tsUqx1
 ikxaRVCKoFVs4JSX7BQIi643oKhXHRYPXkWvxxI9I1hiABF5giR5DrCQChnMSL2fxcSjY4ZqtxS
 0ycNzTHIGtQ4xet5z0vyCAYa7ngJlOFXebCVxVdyw1e0vZ2M96rjex1yRkVji36owgP8NKiTUfi
 4nQqJ5GTHujZyAm9/uq8+Lc/1mjAz5DXOS/UUOMzAJfJZvio7F+b5uI6nr+3lB2HG8uhGmIsOTw
 IDRnJazyEaux5I9cHjBwyBf5FhHSuex1Oz/LSxYlGMaoquVfSAMAGcOFzX/lcGjjvFPVjySJveL
 HDSs/CpPJWVJmNByZ/EwVbSXZa0w8Zb6wtBbHmhMxK/N0Qn2TU4BMyxxo+UL8za37LaM1zB9OSg
 jGSrY83biLPmAkK59XA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150062

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
> 
> Add the GPU and GMU nodes describing the register maps, interrupts,
> clocks, power domains, IOMMU, interconnect paths and the OPP tables.
> The GPU node is left disabled here and is enabled by the board
> devicetrees.

[...]

> +				opp-1450000000 {
> +					opp-hz = /bits/ 64 <1450000000>;
> +					opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L3_1>;
> +					opp-peak-kBps = <20832031>;
> +					opp-supported-hw = <0x0f>;
> +					qcom,opp-acd-level = <0x88295ffd>;
> +				};

Sashiko is concerned about all bins having all frequencies
available on all speedbins

Konrad
