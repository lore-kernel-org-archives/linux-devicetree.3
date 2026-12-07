Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680821;
	b=Qv1f4NhkgP5sQvqgttZKxikQyS1As3DSnXKhPYyBEheSz6BvQOrmmCnqIKa7USrh9I5x
	 LxxjC+HfP4lxPSfnWjqzcRdnVFSYvXr420NgE1TnajhcP3Ms25MhAV1h8+kC3LIDTI5G8
	 ax8nZ3AVqYmXAWWTzovI3bgyYCsJEwLRtp6woI8WZtWLTEOozApC8LARUOtieJ8+pAo0y
	 FM0nnYdlFseOxIpRiRlKhGNdqEXsv+dEPrtOqx5tfUmL7rNUjx2OHPCRx+4jlq0CaDMPa
	 +bF6RTK6GpuBGHijjJ266pNVdAWsM36+lN27wlitw5iOs6qG+RqzOdlTvn1oh6LTNRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680821;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JrjwOjEE+QG8MLeUEOPlyF5YrnpEOMIOzC3Aw/oMXhs=;
	b=MANhwYfSb/G4appHFVtA1RPbTXuAcm2noxJbpLbXssbD2DlpBMCZcNJOilJfOwAdjCzQ
	 54RqJbWM5bEGAm1/Vf1uhZoZvaiQREFNE9u0n5i9aJbYDAnREzPQYttnqYbqRmDdiEeTo
	 ritIyT0euQruZvAg40v//bElnJxhZB3y8c4OOKxxTmuiL/hYVyTviuUL7Mwa0V0/YyIMR
	 BOgUItqy+0kaDqyrHzc+9Rs7kG2OgKXytcWjAuOcrXaJBWsBbcmjzCEuGnB/J5Vqq80Fh
	 Ld6Hnp9SSN9U80SFhaDjZyGvIkjW3q1rp9EIlkNxqvy6iZ40nvFD5U6A/m2PsyABqUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MjU2QOp+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CsRKlbiu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78F2606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 22:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C78F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MjU2QOp+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CsRKlbiu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7L3KcZ1400469
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 22:00:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JrjwOjEE+QG8MLeUEOPlyF5YrnpEOMIOzC3Aw/oMXhs=; b=MjU2QOp+Z1gO9IQw
	3Gd0DXGLywQyx9fpUQX+9su5Iv/+RqKYkf38vCJPecvd2UsvGOZTeg4QJfLWNwio
	glmcSAPuQ3PwQfOXfZP9dlqTT0YMRDhAsEaje8rdGNsMQCFig3kMMjixLFk7tE4X
	neTrxNREf2tYG5RGdqJbeTloJulDgMI4TI17jUv/4qNxOmYAzxdFaZwghCNKIXtp
	6pzMzWPu78/R8kYgeh/+06Q7RrC/nO8YQHHNwk2M010Ln4MQ6JZEPluGYUs+zUIs
	BMnnhVBp9nMJ/og3ntg3pE3o0jlJp7KA9oJY1fJ7rthkppBbq8G6lELF5iuNmsm5
	nvhX2A==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt321k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 22:00:19 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-990c957f129so243569241.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 14:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796680819; x=1797285619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JrjwOjEE+QG8MLeUEOPlyF5YrnpEOMIOzC3Aw/oMXhs=;
        b=CsRKlbiuE8jhOQk1PZUf+N7xTpcj/0Ru/Tv1xcgiErUZn5t9Zac9FzXY5MzPDJ62wX
         2zbz3OFh+3UTsiWYWowhQ7o/pZBFDxbzRtvjb6dPYSIfVfamp5YnRn1CfNVRe94nlMas
         YAnx5zoHXTpvIW73zYNtyyQqPkCItoWGKO8lx8rDLyQxHicMaYsvz8f7eMlEQwc9BMhH
         hs7z5VEBbNxLRZoxNkg5GooJY8rUAdWS5v+pfguDo7ZfBNhkjyYDKMuzjasedTfOuT37
         +wQOXMXhPL81QAgITcxoU65vvtsxcDXqrYYWQNkHWgiu8ReP5W1MLi9090To2Jo8gFix
         QEyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680819; x=1797285619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JrjwOjEE+QG8MLeUEOPlyF5YrnpEOMIOzC3Aw/oMXhs=;
        b=P7eZO8hPxGwUBQq+cDQT8fQ5qB2GAlZiS19d1EvGh35sgTBi67508vQVPLmrdZKtso
         XVc1GKvXB4wuQwLz939asu9XimqjFfdIUI6tPcgl5cTv62AcD3muwVJINVwHhUD12UNR
         K3ybnEvOX7sI659tA0BnjueLYsG66Y575zr+g2mkjO/sleUn5ZNqzF4qm+ctWr83neHh
         Z3vJJZMdY3NNPs4jIGLdPyZIMwLrT9fO7Lu2R0dB1b03dHtSSomy4sE2SYKjL4Ud591g
         gOmTIr7CptLylrA8mhxSE3KB1LZr5x3gpDvq3i6Y3mnA7/3hIcT5CSt4XAM2LJzKL/oZ
         Akfg==
