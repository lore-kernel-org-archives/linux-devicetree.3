Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207384;
	b=kJl5NafRzKMhu30iJ2AoQaZijoewQVu9Q9jzN8fWlf5kwn7ejwQsKIX3wUO2BbqDEzIR
	 TEOiGXmfGJyOzHJODp6D/DRCMHllRbk6tf1xFkaj/pds0l7tolDz9KwaFlD/qo+h6c8Nn
	 7Ama8+n8GAf9kmNHSU3H/4BTgN/Vm/TK6Q946JqOQZiBTav1DUOqg2MyTIzQmFmF7OkxK
	 cThiB05/rjm3TQ6YC46+Z1dMnuescE1nhnZ3TI4/Qho2qYvUzpeYzqxokBhHhOP+VDA5G
	 MtUgudKqXjcBxqq5wsnPgXnXydM1xI4NRozokzAuU2J2UeUK3bOi0dH87jutJpcwd2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NHzmvH8vOkjRjpp+Mf4MBGk/XlgQ4dT1aVbFBFgjbw0=;
	b=3QDfwR/ho+X6CFss2LzIYv1n8wDClQpikEPtwmRmDyXseyqeo73FPEbQQmam3QJbe5Kf
	 nPMyxe+jFE3/VS5pGPRcCQHQfPh0H5XdH6JolkuNjE9iDhd6clV4Ex08exCR7UIY84lQ1
	 ZIQRvvFOWjarr4vXCevG8esu8vir410n4ZKaPGlSbMTD3NPMil/K3I0C1QP4RxwL2VDby
	 hYZfLf7y9ju6N6cJsrCTEmC1tXRTFfUW/j7nvkKxqXPNw7vLOadT0E2L7Ovdm1sZ3tLYh
	 QVwjGJDyJ59tnWT7WkwkQi9fo9eXPzJQe48CRAGA4fRPKXBs5ApgShrtY4/Tz6G95Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E6LOxZcd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DIgB5fpt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5493B606A686
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5493B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E6LOxZcd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DIgB5fpt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGvY3829943
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:29:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NHzmvH8vOkjRjpp+Mf4MBGk/XlgQ4dT1aVbFBFgjbw0=; b=E6LOxZcd+myJPfKJ
	U0LGCGcsFeL9T5sNWP/Uq4d3AwZ3gtcFoPrBSEagK0S9uPNI4PVBcC/MfqjeuoqI
	FOTo9hol6uRPw/Q2oQFkRl7qUEZRXXzEmexc9pG/xe7v8xlanR4p1L0lskUnmF4p
	CXW0TqYVa75zKkgvd4Htgr0GeesLrtW86eTR6sHnGsAfg4/KoRGC98rPuV6UZ0+/
	4quqKWNLbKIdkDsJfKapRVt0xL5dbEfRCPeS9eUZ2SAuhOkk/xtPGweA4hwjtIhz
	YvPWvtXxWMvkdMa4ewLp8Gu9lskmWIHb2CGcG0BwAGKptWwDWxtpX+2zWTaEVchW
	icyf+A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9k2kv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:29:43 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53657d237ddso20118791cf.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207382; x=1796812182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NHzmvH8vOkjRjpp+Mf4MBGk/XlgQ4dT1aVbFBFgjbw0=;
        b=DIgB5fpthBAjCVrY5Fz/RpVrDqifg1I9xZs7Pmta+WgbnPws1QN+GNsUQE/vV9q/es
         8NYo03IUySZchRYiXlXPRMzY9wtuBlnfn1Iczg5Do5yRPp1ootIuFriEDzbYIVY8hdML
         qt9mPz93CEStRKJQyojJLUnAM9+tt6F8OkyoRd0k8Ut3PqgOKWb6TAX0cI8xq7YHOvfN
         vwSIxLwf2szS6ZiRskrUaouOE7JA/xnFMx6+pBINd6RWNmBoJnrpVjSsnVIMlPozAE1M
         vk37rm4N8evjefayi572jcJ84sSgok+BE2Q4BluYo+KB5SZhFKb9WukCrE2yAAR6SYiy
         50iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207382; x=1796812182;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NHzmvH8vOkjRjpp+Mf4MBGk/XlgQ4dT1aVbFBFgjbw0=;
        b=s5mbctmVQ7mHaGLb4ZkhElNyABQ/l3yJWJcWkQ7BtgfUwXSW/gxFgnsPRoZtM0jO7z
         x2A30mANPxtAyjBINdMpvG8mLQlIEm2s/mCi1xoGzp3v0ugmfrc+kisbUymQww27fspy
         Ht39aWiMsmUL+Zk4h0GmNQBT92QzGeikDyy5fLnT9/iqr3tpr8BtOXl/3kD3PCnxrwtX
         8ZswqJfOg4nixgauYFqcUraPVj3ckycFKgXtTcN/66RoBbueDxPWAvoyfeMWetEMgL88
         ryAuJbFAKNfnhKyuR7J/RgSgmDs2bNSC+j+OS/y6CcNX0SJGYUx06EEXyFy7VjIlFgnx
         HzAQ==
