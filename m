Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773671;
	b=fIQmMcI2jpdxC3/N0e3J9LnW3hs9o4dCkkg8Y2HogdRpHj4OfItlFZlZheYZh9sWUuLp
	 3O5l/v3dADyWrazdXwu0QRIYBt092obiNfvuekZRMCucoURsNzPr7gSnBqql0vkzmsOoQ
	 29xIVmDjjRoKIMSbjxoALAmjDMMGAxanUeYTex6t8llDlNYAAOr7ZH1OJlANrmpaE6miC
	 nLdgXbXlMqIATDmLDVguQ7VOpXeocJBA2Rzgk22BD4H3rFv9ala0rJ4FRVQeNodS8ms4/
	 VDc9uZZdQ+aorQw6Mm0q+zKS5pi8p2cKbA6pbp3xbOrCHvwwLWOCj4Kj1OwBMO0unFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O7N3gIpVePquGSZdR+9zSHyV4qM1lqlZEeycCLPKvEs=;
	b=hw3TOQ9hk5rdnDESlY+21wp1JpRNsenmkng201wtMRq64KOvu2hT3P/O7vxXRgO67y1/
	 5PT/36m0mmkAD8eyla0DBw6iB0WT6E1Doz33jwQaQJJW3Da3haN7qj6d19s1MS0LTl+xp
	 Q9L98sBK9f43c2GY+DKzMAKOPm3U6kYywpcwC5bPnPT/Cwz/UWIFrbJA5kDOu30/Nnxmj
	 +9E3vXggzqzqFzMhCv0tHkNc3b0ugJjeQnYLYMKM6UweB8DOQ3HE9K3SVrfHLkkJal09O
	 L97B75C7aA4j2a1fqyn3BHZh4euHM/w40QTBsPlCxiw1mhOe5FNU7luEUuC/f6xW++A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHB+2qMQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XA8PaGN6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F5F606A325
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 13:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F5F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHB+2qMQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XA8PaGN6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pHRf3807832
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 13:34:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O7N3gIpVePquGSZdR+9zSHyV4qM1lqlZEeycCLPKvEs=; b=FHB+2qMQuyCScqHO
	K2h0Izk6msYFU8MZ9nWfgEAL+M1esYjkoQSlrAqpX4ws6CouNvrJpzFJYjTupq0f
	6roD4fJGQoblRKRnTT9QieX+90s/AGR1yMoNNaYOjs6KujPav9Yrahu6Tv2FVJIW
	dMGwu9ymAqQALK5eIlDs7epHjR74Riysf+obmRjj8ylWK5HG2bFsYkD4vPg5KoRx
	aHfqSpB63u9hPLAePdQAerf0/uj5ZP+SgGnH69HfQzmhcyJfLuDSnAcrXbQh+pIM
	+bzHOdctZrnNRb33cJA+kICl5sjdscPbTfehYf7DR4dA6m2h8fyUSj0DoIgzgdsp
	j7xDqQ==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrub82-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 13:34:30 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b7560321e0so37714397b3.2
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 05:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773668; x=1798378468; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O7N3gIpVePquGSZdR+9zSHyV4qM1lqlZEeycCLPKvEs=;
        b=XA8PaGN6l9gqMuRWyAMPsGjxhPfXWc6QtJt9kB/u+XYRNSzqjg7cGOFsyfRgGrK43B
         E5phMaGkJzEqj8EI2XlKf/oSHyk/jda7Wh2BukBSK4BpeDucrbSN2WQ9TJ3oOxaKRv9a
         pFujccwlODQNEMTOlZO8NUia2XUHMd0e3ptIOwQgbiVqky8gHvN6jMFpTQQFcytdRnZp
         aHUqG1Rh6ewDR3uTzFS1bZxB/bOtZMIO3vhB3QE8PLIHwCvjvdvWfTG+kYsob7CJOjIc
         1gwBt2eiwNYJkg7cMmbY3dmKJhCZYxThYM1FSsMQJ4lmpPcxRAL1EXbIhEoVTVHWoceX
         Z/OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773668; x=1798378468;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O7N3gIpVePquGSZdR+9zSHyV4qM1lqlZEeycCLPKvEs=;
        b=f/2PrXbbvITrMNVBgtWNUO1lU8GZO6heSDnmO6PPZXD/GQdm0UQF3Szg6Ec9Zq0oxJ
         0Xw3/9tppfWHoW/wfYlM85P+0e2MU3rg4qhPGJxkbRDEQ1LLetuiUy3HzHkuAC3qAdTA
         5NC1vEuORWk/JOm9hBppgf5EJWiN+l1jbkEi+WUIbcMNOF9j0G5VbdJ0+LBiRhVkRYiG
         Tp9QYSA/ba1u1thSrcwH/Y/WO7q6qaoC48X9NO/YBjCPVKt3njWT+zrp4dByl09Eb9ab
         WSdcmKnNpDtEc89VLrbMzGBpaevfiGP9G8UKwoaztHgJTUTX77m03YIZbPz0atmIBUWV
         tUJw==