X-Forwarded-Encrypted: i=1; AL+hErH6g8Q+0KNH9c96yGlh0VX7aj/vOSvFA7VSxgPCpvk7bnTwIvKU0LlQ3U4E4SB6FYpf0LYrHrqDFWNy@vger.kernel.org
X-Gm-Message-State: AB4q+uHu2W4iW2z33cPFMpvv20AP+L3lD6iYRiomlkSl/foyZlveM06J
	ZDErP43KYiL5NzCMb9l4ENjL9mRm/GXW2i1UohFLexEiTSJb3Kar290zGmb4/zb7LfTQW5QSkov
	0eHObeOa8kx3FBMQgx14yiOiYWu4ajQ8nNxEn27gn1Kcld7p80vlqC8CjFRcKqULA
X-Gm-Gg: AZFdTZczFJ/CEDWaPJJk6D0bXzGaZeEez02h3eSVOm5jYLvuEyp/KCapbPJ3eQYqXiK
	dS/eqKGGaoY+n7E5bR1iHJrFwaZ+/1oKl4cJ7Qyi8GClbYgcLMJ4P3eDhAJv0xouqywQW8rKC1M
	Ej5SJ+/0mfB/7qXbCzBYPgZ1OC+f0TziMy2eSSMGMjfhONucpvLzn/ZJHRNX9wAFtowYadSqR1N
	40EFO/qwqSAnmbBCDcG6GC4o+LPLdpHhcVOWg5K0hWCTyQCDfMplLcz8CZajaKOXo9Yb6rvFy9b
	LvICTjDJMbSj03ldDaXo2IwcqpiI7vCxbl740zh/41IdeFD0nSvdIz1nQ2XSSuCUGJUB/F2cExM
	AClS5Kt7duMpZAfYW3X64ralDr2oaebu4bkhPDmS0VF5XnwwwMUIH74/f1yPZrWMwPLl4HqOTc6
	KaHK2/zV0TTyavuCWPrN97DUeCZo5DZ1cF/A==
X-Received: by 2002:a05:6102:290b:b0:7d2:7c63:5a12 with SMTP id ada2fe7eead31-7db31914d4amr648328137.41.1796680818914;
        Mon, 07 Dec 2026 14:00:18 -0800 (PST)
