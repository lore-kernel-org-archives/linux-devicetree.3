Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322998;
	b=lTCSVTqfqyHzCF4WHZYPMKA0gkp9cp9MT1O2K1NsosZ7zNkbZdyHZLqRQTSRN9gJh7E6
	 6LZPY6cLbbj3nMdnhgARMuF+fsjwkN2rfjhL8FveDKf0bLuiUJw6EXrpVAb0KcSBjlInD
	 JQKHZPPsKDpVb/f4mZELUM+hsnQbklL2mooZAphnlPBY+iQ34LkKMP3LGXYbaFHMMzQmw
	 hE4J2Ae3KGdyRfpBKcTqKWMLKanT4nKZepMHoQ7cRF1QaMcehHABt/gDYpMYYao7GE92D
	 fNO1OFGJnzFRipoj54rLtLJwFXkAvGvxEzge8WSnkhaydXmc2G+TtQsR457y/O+3VFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322998;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=;
	b=KobWwTXp2SQR7SC4uVI5rBo9uKjVIJRiV7VMBkl98qPk1K2mLZnFbGEp/mLI/f6P5IOA
	 rkLd38HbBZSfDGTOjvCsIWkYpLigU9vIiHLevxfnnbznZ2byZOMl9lyZrEha5kIujgTo5
	 PI2FUqNMCoZU47W7VnSOry0G6llK/A6ekVLesadKU6H3vDbzez0oWW8yXDIs7lGb4eBfq
	 MrDtDqaU9lGaVumKUGyCcqQzd0ZgICIo9ecZ8MfotDMcG13U0In6mY/2LYo3wS/HVV2Yu
	 niQHMiEFWPdQUJK45erb2JTAIm0hVgP63eLNXh8Hn4rRLcna075ClBl/VGy9Zv5u/8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="M/dctEeY";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRqYLxb4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE09D606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE09D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M/dctEeY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRqYLxb4
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G4mb2170136
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:23:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=; b=M/dctEeYRbOXJCz0
	d52J/3uc5sKNzt5OGa+TofUHV8UhfKh3INxZXya2Mi2qqH+s3Togx5KniD8eurjL
	4xzF/altf3/3GHN2ynlZsp1spiTYaZfg8T0+7JNS/KpseRq6/fcF6d7NbeEnPpmG
	+plynlr8hsbtvvhHs8DjdO8xjIZCgwEZ7xVYnF7vLSHBsE+0cJoFAnbrYQ/JP2d2
	7c2n9Ir09EfyoalUDddwBdbKS4w7lafOcDz6ZQPoGbIgMwVzdMexBPsmDRjly5Vq
	23mbtVtOcAtzFHLjLCH6oLrPTi9LI0EOXKMlHrl3QmXMtKgTf6xb0LGFQP10dlSy
	EYnupQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja97re-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:23:17 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso1171421cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322996; x=1797927796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=;
        b=BRqYLxb4B58eqpoeFODQmZdxb3azSqLBG0V6qMMx3Us4QIyTDFTJlDxccFpzgQau+S
         LuewaPvRGdR3A3S+FU/Zywpy33DK42dmuo6KDH/Tnj9Agk6l/QI71Ik051aQ8v8Y86CY
         9XFVOS7UDhrKHZ6Oaf5hSqNh91d9rObqVz7Y91DHntLQDmjpShgTGWyquLnTvJr1fCA2
         B232NK50S2bFinX5sdutFidCIPzb2EIszBdoH01yp3vyYQsU1ZWBoryYonp7BP46njIG
         CNYmt1q1hGIV3di2aZzUy++Wj7em104wlHaGS/dRh4VV/IiYqrSeSaOQQ8tjfTANTY9H
         oSVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322996; x=1797927796;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=;
        b=TdNi1u7VCeRnLG+Nx97F1VQVFV89n2isuQ7PdrCP7FoNuW0V/+rMGpbISIUUr/7J0Q
         lUo9A/VkiV6JB9RsuED2t/oAE0vKvqAbfHimdLLO+TDkEJjyTL9LHLxs3t43g4JwqAbt
         qZdi4Oj9wc5jNqv0c3ZIlitpT1pF4hq+8hNM35WyZvdf7SJdS6G0OWEPQbmkdg5Rvgw5
         lalYRyQYHsFe+gg4wTCEJG7mvB/TwhZ+dHjmF5Xr8KxF0SthLpBe7mY20qxH1kf3JfbC
         cG6CZvIYDZKEHxejGoLX4utxsseR0G0AVvMtqFysSzLCXQwfDrkB3NPLKArBh6/BWFPx
         Wxvg==
