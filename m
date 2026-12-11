Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980071;
	b=VhIY55gk0DoyghdaRioYQYnT4KlODSBOZB/hhcEprqqh/vBhmW+VQl+eYEuMpNiLP8A/
	 qaDq6YvyVP1G10JNMwzb5TRB4qISuZKxqghw8mQ/fiV3D55xZfB6Ox/LY1TTDsPomM3fH
	 qVQWya9Ks8TPCyMpdc3jPwYgI9c8dpG0Cq4phMsS/xLk03HhdI7Om6vBeS8wKOs1RY5J1
	 aXT2GoTtkB1YghClfLuouzq+xo7d8INvS+wCVyFQwH1MT6tFslG7SksEg5L7aKk/cI3yq
	 WNsd76zHRi2QP1k1Im10jKr3VZl25gR2Xn2ncvenq6F+3m+eWh7S7jZ2O5shzEPXHSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980071;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
	b=OADhbtpoml1F8DXfEe8kXKfGAcJGXIckMCOEJgUtctlY4mz2sqNqtR0C+N7fLy0M6q/I
	 EsYcPJLFwFXqGvLlzKcI2tkPwwZ5OSRExsKfPe3hAioqpOaFgJK255+Nf4OrOivjBw5bS
	 0wKWZSGojWPL//8o6ahcc/QGIWGP6Z3ZS5pzPfcKvbEnJRXewz2WukH6+0c8wGimtX6rD
	 AwENI2r7v3XNHDVrRynKjjM9cWIuj1HXdgltFIcMIL7kEvDLg1k712wvRdOnImY5wBEUM
	 TYxM3qOj84BPVPghXOantMLLYG8OcmAKimZcL7Mz+TMMmKWN3tFYCeaqDYespRElv0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBXcG7j9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fifXFMpY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DF2606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62DF2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBXcG7j9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fifXFMpY
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCAd074229
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:07:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=; b=PBXcG7j93uB6bN+l
	rjGAmcFjnath1LHLKZIrxV0HkADdNhd4y4H8JTW6s3Ec6nZMS9npdXs52Q+frx12
	dVad/v0sihkpAgy8rLZzMJoLaLfjOKjUZ24nUCWnydwLHJyPjLNfgSWlwkJK75pt
	ztL0TEy80jBiQ+r8NEDJQK19xq2acIDTXqawNCNP0azISglFn2Zi0DSBSM3J3fRF
	/nlqNBQ6SHAA+JEpHsZ4av1Vgk6cgRDwpwaZRiACTdy3w/YkWcscIJ3Uv6a/2rTW
	V6EHp3vJ/bfeWTtNAYBUKwUtAG5meJ8aFskQTYxqiSxZUjVVN4ftdTGI+sIMtGDx
	OMXlGA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt90krm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:07:50 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923b512be02so9016826d6.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:07:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980069; cv=none;
        d=google.com; s=arc-20260327;
        b=gHhHHeOV+DmibfuFmCOjwxbS2DLbrtrwjqQm+nm2bMZ6Q/mZpWWKUC4ukwlGOQZYqR
         qWSdT6yjxxPUM+Zk/Yneqn0Vlfldgdr9BVmDd82Lbt4hWNMoY96uZd9KjLkp2470lHvf
         qdMTJ1t5KbHjyqqECOdNpIWKNU6uquwwJQGhlciGLNedknvKkVqSAZmS3zVS/kCaapEM
         62ZdkaXaGr0eGqte3eVejZT3S0qkdkA/4roDrMor6Xa7REXSWFhjoDELlZTJvOFPKzsC
         XWLDbrus9lOTosByh6sxLu3hxKM5Vbj53d3n/PZwj/nvQnLlml+b+L7qJSe3hZ8zKOpW
         l0NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
        fh=/M0Vx7psQe2XMaSIRuxUPcLaWnXjxnvbeyc0KWfiSbM=;
        b=I+B2DxOBEXfL/h41b9+2d5IwIjnNw9tDrzceebjBHPCtbXwBoxfpTC1JZwBRp4MwA9
         p4fInYwDDbTdy2wmQ2rMY0+0CPNkfle6bZhbNAj00RJ7+ufI7VERj0L+gaQoxLnrDD7f
         +MJkXAAb2dxBRJ+SYSL4O9J/PVVf+s1Pf17sfJ0NMn5596xcpqzxQBeqHwkMGc2Hc308
         3Vjr32FtYIDy01gss6QF+S50xSUzC+Q78r1Fi7ICMd8VRfBiJlUyD3LU1bDxelxlYgBU
         6FUznvnnIhZ0w5r0K7M7DD4yrNcvqBqymzbJd33pu3HjlC7yHGEYfWgLgFBph8AzzD+f
         Lw5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980069; x=1797584869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
        b=fifXFMpYdZi4Yw7ESn85UnFuElFrSB7v/N4CH3Hp5WYccvlVh3Xus7AnIcpBrv8m8K
         M+ZeZ2DuinYKsrOhwhCYuDAHwXpRHB5PfVL0+0s76/Z5XE3dbE90k1qvIiqzbY05UAwP
         iBzhsAAsOT1vaO0s/xo+A7Wz9O+TjCJkpEX93VJ4ng+PVPQZ8XOi80J6OxCnwjTuIHIx
         i38Pow7yo3RlDodwvafXuWrr/kFUYilECLFHSFH5l1DmLInXHMp5B6i4e2pjGg+GvfeK
         czwbGkYzMyw4VZxQOGk3skzvPygkrzsngTmrtMh0eAsBPontxrKghneqYMb1DsFh6nCn
         fsjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980069; x=1797584869;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
        b=P8tnLzixKRHFzfhfMIqJhSS4CoxjsFWk6sJG52qJFPbRPx1V5WnahiJJdD+KkV/fTV
         p+MqfAirCYBLk/6FKAwQDw2YkF1Re3jt3NryMulLK8uIMEcKf5SV7lQUOs0S/ZtHotHe
         Bf7dZYD0wdW2Ng0yVwZrEswg/4uXALn4k4TTgEG3+vkHaSXRB3ioZEXvFDtXgvUWabg9
         gQ8FF6aFkKpOf7kxAnCiz3b+ycQpqx4JK9f1GM4FDHgqwE1/PMBKBkPbzeSGrFLCwgUS
         UEoxTvpxL1YfEI3/Mvn746fwv62wAtt1OUgFowpjy88XwhOP8cfP/judYGfjABn53Qfe
         BB8w==
