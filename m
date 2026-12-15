Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347329;
	b=Hnbbdyf2oeedmF38hliWsjGaYpXIKYdOJPgYPpq/7OdJg99HCTPKCRw4KvrgQ5WgBUGl
	 MBF+JnJIraCnldPhobWQFzYeDtAkpfWykItAjf6YNFa1QWgyubb3RoNqkxav7vPJppflK
	 T1gRxEgJXzuNoKZDMBazVwaqS6aQ63FrzVtAiYBCQ6C9gtpw8rq5IENa0fmcRw36Rv5Os
	 RBSKeIIfQ2vkhPKKOdjfInw2/oPPbqK8hv/Jm9awZgKJ3eNjBw4T+52HcYgtesOzD50dT
	 4GiSfWP+MGBVdhZnq2mEUqaaqog4GKMqsHvGi9Kv+v5H25z18zQH1aw3alvlk3iyHaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347329;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=;
	b=bSaW9ThgO/uTFbSkL0qMqZdOjAKlOI/X1azWWG7A/zuHVLMuFkvmwZj5U1liG03sO7MT
	 shobbYKBW1NdZkgidM9+ATzZmHW7XSlOkSA1GL3MvRZyg4gYHY3j94VJaxl6+TQ++bWp3
	 1+EYRnTwp2BMoTLU5gx6CFSbJHWBOOWDv7pa/QVbk4xVGKtpd7paVm0+8Y5PEgUVQIts5
	 /bbrPgipI+tzQrX0pT8wjd2MAzukL8hZamqvV7iODeU4nfJ44GJNSiPxut2eSOmLE2Hbl
	 GbrW096IJllib5k4gWR6nlJiUYP9G7basr0e/ZaRad5eFT/827YTAHXZ2CgqsAUUZ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j0ueNoXB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KO5g2u0S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2443D606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2443D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j0ueNoXB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KO5g2u0S
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD24Mm2573061
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:08:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=; b=j0ueNoXBJhOeC0FG
	bESI//uw07de2n/tLCgOWCdCytbtHj1ViqkuWhb9/bMKXtiPrw8LfUBrcMdjBNIc
	O0yN4mGWmbsH62CnFl4ZdsgpoRYrruC+C3ddxsdzc2r/bl/txgYWupR/I5szQJy/
	rUYczggZtzrV/O3HJ4kEJFD6Qe23SdnVWehBlMa9j7mE5X9CJiabl64M6t5ac3Cn
	vqcXpT/j4LaxONnh1aY7bALRn+JzkJGhN1M27/S42d94w3VF42Cuput6/EHWf9tU
	2QVhIy0tUxNdUSAfdGTvMw1w6ysIL/U+cPOklktyJ4CGAjouM4mb02oKuHCAjs2V
	qSGfQQ==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42jfp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:08:48 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-864da3bbac9so32644a34.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347327; x=1797952127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=;
        b=KO5g2u0SC8GB99ILdEc2cl4C8nBX15livFBcxmWcS1Zn2EDF5K7WClac/v0d6lqAY4
         md5VJcjYiPTN9pDt7Ay1SNZ8eGKp5CrWeD0beQFPCkrXhcNH6r8U8WLPyxpoNST3fTxn
         EkiUtZPDUUqb/wQPvNM2bh019YGElTqnZI64R/5jvWT4wrNeZw4uAXB5edXZ5eEA9Skr
         DMvOrK9HogZLAnn5D4A+HyAIvSAmDs6cgdw2tro8xOUck3lcOf4959ClK+nYCLKFREQm
         P6yYzKz1znSUGJ9ArEWR4msjjH5zFE8ObcpzhNg0glDNJePHGEWJ51k9GcgAkpTIsxJr
         rn7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347327; x=1797952127;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=;
        b=jiHsDpXN+ALBS/GTDof3OwoZhbwUYItTtziXkWynYNYr34tIb08D5rfF31chMKRNLZ
         nDM65ZZLI12wHc/zVcPHWYZedYknjeqRyTPOGvugpAJ9WXxASv80c4VPUHf+9MNtnmh1
         IWvRQ5nlHjC4GiE/Mcz/Bedr2t+/3gr2ogLG0xpY3MMzp2I8e3LwU4CDmnHgs0saieTv
         baN+0cv8rMMP8RAR26HSFqQRDXU7/KpOJ4C/NBHu7TctZ0ade+JXEL3N3AursoRfx936
         Q6+s5DitNbuO49J7ZFqWeq5M/c7CH/dbu0H56xwGeFyvsqjveuwbGHwABBED8TYcgqaa
         JlcQ==
