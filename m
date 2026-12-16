Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425726;
	b=Asfrr+XVj+Rf3vtP2czg3aH9dz7Q3gpkVV55kdD4uzfZgYAggzbMLU9B5/Jq4uDP1TEr
	 P6Denbt0sxPYiyMhsN2J/Wq/amBYjPwdbURQ8Wu0X/ewzNxb9NVZBYsv/EjfB0QrhE92Q
	 cOyDRV+VSTRk9eIBpzfiX+gSEZQwo8p7NfpGNEof2WGSGg+4sVejpd1LsIRz+pPiSuKqv
	 UVIyfVa6EwjtLWnhZMJhwIzwF9ujQYCPreHiHkDJkPjsQ0OpfAITEnL8Q0XiItdLLg1Yd
	 HW0z4OcgcTpsQtTggb4oY2qCcNxelfyEjdzrlDUOCNBF6AXKi7TbOUIdUz8L7os7dZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Jml367VZELlvfH7CDF7K63bxKN3CqNIlPRbKxwRjP7I=;
	b=cLeMmv2To6lB1Xl3zXU5LB1LDiK/YBflwn8F0BHHXqZfBzr8YqXcr032PEztiXKC6lyy
	 dGWI9XB7VP60NsgsiCqxRENX5Ehk41CXejN8i9F/sKg8T+Oq98iYICe15HLZDIfn5Mry8
	 8PpShfZIh0fiuKWV6z9u4OFqfRyEVDFXmcnMIR/0b7C9vi06L+x3ZV0ilpJRY49tPO83o
	 h7Vw6GrnTYPZ1xWUR5XXxxX02tqci0CJ5STlAxGfrlDESQgI2KNhx8SgMmBIA6yiaEes3
	 gyWK91ohY25rx9zwlObLWsFDgRSlqVLKY3RvMZqicgThfnLrdbGZmSCj/wp5neTFAqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X6i9luzZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fizrg0oQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352B5606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 352B5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X6i9luzZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fizrg0oQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb44s1449709
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:55:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Jml367VZELlvfH7CDF7K63bxKN3CqNIlPRbKxwRjP7I=; b=X6i9luzZSzQIJJEo
	rctWpSPUSJRCdBJGBUg6uXLNqkmlCxbGlXMyXvBVha1r3mG2guE0Mu9TeF0Psd0M
	5nLtBPVDzcg8YmsWD0YJGZIG1dWFF8sN6pJE/oYokztOnHDS8g67PEU/BmVm/17s
	P9YWo5t9+ZCypDj7rsnMn64w9piEkfsqHWo1mchF5aJx977gT+rNT3HpJbQ+yYEQ
	StgazcQ7MmPROt9obwS3D6+QIFXgEg1K0Wo66sQIk+qWTkCBRo4wT/aHloaJeub3
	oSOmVcYqqiaA5xxbwtNj0l0NQ0+oz/f72ZZiRoLAfN2AJtkaq9SlE4H39jOghb2a
	sgAarg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70ej8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:55:25 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f4b82a5380so5158985ad.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425724; x=1798030524; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jml367VZELlvfH7CDF7K63bxKN3CqNIlPRbKxwRjP7I=;
        b=Fizrg0oQALBdEWsKJlallCcWzFedPPnoDNYXj2wn69EHC21boaaXiAUba0elRnTd3z
         UfT4OQMJ8cxZA30p/T4MTLtWaa5Yhh9HRqcoj6Y8Qe9rWiaRBjvbUPIKRp3tjdEdyczZ
         g7ycjslSMxCqSm93YQ9JmmsnN6/begGxOaKjMpUFxbjOWeJX5ieN9qH88MJb5oIBsD6j
         j5cKgRlbdxoUgcS7C7bS44hOdEhndZu/rlKN7Pqyl1oF6ZjyxI6PseVqdFmPSKUdeQWO
         WGJ8vvrhE6mC0p4OJyn8omZhlfDKNePN6lFBcnvbX2SgLjenR2r/inBzip3c3vADsMAn
         TRQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425724; x=1798030524;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jml367VZELlvfH7CDF7K63bxKN3CqNIlPRbKxwRjP7I=;
        b=cej0T13pfjwmwr8NYgJwNKLhg/8M2WTtNVFBm5CofKhbHz5Zx+c7G437TjwAqZ41IE
         lzMXlL47bCw5VQikglzDa67Zn7o79MQ/7VOHue2TbJfVgdpxTv4502jVYBHjLhDXK2YV
         lMPkAvyr1K+Xo3c7aQuSUbID1Br90mEfsKvKX3oIepQLo6bnstUMBGqjDLGimMgZhOct
         YApGkfmzeSQ84LL4FLfAC7xfXCQT+ayhW1xXoootYHd7goRkQf0SAFoCWVzWDWrRX2i7
         438/YcNOEU/27cVO0WyHcmTOtJgMgheQm1gUJHD8SMJBLXXqKs3caCxx36/DEMmUS9VF
         /mAw==
