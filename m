Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587884;
	b=to9+7l14+1BE9LGmF4uVlDB/iL0V/pcXwypf+jFynxgoZmW6UFeK0QnfQR7gKNwaNPsM
	 7lyrKcZtLKPgMCCX3JbZTjvP6aK2kJ/2CkuetfUoSmeDF4xyqWPogGkztNu5JJo1G35Dn
	 F8owf4eRt4U9T/KQUDdqH9BJKdXD70ZrG+TwrOs2WdCFF6x6DJASHRddAa66Ura23ixUO
	 Iu/SXkXMC7q/QJB/VrnGCPmR/Dc4ktrVVSVbcLQiqnaV0sS1SVRfzgLF6rwHD5bPAKW6l
	 gToRcsO7ELWM0I3VxqXJCqbM5KB25HJLtsMg7U8JP/t6CtmgrT8LgP6F0WwVhptXxew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=;
	b=sMOnUa2wg6IUZxGK7QvUJeOL6ZBQsDcOda3TiYRPxf7wpUYpOiHIrz1fS79Ws2Y+B+Ez
	 14FmaFbvdiSceeFIFx4jrOejMZ9hN9JETuEvm+DAFr9TU+IJPPTDQQL3J9BHm9llgruvm
	 eOIf6TNnXU4BTpkeJhz6/QOX6/UnBgEFa9WBLA5z3wHZDp1TD+B6CEqQGbxwC9muoYLgg
	 RWwGqoCXJqGDCSZxV2DS6d9wTk1IIYN4z7Arky9Quy2ofB/uCfLPcgjYwf4Uk9GRfnsze
	 y4DJLiLbPg8bbA/gKYuObcRFS8Ms7gV4ZJbbT69BOmxNf6CY45mwRNJqOfnsWl1wEXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLQHKTZv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1ak3MEZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF6B606A336
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACF6B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLQHKTZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1ak3MEZ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0sS1844612
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:58:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=; b=GLQHKTZvU2u4rwni
	T4TFWvSvyxoh2DgsZlCiLuJ2p69Z7AWbMBhcQcQdPJUGf9mNeyb7eBagYI4ZZ4fa
	vf/U/G5iWSvTfZGmG0XOT3/3MHLTsZC2y4d6wkEXPOtxrhV8w+bNM5agd3QX5R1r
	4YDH63Rs1vBWokS+0d1Tgf5bpsdhU/r7XDbLml58DfFGfUUSBMsq1ibOTE1Oc3SM
	VuaIDbixgTM8j8xXzBR01ajUiw/g/B55oVVYhZtJJ98OndTTPhNsK21ZlFxu9N40
	hcpTquynVe8++9dXpwdaERaIi+XTS7ERhcfDQ8YXSvkZjofMoRENsHCGcdu5j2sR
	c1I2qg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0vt9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:58:02 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921de0e4f44so4622956d6.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587882; x=1798192682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=;
        b=c1ak3MEZIcHpinTlfyRVY/mvTc1sCtw+12XA0vPJsy9/wZe05+72t1/FasoRMXuFJT
         HMTs9ohbqRk3WUeW64Mn22cBYijeTAcXNTytC4t6g0/qY6mYQN7WjWXFfOcxiz/w5Al7
         7gGF+DQSSnelxEFFDALuapwdSwlkSVzQTqETYMBLkXSGmdsQSMR60Q7dFJRPpFIW/MhN
         +Ler5CXLb7eOK8RwKHmoEsvLO1EvpIqefQ9VDnDQvvvf5Qqfsjy13xFz4YYS+hiyqBjF
         5iUc64yv4zucTk2ygk45NbORMlFvvivH0EmYTMjjTsnYaoT07Dboh9hwIFOu1Lj+6lbh
         2qqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587882; x=1798192682;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=;
        b=y0jZnkD5hCsB6kdwDv+f8Vs0FqbD/YkfImmpchyvbs5Pk4IgUvrjRGqC3Ig3HSAgDM
         /Omf16DFZ3JxoqOjDFN1ljfw53aVPfT1pzUE1aQSWiOw6LmwEzDqTV/WucIEMBdL72ST
         p3P0mKUBBm3RuRync9/MR++Gpg3BYryCjXCLa9XeUfvMpH6igZNS/ti8ADzoEBCMeoFo
         VwV+baaeLuktpaSqfgqPthHEbu8s2KANr7FWpYGq38Ypv2cFkPvav2scFZmJtSyQ3iKB
         0mFUlDjNFE8DumKXWG4cQyWvDhTy0s5XtFlqvDyHWUJ9QTg272Fxjo9b0N0+x3+Hq9R8
         f0iw==
