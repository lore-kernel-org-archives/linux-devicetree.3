Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415369;
	b=M/te0T2xtvJVJgd6OcihX1NffDIuFtSWtaVd7Tsd5LABE1Ak95LsQpE5oAeCqmCd9evb
	 svvSSzQaVp+y44fbdsPf5aV41RK5CHfhDI9WEVVSvyxUgt9OLk5sGCrOGTQQNza/LCmWT
	 qEDEgtKZDLgALf05KRcPwg8u6C1nxTZJWWagWvHmkTD8Yss1U/sQh+WTbsdO15HTip7xS
	 PzivMqR6ToscXToBFnUz43bKfULzUGfEYj0eoGbfvHSykyrl2WMLGhs+22jY11ScE9Fxr
	 NqCC8jNS/3aEBmkgJojaSBM0nVMA4a7N9p0crp3TaTY4fygfareQ+1ogKYYUaXW9QcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
	b=BQR+0YsU4QPrv/2tD4JOo9revwcWE3CFCg9GbPBrwqNFRrGCDq0j9oBxMONsEhZVpF5b
	 24EmgShXrFVcyCs5oFbxQp9OSUI0MGj+LkrwGzgJQnU60IEBM2YHVMmG5vq2zky8DEsK3
	 p6h9MN2GWXQHVPf2tcrwx8n5zofUSi+XOL/cKw5UHyxZLUIkUyd0rGbkO50sAUBKGXRf3
	 hNZKM21JuBN4fCOnxeVGoWsMlxxBE9UGTociwFDKmLhGEZJwsxekK1m+hL8VaEUiHN3TY
	 Rz/X6OTyBUTkz88T3u0dSp6Lx5c6UdQ7bqtkX0rObtoQ5Ghah+JFwtjt5Zv6MrzDVDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eV+kCCze;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYjcbzlK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB3D606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AB3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eV+kCCze;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYjcbzlK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8Bxkw939801
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:02:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=; b=eV+kCCzeJiY1ASD6
	XnMZ84RBFFgJzALtOWOs45gvpvT2Gbw0GMIVdZV/c29KvoN7HVB39ol+XyAal2S6
	Q+8V0iQ0DKyQy2UwWvLevyeOsV+IU/OPPcTt51u8QQf9ZS/jwm3Otq16BODywK7h
	hnRgcf4Bpoq6NmsETpJsY+CFS9vI9+PDboygCYozO3SYuGaCxWPqwHOnulpQ8xuK
	PjVVZLf0DRowsjNnV+votpc5flGiviXn3T4oa94Zw2UfFw5Iz+DQsIpyGDgqdbS+
	48xi5Yw4j+yFMMp17NuoK9tQcYOnJUSc0HDrlNHuCISIuWTriw9XpWN26XZBVYwS
	hVDDqw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5b1wu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:02:47 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99f15942731so71908241.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 02:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415367; x=1798020167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
        b=AYjcbzlKU3hUDZQiKC/z3udnPYkgoN5pr/cLAhYGHYMk7OsznC3d52hWBakCBnG1KS
         qZ10k+rU5+GvFr8I5RJJw0sJw5KjuI1Sby08vzgdTiBzs8JVW7WnrYTqwa6VO0sLzPl2
         nJtq2Hg+8R9vBjpjDeR65Y4aTPPnxBdxM/k2QjO3oWSLHaTymdDwgvEZf3jBl5Q3H/UL
         lfwhD7vdRGlRqoRqHNC6Tw3Kpim7iX4qlbb+V6GxLeYYp4PebR+O5BFQMI+wNVlhr/eJ
         s2MuD9Kx2IliHvvtGQsjH5yLpNYHmk1jdjgX0h5eyM9uNxnzyN+kW181sGkqSchjHNr5
         CLkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415367; x=1798020167;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
        b=AW+7lwR225dj96GKpNb4hEhPcUCn3tyJDm+HNx+I7LISc2dYP9PeYlw8RTAs6HNAwT
         Ughs7oBFVE9ZQzhYKrP1DiPwoFnSPq37TQxCaO2mW4uO3NSCvYqLm/sQOlRQjrlL5GAE
         65j4wZKoHvzLWx/mew0diEYKq7dzV+waiO93vKbUZqaNkHNPsQt1FCKFspp5d8vH05Dn
         +7FnLRSzuz/a0/s3/HMKstolCIXv7lKYxUlsAxHBoSz/l0XDwGJSRZePmyiZUZSs9ZJt
         ILRxWnuQYy02sWmMawHwSoJKrmmeVfAq1ByLWGJ9bdrSQJ0lkLQVoEMuXTQeiYXPkwM0
         Mo+A==