X-Gm-Message-State: AB4q+uFywh8elvGR+FNb9+GpleAhtTVlJCzypFpSnaYgyV77Gvu0d+6X
	qdu7lqXYfd0vPazGjX3gizQzx+T0KxkTlwSPbxWrZ0b7OWIIMIFhO3oQMChNVg4/T1n1ILKGStj
	l8pkK6Ra8HjVz0Ke+LiqTu9OTjKVSaYLH7L3z/uvkqOj+mHmEJ8ug7zNpslZjS/Nk
X-Gm-Gg: AZFdTZd3WK47IhCviMeI1tDsngf0jLexH93QkmMyxoqNSPRJh1y4UNNYu8ia/h2Jkre
	esok+GH78BNMW/0CDAtS1ARv6B/Gut9UeCfIo1tb7cxWvH4jDLRkFqn4lP4CHyx/1V//oMxXrYj
	0lFrYv85I2hNMiUqdN5ninPDHgcQ4X6JGPzwcl4GaaPa6aWpbJtLRm6PpxdtAQx7emoKt54JSb4
	Je1pGNKkv1+IjUyzHNAPIYizljggI6i7Txe6auhTODIaCOLE9n1YFRyPYhkqZ6s/Kfb3jYy0a20
	UeClvgrXqo69+UcIS8K2JchxmqIymijNENMQDyBuLnUagJuQ3ZBJ0ytlkckpN5zFh13ViXXgRd2
	GC9ja7awnfsNDlvZJ3YCZHFty5a11codPZxzNq97uhN6UsTng7oALRhR5zydVo3/8UbUgM4YCZ1
	tX96PLUvvq2Kve9RAXsSWw
X-Received: by 2002:a05:690c:c0d4:b0:8b5:104f:a613 with SMTP id 00721157ae682-8b8e33ddd2emr10841867b3.65.1797773668303;
        Sun, 20 Dec 2026 05:34:28 -0800 (PST)
X-Received: by 2002:a05:690c:c0d4:b0:8b5:104f:a613 with SMTP id 00721157ae682-8b8e33ddd2emr10841777b3.65.1797773667643;
        Sun, 20 Dec 2026 05:34:27 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eb2838sm21003257b3.23.2026.12.20.05.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:34:27 -0800 (PST)
Date: Sun, 20 Dec 2026 08:34:22 -0500
Message-ID: <1cbd9d7859c5af3d6e9f1a391616e524.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Yixun Lan <dlan@kernel.org>, sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and
 MSWI nodes as reserved
In-Reply-To: <sashiko-outbox-280345@kernel.org>
References: <20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com>
 <sashiko-outbox-280345@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzOSBTYWx0ZWRfX9n78gM3oMkVk
 TRsLULj5t0QONnp3VP0bCq25tuMHjXE9W46ITPfKPDItUWegQzSarkO/hxQA42UcGlCTcwBS7L+
 PdXskTTWfPumYE0VpHlqhLqDKpsQkyATsK9BF6fFbIH8QIHa9F7lVoRYPTcRJnnKQZLvXtFeQwe
 hdNw+pmRcIAo3/ckikCbr6dYzS+KMMPw3jFmCCVlSV5n8JzvJSrlFW4i86juIsN8Z004WLeFbft
 oX9nyNFIrSzAb9q+Is0dm3lBSvSk5ebX7HJsKIQbz0dm75BCI4E4kdqaIPJ+VI9+Mip2QInktvv
 s2/ZmFMFf8m0q5XYRKcrSev+gaRIYyhFQ2KVQGvs5QEj9P8y7JCmyIPbKqZp/37gtL0xQwxnJXl
 TL+pV5ltEP11ptQo+LeOW+MKRHsbJvF4ZB/w0rPueyWNbrX40KC+R0wQYZpou0Le/eNNKu6ceTA
 OuAwlIN0wnM4CUqjFTg==
X-Proofpoint-GUID: mrYQsIvr3xAd3Tb5bZlY3tZP5K-0DTZ-
X-Proofpoint-ORIG-GUID: mrYQsIvr3xAd3Tb5bZlY3tZP5K-0DTZ-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzOSBTYWx0ZWRfX1iozHFnpXNGg
 8t4qVMD+7Z16mFh0SKTzj26dvdOoJf/BEFQPDtgxS8/2Wb+wQBHLFiSux0ElP9AM6iSQfAV9wUU
 99U6hKNfbev3jie0U6pAPdxCJKNMIYU=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b27d966 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=sEIGDQuvwczmMGLYZVQA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200039

On Sun, 20 Dec 2026 12:30:17 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> This fixes the boot-time ACLINT SSWI probe failure introduced when the
> aclint_mswi and aclint_sswi nodes were added without a status property
> alongside the IMSIC nodes.  Should this include:
>
>   Fixes: cc6371a7f519 ("riscv: dts: spacemit: k3: Replace incorrect CLINT node with ACLINT nodes")

Makes sense, the nodes and the K3 match in the SSWI driver both
arrived in v7.4-rc1:

Fixes: cc6371a7f519 ("riscv: dts: spacemit: k3: Replace incorrect CLINT node with ACLINT nodes")

Yixun, could you add the tag when applying? I will add it myself
if there is a v3.

Guodong
