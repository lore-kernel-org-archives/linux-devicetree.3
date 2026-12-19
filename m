Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679757;
	b=k9S9ZsYea69yPqzbBIGZtIl09PjKqZIBx8UwL0CFMF0OzLtTjKphvrmpCPcrlHGN6gLb
	 uRakhSNBm0D6YKaUOVUzKMsbDhRPh44qOsvkPJYgVYyl/F9GGxbEITYYZfY+/vvuoDemr
	 huzzA3wnwzX/acH0eRe5TFuKq50JEVomjKxhSSkrhfAQvFNBAk+2s51481BojqYqfNNpN
	 Ov3hVsRcYP0o+5oPo7AE0xFKqyY3UvTe3sYDbY2wIpg+ualn54INfeepczysDDTyF+9zZ
	 zAceGklE8UjvUK4shTvgsc96NMDtO7sBOAWvLJRZePlH3LBOuXyZX11mHxSIRZNS1qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=;
	b=XUFq8CwxE4uS0FBBnVbObz+GQ+t8y/xDv8+lAk5CHEOmnwXZYrVekYM4ImDArrr6mO4i
	 OHOpF8KS55T/W1G3JQ8i8gSzh7gJs5ohhmNhXJy40jEQ/fcLusbXsPUu+YjWWC1gwEdFg
	 jGgNgRR1SqJhQ+Z5JaAy7Vpr41KkxkOTcIV+ptOflzUIKVgZBIIlfKq6HVoNJPbYlfv1W
	 8QsjxLthQE/NNSrq4W0PbAnZCigkXalwq3KHRuph9dTFCIrBPqjEMEm3cxLZyTRPlm9eA
	 PYuQNq5rv6ntnbgrKTNSGGMX1VJRNFkUb/2hsFkjpIDDoIPMM6iBGJgeDsKbv9ZP3vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORqJrWsX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXaSBtMz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F3E606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F3E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORqJrWsX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXaSBtMz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uCHf3612713
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:29:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=; b=ORqJrWsXXMDaMie0
	kSnPOWeVWuEL0k0e8vcEXDuaiXeYdgW+oR0nAZ3gycR9avy/SxOTKJhKtJTPWpYs
	KEGanJ9apD+pYoMFkDu1+WC6VIPUujB56AiM0Z1RSqM/1RyeXYaa78GOM7NTp+ZQ
	0UFlpZyWh86SEasaHqXW7XU/Dmc2Yk/IoOSA1+fGv22UCU2sjMWdTFiz/tTScGKt
	niEoj4UAG51KYu3o+p77uKBE80ECwbWSBP8eU9n2eJOOGQjhlB3xJss4rXIGKZd6
	BFHdULWkf1zsDRNmpaBD5GRZakagXJvH4lN0wc6JRR7cpkjsuv8HGmqDw4IUp5pC
	ZhGhSg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8gs55-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:29:15 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e38b1d393so73676485a.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679755; x=1798284555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=;
        b=XXaSBtMzC8p7wLP3IOMngk+yHyhh4MkX7WBM2d0mAb9/DFndPDzFJBiPPCPR4unGn/
         X0+iLlATRi8r+DowaO6CEcEE8/RdV1kt8B06yM60Izovp4h8pCe1uGBJ8NvfMSS+jtRc
         ChLSBmggrKIgMDqnn7fhWWIPWqTPnIwbWE9scgk0BzqPa40Klp07oTjgJnrt94N/ednd
         asqSEFdWqYlQ23sT4dIk4XVRT3i+hbNjYyXqrR3N2nzOXqtf0jPbCxCm+yJvxxKbEV0N
         Oh7+jAxMYYDVrua7BOMcPr4eXkd8u4C4tMD1ZOeU918uZ6JR7pD8B/1dG/JfRV7M6j5N
         zGQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679755; x=1798284555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=;
        b=lPDsKl5kxcS9G673oMh5nAoPVPLdhXhKBW0PELKTKWrcxewHH5mHtsNxsEgcLC5hCP
         Fwgtv+HLCoxQVXCy0ClIiqZvPJfJJEPAHGXvFV1FPFWuPAAbsjnXBduvwcKsD4AmBn5U
         hXF7X6QA/wX9z/fHvX1tukuy6Tg1vDhXkqrMCDtfyJTpvE7PHr+toFtxoPl/xdnO+vE2
         xSXy6GW5I7usPlqPGu5mgQendmKBB1fnxNxyf0bWw3TKpsOfqpn3iQhCzMU5jTO6j4P7
         cK8vn3f6eMYs1NdVMSP5RjH4OkCDAviHCZz8eIAmXJ4fiEi+HPX1Uk7vBcnSWgBaxsWl
         WOxQ==
X-Forwarded-Encrypted: i=1; AL+hErGjZprGFT+3PHYhQARq/eonRuBznS9dnkFbvTYYjvUKOb8M4CbaIDO4Pt/UuPhSqNEn40kF8azkhznk@vger.kernel.org
X-Gm-Message-State: AB4q+uFulCwQ6ag2a7uXn8v+RZHiOXlOK0kb/AlCeMU9eajqGlUoZ6J/
	4NCtsnnwapd2wkYt7jztuxW6da4/5sDaRxXdJ0tHwrgiGndnNqY5QDPsSMeBKkKW9bZeW4YDJ7W
	klty4ahEXhAdnYJEK+Z6nvj3oZ233NFDp+FlVQ/FNrmO5oT7edhxpzZz3Rvq7S6L4
