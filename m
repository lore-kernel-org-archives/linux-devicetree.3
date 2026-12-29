Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543132;
	b=jhT0Adu7TsriKPTAexzIsVG6hCc4Tm/uTLbbAxoxtXYzwpgA1sud1K8WT9xHynjh1X32
	 pSoDu9uUfLFFgJCsNNYUM27eAfQ1fa5eO48LKWNEYgkz1yHkL+mYAsIrDKGpFwopEgOIo
	 VmXs9HqcyTjl7aZJyGfo1kiUYo9woeyDyXPpbuBKUjSh5JaDac31fPQjf0Qzowr3fxciN
	 +RUmUeOTD/sWTigZUQdw8Rm401OgxfbMiuE6y15BhAer0NcNo8TrpEbzg5DO0AFb4nYnZ
	 h3wejO24pji7GeAjBUwO6NWy5eeAMcKHlMCKvIZzNfnVbJp5YRKMat2yxinTAfGgaXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LoqMVEEnnPntL9RA+FxLGVT8YWyyZC3oQirFUxzsGTA=;
	b=iKaXxIgckMN3ZU4CgVfi7ClfnQGt4iXCvWRSphiCM59B709RTpzOtRBhwvCRZaNBkN7d
	 33TtZdBw/HbVYmOmjKg9BkuC7NIMGOHchHQqoDB1vHkFDBAUuaz7RA3E6WPEbQPTQBHk8
	 3RGgVQ/YQUQBkDt8EZkvBfI9TnQIkEcnl46qomaFAfdTrpHcUPJouHbEEvsrRX/3Ir4QK
	 20P3Tsw1k7kBzj19t6P0zNxjD2OxoWfavpoKAzB0CkmOXtFCR+WauOLrdUHdKSoSLqrSo
	 rfa3SLbRf5MFJmeuSbZ8khnYUoftOgUA/vshCD/MvXVmjs7G9Z3GfWk3XCFe/yOlrzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=It4nUOx6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kndCjDcX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCA1606A682
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CCA1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=It4nUOx6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kndCjDcX
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kQqR3492363
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:18:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LoqMVEEnnPntL9RA+FxLGVT8YWyyZC3oQirFUxzsGTA=; b=It4nUOx6hondvsjs
	KXFTOhjorH/eSiqp+3X5AkXhSf/rrW334Ft9tVUKUCzXXjVJR0Cpmb0WlxLsN4du
	m1Vuz76a6YZvx3GMwc25Dtl/6LKwKV5o5wovdJtkvgJPMkSjSzPwF1O1kgcy/fVs
	4WlEJDf/arVq+TJqYgLhrt/tmv9ecaMl2jJRQHdO9SzvINmvS5iB3zbmNIgBtEJG
	ULOKm78+iGMhGSSqj1BI2Ympq396IJA+mLvuSmF5BNw56Lt0Su5+e6Lh6SI+4snN
	f6Xnquhc/xo/0Z1gSKcQyqcNF+uD1fp2ZXCBd6r+HbaOMlYBl4rbTnGpJTvGuSs7
	E9SQYw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justrb3su-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:18:50 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f72c98ec39so61167455ad.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 03:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798543129; x=1799147929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LoqMVEEnnPntL9RA+FxLGVT8YWyyZC3oQirFUxzsGTA=;
        b=kndCjDcXTjVV2LsD5L2UzvJ0O/UyPcVRsYvTrgZfg+3cnq4BM55DsdcT5lBw4ApwFT
         FsfjqOVhxedacY2CIj8Ty9IGcgEdavKDAKG3Rc4f3stc7GA4EZblrYrBQRGHYRHJRYvd
         per5a6HDtXuIp6okTOzkbgcB7zNnC30XiZjv9Ie/kzMl9hSLg+AuPt9P1J9zvedvyzOF
         /YSIBh4aqFwL0Tqo/o9efHEIR088hf6mPBEf3knhr4y2oU/3r6u8388BQorZpw6DEzEv
         eJiZDaKgKxDnNhwslod5p9KMz/0pOJUqYQvXSjv/PGzx8NXyv2UuOtlJh9oYGlhKnFah
         c8Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543129; x=1799147929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LoqMVEEnnPntL9RA+FxLGVT8YWyyZC3oQirFUxzsGTA=;
        b=zRk3tdGqonDXdfjmD90F58tqoTQm9Ltq0LjrANdcofgK8F31C9Jksxpr+K90iHAWrb
         +/qL6EkRVrymZCfChey0026xL8hWiBBlRYyKG4jOzrlCYWPB0hpM4TBnNYkJJjb182QT
         lRVzRChd3s7ka7lQxCMUEtonYQm6OaaTBSevzTRgtX9UFWi/SEh78RxN7AJqfy4N6pel
         nbG55FNJvhdTtUNcO2X4WX0J0ZySv+RseIXwrXKey5+owiFcX1qyP8pt6usov3rG40M6
         X09J8nZ7fFa8MKDXMuxHel+erT0MnRYFfXvgrW7cjoKfY41Cg+1oA94rQaGhyDDEwPYI
         u/vQ==
