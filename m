Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304576;
	b=gI4ZUWnzjWDR0WJDTH0a9Nq3lqJfe5r4xXxDtdK7YPBKOSgnd3KmbYJGAhokcc7hhvtw
	 X0b0zbaiae7oJxbMiKmA7UVCKsZOYfW8+TVcD72vd+aOOpOZ0XMZC3I3QPACnhFe5A0Cn
	 eWapuWkWMqrIrD7A78uCZ3ikoCk9MUnme06gFwTxl5CX30ScJbfE6IUt2uWhRklHm7YFl
	 GGbXlAa5dWEdzYmwxEfz1WHJu9aLImn9+QqAOmjgo8HgtQmsIJ3cegKaAWCTHfgxs8cK4
	 Hi4snTo0+1H/jk1BFQFptTf4I5CYFyL08HGwG0Ob6izoOOzKZ/gDqVIvDHSqO3GKHzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304576;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=;
	b=ORTQmtqgbmB4xArYmlR8hXbFQwclG8qcuPLnZKkyfNYNJQCtDazfJp/7I5HKN3NerZoa
	 Te1ToSmCVH+SJNu/h9rF3931qJwvrpY6yjQ/3uoVRwo2pucPW/I+Yrj3Dn4H46vzLB74m
	 izvcXHqw7v0sKUSHaz5M2Ebx8MAZX2RxmJjO/a2ILGveYqPZI9k6n6CEpRFFwwma+bBLO
	 os8AtdhcBousZXfspIpDyg1bMivchxRzbBHPAA1XwVaxnykSnKL1mMaOXvLEVTqa2OJtf
	 6D8gk3p1Z6S0dpYeLE50QugCEY1ZXwU5dXRPb/kQRJcH6keVjpRGfDdoBOeb5I/0xSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7C2p5KJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFKERHCO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFFD606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFFD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7C2p5KJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFKERHCO
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGSLY757120
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:29:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=; b=N7C2p5KJ+1Q6FpSw
	WH07QzcqTwh2CQ4xqvzeOQysJ2C+ri7TqUzI8dj4ac/2I8mWki61VepT5U/ZC/7U
	fqtcFZDUxrgtiBS1LRt0F0twlqz2o5QA1TmAoQZsyO9dUUJ4MNdGgYkkBZXTRU48
	mjP8XQuhT88cc0+eE01qeWpUOXUpJ4TZ3t+BmQPLMr0OTCHUubS3EbshV0uumhwa
	+GwzALr/dYakO8yL2Sb2K1NgtBLTFOcCPQNeRqgsnqFVfTVszF6ZcbvZ8+jzXnWF
	bkWXA37B06O4cDbN0yxXZVvNLeeQc8MuVc4Mt5Dm6/IjhxnUMpb6n4b5GPc2T63z
	37MKqg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhusn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:29:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495e11a684so83418785a.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304574; x=1796909374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=;
        b=GFKERHCO8an12gRuaD94k6kvNGyDe/27ezjM3iYGIMmf0c1GglgbotWcl6NX+B5/dx
         o9/l0yGHktcTt4rzLA95kySzavl9cgjcdxwt418PC9hBBAL5x5IbquXbIb4IsjyB0A5I
         QZHQjzrmL2aPBP0nbYyknmna1igiEVzeGX/IaltmJgMHMe7PG3eVUnuJGX0lZ01+8TyS
         mAwJqN9HTo68eeBPAQ0Q06lY30zDCdMgVYNrRJKlqeuTzhkhEB9+EdkjOLS4eDDJ720Q
         rvd/67sbYvYz/kDcZlIJzohhNniSAnbarwD3LB+lIqRxvTcg6xCS1uk0JySopz74gxns
         tQJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304574; x=1796909374;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=;
        b=z5k7oEbnV6LGcOxEASlM/1BsrI3NqBZT69jtszvsJ2T+1XOxffD1N24yw8tIEaejSX
         mowxo2g1z4sv3+rZ9U3Xpb5KQykQ29OEgkkiNHtQBYfuz5Iw1UtkQ6SSZ89s0AO4Tsui
         0XDJQhU8MEwYupW+uDxa5SpImogV87Rd9YVovoeVQjC+xWq2mT+ChsgvOAUk6TK2+yKS
         6SJfo6cVSYPvTDq5HARbtBPPuWArLhUI6ijYA2mxEcWQQglIZG4cHilhPoUaPB6P0v8z
         b0XEPlWL347WRi/xhEJ7aj7wmzoc7m3gbW6EGZfYEsoZR8eZiWXHvNn8KWuk8TKjXAMr
         pFwQ==
