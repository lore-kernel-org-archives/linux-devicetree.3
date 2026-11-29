Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916440;
	b=g0XuZ8N+lODAWH5gvwmCiygNU6jGg5xjbUK1KYjNe6arhl9l8GOIOU18oq7V46WJ45e2
	 6md/60bCAqEsy+NJgNiRL9U3LVOyNYVS4tKF7vFoxNMmU9A5DdD/uPZOjD0pLJRT7g8To
	 Y8oLB1HhFfKJXfHe2YC/NhzGNRC9rD+ANSZURAmkxBEkZM+jrwuoPd6Sp5RMCuP1gQtUx
	 ++yEt/JAedMNwYi22L39ciqLYac0MX1AdFUt0YcOp65GvzAB7thx1j0hDf0ruAArr4/xj
	 CB7wd+h5c557UD7UKxBb/48W5y9b2JLcRXf2yJeR3PND9ywOOSbLPUrsTp1cpEuP5cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7YhVpMRUn8SbaQN4gsbKs7SG4T8yC3yAZglrlhp5BEk=;
	b=zbnNsv+v2968Eu4F7N+1SIjjRlNOT5t2sXAOaYK5j5yQd3+4DYn7KiWKtV8a4V9Qjktu
	 ZF8T1MUXefoNNLggIjj7av7YNzXWOg8Wgvs4KnYoFu4HcBBNlcNnlFtYRwqLzEhQgVdd6
	 tABdY+xuIkvC4T0Q3zHqsEzvbHPTB7p3yK0k94H57JrDk8FIlnqqw8Tf65SV8qrpliwHo
	 L0XsubvSiDgDG1b/Kd/RMMe1X8lKaxbvjMiehgiw8makfvxGGpgFf9qCm3+yAevTHZMeQ
	 r/od56DxHhADaVfI+HDnQyjCKGKiyb10RVl28GikNUkEF20CMxtV0VlFF26u3i3PDUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiEm9MT9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IYH8ShCO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74D4606A31C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E74D4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiEm9MT9;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IYH8ShCO
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0FrZU1801648
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:40:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=7YhVpMRUn8SbaQN4gsbKs7SG
	4T8yC3yAZglrlhp5BEk=; b=oiEm9MT9su9TNUSKSqlAtaHQBwUOOvYl6gA+EYx6
	LwiSWnYaq1OMp6ycNC33HpIOeD+qT39KNmwmGHdnqXM7UCeiIeBfgfcVFlcQFWAN
	qTWa+DKszcBZ5mpXmhyQ15hmp6DeMkSHERS61UipCKXAQsSkXreasAMDa3fMzgtN
	DPSNVqU1fPa3iw6R1Dj1r9CTUP1So+0gRUeXZCe5Cb1UHioXugA/wMFvKqOs7fkG
	TAp4l0pGW+SMgyH4jJdsOJIAeFrxsgeN6e2MIoM+p+hJbNHZx3h2ak36jK4tva0y
	eP4JbEWA3OflPA6A2LHWD+eMewikoSUYOzo5LfuWPzBv/Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqej0cn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:40:38 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so13455133eec.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795916438; x=1796521238; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7YhVpMRUn8SbaQN4gsbKs7SG4T8yC3yAZglrlhp5BEk=;
        b=IYH8ShCO+zdykDpRjdgVJyJpjC1KL4+1fDLK0GmB0ci/FTAN7KL+vyFkEaMV1Wyu5+
         h0JwxVdiG7nOOioJ0TSLdNHQNf8gWqgFvy+1bR6xvtBj5iZgkIpu8rO6MR50UMRNK2x6
         jcpM5nVFx8HjWVIcNBlXPdZHmirC0XnPkOHPUMPxQLKexRZMGsGtFtkdu7EFPldVVGvM
         NweJEeWB/m02HJ2nyYib4KGL2nG5A6XKVaSBwyZTdgdvpjwmlVrBWpwZ9ev8cCA0p/CM
         48rmOJtRxlzynbSqinebnkXjz51SJ/NSlWZfr1blbL1yybfbSdyQlbKjmybodQ1akVxI
         B38A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916438; x=1796521238;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7YhVpMRUn8SbaQN4gsbKs7SG4T8yC3yAZglrlhp5BEk=;
        b=fqg7qw60uc+awJ43mh0WC/HV0Nd+U21Ptx/3TUPV5w1jq9T7bReyvd4sjp1MoSIKLP
         4pE11+SIoxkCC2rJyb24MgakWe3OBQmfwmHGRENEMviyKoI15JJrkuiUIbDswd461CBU
         B4SWy9WqUc5I5X0tPlW8ZQMmTip7V49knzjT0dinXrZYugNjUcwHi81E3bngYLcr9exq
         UDHvXjykHvkGMdciEYAZNDg9a8UX+bfX+RlSil1LWfQJnJRdA/EEA9tgH8qFBzzkzEdM
         aM+CHYrPIyJs+gzdPST4E248t8ljcpjaCH//oISP2eEgeL24n/9VLM6Lm7gQGuxODqSO
         e3Dg==
X-Forwarded-Encrypted: i=1; AL+hErFKwDbi2hPSAPX5+Ttl5DUKyMnXjJ2Wj+pNBr5KoudplGUKnBIJJtVK/cdE6iDAmU/O5xDb4wWtZrA5@vger.kernel.org
X-Gm-Message-State: APuU4Z+QEYJHs5ks+kI54AQZ7G8F073vs87P3oDTLjVS0qEeUcxyCQGt
	U9fin1pmGaOGFb1uRGXQVYzcPXuy85SHEuTJyqU7FtTioJgGItAk7JKvZm6GH7+jVe4UZXUTuiJ
	HT/pCLmzJTA7vWUlPwju0peXKlkBh9jSv8i8QqulNgCpO+JqSXZ51Mi8KoBNwkf1I