X-Received: by 2002:a05:6102:290b:b0:7d2:7c63:5a12 with SMTP id ada2fe7eead31-7db31914d4amr648298137.41.1796680818312;
        Mon, 07 Dec 2026 14:00:18 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:959e:9be1:6523:696a? ([2a05:6e02:1041:c10:959e:9be1:6523:696a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm26579069f8f.24.2026.12.07.14.00.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:00:17 -0800 (PST)
Message-ID: <34a60033-cf65-4d7e-a21e-ac3a72129959@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 23:00:16 +0100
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
Subject: Re: [PATCH 0/4] Add RK3308 TSADC support
To: Christopher Hoover <ch@murgatroid.com>, Heiko Stuebner <heiko@sntech.de>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
References: <20261130060147.4048953-1-ch@murgatroid.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261130060147.4048953-1-ch@murgatroid.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX5faY1ePhfek7
 EChBP00vq3aIMVHOubs0IoddH+R1hEp8RhtEFFUojK772a5hSybCCPyU/zEyqLmCUFiDI2mmKGs
 gyBc/teP18OFR70EvjhJ8FaaHHyGb34=
X-Proofpoint-GUID: 2fkCMXyLPkYFZABphwzhx6MmQGQ0Lrjb
X-Proofpoint-ORIG-GUID: 2fkCMXyLPkYFZABphwzhx6MmQGQ0Lrjb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX8ajzdCmM6+KX
 GBrC03puKpNdjttzpCAUgmn1FjwNSKmctf2DvuOJOLehMJqgSKEEScIJdgdtugnbv8k+nK0w6S/
 BacgvxxnQr3akh28h4d6NFLuMXfnDmCYZvKkQu916wJAy02uB0Xq9pVfevFkjgf4i2pHiN4fpSZ
 wIovE+/nOmOKdBBtRQPd5C+5QxdJAolhgszXzlrXXepV/JPYOWDir1Dr/LeFCf0FBGTvACp9gI1
 sriuSMH1+j0vWTH76tm+mfdPflL6cW33Wel03zoj98JMJkZVoFP62TUdZobD4S61u4enPd+aae/
 zHz7W3Nrg/XWbvZUt6TFVVo98vORwi7S1XcdU3v4/3MMnKVce+P2/RDvzQyKfRzf+h8JRub8R55
 wjlw5vmcq2Aqlp2y3zUYN9IrNRbiVr4GKXQ902pecbJkXdUjHuGHlxSY3ObrCBUii8AU/CgvQsi
 5oud579krTG4pRfP/+w==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b172c73 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=eIi_Q0kqzExiAt-39d0A:9
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070077

On 11/30/26 07:01, Christopher Hoover wrote:
> The RK3308 TSADC is not supported upstream: there is no compatible, no
> driver data and no node in rk3308.dtsi.  It is an RK3328-style TSADC
> with two channels (channel 0 logic, channel 1 CPU), as in the Rockchip
> vendor kernel.
> 
> Patch 1 adds the compatible to the binding, patch 2 the driver data,
> patch 3 the TSADC node (disabled) and thermal zones to rk3308.dtsi,
> patch 4 enables the TSADC on the Radxa ROCK Pi S.  Patches 1 and 2 are
> for the thermal tree, patches 3 and 4 for the Rockchip tree.
> 
> Tested on a Radxa ROCK Pi S V1.3 (RK3308) running 6.18 with patch 2 and
> an equivalent TSADC node and critical trips in a board DTS: both
> channels read, in daily use.  The passive trips and the cpu0 cooling
> map were not exercised.  The RK3308B variant is not covered.
> 
> dt_binding_check (rockchip-thermal.yaml) and dtbs_check (rk3308-evb,
> rk3308-rock-pi-s) report nothing for these changes; checkpatch --strict
> is clean.
> 
> Christopher Hoover (4):
>    dt-bindings: rockchip-thermal: Add RK3308 compatible
>    thermal/drivers/rockchip: Support RK3308 SoC in the thermal driver
>    arm64: dts: rockchip: Add TSADC and thermal zones to rk3308
>    arm64: dts: rockchip: Enable the TSADC on rk3308-rock-pi-s
> 
>   .../bindings/thermal/rockchip-thermal.yaml    |  1 +
>   .../boot/dts/rockchip/rk3308-rock-pi-s.dts    |  4 ++
>   arch/arm64/boot/dts/rockchip/rk3308.dtsi      | 70 +++++++++++++++++++
>   drivers/thermal/rockchip_thermal.c            | 26 +++++++
>   4 files changed, 101 insertions(+)
> 
Applied patch 1 & 2

Thanks !