X-Gm-Gg: AZFdTZdFLUlksSXrUZLBdSbw+d77huBq/HqLNol5vdtqiboAMg+OfAWvXSDWNsfzHm7
	JbZ/auXqta5V3VPmlkS9aCY35HA8zDGGgouCGjRaP6kiGXzf6vBOgyANqbCLHLWsmpZNEKkgoJZ
	cuZiG45xlVtmx6iQywZrmx1+val1Vj+tfwJszqGdBoWnqoUM2SxGbX0GzBGUjgBCITt/AyabtCH
	YCAEvW8ecX1pPznXsfSa2gGTRKXTO2B0VeHgZ3uCHeOBNCeMOfdnGfSeWv5Z45NDoYGrNOK4nVB
	G806Gog6iCVctpKDfjP91093+GyhqN/d97IcpbEnlsOMUptl309/pouMXR3cMS41isbN1uSjxOU
	qCAldwkizkyFkGnOHAmRe1UfvmMxVWIrhTC/6wFLtODnhXDf8oOBTb0jQZJmEaSUA+qF0TVNH1Y
	a+JYPQVQ==
X-Received: by 2002:a05:620a:8c96:b0:94c:b836:6ba8 with SMTP id af79cd13be357-951da1e170amr245738485a.0.1797679754551;
        Sat, 19 Dec 2026 03:29:14 -0800 (PST)
X-Received: by 2002:a05:620a:8c96:b0:94c:b836:6ba8 with SMTP id af79cd13be357-951da1e170amr245735985a.0.1797679754139;
        Sat, 19 Dec 2026 03:29:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f618c5sm357453a12.9.2026.12.19.03.29.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:29:12 -0800 (PST)
Message-ID: <274f4eac-9d34-4694-b15a-2229bf58387d@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:29:09 +0100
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
Subject: Re: [PATCH v6 3/3] arm64: dts: qcom: talos-evk: enable ethernet node
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang
 <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
 <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 21kMUs2mMbXXY09uyCSzpXsdkpzWPEeO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXwIN6wys0qSxY
 fXFDsbhcGB55qy2T6oMZIMMiAvza/ytMv15HYp6SDVuuRFfDaFkcNUGceI/okbDnZC3O60XH+kn
 Kkcbh72FJJKclaYKAr7MlWoldyL6Ipk=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b266a8b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=bVJd_MHG0ZOnrdf6twAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: 21kMUs2mMbXXY09uyCSzpXsdkpzWPEeO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX6bkSBxEmo6TJ
 fYErTGGH/SC9NPJmlldD935XizoJD+mD2X7yGaAih/LuNGBlygnzS1uxr9IkRD/kgYm3qQER/gs
 nV0uc01yW9TMj8TQcBOazRqIRd09DoMuXtEhX1Umh9Fho+uFf+02L/OltU8Qr6xunfa1+Sq3r9O
 HXmH8FhzT0mfJtAEig+Nhu7kI5GF4QZkzPTlMaEpFKerPq6a/qlchzf7TgefaRFTZnxZlHKo/PY
 HnfZLVJ1/CSZbIZ2Rv1PoqI9jCy+4pmpIUkLppXppRHCRWUs5Glpy2woyZ33mawWv1FzgHtKUKx
 wP+0kOhxwDdPg+p959pQILJrWuDZaKihQqOkp7GIN6FKCgxEQEVBdpHNzJGfJskGIZKL0pljnwT
 I31AV+3UtGYdD5zlArClxWJx3bGX5veTktUCLsUsmchBP95ai6o2Be3zV/b3ECFa5fmPzHzZoPw
 rAWzGfqYvwOcQCutQxA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/18/26 5:52 PM, Mohd Ayaan Anwar wrote:
> Enable the Ethernet node on the Talos EVK board.
> Configure the RGMII PHY, its reset GPIO, and its interrupt.
> 
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> Changes since v5:
>  - Move PHY related pinctrl states to the PHY node.
>  - Roughly sort Ethernet pinctrl states by GPIO#.
>  - Use "ethernet-phy-id0022.1620" for the KSZ9031 PHY on this board.
> ---
>  arch/arm64/boot/dts/qcom/talos-evk.dts | 45 ++++++++++++++++++++++++++++++++++
>  1 file changed, 45 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts/qcom/talos-evk.dts
> index 2ec3710a227a..c95ed55eab6b 100644
> --- a/arch/arm64/boot/dts/qcom/talos-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
> @@ -112,6 +112,35 @@ vreg_v5p0_out: regulator-v5p0-out {
>  	};
>  };
>  
> +&ethernet {
> +	pinctrl-0 = <&ethernet_default>;
> +	pinctrl-names = "default";

Hmm.. my views from patch 2 are challenged :) is there no eth PPS
on this board? Would muxing that pin be wrong in principle?

Konrad
