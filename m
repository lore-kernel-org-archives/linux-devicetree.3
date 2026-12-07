Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647259;
	b=nb0wOruz3Zbvoz+6jPo9IjZKBxrYglY+ADXxpWNDhxeegf6UtDEcMZ7G73B1nAtOKn+F
	 d4vMoznkWQpdy2HcGhp7qQN6upZu6izV0vIheAURA9Rk7lRoSXc8WwTmK8puu80L8ACgA
	 g7wPYqD8vD3r/QPNL+gu2mWMWD6tnxl8AjThh0r/LqHfmRP3AQ69ws4ifTNfnGObSaaWD
	 9TpfLEVbOYdc0Kn8e2zwt+WUZwq9gvPHdlFEK2DsIMb7Rslmz9YjoLW0Fq1Eb/WS20Vle
	 69b9izuxkNIb0XsUhKAaLOay1L8akSh743Soku7UyxIlr/mmIVd8FodYrvGoSYxy1lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NfzB1o6jDNPS2wscCqLKBczJUKrXhxfDYEefWttwQDk=;
	b=IL1fUZfbRVmw25sA5JrUj8OpXz1dBoQi0KlfFAKM6GnT4Uaz+9M7AMtHhj6el059KZet
	 KIk0I2LJYLtFVtPrVFXAMyXtjtMgohH123fww5iBd6Py1fuPWsF8KZ4sNLu+1TC9RRf2R
	 P/Ol328rA3/oe5Vc6gM1wfpeY3iFyYhd3NY6qQGSBdDeIf5sqTe1jOj9CbCOmhLtsk9sP
	 CoxmcAAx0jJKC1mQe6ks6SdmlinyebMcp71m9O1uAaUUQJopcKmC6TY9P29I/sN3ZHvPk
	 8N9M727ISp9AUIghRdxR/xR7GnAhd63QYbTjzGoeOkwshB5i77VX4jO28O8KjpFUImQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="L1U/ZXHZ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AyG+O4By;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D49E606A324
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D49E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L1U/ZXHZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AyG+O4By
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQBbx2404893
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 12:40:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NfzB1o6jDNPS2wscCqLKBczJUKrXhxfDYEefWttwQDk=; b=L1U/ZXHZj/himbI2
	DnkGVO6/MFxc6S8rEE9bcZgEsSONMdjJztUfGvPBUd75LV8MCG7/DFe7Of6qVbvY
	1/4F7584uxzz4BD15JwqHkT65R3BHePR8epyr62ZDy86wasZ2wCHgZRjEZxMIa6o
	X3YdvTUf1x2eP90uyIn2RVdh9lyxPJ3iKn3Hi8CYNefsEVOcKz5EWK9rqs9L9R6r
	2O40T4R0P6gVNrzbRAV3vMh9boivXi6ArLAUz5LQRCRxSKKdWdAuCFguyS9jrssf
	1AgfVtI4fVMxDXtEKigKje2lb7V8l7lKsI2+qiR1RLn3OEfk9NRxDEMIRiM6MZDk
	LBcRaA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0ss7m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:40:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5360b8cf8f5so6007471cf.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647257; x=1797252057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NfzB1o6jDNPS2wscCqLKBczJUKrXhxfDYEefWttwQDk=;
        b=AyG+O4ByHlB/qNIqbXkYkZz+GgU5bHy16XRO/GkwCcp9fCrN8dfkecmg56h1vvNLau
         MaNaz8/L/C5cHV7R9eeQxpQ8Uscs4IGeDWl91UNpfpGktW5QSeakrg3+QDqPzgfSH6ZO
         w8OPy+xizmvpodYOwlI/Aa3LvPlJvdHPc+Ygyv9O3uI0cDHEzrLw/NMFjZv/3ZbPrHC1
         N8XV0sJOjilACr6Stf+k5VyYp9+lc/XFdwupe95IsQUGkG4HpxhQsSFH1usi1daT6zFp
         s3KlZfp9DXnCgNhtj1sWNnZ0vsENVZgRJArfOAO5rKZyvdaDDE/R6JFtU2s3yHrvXqST
         O/xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647257; x=1797252057;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NfzB1o6jDNPS2wscCqLKBczJUKrXhxfDYEefWttwQDk=;
        b=llWoAJnvvmfUnleHRQ9soOqo5NNJaMH8TZSryDTnlVuTvEQ2f7Ll1cQh6Y/Amy27kt
         cqjP1wDkKqagpmkzEJVThq/qXfqchTUarGcV1CvxemOOP8KTOCM8cOMm1uTM6PgsyUIb
         y9Cayl/+BWOqrB79BjEGiAMMoTRJvSYA5OpyRxR7MSh3l/dxeDmj4dsR4KYysmKwm+QI
         oRZhZ8PsZNn9CnPgMoCFsgB1RLMk73kVm6gMVLXmUEQ3PvFxR2R17CRHDf0uMZOdlXst
         ipK0R5SBF3U3XYuXb8cFdPqZ1bJHi3sHeCSxcNp4PZ5BMi60vU7rXcdbzqX2uVVy60ZM
         RePg==
X-Gm-Message-State: APuU4Z/1w/7NhQIZHqLkLtyAhYhcVeSJRdx8Jcb3QEMd4Ci/YbjWSQyA
	XGf95va46+7bz1UC9ThWtS4eTe1c+f/W3yExk+1lU6VEAARpVzLDjv8ESRLI50U1f9fCc5YTEV1
	0qflJTfRM4YjQC1srbrW4A5JKGfwmfqMxkre4TkJRyIwyaKgYDjkY+9fysAzCQr3V