X-Forwarded-Encrypted: i=1; AL+hErE4FzJ/CVeRFtNJEo+m00XxDryJ57MUrPlicRrvN9GHkDUIIm0VcWmDDfNgIZjMy2UCrS+8ZUGVHe5d@vger.kernel.org
X-Gm-Message-State: AB4q+uElf1pKWSjdV+mfy083SWie/awCAzh5VbF/EM+yjUW6deNdGBY2
	UaNYMO/pSHk2Mv2m9whhWSi5uZrLdt3RUEO1t6o/szBWGz1olWQhjsWMXOt5hDbZ+prIP2RiDd4
	Chi30M1vo6b0/VQJPdIJjlodk9+cLqZHT5I48CozduT+jIPMUSo83xj9MEWCpRx1+
X-Gm-Gg: AZFdTZc320H0o+l0e4BMnKxuuFhvCSRz8DHQm/52TrcJCwOjHEA1jR3ucaXLJc+HM+z
	+NMBKgBsUhkFxey+5xhPHBkR2d2IkGWMGsJdJT0f2niAbqoe7ii2lm6QvEzFTVBnpEEbo7cocw+
	hHFMy4xgkxMbbyKDmrTOvDqG1QEola4eaRDf8WxSg4dVH5GD2rVw+jfyw0jeV8iREt5GbAdB2Z+
	JSVNiCdzzSejzFLau6jYOzil+sdMS+hMZ8PKLyjVF32A2KKV2Nsj1Sry/l3rMpXE4e+G5YfIvYa
	aeZrEDSk8jqhwc5Ejvnxf3H0LAYWAW0NuTYRGbsFOYQwMmiruxpjSX6AVvVDNwaZAWU+uzu2BX7
	+XQyFZ36zIed8cUtZoZ+3kr9c0GziZiAdnSlf6NejtaHnR+S1PXmvlNkRhobaGcG6wqILaq/0ye
	THsYUXr99028s6Ubbpulcl4beXig==
X-Received: by 2002:a17:903:230f:b0:2f5:5920:f69a with SMTP id d9443c01a7336-2f772326206mr185285205ad.34.1798543129375;
        Tue, 29 Dec 2026 03:18:49 -0800 (PST)
X-Received: by 2002:a17:903:230f:b0:2f5:5920:f69a with SMTP id d9443c01a7336-2f772326206mr185285005ad.34.1798543128904;
        Tue, 29 Dec 2026 03:18:48 -0800 (PST)
Received: from [10.118.235.36] ([223.228.106.143])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm200593755ad.46.2026.12.29.03.18.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 03:18:48 -0800 (PST)
Message-ID: <81aceb1e-2327-42a8-9451-1f64161453da@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:48:40 +0530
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
Subject: Re: [PATCH v2 0/5] ASoC: qcom: Add Shikra IQS LT9611UXD EVK audio
 support
To: Karthik S <karthik.s@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
Content-Language: en-US
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
In-Reply-To: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NCBTYWx0ZWRfX2VDriUNvpOiR
 jUn+dUxhXrTuXPyejedogTBxaoi+PK1s8JEACGaY1k1m2c5szqW9pUDN5rsiAoNl26oKuVAtzaD
 3Sisp2VjvCttbvLRmp5ItkAnh7Z49KE=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b33971a cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=kYfRgSH/P5CaX43v1mT7cg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=W6Ls1-ZkBdldvQA-jRMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: RuUf2XYlyd39jFrKyvdlUTm4Ooi2fX-U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NCBTYWx0ZWRfX9I16q7sl4rra
 I5/BXJlQPdvkDek2zKa8xJTpVnUDqvB0aMcfq4ubZVTlt3Um/ygxOgKaTy6Geg1335u7bOfDzz8
 jsssMYkbU8GDlXZJsELRBv4yKm4u5E7HzXwkXSq7Yie1jyV0FQURN6WM2AZUXoHYu56rwIfSGk4
 ms5Vcm79Qb0sf3upmuJq+8SgvAnsNnyoPoYS1NTzt5zqRKKItKCxVEB0pe30KxhxoyQEDBT5k0e
 sqiDhUN/OoP07jOFvGGqknih+5CrJnLbymgSX37y17OZiSNOYxFJWSR4N5NmKENxpJ4293tjGpt
 PHZS8cLnuTQsx0NZ5/IaYrZxlWXgdWSbLROfK8nhAa04Sp+2JY3WynxuazZ9aH7NlAjpfZmAFGJ
 6aT+kojxUABfeOM+dMJIXp78ixMWDo/G2t1FIuCe8W4Xt4L8GHrt3FUPj865fStSkkYa9toGgxc
 6xgIRdORpkoMo4ZZ2Aw==
