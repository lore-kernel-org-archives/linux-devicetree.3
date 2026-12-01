Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141945;
	b=ByL3V+CwJaQRX0iW7rU9ORpbeZEYz8uF2k3Q6P49KY+lmro8syOfnpd9FYQw8QMdNf5n
	 ATAcfFVS4KB4oPbcupWU7+fbQ1SxxqrbA11fL/HKcJ7VSugZYsTYu+hck0UmNtNrEjZZm
	 lgy8qjEwfpQKe5N9oQ/n1Hk26GopGBKSN/JMN2EOL92AeReCczdehiR1ghXVFsTwmL/2V
	 nJtN5j4+reJUIN8r38AVzgBVR8avKCIAi7KfnZGmdYqLImO2SRsx08OY37MaYKhOgu5mz
	 n+hOp+x16PZNbdI1WDGUT5vuZ8DlfK1qjxJSDVP0sYyPnI11T2YDRVZXt+C6bbHLgwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=;
	b=Tn8LsLAmb4JteNCiG4pxH+8KhU9G+6wRT+WzaCmUaV0Wdb93IQ1BbFqIiM6gRHblRE4p
	 rMwHP/A3P7Nk0YcjH9jL/mmMaSlBN3OV5Aj6w+yU0/UN3DrXkRzQZSxghsJsOckPqOYL6
	 cS7A1oqDpFewjuYD6KNXPyGsAM6euLaIy7BiNVQ5MVCfFJfV+fFPghTO4NFT4DAAGaWGN
	 vxqEWMVWh6iBLkyhAiEoIzY5D4EKrD9mY5uivfFlrbxzTzXnSVvHLH8UHiGH7qqal9Ohr
	 iat9DmpjRnkcvHn3Lnl1QNP8nsoGIBemhuLtezUCLICa+2u0QcKowQ03Hir9RMKhGZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m55fQqOd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cIh+8mou;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE751606A331
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 16:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE751606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m55fQqOd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cIh+8mou
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7O821719900
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 16:19:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=; b=m55fQqOdALcyKCmT
	8pAmQzDronwmREfxwFUIC6//Stp7QTQptYElqXD/is/1vR7lsxQ8b+vRx8V//v0C
	m7m2h+5WToobQvNBAy+6YXKNkB961zuJzIOopS0qTtA3iGpBeivgk3eQsrfxPDPY
	nTpn5KXu9FOXqTIso6t9JGLuQPsyigMXbJ2GaO0VSS9R5PHgQRTukd2c+huT+yR6
	ydEBGr0mUxoesKESOvH3R6tAugQA+BJKJzfa117NQN7EFoDNMSH24dczLn2wNW2V
	eC06ONvM0Bzq2EfvJT7ZIHw8aUiajM38vZbKG4S884YiVad71nX3OAwVAgfSbsDj
	3ci5wA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg9x0v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 16:19:03 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92135a58c91so156404256d6.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 08:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796141943; x=1796746743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=;
        b=cIh+8mouiUtOQ33+pmjiT4h6KT0g7LBzEN1esOQc9iaQikuyfs6JRcFAWhI/QrKo1n
         N0cR0KGG+M6XLFowTOOd67F8yniMrQCg3RlOCbfqXj8o7mRFjiT93xXHzwmipG28IA3L
         HbB9y3ycBeX6pRICeRIHoJf0PA9FG5tRvn2jjZwwKFezIPlCe9nQrl7hW7osrhwrMSuQ
         QdbAr5rxjWlHsjLDjyep6OaZfe8mcpdxyvT3ObbuaIMkz9qe+DY0Joy1d+wUVwbpHArJ
         N/d7Uy/VXz/jUiDNJzyC+3qFdDbT/j0b9omavlulhtnNV0qoi7Al84+VYQIjoFYZ7Knx
         DwBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141943; x=1796746743;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=;
        b=yg4ks+ArtSsPuHnK+BLCRq0BDiEAI7avljY+RQ8srVWbEc+G0sj5v4U87FhRk/TlnJ
         Odadopl5exnI/kL24WmbHSoFwrk86yedc/4KpTMO7TTdyQSC3WJuGpBEE5ZmPJPXkJdx
         p5xlXNcHmZCzhNr9+2MAInFb+mRNvtktV7EfHNc7djORVH34HEkV8aQ+pyMia027pv3s
         e4drCNPvE1N5JRNk9I0+0L0yULYRmJ3zblrwI+wwegQulgl8FsMtV/X83EB4Ih3LbhDd
         grOecvg5tUwiNlM6oaJLMSEWdkt57nSwS3zMvStEbvOy+Wve0ZZtRdwQY4paBiaaLdX0
         uG+Q==
X-Forwarded-Encrypted: i=1; AL+hErETCXZUXP+85HP1JWA9f7yzAjjm7kO5WCrFNf4RV4ZyvO6q5iKHspsemw2T3EWigvQEpZaMancJrEZb@vger.kernel.org
X-Gm-Message-State: APuU4Z9Y6WsQyiIDuXZEyTR2ZO21UwPcyey9RdfNUbPWYh8msg/HStAR
	JMQFLfgjaBAcIOmwDJbsoUerkJKtPwUuLGUWoHSyg2fAebG0tkFZEBY8x++E3qf6mXgBW6933md
	gzBa9EdXameWMFxBwQr5eX4VNz8WRYgL/uAIiRU3WV5a1Lqs5EgwNpuMnfvU2jsl2