X-Forwarded-Encrypted: i=1; AL+hErGEAJTlxqcSxtvtHOPX8BnH79NtyEIthSkvcKKWZiN3DziJGx004QXZIc5tQuHkVKuh8tBYYSBRBwkb@vger.kernel.org
X-Gm-Message-State: AB4q+uGPGhd11Rso1/zl/bCwsAX2VxvLlWS9klYO7IFjJ257edAD9ndS
	la5gFANZYX/RXY3GUCagjrbRTS1ggCgB1ILxtTiSZgPDvl/YwPCBa2EResnYWEt8Uyvv9C7ij5t
	C56uhabMUJ70Wgg8d1H6aQxOyBtJ4a1vNYbwyWYWxHEtzifzHMJxhI9yW/kX+yyZWuLuwY3NtwP
	vtw5egv28qDEpb9Vv0bfYPp0kQ+rhqLeou/FUQ84c=
X-Gm-Gg: AZFdTZcdvTnlnXUresatOIrml8SxqzvqaXb+4H8DsthK9KGfyJptw7GYz3PbJnRmglm
	wQPln1XLiUm5UGz5kidZaGA9OlgGnGWihzWnZySZJS+PHNr/ikYyMHuxtvRm4Fb8z8LA9tkGowu
	2K4OOVf71UcUKt9PyEx6xKbu40G4Kn4Go2q7+KYztjjEEFm79rUKiXo6aEIoKPJV7UN/zXWQAx3
	b8CwW/0vDmn0Z1Il1H5eHVYDP6foqgLL0itk/K8ks12Bvyk1qJd2tAfPlLM0E0VCV8bvtNsrpHT
	zIDP2TRgLw==