X-Forwarded-Encrypted: i=1; AL+hErEIOyRbP7AV2pvU4cgrufiLICy/zOXPxi63fROeQCGX5ZAIeSgZPgFFfQc94stGwlqOBhPXsosRikfx@vger.kernel.org
X-Gm-Message-State: APuU4Z/VKvW7ggxFYi3DZmwKycU0iHVJAvZHLtlwrOwK7lbwg8pQ366z
	kTAaZjogQ6wLxz7ogNzCI9CVQHgbUkxmIAQTESBUIc9WS+R/Lnmlw33fQWm8hbGyClLEiMK/76b
	p1BAutebM5+IcFcdxI50lGqSGMhq4IaxQ6/D+vb1bXOf3ySLJ6/2G1nhqD+DMo9rA
X-Gm-Gg: AZFdTZfYjwe8eMbP+85/LU45nwpnUGySrCm3MkNxQhUfbOwIIc7zojJjvWGWuRhMXIA
	1LYRc4Y8qIvixbYgjhrcAPN+lvbnZqxS3BxQTRZWHun1ppqZhaAsWvGUvjzEIo7+LBHeliQiHRA
	JuR3PUIXiHQpKhiWRhWP7T/TxEEC+pqEhHqn/2tZ9qJcuxJ4QvqiSNPeQYoOqqmDxSU1i6T2zUB
	vnTjqWud7WejtSF0c/rQtT7qSVycVJfphZGgLMeswq9PivV5vRUoL7d1T1V4G+QwO4lL915I75Z
	VdIxZydrV1UfgOpRJHgKy2LMWnnznhFbTwNyiacClb1Xs+fBzJD0QxvhNgjWQhZ3EORXcyy2wy/
	WWm4BiaBUX2tk14Oi2spOzRbk4TQzLGYTt7QQVUNEQJRLq3oQiHPYAkr07NAEoyi/0hlvyA==
X-Received: by 2002:a05:620a:1230:b0:939:8148:1e3d with SMTP id af79cd13be357-94a745a86b8mr286770485a.2.1796304573786;
        Thu, 03 Dec 2026 05:29:33 -0800 (PST)
X-Received: by 2002:a05:620a:1230:b0:939:8148:1e3d with SMTP id af79cd13be357-94a745a86b8mr286763385a.2.1796304573154;
        Thu, 03 Dec 2026 05:29:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm17621720a12.4.2026.12.03.05.29.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:32 -0800 (PST)
Message-ID: <2d098e6f-fff8-446d-ad97-586cccddf70d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:28 +0100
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
Subject: Re: [PATCH v27 08/10] arm64: dts: qcom: Add psci reboot-modes for
 lemans boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261029-arm-psci-system_reset2-vendor-reboots-v27-0-fa4b3ff1359b@oss.qualcomm.com>
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-8-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-8-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX0r0G3pib0ZkD
 x+4gEQQ6gJRW6g0nJOST0o8VG8MtzcASPahhnrTmCzKkictrk2gsIRw0LLc8NQj/FxJXwI2n3jF
 7RPvFj2aGpk/TBjkGOeBQ0Z6zDNP1fTtmw47mpzeK3nlkpYZlBYusjIvjgcpgKjsd3SVqEt/5nZ
 RpBAcozOdWll0QC1GZdLFN9zHz0NZW8SsyK8cWNaC2c2PxTrIvqsOe6hGJ4jf9oYEtbzvxPfGE0
 v82b7Br2hH3sh8AfeYI39velYf/EZwh6A1afuyRJ8Y0F7MwDMrtYJzO37dvzp516Men7mvGwUpI
 bcz+5BPY9vb3pAhxQBT5JTvQJvJZfTXltQAaIR34FoWLpL2vTBOSAkEvtzukvQMhHWBygUiR/zn
 1IJtLGtD2USzw04F4nO4x9ppzxjTiI2qdRkKfkG9wB+9PeF+A63CEljQTpaqeK/ofVEMEaefg1y
 iwQY7d0QJlNOSS8CA/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX5Hehsc9p0dwD
 WQDivSUAP9bTLPOK3UkKHa/vhX5AVSCMMvHS46WnLqfZgPeBO80ebmSetL+HBIF7glR5tsery1W
 Ovr1Xz3MYVJBmSCGNe8mR47EncoCrWc=
X-Proofpoint-GUID: zD1zTrZCV2jCIFQhEljRrRP5LLTR-uq3
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b116ebe cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: zD1zTrZCV2jCIFQhEljRrRP5LLTR-uq3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for lemans-evk and
> lemans-ride-common(sa8775p-ride, sa8775p-ride-r3, qcs9100-ride,
> qcs9100-ride-r3) for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