X-Forwarded-Encrypted: i=1; AL+hErEbcsbTXMuf6nc9558mT2mpK5NQxtZ44MWb+RkdADBEKKzKpZFxLC9No1i3WqbQptIhS9iZRqLBwGPu@vger.kernel.org
X-Gm-Message-State: AB4q+uHJvTG3OOnEGcc8bVVHGlf+7HKj2PzjLAPA0GQFniZLylRfAdSZ
	X+qIfhPaY/0Ht1vtEvjA4ZDsVAU9uki39+C6yq367t3CWPcwxQ96n2k3ne1AfhFJP5NLkPserUo
	eXfCrFIw2P23wZ+sjBmUTr8s05kjs8tNc7SIRa1aeubi2ONFbGjOdIVrjXloOsSjD
X-Gm-Gg: AZFdTZfvsD4LNn0IAlUqPiwXhewOoUAaREL38bwcGOz38FyZYS7WhAovYaGyir0J3Wn
	BPKacE8X8p+Jy0Zhehl1x2NO7zMC29wcJKL0RbX6INCObOQyQ9hIvnXGygIcvXlZtbitD5k9Ulm
	jVYN0KqJ6BgmeCIdhzPBqMxBTI8q5PTOlaMV5WKYVvg7guSI32L7UogD4/VmSi3beur1R6h9oFd
	O8kgJGNuIUCuKIX4lswfl0t9lg49v32UhKcECXvmAnMxeBXA2i3liBAwO6wbGlEkAP4O9xHeCW8
	ewUHei0sOBgQph7aS0XVl5kaeQLd+pOitpnEXDlI2vQ33+BYJuasNkNEWuqWEhWn1ugPWi9yejb
	eFCvY/Oj/uX3s1c+bTKqar2+c+i4CLHA8Gbjaam7zOH2PaFEqtat3/qD8NF1u58LRGmIyC/c=
X-Received: by 2002:a05:6820:4584:b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71dfa0f39f4mr2352480eaf.1.1797347327302;
        Tue, 15 Dec 2026 07:08:47 -0800 (PST)
X-Received: by 2002:a05:6820:4584:b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71dfa0f39f4mr2352399eaf.1.1797347326782;
        Tue, 15 Dec 2026 07:08:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657893123sm70835666b.61.2026.12.15.07.08.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:08:45 -0800 (PST)
Message-ID: <45912bfa-feb5-45bd-a5ab-3797c777da7c@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:08:41 +0100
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
Subject: Re: [PATCH v2 07/17] drm/msm/a8xx: Enable CLX feature on A850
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
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-7-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-7-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b215800 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=RGxDf7idCGiR7t-Ynk8A:9 a=QEXdDO2ut3YA:10
 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-ORIG-GUID: hhcfeiU5chBP8AW1FbDCMT2_R1qPZMJk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXwwCF5HT0iuR+
 j74zTgZBVr7C4xbwjU6XhHEdh42Op6bhvod1+2bdVZXLg2A46HtkeSdM5k8l+o3M6fTo9bSBIC5
 qr5SG+KDuQxUliNfekXJ0Yh3E9l6iZSL7NUzbofroaBJD7I+9b9g8H3p+f/jt6tBuOm8pA2WKrI
 5NNbrV+OCeHFFVSbH5+6TQw2mpbs2v9yEG7s4OhB0M/hwTQSPe6NNItg4NqA7lN1e0jJTm2Do9D
 DkAqNKgTUfLNSKPJBMfFh3cXAepCFTdvnMCCLWSK+zKSoaIdhoZf2CRqo3nM/Ik1GUseh1MHjWx
 OS8CbWLYpCET9QUVq8zUcSYwX7k2j4gx0dfQkMp4YJDszKW6KSSEOM7NEtWsRsU9XgjYZKqNiZ6
 u27xKh+tJ5IYUYeM6wtnhT04Vk0ok33zPu8rwEwC46gl4q9gX2gVCyrxBGOaxPmhnmumNKX2iDJ
 dAOffgLQJ4FLa1UJ90Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXwfj8Q0bXEPdG
 7O98nbQcrAiq8BV6X+6SnV0MHf9G7jqHQSoJP/Xmb6SC9Alh/qqWAklFrXj/ZxR/5bk3fkGRIBL
 r8fX6oGjxJuICOnW1chs/bK64geQloE=
X-Proofpoint-GUID: hhcfeiU5chBP8AW1FbDCMT2_R1qPZMJk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> Add the A850 CLX domain table and the IFF/PCLX limits table to the
> catalog. With the HFI plumbing in place, this enables the Current Limit
> Extension (CLX) feature on Adreno 850.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

[...]

> +			.sid = 0xC,

nit: please use lowercase hex

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
