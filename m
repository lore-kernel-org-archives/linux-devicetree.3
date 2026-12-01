Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129154;
	b=0jnlKo64FwsyLB5sgzcRNU3/ejJLWNd0XDG1s/Nj67m+kNkkAZmy4YgwDY7VJIEWi4qg
	 Nhmfd+sEXn5vNzunX+92AzVFd8SIY2v8i0z4dEXTH1rbFvVdZPXJzrPiIeE5iIP9Uw9Nv
	 XodLsko8FBWWEoqZ9xjxbq2XwKPH8lb+/p7wleo0ms9b9euTvsgwQFmC0UPSYUS6GiJOt
	 C4RlOAxJn+H03aTYyiJlAdTEuf3wWJb+2poJDTGTEuRsJwpx/APquwxvJM4RwYLfBXKvM
	 lY+jhnOWla3uCjMuEl4TE6LJsaZzPAs3g/iYXe/8jqNfdgSRBlBDOZSClFumoLj+Log==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=;
	b=f540PW+tg70otmI3ObQ5siKjHofyfaJHrpkJXaQ2syn45MWS2vrxGr2HbTF6STTwVqi3
	 GJhFeQDbTuqSvCuRWl3yh/hSomZ+TcqooMVT2nn6iqUV6sfZNIz1qPFdwUT6+wV/kYyUv
	 dEUUMC6BNfZSXoTTC126c5k/KTd6tqKpBrIp+5bUx6SHcVaVpe8QaiFMdR0CK4mW4EtU9
	 k+F5akSrHbt09GAiC2hQ7kOFeYd0trVZQquqlpo21MTqHLgnNSJmbt2HYuQI175GqeQen
	 sHt4dy5RItW23zEbrzr6EXuKX7Fjguu2Y9of0GAgouVzLAreW0JLjuPPSRycNta2Fxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gR72rPiw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJAUjqk0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77859606A6A7
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77859606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gR72rPiw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJAUjqk0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQRDM959335
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:45:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=; b=gR72rPiwvP0FCT9p
	WnHyNS4/Eiw6VVkGj9KQbfx+ylERA8cJdnNnN32pIGJtY6+8p7jF7fWp0dVeJxYl
	EbIuDsv96k51c6ievpdYw28etOPTPWfo8cc2NhCaeM6h6D8m6vkbbj2a/2YQgitv
	qPbSx/fCREiu4uv2CJ1fSFKoTnuEGgs0s1E3hOAWXTeKwRFnOnsoOx6R1LpIouno
	VGkL00OE3TMuV71mN7C8UNXGQf+XK9s1DSuDb5CwaLQjZ0McdM6PYAj41Wymev8U
	v5m+fCgVKkEQkJxWOEPFfRlgRpw4bysYZLVJEw/UJvtmhR4dSfbVQFKfAmOC9Cdm
	dtIR3g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa21f44-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:45:42 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc6fc65ebso13427901cf.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129142; x=1796733942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=;
        b=RJAUjqk00B1GJ2bQTvUL60d79HtQihHlDCqOJF0RebBtPjuG85V4qLi5DVv8X99os3
         ACOMmytnWZX2WBawPdqKHuAIV8729B4JYiGCKDkcd1TRCV6sfa5HFi3/e+tWt7Ihc70b
         ylYmqN23HaqlhjdcsYjBGN33O4Ls4pKmjAHVz+E8G0wzyQzKyo6pgyeBKkwPb9qI9kNO
         29AnMCQ/yRs0uTWYoaOTnH0KNOjPo/DmEcxPoYpGXEY2Tnuw2PtsYQ3XuNhZQjk6EgnB
         XrC/Jc9KKMTTRqMJl5Lsbs5EHhgj8R8DuXdbn19enks4GiO4R4NuJUu1yHvMIe/6ulZ2
         3Bpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129142; x=1796733942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=;
        b=hK+WRe8higMvOQgCO4W3DCwf4JpK5v1tgVNKGmqMFoAs8otAGl9cH5ih0k7Qnxnfti
         JSoLXzNRFI2Zz8vO4j4a08tlgQKDqP8uApVdAiLyuYt3CH9Lhj7EPfmfCMziAsEut3QU
         onJVvl+Zcc4Qu7Z84pesAogNy5yXVpJpiFrYqAWFcPW83SlRfQa8+be/LyuT5ZPVDIhv
         7K5pE0UCKBVNc71G3YBE4qyJggkrL1N+GssVkRC5hPJBXU/IsGZBjCiMuqToFEMKt8vd
         DnvfM7IGzze9BX2k0yYFU7l9j1WzHtT0XnmBv6olKlZyKPPc2vXlcGIByItYjHPeoLl5
         RgxQ==