X-Gm-Gg: AZFdTZdeeACOtGxtrUYIRCECR19PLj8SvH7995JE/URrNj9AsszIxNqoAbl0CZ0GCFY
	kseZ+YNdEghak2Oa2K9VnNHKQnzHjmkTgayGy7QUiKswb9basrQgpfoP6fHfhBMKWJNfCaDuTKi
	jgtES1c9g1i8u7hLY2Cdi6VOcrEAIRazVWS3iFvR0wmZHlI95ydQqoXbSChfCIxr3URbJuhMbMh
	PLM9XzoCbIWnN+zm8/qaRMYAXyuWpjh8kIZuQMwR4mu8B5Ecx6yDJ9e3YI0tl92Unpvsk4HTU72
	GQaIBDAn6SgVb7THHdmirgru9GH7WRkMLa2m/NOqIyPUC8L1B5uizO+VC4QEREYhQ0ftyoblR7R
	Jju/0F7tYpqUWpyO2yusk9Cxzn7KqV4cdR9sBTyaSlAPtfYxCp3w0GMkAQ1oskg6YB7E6Be2T7P
	nenrRZki/1F3/u+yI=
X-Received: by 2002:a05:693c:8641:20b0:383:50b7:1d78 with SMTP id 5a478bee46e88-38571223ee7mr32094207eec.40.1795916438229;
        Sat, 28 Nov 2026 17:40:38 -0800 (PST)
X-Received: by 2002:a05:693c:8641:20b0:383:50b7:1d78 with SMTP id 5a478bee46e88-38571223ee7mr32094195eec.40.1795916437716;
        Sat, 28 Nov 2026 17:40:37 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385f68bc0adsm81088193eec.13.2026.11.28.17.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:40:37 -0800 (PST)
Date: Sun, 29 Nov 2026 09:40:32 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Navya Malempati <navya.malempati@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: Add RPMh sleep stats
Message-ID: <awuCkJeIiH-CRu1Y@QCOM-aGQu4IUr3Y>
References: <20261128-nord_stats_node-v1-1-bf12bd1afdb2@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128-nord_stats_node-v1-1-bf12bd1afdb2@oss.qualcomm.com>
X-Proofpoint-GUID: gLJTu1eCoauvu4tzg2dGJ7s5mLrDeLAh
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0b8296 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=5fpA6mWRmHOoXQah3dEA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: gLJTu1eCoauvu4tzg2dGJ7s5mLrDeLAh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAwNiBTYWx0ZWRfXxX8zPc1/SqPM
 He8Fi3POgpYry2yXj3Y18P9J8sPT4iBr0PajaF4j8Xy0mSNYzz52Q2fPTDgCuptC4TrWI7+6EhG
 oA3kVEJxJgJHslcDnK0rxR4dAp8QPzBdJGYLjDG4+Q0Mg1iqKo0n9SvbVN2+CpR4KYs9NVGrsgy
 FY1TmvVdWNqo8CMQ5G5EmBhHFOlUCwruHhK2wJtrF8G5KIEtankburzxEznC9+r+n65MUfQvB6s
 QEMJUdOY2iymcPdGy+GIVhFEu3T6ih0dUAwODZov9VdqNNmmRWmBg6A5EDgzQCdR7Zwj1MDAqyL
 Ra1QAFy2VQt18SAWplnRiI0kM984aKwWoUutYiAewh1n5cCTyOSsPtHf38dXC9Y3UCt1prskAF5
 hiIUMn3IKtPtGAwjTFBR5br5VgQW5HUs6tYCsljfQ3MgB4iXVDmhTbnHiNWxqu1dVXvgBSDPBFi
 +051vc3v4QObcGOh5Ug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAwNiBTYWx0ZWRfXwt7dRW7IK2Gb
 4RsEOEJpI7r6qUliNWdF04VOlf+3YfaMraa2khMdmU6LP9UQ5v90FbJ7mGbgHyV1Ml/Rbxo407t
 YAgczXN1Ko7VYkOsOnKfKz1bD0ie5HI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290006

On Sat, Nov 28, 2026 at 05:16:51PM +0530, Navya Malempati wrote:
> Add RPMh stats to read low power statistics for various subsystem
> and SoC sleep modes.
> 
> Signed-off-by: Navya Malempati <navya.malempati@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> index e6d0bd21744e..f0534769f41f 100644
> --- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> @@ -1845,6 +1845,11 @@ dispcc0: clock-controller@af00000 {
>  		#power-domain-cells = <1>;
>  	};
>  
> +	sram@c30f000 {
> +		compatible = "qcom,rpmh-stats";
> +		reg = <0x0 0x0c30f000 0x0 0x400>;
> +	};
> +

Not sure this is Embedded variant specific. Should probably be added to
nord.dtsi instead.

Shawn

>  	tcsrcc: clock-controller@f1d9000 {
>  		compatible = "qcom,nord-tcsrcc",
>  			     "syscon";
> 
> ---
> base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
> change-id: 20261127-nord_stats_node-2e73e579b864
> 
> Best regards,
> --  
> Navya Malempati <navya.malempati@oss.qualcomm.com>
> 
> 
