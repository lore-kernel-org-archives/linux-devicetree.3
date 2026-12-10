Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916647;
	b=YHsaYXsGbhqhG1b1WYpGN8ggZIwdxu8WRMT0iR9ILdUwltf13B8uPowiWQhROep2pGcH
	 KBDymvN4whuha81A+r60sHkyYByaKa7Dx85Jlal98gVrqysiyAC4dJBEccwmdu3EuQk//
	 VAhWdGS0n/cWXy2EzVOGOvi0WyoLjTzC0o4/TAx0Qj7z8oOjtdWBElajiO4xc7NsKChH6
	 gl3MPs1mh8J9+V2ismetuwcl0qCVLhHV33V+7THlNJdZzEgnBdZeLi1qic7wRpzga7w/U
	 NNm9Hq2bJE4UBt9rk9c5Lv48uOZfq7qDLJ/Bf3VImHO0edcw/ItC8fEv3e3AFu9ZuiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916647;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=;
	b=pMczAXr9eyi/vMPpCVcBfX/ovamYMnr3uQVFih7TH25PblxZNP4p7bbQ8h13g2J00YYD
	 xKZI9C3aXRRi3rsTRkbHaTB4xnqzatAgf1d0jvlxo9KcP1VQItiKh+bJEOzOLAWVkXv9z
	 Qoawgpl6rm+ZK0/81p5g5TtKLAl/RvZW/ZLsteZU3D4t/xzBaNLUWKYrFD7a0dhAgVDvD
	 4eeMi/+0BbleBCr6RcNgWaYUscnD7GQLvgD2FGMKJg7BglJhZ/aATVLTJ4f3LmOK8Tp0S
	 j36z0OFELfObioTcGfDbaJD3gf2PkVrc/oWFFDkqp3t/kpSRwg5IvfNEmEkKHQX89Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PLoEVw2H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j4vHrZdN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E143606A32D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E143606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PLoEVw2H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j4vHrZdN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD8RrH3749388
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:30:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=; b=PLoEVw2HgCs/CAfo
	6j8YYqVzItutNFzCBPpxbTt4CjZRcw7GGptm7jIcYOr7tRz1dlZQZtlnAKUkzFNP
	rp5Qt5j5YpwZ+I1lTNPLhiky0hHS6SQs8knrHw2KFFSolXayhdhnlTPWHFWT6fny
	llxYpWRZHVqKEnAhl/12JGRA/FEtALb87X+KFRBeqiIWWeE1Hqxb4Yqn4lpS9fwT
	EdHgo0L6YMf8Lujpox96hLL7GiMoMDUNaT9M0p47i1einaSHae8m1dHomrVQAQlD
	EtBIaYkkM6fnY08/jfU2kVhliWI5D8L9/aCOP+K+BrK3ugu2diFqZUk4Y4HntnAj
	NCsyPA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnphv41-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:30:45 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db0636d859so148432137.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916645; x=1797521445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=;
        b=j4vHrZdNsSY4ePfisV9brzM5IULOCxeEt63XkjXnC/KLBpPlAiSehqPpTZdqf9l9u8
         wu2XzHhX4aJfQKWSfG8TFG1l2jVIEQlSWVgtjSnU9e2L7fM1CjzAyGo47pa6KlwoC+rR
         npKNy2naWbwipwnZ5vhSZdgEHQ4hjs6q1v2FTAicBpG6sS32nIzvXU4eAxjlKWNBRbZ+
         ezdODKYsDuHtlhJwfTA0+J2T/bBwVuuoN5MVWBUi+HKkg5wmvock1oT1Z1+jSqmFJ/yf
         r365GWQDF7+sNAxH4xUlkN9Wrid0MWqExdUwRB0TzSppzsmvwElguJNnoSsLChWxqamZ
         kf/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916645; x=1797521445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=;
        b=TMyHlQYq8azpaJb4kxvUW+9ziVKJM6bhqxxNTKWZ1pRPYvMdqRCEBF1yruWzaMk/Qn
         yCdHRF/JffgKvhFtL72Kme7L8XFnhvk85ccW1vZir2pP+ZdvqEviyXRRQ5Npm1oZEzIC
         BZs89TIbMk0wXNgenUTVM518pJFhYVWDLrpVmKChl7YC7Iz5Y8U8b3qtEr8LVM8DaOHh
         UeNzGYrFpxoPeJndZTQSPh8/ieuSeYPo0I6SdUU1fND8WTDySW9u49n+mM4mcVVsvCem
         Yz2VymZ+1qt4FZZF8zYGXA6jogaSBLQsd2M3wyIY8rfqz8kAXrGOCZ+fN2ZVfP2KC/FB
         h7bw==