X-Forwarded-Encrypted: i=1; AL+hErGafugUd7pnq5AHR4fG5uF0BJwuKfQMNbCMUZI3UWT4RRji5yX+i4RXPbW/qluW+zJkOAVGbZXBXzpI@vger.kernel.org
X-Gm-Message-State: APuU4Z/IvNsLgOx9L9iuYTTQlLqmcGOm3xWHVVptImJS13lzogHFbgcH
	YarKPldTo4L2U2bToNUGpdFUNdPRPrDxXO29LxM5P3ph+G9n5l4dorii9oJ78Yr9lVAwr+kPGZZ
	luUpCPGSM6hbrCQ2NgTFRy6z9yX3UJzs0A/2o9Sua/TMImAUI3YTPJ1n7c7+2LxWo
X-Gm-Gg: AZFdTZdTMpbVQSGJ4Fbv2RGPMJya65blTsAM1KJeMs2suTUlKECIcPoYuVqMMz5+dBd
	7FWYZ+tMFqRGT3ZEVeX4jPZZBskOkzu4N+2tBeEaaBcp14Uq8A+7KZuFTX63dLjFNb5XPOOCGFJ
	maFWIszZNg2w6A6wzBatOODVe8TdxRnbfM1eXX2BFrWs2nVZpBBQ4ZurL/BbQLNJmsSsoKcqMyX
	4u9Jmtgpm8IGcK2OTWR2Q/CwiWsnsX84+VR6tyNujXxBWib3VTwSOTJf/S/NWO+fo8V+bI8afaV
	8RN4e5LsFFabpcMkXX9pdPHfVUAs+zqMAbkYMjMiXv/IWYtDOdKNiZTfhmAD/EgVoq6/TWWbTkl
	jV5WcoYi24FLehFtya/r3cKBSyX5nR8Y40xOODfSMuN54xuBGCA54lq3T1bs32g2sPn4Ndw==
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr339809385a.0.1796129141632;
        Tue, 01 Dec 2026 04:45:41 -0800 (PST)
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr339804285a.0.1796129141107;
        Tue, 01 Dec 2026 04:45:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc0d3578c9sm1952762a12.15.2026.12.01.04.45.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:45:40 -0800 (PST)
Message-ID: <3944e781-fe8f-4b1b-8a13-e88b5f7322dc@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:45:37 +0100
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
Subject: Re: [PATCH 5/7] arm64: dts: qcom: eliza-evk: Add AUO G133HAN01 LVDS
 overlay
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-5-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-5-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ec176 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=uD3qRHRxFKUBt5stC0cA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: Q0gzFasKn21fGnAfW7F2csoTcTQu8VQx
X-Proofpoint-ORIG-GUID: Q0gzFasKn21fGnAfW7F2csoTcTQu8VQx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX2Q+0O4MvNJjc
 NaUq33kC+b1qb1EB28G02dvAsIUAe935fulX6vKndeTDO8cwxdXPwHQQkqUW94Y6oDu5yPkM+m8
 NAEgOydTF0eFaqb+lPh1vLS7xbpNJgU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX7UImCm7hHVDM
 Lhe/f5xLnKIDm7oRTsF7F/NkCQoZfnFjY4jsFmn0fHrScKg0b5chpljvZlSJv4fgoIFDke/IozW
 UnnPZqPh3GUNqIUeJ1VUu55sKRwVQpl1kEdfVE9US5ZNphOwTL8G8RXnfbiNqwayI1XUyJn6Y4V
 JxKvMsfYLL33km06f4IpSfQK9v5PN4pmNz2Mwio3edA80nNBjLfP15KmhbWB7x+EM7x/t5HW6Go
 NPo6EPPWR1UbfapSGBzmrJic/UheqCTatFhGKVTrAxCxQc+iEX9GOKkFRQi2mqf+4fWL8qHzXka
 +EdaA4k5KgdHSnZybVX3sULeN8kxwfxVMAtzXcuwyt7ixhoOsce8XvT6OrR6A7WBBCDbkW4DMxf
 kaBLkzOweCD17R10U5qZitRcVdgZC5FLXgKrI+JcHq/Y4StPmlDdi+z/QHWrBTjpgBU2xNQKIhf
 MYJb3/hi03y07czpMnw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> Add a DT overlay for Qualcomm Eliza EVK to enable the AUO G133HAN01
> LVDS panel on the DSI0 B2B connector.
> 
> The LVDS daughter card uses an SN65DSI84 DSI-to-LVDS bridge on I2C4 and
> shares the display bias, reset and interrupt lines with the base HDMI
> path, so the overlay disables HDMI and connects DSI0 to the bridge.
> 
> Add the PM7550 PWM node used for the LVDS backlight PWM output.
> 
> The LVDS DSI0 B2B connector path expects SW3.5 to be off.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---

[...]

> +&{/} {
> +	backlight_lvds: backlight-lvds {
> +		compatible = "pwm-backlight";
> +		pwms = <&pm7550_pwm 3 100000>;
> +		brightness-levels = <0 255>;
> +		num-interpolated-steps = <255>;
> +		default-brightness-level = <153>;
> +		enable-gpios = <&pm7550_gpios 2 GPIO_ACTIVE_HIGH>;
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&lvds_bl_pwm>;

property-n
property-names

in this order, please

Konrad