X-Gm-Gg: AZFdTZeY5fdNrfkAQCK9hLFw9p9ljQyUPV4LVbzJwOza9DG5rMktJ6bUnLesYWWY92V
	IWnS2HxdqkO8ne0oufFlNI2kQcDHxIDkL96c28M6rvWoFS62o7eNU3aRZ5KlZjeyXZHPWf8FhLD
	IW+owSRcjc6AU9KKsQEET1x8rJ9/Y3Fw/TryzkY7guMbKYQ4ap9B+guUPgIf43oEK9FYDBPmh3Q
	HTgN5ob06qdAx/7nNuxah5SurxjtiYS8gpBkOlthXtpVJfbakedeyueooEI2SgfFuPlqlfoey/u
	IFflu1BoRzD6H9bV6fziWs1BUgpCDTCBNezr11MfHCKne4B0ild7EaaN5pZZ8Mp9EOWdLQLNrk6
	qp6VQsSOHJEeGRP10JG7i27+ZvPhRh9yUUN3XBxSMho1W9w6vPL2t3DWM6xtUStNR/nXNeKEjRq
	1lcbWJCq0aW8Dpk+AqANJ7WTelGwKKOsgI0A==
X-Received: by 2002:a05:620a:6013:b0:93c:c96c:a5a8 with SMTP id af79cd13be357-949bab3f274mr6755465685a.53.1796141943026;
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
X-Received: by 2002:a05:620a:6013:b0:93c:c96c:a5a8 with SMTP id af79cd13be357-949bab3f274mr6755459885a.53.1796141942421;
        Tue, 01 Dec 2026 08:19:02 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38319asm2867169085a.16.2026.12.01.08.18.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:19:02 -0800 (PST)
Message-ID: <001f1f92-df18-4cd8-a08a-00ecb91482e8@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:18:57 +0100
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
Subject: Re: [PATCH 1/4] thermal/of: Add thermal_zone_get_zone_by_node() API
To: manivannan.sadhasivam@oss.qualcomm.com,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-1-b93a9feae156@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261125-glymur-thermal-fix-v1-1-b93a9feae156@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 9A2RjKn8T9TR9ZsK3CFPnBnw736r7YwT
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ef377 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=D1S0m3lUjtf2td8vFFAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX7amTThbd0pJ7
 DtlEAXpaaIGKGqlNgTr5SgstLu/2/QLUbOujq8hBY7RixY3mhg2fclSRma9UjNlRH25jDKK376U
 PDP62LOgENnDEvIOe3etRa5be7aqgo4KB1PKF4clWDNVUz4g3llb6ExqlmHX2u2VolSVdNqBLbw
 DiQ9tjWke3TK5Vk5iwyBDxWDbPkYPuUStE03ElujYYgjGwN/aqJbOTRoB3lqBKRrM0z8Iq3SsYN
 etbm6myP/p56l+C6YMphu61pFDIfF4otdBCjQCju9rzmEVdg7o/4ke9P9MphPQjGWwE4t7XNCjt
 1JLmAkDrboxB+LiN9OIY+7Nl3IxPVCJ5biOc/WGXk/96Suz5nJ2ME7/8NusT7iLlk3wIjNFtm5S
 3dmLtqp3aAOURX9XxxNks3GpG6IDMFH4CBiJQm2xeiKzlF9eNsATtT/t8Xbhlq1c+0bukv/s35t
 gob+vBh6js0U7Rrv85Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX7D41rIM6APgA
 xyf6+1QX6Scb227x89nMoEHWBcVcg6aChQaw8ijg0ws8h+l0C0IwqUQe7GnD92UkfDQCcPJRPBH
 HF+3QpcdElhPyBeSVLHCr+k01/g+pY0=
X-Proofpoint-GUID: 9A2RjKn8T9TR9ZsK3CFPnBnw736r7YwT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010064



Le 25/11/2026 à 11:17, Manivannan Sadhasivam via B4 Relay a écrit :
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Add an API to allow the drivers to get a registered thermal zone from OF
> node.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>   drivers/thermal/thermal_of.c | 21 +++++++++++++++++++++
>   include/linux/thermal.h      |  8 ++++++++
>   2 files changed, 29 insertions(+)
> 
> diff --git a/drivers/thermal/thermal_of.c b/drivers/thermal/thermal_of.c
> index 9e96fb1b033e..e38f67c19c8e 100644
> --- a/drivers/thermal/thermal_of.c
> +++ b/drivers/thermal/thermal_of.c
> @@ -530,6 +530,27 @@ void devm_thermal_of_zone_unregister(struct device *dev, struct thermal_zone_dev
>   }
>   EXPORT_SYMBOL_GPL(devm_thermal_of_zone_unregister);
>   
> +/**
> + * thermal_zone_get_zone_by_node() - get a registered zone from its OF node
> + * @np: device tree node of the thermal zone
> + *
> + * Thermal zones described in the device tree are registered using the name
> + * of their device tree node, so resolve @np to its registered thermal zone
> + * by that name.
> + *
> + * Return: a valid thermal zone on success, an ERR_PTR otherwise (-EINVAL for
> + * an invalid argument, -ENODEV if no zone matches @np and -EEXIST if the name
> + * is not unique).
> + */
> +struct thermal_zone_device *thermal_zone_get_zone_by_node(struct device_node *np)
> +{
> +	if (!np)
> +		return ERR_PTR(-EINVAL);
> +
> +	return thermal_zone_get_zone_by_name(np->name);
> +}
> +EXPORT_SYMBOL_GPL(thermal_zone_get_zone_by_node);

I don't think it is worth to add a new function for that as you can 
directly call thermal_zone_get_zone_by_name()