X-Received: by 2002:a05:6214:2e41:b0:921:d2ab:4e35 with SMTP id 6a1803df08f44-923e5280815mr25998776d6.10.1796980069519;
        Fri, 11 Dec 2026 01:07:49 -0800 (PST)
X-Received: by 2002:a05:6214:2e41:b0:921:d2ab:4e35 with SMTP id
 6a1803df08f44-923e5280815mr25998386d6.10.1796980068935; Fri, 11 Dec 2026
 01:07:48 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc> <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
In-Reply-To: <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:07:37 +0100
X-Gm-Features: Aa3M54oOuMK3St7EqUU4XGiVD7C7fGV_S3bUUiVjpgu6m_s1wVgOPbbV5tV4LrI
Message-ID: <CAFEp6-2rKM5q4Ntmu0M24igO=dDdnPH3RWK0vvfqE1f-T_NQ3g@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] drm/bridge: anx7625: accept 32-bit I2S sample width
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xin Ji <xji@analogixsemi.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Alexey Klimov <alexey.klimov@linaro.org>,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX/sDKikm0OUb8
 fabqUJt9gh598ugmDyqXQnQaDlPo0kSKPxfM5dH+BzJeA4yTit1RZ1fcaVJyKKEXAzqDEFCI+Az
 suIdoXDxY1eJaKqZmkFXQ9/RSYnlk8w=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bbd66 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=0TDyzdgtnJGO0et78JkA:9
 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: T26lcuUxwXVKrf2P5FQd2V7BgA7doReo
X-Proofpoint-ORIG-GUID: T26lcuUxwXVKrf2P5FQd2V7BgA7doReo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX7G7qwzFncYwE
 4PWgziiS+cHccCZ97+oAOcrqLAlo2KgHZaltYnk8hDlumu5XJP+Qht2oSY00ihsY5MSOCgOv3sf
 fteJeJQ+eUlmCiEUnochq2PuEhnNDMmYK/ZXdL8Jr+XncY0seKXntQd9YHWzU9ATu+rG1RDpLha
 Rn2lPxjGqab4/vreJZzSDz5gJWW9Mqpc9wcYjNU90wFuAc54w1EQe50KqXIV1WLBrvzdmk/XD/s
 K71HblIKUIlYssfznJHR3wLpRjYnRkUIgsBUEovsV+aiMzWY2NXSfG57v/XY2oG9Eyp5Gpc/sZW
 STFtLlI3G0vU8paPib71ILw8wMvqkzgv/PM61sb3DWRw4RPqZAo0GBhvsuMvsQ+Oxx21gTXfiT7
 a3gMZHen0mva8vLG7A5okTVX1B0sjftrxrkinGM1ET/KxWRbFdPAc8JtZgwg0n+yiBDJfBiyMFa
 xzXU3u44F61JH2bEV6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110036

On Thu, Dec 10, 2026 at 5:15=E2=80=AFPM Riccardo Mereu
<r.mereu.kernel@arduino.cc> wrote:
>
> From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>
> Some I2S hosts, like the Qualcomm Q6 DSP on QRB2210, run the link with
> 32-bit slots. The ANX7625 handles this: it takes up to 24 valid bits
> from each slot. Right now hw_params turns down a 32-bit width with
> -EINVAL, so these hosts get no audio at all.
>
> Treat a 32-bit width like 24 bits and program AUDIO_W_LEN_24_24MAX, the
> widest word length the chip has.
>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/gpu/drm/bridge/analogix/anx7625.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/=
bridge/analogix/anx7625.c
> index c3af88e14f8b..cc76000c0888 100644
> --- a/drivers/gpu/drm/bridge/analogix/anx7625.c
> +++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
> @@ -2044,6 +2044,7 @@ static int anx7625_audio_hw_params(struct device *d=
ev, void *data,
>                 wl =3D AUDIO_W_LEN_20_20MAX;
>                 break;
>         case 24:
> +       case 32:
>                 wl =3D AUDIO_W_LEN_24_24MAX;
>                 break;
>         default:
> --
> 2.56.1
>
