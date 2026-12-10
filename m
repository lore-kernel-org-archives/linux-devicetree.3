Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918198;
	b=pOElvV3R2Gi+0NCDpIaPFQezS1lH9vyGH04Ud7FoMYDoZYOO65qVosFtA2ivAUeBZdf7
	 k6F7eqUIonZDBib1cwIhLsj7wKZFGiT+rhH5FJqhM4eIEhKucXu4qRQPsUmjO99NgoPcv
	 R0LOfZp6iOzIjdE6uUWSqOjARAONIUfUYoWqy1aaO4Uh8jd7dZeXAcWOnoarSWJHxJ81S
	 hRiWcLak+qnFtL3g5nZp1bImB1W6R0FJdiy1DynXBZ/uEggaHy0SjVGLBQvggWz8UWxTz
	 KhlEHga7IBj8JRnbtpIbqYp28iuiq8dr4qZzbd4PDhDKpvgneoZKT32S7tXJRkmsAwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b6P979jXh99cl7LombQW0i5tAhLCkrK6oNtJ+BizkmM=;
	b=MQcbV7dQR5PJLf5FcFcetj7ZpS0gvEd5TyGNdRDt3iXlNmDkQUvFZSY6t7KQAWZHGgDj
	 I9xh77HaUqfh//tEWne6+qaoz8KMyJqSkSwGnV6jpwQuPxTCL8B0ZEVEb5TimHKoOKqfc
	 Kzu5bV+yLw8Vy1A1qKsEZLV2X6B8WmQ8iosGSY+AoPjFLZlg7zMC5Ao629ovuePC67y72
	 R26rnZdK20RZxP1O9WZ8rLjETRIi8glTBH5iXHB8Pyrq/fNiqhx0QqXrguCqTJ8nLODlS
	 joXH7Qs2GYozDSn/mBSKk8CFzey2rfwyQpoL+0JDI/7UEii+un9EniNjq5D6zkhG6HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZRbrCTFD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2JSCRyy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937EF606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZRbrCTFD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2JSCRyy
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEvNA21930574
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:56:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b6P979jXh99cl7LombQW0i5tAhLCkrK6oNtJ+BizkmM=; b=ZRbrCTFD8dEdBKsT
	64ekDW8InGJDwhrpCFDkVM0YrCh5pm1lVSFfvbu6iwvzUu4G8Ch2l7hf1re/xSS6
	CSuGx/p9Srr5WU8ydACAAgrbiSveZ9qm8OoCGVcFzsexFUYPn0Vc2Bi+WpNV+z5b
	8g9nJq/GqbV4lTPeuQld/vsPY+tR91u4rK4ys7dwik++Uo+hiUzg3cQScHMSJmvF
	abJSuhcArZ2WST+fYw7BzkynYdYRnmHhLMskg87TGp9IVbLcVjUnQ0KmjIsX8e9x
	9MaY3qs4b9YF95fDLnIQbvd2UCbAhAlmKfa2ehoeFukPTXYCzqynOavn4wjye0NI
	pMClNw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa3897t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:56:36 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-73a1cf1638fso3364137.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796918196; x=1797522996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b6P979jXh99cl7LombQW0i5tAhLCkrK6oNtJ+BizkmM=;
        b=R2JSCRyyxl4enbRuT6Qll77INfat7dvpw0FyM2iu9eOlfxAfhUliFblisiTQ7rLBjB
         R31mqZD8JW8Y5hOTbGYrpBQrIsYmMvtAPKPmZyTCR65PeZnCEShZt2kgW7X//EK4BrVZ
         Di/hiJhCZysIzTmunpSJWLKDjg2cce/CsrQAh1WmWSOGmIYjm8tVOiV1UHzjnlexCxvL
         CE6o3PRU2IP6hz7l/H2VXo7sNWpDbsaUcmZsF3VlHLTTUhCbqOUqqXhlapFWgW0QdgtY
         IXpjsSWsbOxIP6wxKUwYju9XRkQhNKDPNpGLFWWGzAQk/Eb6buTE97AbrzUSyKbKaUUw
         Ve7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918196; x=1797522996;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6P979jXh99cl7LombQW0i5tAhLCkrK6oNtJ+BizkmM=;
        b=kr4kAQKz2RfnFv5fH9uMhq2AFIzhR45zMwrlUnvqfcWRfK0AGLX340UifO1LTlQ0ek
         d3m7mvBbMv0Dtvhq1zwT/98Q2gRGAtUADdVyBNUnJAl78kM9dskqW/DIQOUfg3MWmIUE
         gchZ3l96sP+YTP27rf0rW4oqBZu+NstPpMHGPuftqtXx2Pco7r7fULsybQdSdcekLVpT
         ElzaOj0RbaTIQJjey6k1fnGT6vEEIyLGoi8lsE/DrlhMo3ry2ogyASXAkscEnGHm6G7g
         PdTcNwk05m4yO+HPsRi+ENJsCtfp3oeyNKhlZUi0RQ4EiWf81aQEMufdyUuvkH5t+cqJ
         v95g==