X-Forwarded-Encrypted: i=1; AL+hErESApxSg5KO5aALlDLWFgb0bVHhIRlBPf0uEpOoZneGYgN/RZqgnzUFlQB7NgioVDyPoOFl0/3juULt@vger.kernel.org
X-Gm-Message-State: AB4q+uEM3qo1SPY+Jd009ra6MuSYYI0pMKwHS7BFKy37zjECO9Hri4Ql
	ixGsmtAE0boMUhqzjYajy8z3hWvfbueFDFT7r7NlbocaSaAQ6CNH9ehhfZZkaNjm8sZ4wUi2kkr
	5m2UpKFK7bhZhbIwhSOjDqbGkiD8oLOlH5v7MPyDPvw6+dEyZPXXZ/8ftvFSENlXp
X-Gm-Gg: AZFdTZdWlKUlSmxN2DV6+Iii8qcqB3wsamHJNJRE6Iifgf4MFMG7vl+VSHoO/I37opk
	uUrZMcN2546ULfuorsdeG/633NoJeIql0fOfsSawRZVtG1PimDZcmaEu8Fi9pieWX2b2/995fcM
	FCHpoZVYIjw6sT9xhMLhsddHGSogiCfxnzjpXRFlfxNrnyskNvNnd5WwwqM4FU5zE/rXJENVL+e
	focK4SkYCstaNm+dCDlQIGBugzsLLpxZz7B2NT8zIcLd54KTN8a+0rk9R/7ixNSWp7DWgxlndZo
	pbDobt/gylo7ZiLZd9h9FzWEhUqi+T81GVrAdeRFIabUlVieHqBSD4/MM0M2RLXRL0nve1U3xfV
	3xgCmmC/ho1Am1JH3xj2Cs+iB6TAvKOeFXdVSjjQk7rnGlyecMc/cGKwJokcvR+ieB05jJ5utVb
	idlyq1Mw==
X-Received: by 2002:a05:6102:3252:20b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbcfb81c8emr928777137.0.1797415366891;
        Wed, 16 Dec 2026 02:02:46 -0800 (PST)
X-Received: by 2002:a05:6102:3252:20b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbcfb81c8emr928764137.0.1797415366340;
        Wed, 16 Dec 2026 02:02:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7cbasm1698465a12.32.2026.12.16.02.02.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:02:45 -0800 (PST)
Message-ID: <1c9b6855-f054-4c6a-bada-4fe44920701d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:02:40 +0100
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
Subject: Re: [PATCH v2 6/8] ARM: dts: qcom: msm8974: attach the CX power
 domain to the GCC
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX+M/70u4l5R/D
 rL0jZMY5CWWhhL+HT/5+yQogk15AY8zSVVn1wR/yqgRCeh5V8S1I+i8M6zrHgZ253dhCCq9NL7y
 mzi2sVmQDO2vyxFr/AvNVjbGBIxAkAM=
X-Proofpoint-GUID: KzJpAsg1bEJHDtvSmjVzf-RF2uv3a4NK
X-Proofpoint-ORIG-GUID: KzJpAsg1bEJHDtvSmjVzf-RF2uv3a4NK
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b2261c7 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=-fDpiLDfHT6FIZDXnaYA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX7GC/20w1XV4h
 H1hhL23qCoQqekHwGppGbkd3cP/SNkCD3pyqV+3Fe/CI0aWnG/4QQlF1iYJu/N/1mICiPou7E3V
 anwDXLKcqbi6oYCa0KjE4HLe0A4OPAbZsqV2t+1Ni/qGUUQ9HoaflOqwTOL7Vt0JFYrLoB0iFns
 qyhwWl/frQ0HQaM8s+YrpsHE9LR5BkhL/RexMYJRLxtVY63lSEtLnhtZB6vWgrSCUJPQCVUhU1h
 iL0rCloSV84vBBvNqJRAf7CTQMu84QGbetFV4NfooXVP25NQTrwDxqy1EWxACt72NaK8E9bZ9gu
 QMGZV+442tnIJxJR5TYjypvfqlxq56jTzuoeNmUJL3QFaPxb9cNppjkpiDqR7Am/A6UHAq5gm0G
 MiTnw7gU5mysQnHD4VvvSuJfE+suSXJ1Y++BbQIma6ySHsBXYgzZTwQPAAp5AFhqx81Ig2DZSdm
 AV0fZ8bvSPwkwmXBeeg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039

On 12/15/26 7:51 PM, Dmitry Baryshkov wrote:
> The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
> the GCC node carries no power-domain link, so consumer votes on the
> GDSCs cannot be translated into VDDCX corner requests towards the RPM.
> 
> Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
> propagates the required performance state of any GDSC consumer up to
> the rail.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> index f427c92eebb0..4c7a46e92d13 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> @@ -1193,6 +1193,7 @@ gcc: clock-controller@fc400000 {
>  			#reset-cells = <1>;
>  			#power-domain-cells = <1>;
>  			reg = <0xfc400000 0x4000>;
> +			power-domains = <&rpmpd MSM8974_VDDCX>;

made sure to put it in the weirdest spot in the node not to
match any other file ;)

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