X-Forwarded-Encrypted: i=1; AL+hErEhRsQSlMkiCcLf7fgL9geLJkUWDQuM7DZEcRgxdeyR0QrulNF/HRnvsm12a2c04cUE5FHP0CWrEWDt@vger.kernel.org
X-Gm-Message-State: APuU4Z+4YaxT/aCCBGQ1F+G5hE2fWfrZlytwEhrA4jOX8t0fbUb54Y9j
	j9D2H0L9vY8pQ7lR6rm1U+VyIHrmuDqA0bvV6IID488fYugCfPMv+dOAQqLO3aCAx5hnWdi8/VT
	TWsXFBYXil6EA9jUoR6QTE7FghxZ+aK7qrDuHm1vhUMZ79KT8nYWDxmLdZXbMZx4aqlcppiyA
X-Gm-Gg: AZFdTZfZ1GnkRbpm4fnZzG/KOyEFL3EUge/GIxXNcojUmXSF79egjugR/PNtCsEfJWY
	YMiWCZnes1HN9CpJuyh24CQUWdeRbvG+waBEcZ06rlR483r+g4M5dW0whQBJp2oWj8mupVISKiZ
	2PRtXzQvZ+Lhdiw+btZu445a1G6x04qnFj9O+lDfnaJQrjWYCqcGNPYDXhjupBs+g+oOuCpU3Wn
	aNBpp1n90U956qAa3uOqxmoGOhsFXuFmsAmK2vWhUKirtAIyoU2lzt34ImidVR4zm//yKU5B3/Z
	4L4BO+wIa+M0os2QIkgyV1oSkhRh+HMQuKDhZDofzzJ/1wHBUoKfj7MDkhbMUU/nLXgm7MGfQ/9
	/15LR//fsQx+JOxBB4i65uCgwxZydhrK2nqRX9misccpHQK7RNN4X4Fb3/d9kGwQ32D4tRw==
X-Received: by 2002:a05:622a:e409:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55d768cdf01mr690209431cf.2.1796207382232;
        Wed, 02 Dec 2026 02:29:42 -0800 (PST)
X-Received: by 2002:a05:622a:e409:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55d768cdf01mr690209221cf.2.1796207381682;
        Wed, 02 Dec 2026 02:29:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea28f4sm1371317266b.33.2026.12.02.02.29.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:29:41 -0800 (PST)
Message-ID: <be82cce7-abee-4ec6-9350-8dc22968044f@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:29:39 +0100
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
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: maili-mtp: Add WCN7850 Bluetooth
 support
To: Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261201-wlan-bt-v3-0-c09de113daa1@oss.qualcomm.com>
 <20261201-wlan-bt-v3-2-c09de113daa1@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-wlan-bt-v3-2-c09de113daa1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: cAKizc5qG00JksrU49i1kXXX7j-A9atO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX5S6luYIC16H9
 lsj2N7f3srllCAXzpQYGSmu0l2Ok3SM2FgceXWGmDQiYS7KcjZnDFQbI9iMEnTRkqNt1zD1g9Nx
 /z2CYV5Ta3fC4KTpqFLPX0ZhtwU7pSc=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0ff317 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=QLAcEuZ4_GruktJ1FCMA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: cAKizc5qG00JksrU49i1kXXX7j-A9atO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX8r382DzrGYpS
 JXdkYUghko0HM614/Yfe4K9hHWjjN5ZkFqYFSPVAUUUZWXaJxleE46VrgB6Ag432dJXoydaeCpj
 CN0/k0s0FwVenVo+aGhY5+3e3VvaHrgL+VjS1l6wihimo4LNSXF8fiQwP/XwDpHmCWV19wH2eGD
 c2ULlY8HzYy13v1nf1z6oIUS+trkVpetOl6VSdRIPOcyLq5bFgvUgXcAicYXAvZCIeqzSLBqgQj
 haWkRCEQy4aIOfDPu1DEFk8iEM5S1H58/so2dlNmvVtKqFtrKSg5s1GxZlbMWj8vpzFLydlPJfB
 KhuxB8nj+QcrnkMDjQPnaQHR6n3MaFfFpR6zD7uJxQbbF+RhlJXIg20M7UNZmxi3+9FA5WZ9g0A
 jhJmJvzM9Dny5PuvYVYCU+6zBiq4nn0he+x6tOPpqHMUYxS6fY6ssLzAn4qzE8R00xGlSrs89A7
 knsFpE9YjW9SYnDERJQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

On 12/1/26 7:04 AM, Yijie Yang wrote:
> Enable WCN785x Bluetooth on Maili MTP board.
> 
> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
> ---

[...]

>  &pmh0104_c_e0_gpios {
> +	bt_default: bt-default-state {
> +		pins = "gpio6";

nit: please keep the entries sorted by pin idx

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

> +		function = "normal";
> +		input-disable;
> +		output-enable;
> +		bias-disable;
> +		power-source = <1>;
> +	};
> +
>  	sd_card_eldo_en: sd-card-eldo-en-state {
>  		pins = "gpio5";
>  		function = "normal";
> @@ -999,6 +1013,24 @@ &uart7 {
>  	status = "okay";
>  };
>  
> +&uart18 {
> +	status = "okay";
> +
> +	bluetooth {
> +		compatible = "qcom,wcn7850-bt";
> +
> +		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
> +		vddaon-supply = <&vreg_pmu_aon_0p59>;
> +		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
> +		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
> +		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
> +		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
> +		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
> +
> +		max-speed = <3200000>;
> +	};
> +};
> +
>  &ufs_mem_hc {
>  	reset-gpios = <&tlmm 226 GPIO_ACTIVE_LOW>;
>  
> 