X-Forwarded-Encrypted: i=1; AL+hErF61cnpzYtUlVPaWeIlr7ByvBh8dyF0pSZhApyWYclg75XdWiURLUR6LF2DaX29xrd31Dykko0iOviM@vger.kernel.org
X-Gm-Message-State: AB4q+uEDJjGP8gIsFSIxpI3cKwDtFirpv/MDnQPWhmLQI3Lf7JWVycAm
	FyEt0p8MIFUIu/6IZ6SgNL3z2UtJ+GX6tMngiHTieNBFbTENCl3tfyeyc/nFe9HJaK/X3zbfH3n
	dUESZFqSUBiZF/ZHxEG675B4tql3aBlDTyrGuPrtRsTTblApU0JCewrDCo+xWDInb
X-Gm-Gg: AZFdTZeluPpzbs1gSR0utzBpqNqP3BRiGBp4zcSTiO+9w17GZXLC1Ek5G3jlG3O5a1O
	ArOtIrPmrOkTjkrwh1iQ4RWY/IP16cnMJaBj8MFFIUKTMfU7mK+syqBr9I+F/fxeOukgJrVxM+K
	ZGbkTH6q6lliI8WlvUq44PKi8S6cYygt+VJHT4Qmf4LUQQBNmAprnArn2vsQSEM9AnLtTA8+ILr
	nBh3B9a+PcrY/sF0u1DgoRXBL1zxf4v881jrdvpoTw+enDPZFCj+2Fz+aUxLlQJ7+8Uh5BC9wD+
	v4bppgmwIlRP/40CIb5bXLi/fomboNM9C0kE1aKMy2bkw64JKpZqwo6GMA20b4usjc+snsHXrQn
	0P2EAE4Th4HZh1EJyj5w4gzFCF5Z4h4hhw9mKMw5wLyh6CznjRDX5oAHAJLYaEV8SjI0Q0nE=
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr3203245e0c.2.1796918195755;
        Thu, 10 Dec 2026 07:56:35 -0800 (PST)
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr3203224e0c.2.1796918195237;
        Thu, 10 Dec 2026 07:56:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7dc6sm203604166b.36.2026.12.10.07.56.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:56:34 -0800 (PST)
Message-ID: <9b172276-d2a6-45a8-b187-95fc7ef2d6f5@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:56:32 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
 <20261210-topic-sm8650-deckard-iio-max34417-v1-1-602e53b62f57@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-topic-sm8650-deckard-iio-max34417-v1-1-602e53b62f57@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX/OzMVpvsyFFg
 KKu9qhPbJACSrg7SP/AK30P5gn4SL6Zs+pLWn7B+LFgBbZBySHFa4s2aAuPI0Erh1TJovfLc913
 acedTF996J1PCKFOtmgpAlBrpjuffbyPldIXBr0Vyf+R2j/r8f2PfCpy1tzLVbf6Tfxz3nJIyUZ
 Le6KiPhNfX5b5BsjeL9oaFU9+GB7MU041/3kyFZsJVG8AFhtmvq8cnEQ41sTw3k4kFhy3wdkXR7
 p72h5Z/Oh/zWhQF+mwb0v2xYH0G0yi4CkxuTrqkDk5pOKNrnBIdn8zH16i8W7MrLztFt5wXwFAV
 fk1w9LercHD/U9YQGdc/BKLWV0+ckHuC/RHtjph311Q16kq+7c8DsfMfqI+YDzMLcbREYaz3aXj
 lyGGGesD741mDMm+kEwoYvYbAtwcRPvB1FCezzc9jyZpOreFaWiFcs659RLneCVMo8tjEgIQofv
 n2/h5xTm/gsdQd6MB+Q==
X-Proofpoint-ORIG-GUID: vDyx1jYWZz2uSkfaSHheL5x_Yw-gldph
X-Proofpoint-GUID: vDyx1jYWZz2uSkfaSHheL5x_Yw-gldph
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX0omidCaAEghP
 5hVMXBfzt5aia1h/FfADGDMBA96en/QDO/Dhykaxj7eJqj2fCYBLoDlnG0+jQbNrFj+eDtx2Dvr
 yFLAKM/IhPHkKnC8EVDGHYMgJG3Abiw=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1acbb4 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=aiNqNpjCaIT1_hdVEdQA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100063

On 12/10/26 3:56 PM, Neil Armstrong wrote:
> Add the 3 MAX34417 Power Accumulator used to monitor the major
> power lanes of the Deckard headset.

Are they present on all hw revisions? Usually vendors shed them
in MP

[...]

> +	sensor@10 {
> +		compatible = "adi,max34417";
> +		reg = <0x10>;
> +
> +		#address-cells = <1>;
> +		#size-cells = <0>;
> +
> +		vdd-supply = <&vreg_l2b_3p0>;
> +		vio-supply = <&vreg_l15b_1p8>;

nit: please put the cells propertes after the supplies

and please order the sensor nodes by i2c address (so above the
eeprom) lgtm otherwise

Konrad