X-Forwarded-Encrypted: i=1; AL+hErFOxX9L/6JDBLV/N9GOFatHbeCD7e+XH+mu3pM6yDlFnpbjk+5SmQEOKDjmHxMqO/lpSSU3is8L6Wxg@vger.kernel.org
X-Gm-Message-State: AB4q+uHAIUYlnLCtAfPivsyuOF7hxAFfgZ/l97yy5ZJgkr5t4ElGCjY5
	CSGqTO+mWTyIpOeQcFFtde+ERyWW/AM2S2dGHi7gLTsAV+8PWTLlI7Ep4J3QuhAlCA6IDmFT/60
	GSwMoq7DuD32WCKwUa9EZwfONVcTORKopKC4qudg+fWCBqWvQ+nTsfOg/LL59C6s5
X-Gm-Gg: AZFdTZdCaOm/QI+Lv+vlxh2i2dt9zZ4gYYn+q9RcY5Bxdd1mXC8e3cs7DFfPO/xiW3v
	TJgLZNz2jWktoRmuzKeEKhAWJcY3lJFw+RpXp4StV67TZkJA/a5PmZnHkp0e/oYnyeUkhCD4Szt
	Xr7/383Jb4bvC3nHUAoLRmSUhrUDPnebxhmO1KRJb71VxDbyKASTc/8n5eNOv3wXx30SwS889Zt
	Rev2VdXYDHofMrvIFNrlMxnd0bXlO1e8BSDV4xCDBndxiYgfVRJfTp4eSEXWe6n/QWF/NBIcyEX
	BK02vvOJ0jfBWXzOz9KXzJB5DtluYol66Xjsbpk6EJ37+RsNDT8yyEmk42V44ISAqo+oKyIzwRC
	USWAzJnY7kxF6KLyg5MwlwSwM1/i3CW9w65rspiut++8bGz4WMITGHWXDeY1CLgUepGwabxQ=
X-Received: by 2002:a67:fc43:0:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db4ff28ab1mr3402676137.1.1796916644421;
        Thu, 10 Dec 2026 07:30:44 -0800 (PST)
X-Received: by 2002:a67:fc43:0:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db4ff28ab1mr3402616137.1.1796916643795;
        Thu, 10 Dec 2026 07:30:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm1864392a12.24.2026.12.10.07.30.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:30:42 -0800 (PST)
Message-ID: <69847c2d-4e6d-4006-ae60-bfab0db00ea8@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:30:39 +0100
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
Subject: Re: [PATCH v3 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-6-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-6-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX4gXw1vcJGh+A
 TAP7ypmO4+VJ4KgwNSzSQZPuni+cHWgCQe8z+EdhRJjLOQacHgu/MnZYDEF1Rk5YKlo2V/QV4MU
 E1ve06Oqk4t1haGzMzmZIVdmFosw67TruM0Bb1Lw+yEaEGddEPE6jEWtoSL6JPPhiMMmY3JIZwC
 ncOM0PebWK4t0uZWcbfVktd1uCr0RL2p4mqNeffZLDZboBmvQCgevXouvVQ4rXCMj44PeL/ESWz
 3bJKa8FXJlR59DylpJmpOD511+CtvBKFc/kPkoxcEGNXSNLuR7FTXSzpK3wUPi2vSdi8jEU96tI
 bnNg0xRQWqmh8p72Q+Zgoyk7bpKMlsDi9/+BQuXKqtwtwmGvbiloo8v04rdNj5/WD96VjoDOvIZ
 IUClCh03lxLV6CrIpvFDb+Y3oAbA4BZOVXF6ejjDaeJsviOdvQE9EtDcbC9sdwh6NcBgpW8nj9G
 W49peKR5sSuY7n1lodg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX4H2iPjH/MP/i
 kZUDGJLh3ITbSb/WVE+clrIlJyJgqb/yQWIdvR6Xw6Nc+42IAS8/KB3SYCe40MetZy8bOpzpvOu
 ZhQQwnIy8nt8C+Gp5j+0AgqNw7DSl1Y=
X-Proofpoint-ORIG-GUID: Fcn2I6i2b86TGPCBP0rIv0MsIzEQTk0O
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1ac5a5 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=RgBw9RmQAAAA:8 a=pGLkceISAAAA:8 a=LiVT62xij_yGLQ39Dc4A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: Fcn2I6i2b86TGPCBP0rIv0MsIzEQTk0O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> Add SC7180 CDSP peripheral authentication service. It is fully
> compatible with the one found in SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

[...]

> +					compute-cb@1 {
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <1>;
> +						iommus = <&apps_smmu 0x1401 0x20>;

It resolves to the same thing, but please make the values | 0x20
(so e.g. 0x1421) and keep the 0x20 mask, so it matches the docs
exactly

And please move the node to make it sorted by unit address

Konrad