X-Forwarded-Encrypted: i=1; AL+hErG3deFenKkmJC5wSMeqiE3LkY03KeWA7LoThOrcEMhAIxwaCZ7A934CsLTZ/lkkj7bkbrNmZP8SvqsW@vger.kernel.org
X-Gm-Message-State: AB4q+uH7bbNWQdrA9yYyRpTn+KecYSIDORengP9beJ+/iTdl7O/3OYrp
	lCu/ivYkjHi43XSDm4GiI8teAJsEiUODE7I/3MzSB5zO1EnBCYUKYsCpCrekB3kL1iWPcSwzFzp
	kV+q5myl1DCb3HInSq+Ss8VegQ+LGshxtgwUsDjxDEF8dW/PE0JPn/eSXXnh/xMxv
X-Gm-Gg: AZFdTZd3ZfGl7ouTWPPb5Q5sueUYSCP7SVeHuvbCOQvWCvDRABu5BO6Xvt+UNwzQQdp
	uyyJKCsCTSG7hBERWhcddGm+DU3BWhNfms3LVecft0WwzD40ZaymXl3zLzbGYhU+HvjCQN/92hG
	Au6s+cmwSBcBWZLFrZjvvDQ6KDj2gt2yolV9LGzJRvmtTvlOqewrQCDI+NSUqWAm3fZ8HnfSSO/
	wn2sUI5tWJ22oR7e9hkI0rjAzzGHk21aH2yAw2RgkMQf5Zkwyl19NCM09xBdT9eg6J0uKkM2Sjx
	CQd04oq34NcPSqN1gMllEl5hx1ryRgILpaYv6e4t+p4E/TYBZM0UQV9HL+tYBxMg7G0qZ4Ox/Po
	IP8fzGAKTAMIe5r1SmLG4K5noZ5qLJeBIQ4vcBBU3RCLfAAqDVv9uXSq4NfkCMr9DIcKv/oAYDi
	ML5QfPrfeSpatYESZ2QkPCwfK4bMT3Qqp9lJsp6u/JpPwNqJ+YVc9wcLGKM/0HYICg9zt688CMb
	Xg=
X-Received: by 2002:a17:902:dac7:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f51f3518damr43272395ad.1.1797425724075;
        Wed, 16 Dec 2026 04:55:24 -0800 (PST)
X-Received: by 2002:a17:902:dac7:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f51f3518damr43271915ad.1.1797425723581;
        Wed, 16 Dec 2026 04:55:23 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf6be83sm2562158a12.16.2026.12.16.04.55.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:55:23 -0800 (PST)
Message-ID: <f62ed80a-3a88-457e-bd43-4b7d62712d76@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:25:18 +0530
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
Subject: Re: [PATCH] dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add compatible
 for Monaco SA7255P
To: Krzysztof Kozlowski <krzk@kernel.org>, Andi Shyti
 <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <3f3ac7b7b5fc2c1b096ef5670e7d2f61eabd6d82.1797397676.git.ninad.naik@oss.qualcomm.com>
 <4215f097-b0dd-452f-a064-f85461acab9b@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <4215f097-b0dd-452f-a064-f85461acab9b@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXxDLoBh8XEOBR
 2U9elmtCS93xBmNwxaFodwm8fk+pM3I5jwWO8Z2AbJtRXMvTvR/x9yrkx6m3KQ4vSK00c82Wpdp
 i4Opj+QcDt5F0egxE/HQ6t5PnHR40Kk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX5ZEwqDJ5QsEs
 pa7Bgdhw8xex4nVmCVFyzWZvVkHi+OwABP2e9Ufp1IXPxjWIkj1QA4iGNfYrCCL5yg4JVEFcn0R
 dXiRUCHC4JOAstEdaUUVYu+nuf/kfrr/nM6GoCQH5JohM6CBrP7W4AR/fDqTldWT2jXTJ8IhNo/
 25H+4mL+YyH8gHpDKiHRR/tRVtwWrMJXpFAyhJWsA0OUVy1tDMAVI3rQb05t4TQs7/PoU+IcTUL
 suda64h30TIVC0tN84p0CvsVsItwdvoZLV8ijhrGgfQVe/7Fl965g/f/G2dz+qRTn9BTQn+4Pg/
 741o1pPPUukj0NkNHZcFUT+/KBCabzmnp+io4An4DRE7B3f8aNADMXIpzEqMlL++eKnajHgv4Vc
 tadLLkc96LpP5BbN+4mxAKoxuHCyT3Iaqa9GzwOH63z16d6NdFdzB+6+7dyo3+osb23RkaUycMR
 EjfVW6SiX1PPVWP571Q==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b228a3d cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=EB_trRDZbl3c1btRtYgA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: fSTklfE0Yq4orkY0376h21WH8hGpoXrs
X-Proofpoint-GUID: fSTklfE0Yq4orkY0376h21WH8hGpoXrs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051



On 12/16/2026 1:23 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:48, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> Add compatible for SA7255P QUP GENI I2C controller, which is
>> compatible with SA8255P controller.
>>
> 
> 
> Here you explain briefly what is SA7255P, especially that "git grep -i
> monaco," gives zero.
> 
SA7255P is an automotive variant of the same die as QCS8300, where the
platform resources (clocks, regulators, interconnects) are managed by
firmware over SCMI instead of by Linux, like on SA8255P.

I will explain that in the commit message in v2, in terms of QCS8300
and without the Monaco name.

Thanks,
Ninad
> Best regards,
> Krzysztof

