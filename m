Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827808;
	b=IPAYxPJ42jLQvy98kz0S4I02GNpY9HG5YOJqrFS6CEYPHn5FJ3IFXz+R2/A8QqSYpDbz
	 O1fP2E2OT9tk2nE/SKDa4BOt6o+OQRQ7NE1iDBsPQIHZIvmz69zG9KD8b1Cp6XglEbr40
	 MWrlX205JvleNt2KtnPjw6eFXS4qPsl5H3wKKhmonW3iMLgTB7UIj5beqOieDs+s4Ean1
	 TCS4pdr//6oXwFABns6Maeapk03SlmMTD8AD28TXbbAABQ9BoIqZAw2C7c90MNvqzh1cw
	 WE929SYZ+IdW0eLMf5kfJJoN+uWMkEYB9GPSriZrIPYWmJpJNQzpz67SqxNgKfmRp+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=;
	b=q7MTzj3EtSc0PzCfMiRkUS50HWgDRaemaTLSUh2vfw9Js1/Y51TpIdYbO6kKLE40pU+Z
	 JnOk4rxeYKtWLQaShgdNY1iXdKPSN9mOT7qM4fCEC70++ZTFcKykgCVgoPv7yqHWngCPB
	 9RBTPYVN1TdW3rjJd+vD3Ij0MXhhsoI9eZW35Ab1WYOkqFgyBYEss+tFGQ5RhsHb+DquB
	 aKIlPVNFqOfbFjEhwa3bN1+qCOdLMmHLGQkqNEaCBfRvk6TyIHKxiW64W1edL4kuTUY1N
	 XqgtqsSUWcpfzl/fbvDDte97B4i1nD7fLxdGvQrY/7iYr3CSM7vtu69hskm1sdciFqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWKX1P1L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQnSPA++;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B68606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B68606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWKX1P1L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQnSPA++
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMTes045692
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:50:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=; b=FWKX1P1LJ+pLA8il
	p/ZQQWNkxonHTVWOGd3vdOWIDKaudFMWcsiu8utFOvdFeLndTb/qgLvp2asuiKfi
	Rn4p8s3djjh7Tm4nk2KwVp1N9vabwJFFO3wVJ2sI4RskV9bwwM57eRJ9flA9GYY6
	0/Y2IpaCcDaQkiBWzyE0hgJ2rJohEsxx4jUUXGJtTba2gBoDr54f6mhXs4bLpfaY
	c/mn/zLleVDRo4QeAFMmi5OrMKrru1Yzva98DKrnvCSKtWsSrpUU0NS0p/F4XTiK
	j4c5OAgdW27BbyCP+4O/YXMT2WXYXrJhbj5EtT2ivrVxkW1Kea6t3c1sLw+ITU54
	kK+rVw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqg4dx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:50:02 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a82728c30so23406985a.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827802; x=1797432602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=;
        b=kQnSPA++m0ssWeiaFm6E5esN4+hhiTUP0fUEsMsNqmehHCp4+4QHvDTUI/aGrC/7s9
         EqWQPh2MpvZbW9j5wrsmI4VFL1F/25BQ3GBaUJbB3a/UXF2pVcrSCT0Zl8xJNZp3Bf3c
         A+NZSL6iZ2t6GKi9hDY+aYs1OFPydMkzQQGB7KPonP7iftJ93pD5q+OC6IdjRFnLmSSt
         DWnQsJWN96DQkZCaZ4zUtHXjED1/1FEgNZnYaan0JMMfNGY9Jv1a0qQ0gzEeCkkhqj6a
         MZa9oRivHY39JkjFC8e/fAF7W51Zw2G+5LsiFFsW0auf7PqtYXutfviXglqJ2gQrBSiU
         1U9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827802; x=1797432602;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=;
        b=wR/uZU585Vc5ZaxzsFPrewLr+Fi0Fvq/7JoJrOD7h0ZPdbmP58pxtqXX9OZUOQ+Br9
         2fsC7/3f3nnbao4EnUO0hqxsSsCOhcuJjg0e3DhTFj1h4ZHEWmINraCRzde9U2HZLRCE
         Jp9jw15fGYb/Bon9t1RVzMt8YtJteM+P9udElpk2QEGpgWLZoW+4i8zhmQbOIgOBsayy
         aeZXrUV2sICHQ7t7De/9eysLKMSMvO5qmHApFAwDRb8DS/VDeo8Cxi7fDMCP6z+MRbUH
         H+d6AneNtuTSajpbJGvSu8n0ofF8/inCOOFxjrb60/A0fSUy45X0chUdLG7jH6WXExk5
         6Hzg==
X-Forwarded-Encrypted: i=1; AL+hErHYxOVtJbK6g8FuMtojSOgW9vK4Dfa2Xb9saaxdnq8OIJ0EPbee+ZVzGtq0ayNIRCrrMuG2/FPgzkwZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/N15cf/THQqau69qh1c+i887/21g9yB8H7c9DoaoTVuqREO60i
	2khB5NhJU7iov/zQ6O63enYv34akO5l5LfzvO0hwZT093d8I+S0Ly9p2OtERaDqt8sDb8Pce3Ww
	wYDrZiPRCvHHqml05zFH6ZhRfr6QFRqHJNFvZOFuB9L1P02xgtiEY63P83VhjzV3A