X-Forwarded-Encrypted: i=1; AL+hErESMv2ikcHMgpMSXSRNclelSzNlzyJDR3ABZragoGCjKiKvNaUHxq2buzho/EaFQ0kKLE2y8c6rPJEK@vger.kernel.org
X-Gm-Message-State: AB4q+uHlWTqu1JgLDW3D6Ifn/rhpGYVPXbwL5wEW0eVq2aJAa8uvoaDT
	c4wwcjpn76HHqWWcci7nOjTJCkMmS8vF8Z6f4PzW7p48GSJpG42ax//Qg2vNoCPMs28FrNPdrwe
	DpcpRG7Vdtw3dkS/rC4P1VP+X/RFNVV9Pi3jbojwuf5QP2NCSGd9vdaqa9DhGoK4d
X-Gm-Gg: AZFdTZfDleIt7U/ZH0TImZXL69i6UPQPR3fhHOX3v0upYom1f08qUJjpxU6/oGMPoPv
	u71MnhdkRv3+dZxhw/RTMKDwEyrVGQ1lmIayJ5jwgvScCs9HJFQoZnUhgPV4vLup5Ie5oBiakkZ
	R/Dv7tn4P7tewOQ3/7r8Ehbev/LDZvNvhi6TOdCUdoyUNFQ9cDX6kAfHJullnar0jCU1aq2Y/Fh
	uuDBF4uCNmhBlRRYAQ57Ob2FavXEDOj5MwASbOnZkNZ/GSu04+tUlit6qax2+0ZhEqKHAY/JcOO
	VoBnaTlPmdpCGtJuicM9P9yh/AeQykC41LvWxB9H3m2ThtA1rcMicFk9dFsIi5LeJmkYhg8l0Lb
	NHuqChUiuju0kWBqDoz8Y07R4KiLeiiUWcCm89qV5cZx+qk7ngDIhrgFnQYfAOD9Ul9ibjOFJTg
	gpVnMm7Q==
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr804486785a.2.1797587882106;
        Fri, 18 Dec 2026 01:58:02 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr804482985a.2.1797587881623;
        Fri, 18 Dec 2026 01:58:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4a3a7e36sm1563898a12.8.2026.12.18.01.57.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:58:00 -0800 (PST)
Message-ID: <6661697e-1d91-4644-8317-73547e37f198@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:57:58 +0100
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
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: shikra: Add the uart2 sleep
 state
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-3-e7cffd2cbdb8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-3-e7cffd2cbdb8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: WeL-7tK2PsZ24Hv6YJnQYra_ooat9KTS
X-Proofpoint-ORIG-GUID: WeL-7tK2PsZ24Hv6YJnQYra_ooat9KTS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX5jk21bi8S/Rn
 uvOLbKTQ0+C1kRbKv1YJlF4aJWC8kY7kLu4jeisD2YpZJnTcrObz+3oBQtwZrO7evgLGuosw8OD
 Ia53sodJMOvhyplH0zBMeMCl4/A6fcYLrf5PZgomyl+pe2fonPeCvQ7qUjKkvauEDIczLR2QuWi
 bL8ezo9lSSVptHGRaucKrZxK4QWfM7Fl0FhQ4Mm8SQzxnI4Ke2CbX+zc50YcZHFgGB1oKbX7BbJ
 WusdDVoE7RZU8PgHDCdh58Q91kJ7qrQfXbQRaPCNBwc0sNJsFqLjR7/IGQFpNZOlZgaAdtdpGm+
 Ijko26cDTd1m8wYkurfbXqSzulTYtAkFhPIRf8ihuagQFEGjszy//3EG35DKkMnH42RM+Uuvz9+
 NiGxQ+t6H783EeaUJ2gONqGlEgk3YEwtidanZZjEBQIMB0CMJrfiohWXGnbpIUQAaDLtJnPqs1C
 gckkZOFGMFY+6HNK01Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXwd6VX9sU/8D4
 WfCCgIFCvOB8Pbk+gCRbXSeGN2SzdCbMPiGy6zDGm33u8PV7f6XYLhvkrFVr2XbrKDCogxkvHg3
 ICqxv6SaFX/4ITlYzY6EFjCc+JYrNmc=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2503aa cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=79uk6wlpNP8uZgNYfaYA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

On 12/17/26 6:30 PM, Dmitry Baryshkov wrote:
> uart2 has a wakeup IRQ on its RX pin, but no sleep pinctrl state.
> Requesting the wakeup IRQ muxes RX to GPIO behind pinctrl's back, so once
> the port is enabled it would stop receiving, as happened on RB2. The GENI
> driver now skips the wakeup IRQ in this case instead.
> 
> Add a sleep state with all the UART pins muxed to GPIO, matching the
> Agatti and SM6115 boards, so that the GENI driver can switch RX between
> the UART and the wakeup IRQ.
> 
> Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