X-Proofpoint-GUID: RuUf2XYlyd39jFrKyvdlUTm4Ooi2fX-U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290044



On 12/22/2026 5:52 PM, Karthik S wrote:
> This series adds audio support for the Shikra IQS EVK board variant
> that uses the LT9611UXD HDMI bridge as an I2S audio codec instead of
> the MAX98091 codec used on the base Shikra IQS EVK.
> 
> The Shikra IQS platform uses modem-DSP based audio processing. The
> base IQS variant uses a third-party MAX98091 codec. This series adds
> support for a board subtype where the LT9611UXD HDMI bridge takes the
> place of the MAX98091 on the primary I2S bus, allowing HDMI audio
> output without the on-board codec.
> 
> Changes included in this series:
> - Patch 1/5: Add the shikra-iqs-lt9611uxd-sndcard compatible to the
>    DT binding
> - Patch 2/5: Add the DT overlay for the LT9611UXD EVK variant, with a
>    label fix to shikra-iqs-evk.dts and Makefile entry
> - Patch 3/5: Extend q6apm frontend DAI to support 32-bit sample format
> - Patch 4/5: Conditionally skip S16_LE fixup for MI2S, AIF, and
>    DisplayPort DAIs so they can negotiate format freely
> - Patch 5/5: Add shikra-iqs-lt9611uxd-evk compatible to the sc8280xp
>    machine driver
> 
> Dependencies:
> - https://lore.kernel.org/all/20260910-shikra-machine-v2-v2-0-9bf6bad589d8@oss.qualcomm.com/
>    Shikra IQS base machine driver support (precon)

Drop the ASoC dependencies that have already been applied.

Best Regards,
Rafi.

> - https://lore.kernel.org/all/20260910231642.1794948-9-mohammad.rafi.shaik@oss.qualcomm.com/
>    LT9611UXD DAI/codec driver support
> 
> Changes since v1 (https://lore.kernel.org/all/20261022094313.1074873-1-karthik.s@oss.qualcomm.com/):
> - Drop redundant example from dt-binding (patch 1)
> - Move &lt9611uxd #sound-dai-cells to base DT; sort nodes in overlay
>    (patch 2)
> - Extend S16_LE format fixup exemption to AIF MI2S interfaces (patch 4)
> - Sort compatible entry alphabetically; drop codec_dai_fmt from
>    shikra_iqs_lt9611uxd_priv_data (patch 5)
> 
> Karthik S (5):
>    ASoC: dt-bindings: qcom,sm8250: Add shikra-iqs-lt9611uxd-evk sound
>      card
>    arm64: dts: qcom: shikra-iqs: Add LT9611UXD HDMI audio overlay
>    ASoC: qcom: q6apm-dai: Add 32-bit sample format support
>    ASoC: qcom: sc8280xp: Conditionally set S16_LE format in hw_params
>      fixup
>    ASoC: qcom: sc8280xp: Add shikra-iqs-lt9611uxd-evk compatible support
> 
>   .../bindings/sound/qcom,sm8250.yaml           |  1 +
>   arch/arm64/boot/dts/qcom/Makefile             |  4 +++
>   arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts   |  6 +++-
>   .../dts/qcom/shikra-iqs-lt9611uxd-evk.dtso    | 30 +++++++++++++++++++
>   sound/soc/qcom/qdsp6/q6apm-dai.c              |  9 ++++--
>   sound/soc/qcom/sc8280xp.c                     | 19 +++++++++++-
>   6 files changed, 65 insertions(+), 4 deletions(-)
>   create mode 100644 arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso
> 