X-Gm-Gg: AZFdTZcC3pkcpULwB1/O3/fQFPGGMA2p/kOp6UiGTFRItOidY1VRTLggrwNlKnsreEw
	3s6yexDUdjbrZhtEvcfOVIVjDsemrzUciVxuCgl4wH2KlMpqSDp/kGkizVegC0yueVF+FMdN/zR
	sffM9i/3HKQdmoJacw4T9/e7MsAjMaDyEQoN+Muvi7wQfWtPKP1mZRrIHJg1FSea6MZSGbUogze
	S5k/repHctNGpSZK0sJ9BzyXnn0atp6BY5M/qDZi7YrNz/dOIn1hMkJGRtHt4+9vmNk8TYvIxZc
	JTbXqbpfsVV01LfSjBWpDLXrW2fu6hHl4Hm3knZYQ8ZNc747UlVOCAqzU4bPB78w6+LbGWc5Imh
	d1vtwttz+be5o2vllwRsiSSQ9IJJ6XEnHRNdWg7+1h57bUy4QCsl+CZ1uIzi65d/8v/ulmQ==
X-Received: by 2002:a05:620a:a8dc:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ac93f7322mr225384385a.3.1796827801574;
        Wed, 09 Dec 2026 06:50:01 -0800 (PST)
X-Received: by 2002:a05:620a:a8dc:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ac93f7322mr225378585a.3.1796827801017;
        Wed, 09 Dec 2026 06:50:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66640960sm763303a12.16.2026.12.09.06.49.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:49:59 -0800 (PST)
Message-ID: <8b5b86ee-eb13-40fe-8520-e2451945ef13@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:49:57 +0100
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
Subject: Re: [PATCH RESEND v6 3/3] arm64: dts: qcom: oneplus-kebab: new device
To: Frieder Hannenheim <git@fhannenheim.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Robert Oscilowski <drgitx@gmail.com>,
        Casey Connonly <casey.connolly@linaro.org>,
        =?UTF-8?Q?Jean-Fran=C3=A7ois_Bobier?= <jf.bobier@gmail.com>,
        phone-devel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-kebab_dts-v6-0-94aecc0b5bc5@fhannenheim.net>
 <20261207-kebab_dts-v6-3-94aecc0b5bc5@fhannenheim.net>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-kebab_dts-v6-3-94aecc0b5bc5@fhannenheim.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b196a9a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=OQN141zOAAAA:20 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8 a=WE8o4AYwAAAA:8
 a=EUspDBNiAAAA:8 a=0q0syt3hQrrWoPH5w1IA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22 a=6aV5INxNnvWGCTbEtcBN:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: 7cSETGEADJy4Ho0OJ_P0ff5Ur0OGIFC7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX7VMJTufEu9sa
 Vk6OwTEqPzHP7jNb5crZNXaMgq5ZLNvkf8g8jo6acnjLbBrfYU4traGcBJILuKG15fB/19KBrQk
 JZIDuR+v9rbjMGbQMSVTHrE9uazWQN4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX0kg1LaWmTEY2
 VU2JVDxpZT/FdCOhyXAOvZsv0pmMyTemNmV14M9ApmnVZOtc5uNpvvXc3K8KxCKvyJ8cDKgci8o
 PANY7nWuZYwvvqQdzH48NiJEr0WHj4YbBqAEDXnzkmU4w5EqBoKqHPrvH6+K+nylHURLwrVwQlQ
 SFSzhEi04ed9asAaPkA/9pWaWrWEVRxz3BYzmsVcbukLg8fTzOUh+bMnkuUYqOTkUyqy3XC9ej2
 pTJ9rOSGENcIoPwK+W1a/9idLfehxM63qeAXR58lZ1Osb2cHhZfNyPRG4tSe6HM/MlfUt/fIySY
 z3bwi8Tgb1nHvWt7SGGbadzliC4scI33VhDaheKYfBt5Sp0d9cFBGn3cwQdTwU2xXtPEEpJpKy7
 6rMk/ka+D6OuAs7ttLDqfpQcIUGUz0F8AWX1oM4QqaCNYEk/NrKU+vYhoD6X7LBvsV0ztHqd90f
 txwHFYgsza73P/pL5Ng==
X-Proofpoint-ORIG-GUID: 7cSETGEADJy4Ho0OJ_P0ff5Ur0OGIFC7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055

On 12/7/26 1:02 PM, Frieder Hannenheim wrote:
> Add initial device-tree for the OnePlus 8T. Downstream reference is [1].
> 
> [1] https://github.com/LineageOS/android_kernel_oneplus_sm8250/blob/lineage-23.2/arch/arm64/boot/dts/vendor/oplus/kona-kebab-overlay.dts
> 
> Co-developed-by: Robert Oscilowski <drgitx@gmail.com>
> Signed-off-by: Robert Oscilowski <drgitx@gmail.com>
> Co-developed-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