X-Gm-Gg: AZFdTZcqQbenc30rjF7Ity/gKFSKAT15e6Ru5elVFtr+yRwKV78ZTDX6iNtIP12Oomf
	yVOMfH7XUjo53yQVTf0KLT5K8Vc1AxPMoIrrfBhidayCAtKMYi9IF9kgQnxYrEGQHRSOdpLxpzH
	MNOM+nx1Tgp80g/JcCsTbnMdesEOb9UrTVzMY3ziuViKOnVVkdhWbyJThO3gTwOa+VyJvRVYHlz
	qBEUs7KCf9VGvBKrY8luZztS4JHSlt5RfZTnWGdhGysVHFpiMx2w9X61FbmzR54588jafeGHIzV
	qCP4gRXri6CIVg2snWJueboWHedCADbfjweI0SnpZS6yHvpHfXOEJgzVVYC/K1mwLO/IydQB+HX
	MOsxu6EcT8/WYeFLZYXy/qmm4AxlkDycFwWjcNQmB20xlYQXeW1IBPyrqZSrFR73vWhvy8Q==
X-Received: by 2002:a05:622a:a6d7:b0:55c:ce7f:400d with SMTP id d75a77b69052e-55e4629a6d9mr136799021cf.3.1796647257372;
        Mon, 07 Dec 2026 04:40:57 -0800 (PST)
X-Received: by 2002:a05:622a:a6d7:b0:55c:ce7f:400d with SMTP id d75a77b69052e-55e4629a6d9mr136798561cf.3.1796647256884;
        Mon, 07 Dec 2026 04:40:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ad28csm34091081fa.28.2026.12.07.04.40.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:40:56 -0800 (PST)
Message-ID: <37af4f85-5710-4bbb-bb91-7c97a3a5f457@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:40:53 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: Add Razer Edge 5G
To: me@fromdisposition.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-razer-edge-v1-0-7cc9274057ab@fromdisposition.org>
 <20261130-razer-edge-v1-3-7cc9274057ab@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-razer-edge-v1-3-7cc9274057ab@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX9XumgfUhYaCm
 Wsme0YPCFS0L1KEA4UTXUDqDMxYIerzoEw9BmRofDKzfpMjldNA/brORM7XwrPkTaZBhOvxarGT
 ALLymJD1ztikfdoGG+CjRkFZ+a2mgl1OKEgfQb8DJir14aqoYH6poL2IBIrwIgw29qjvJtMhWXd
 c5GG2CY7N92gZGxwvvM2DVu8dVcmjndD5wiTpn08uWfA+MDW09BYEHf2j/6OzgnywKCnVzVDD+y
 8koFBtg2tWp/vLYPrO64nVNQnooKE5dUfcXuNcOX1b9tMrPmL5YIW808kcH0nk5VqieZOWxgIuW
 7xiHiHD0a2mlrfZDJQpwtlPhRBucUQJ7Po8oAWuhU4T9U6WdpqpCQCocaz6+h5R7XvIyBWBYTjI
 JXQ8KRDTuuHrb/H0su9iVvBEqt1nfxFoWU6Fiy7QenqJlYVjHiUqNrueJVO0ny+ASlhwrPKFRvc
 EYdEFkN4F7MxjkQEi2w==
X-Proofpoint-ORIG-GUID: TnmetYFwToXzqwBk3Oz0iqoAA-2QPER7
X-Proofpoint-GUID: TnmetYFwToXzqwBk3Oz0iqoAA-2QPER7
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16a95a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=Tt5JBQAfAAAA:8 a=-s-oYBwnygbMJL1DcsAA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX8krXWN/n11L0
 kZY6i9RXyQtvlTj7IgGdNaWUkaXieCqBLUSgRwwhPIXakaGc2fTbuCBOtlkZ94ABcgUpZRZ8/ZH
 LU6dhn0GlzAvlklBEXNKmHQ3AywgY6w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070040

On 11/30/26 6:59 AM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> The Razer Edge 5G (codename nicole) is a handheld game console based on
> the Snapdragon G3x Gen 1 (SM8350), with a 6.8" 1080x2400 Visionox
> VTDR6130 AMOLED panel, a WCN6855 for Wi-Fi and Bluetooth and a Quectel
> RM510Q-GL 5G module on PCIe1.

[...]

> +#include "sm8350-razer-nicole.dtsi"
> +
> +/ {
> +	model = "Razer Edge 5G";
> +	compatible = "razer,nicole-5g", "qcom,sm8350";
> +
> +	thermal-zones {
> +		qtm-n-thermal {
> +			thermal-sensors = <&pmk8350_adc_tm 4>;
> +		};
> +
> +		qtm-w-thermal {
> +			thermal-sensors = <&pmk8350_adc_tm 3>;
> +		};
> +	};

Please only perform overrides via &label references

[...]




> +&pmk8350_rtc {
> +	nvmem-cells = <&rtc_offset>;
> +	nvmem-cell-names = "offset";
> +
> +	status = "okay";
> +};
> +
> +&pmk8350_sdam_2 {
> +	rtc_offset: rtc-offset@bc {
> +		reg = <0xbc 0x4>;
> +	};
> +};

Are you sure this is a free piece of SDAM that doesn't hold any other
important data?

[...]

> +&tlmm {
> +	gpio-reserved-ranges = <56 4>; /* QUP SE14, owned by the secure world */

Do we know if that's e.g. the fp scanner?

Konrad