X-Forwarded-Encrypted: i=1; AL+hErE3bcbpsHj4jdmu+MoB+fcCarkMviOi0qv6jVy0nu7pS9yT1VyhodVDoGErXKlwlGdGcNi0bwFVKxgW@vger.kernel.org
X-Gm-Message-State: APuU4Z9FvYmT/pXM3qR6w6xv7Y/fsN5W7KM2lLw7/pY0unTFkvpA3qcO
	M0xkNcSVJsOR48ehl78af458jHlNMAngqQLGswMLmBPwMOUIoHSzFYZ1jsNzsaRQAuEcp370VPb
	iuDeZre6GzJuYSKxjf2KtNiffWZjEK59iZwKGw4/NLFr3/O09oe7+vcZ4Y3pmOc19
X-Gm-Gg: AZFdTZcI0nwXi7QDzPvyXsdF/k4MPED12mGQg++AyBupFs96/V8eR23xaBjjjK1OgFV
	ifYK81lY48G0Hm+8v3uc9veTNpPGDUHuB3pakDWim0HKoxNlytSDRL+gZuMPBInXPsZEzE6CDGY
	MHoB8YG+AfHQR58WKoiZ6msfUHQ6KZQ0GlgWgvqZ7Irne9qPzGVNVn9KpeRvJ8TsnVuYdnn3hVi
	qabHF/PPP+C/1XUO2a1YsAU6valyKHAo8s4D9UGhhZ1fU3GCh7wWkchpP2IDtlVf5sadWF3LTwy
	teEA+ppp7jYLdueOCgwZwxhJafIyjjOjvxE0gMKs7Zt4SM7fp3mNb3G4nmnTFpIWQcQ1Lw7JjqH
	/aFznAJgyu2lgTjOpQGthBScGOClJPP3JxpEqfWVMec/qksVZ5Hi02jeW1AI8OhIBDo/YPVM=
X-Received: by 2002:a05:622a:4d46:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5602ffd0189mr37677251cf.0.1797322996184;
        Tue, 15 Dec 2026 00:23:16 -0800 (PST)
X-Received: by 2002:a05:622a:4d46:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5602ffd0189mr37676601cf.0.1797322995523;
        Tue, 15 Dec 2026 00:23:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892532sm31127066b.49.2026.12.15.00.23.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:23:14 -0800 (PST)
Message-ID: <77553c45-25fa-466a-8e06-ac8c8c2955d1@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:23:12 +0100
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
Subject: Re: [PATCH v2 2/2] pinctrl: qcom: Add Camano pinctrl driver
To: Aditya Choudhury <mail@inferno0230.in>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-pinctrl-v2-0-bbc722e61a6b@inferno0230.in>
 <20261214-camano-pinctrl-v2-2-bbc722e61a6b@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-pinctrl-v2-2-bbc722e61a6b@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX71mG8iKYh/oW
 mz5F1wLVuKoQ1k/XtqWnKJAm+b1qyC7DhTlaSFbGi31no6Hkk2ClGC+wtBszof0URk6b0VtAvhe
 DGqqgqsRwAdDbR9YYQhgWQLZRojPklQ=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b20f8f5 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: MIRUyycmReD4OcQO1cytblpyHNF8Pt6p
X-Proofpoint-GUID: MIRUyycmReD4OcQO1cytblpyHNF8Pt6p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX5YUMUmPOA+PQ
 5vYPWtL3yVcb+DHAxAbSPQC1dnkclYET9XgNGYWLFb4R0zdRLhAnVg1JRPXelMn/+oKUTb91aKT
 9KuDpdBEWgJQE7IpVLT9YpiRiKj9/KmDvmJJrWTh2OgjDqyBWnPiPeb+hF+Ir1UczM0FeZlL3+w
 xOKtAiOBTsW0dvk+aEpeNaGW+i6Uq/B9CuX5ybavVIefJEa3kjvDyJP8CqG+Jk8ZUai8NvwiyrK
 JfSti/KGGngcMIdrB92dufSfJNXKPDFZMAiI2JWcuDzABDHlSe9+Pah8IuaWxq/oNjuSC4jdYzd
 YtOFulDp7/Rt4bH2uGCatU3EBDAnIJt7BVI5hEkoE3XaXbEigzKB0JKJ1H5+Qhx3UqNbBAEPw6p
 8/gwyX3UuQZpADg9L6SN89of1UMeIi5lYMLpx7TKMgTe4no2fNnHayvQGNZ/BwimxZQE8jF+IcP
 omMwsXbdGkNKOgpyg/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

On 12/14/26 5:08 PM, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
