Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985435;
	b=s+nVvviIBxG/e6Qu80qtjCAJebeMY0/CS+TDlqqmQqzn/EKcGdEd7PT79CPOqTXRlbhm
	 hsvyiw9/e1jlOrEpCmhrHnzsrQmwvWLPls38781WAA1Ies4rka7TjW4z/y8MJwOuv/aZz
	 iBN/xoKTjrqozJmo9juDJpAgVXAYnXFiY/hnC2j5tDl2HzEK6XRFOQ1oG8oZ9QH+YZBtj
	 GryJK95nMfkHUCe3zeS4edKtcYEUa/qWcxYTJCW6iP1DfaUKekY7/ne3G2UT0z7v6S+8g
	 UcKiUJ7+ts98mK8o3UButf5zDNk4d5Q631zZxVdWc6/EyXUlFr28Zk49EOT2Qt+ssjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985435;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D3yMC63OB8/ZbOQMC9omuTpAACPDJzr/G/X0OiQZy0k=;
	b=eNT6D+iicxcg0VtB2g7QP7r2IT4tov3x/nsCKXOvX4Rrn/b+eJWM5KWsH3pfG38u07UI
	 b6knpBPFxH2Z09TGQ/hTA4c5xz04RFuym1pkL30lFF6K/Dits2fPW3cnF3obbMxDuE8eB
	 a68dPR595oDrUDjGk55yWdE9BZfjEggdEaRchiOjmAbOih7Uz6FPWDdTDTgS8x7iFJZ6Y
	 1W7BpMZr/HERvectz53miy1T94x3d5anY3qhw1ExcbvP7+9OwYiRx/wcQ1i7oJkfokBLB
	 bqji82FbktbyY4lbSABaM3+OTck5xGTQYkO9ZsT/s12QFJ3Qlxpq1hsqoFOmT591Qrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGhfPA1u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qz89XgBl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADFB606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADFB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGhfPA1u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qz89XgBl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8ppBJ904673
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:37:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D3yMC63OB8/ZbOQMC9omuTpAACPDJzr/G/X0OiQZy0k=; b=YGhfPA1uEJIEBDfv
	kzGe8HnnRAgOxZvEJWqO3xTyCihEoAsH6c30P0LrMwD201gqhO+JfUR74vcSz7eu
	Pn/q6gorkmnI4ZikAe5xf49WSiuUSHxkEtq+jPTbu1OJJ8NXoGhYq96gH0y//rY+
	i/x+7XVvZ1OsP48gYFbXk3UxIbKJB6bhQp14ZasoGRHZtI/cIEbIE4hWMVyBzauz
	6T/BEgymznWVr8S4IsSnmQuWRjgafCJYa6+CUHeCGy2qO7awxWHMTIkrNuwvu4Cu
	Y2UrlBrUcgTF1JROsATj1ZlR90icYHSYKTFCPihkti2se6mdOCB3zt91JMpXeHW5
	vj2IZA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa1s6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:37:13 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53630cded29so2611261cf.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985433; x=1797590233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3yMC63OB8/ZbOQMC9omuTpAACPDJzr/G/X0OiQZy0k=;
        b=Qz89XgBlAFmWXGF76ySDOjm+KzBEkID+xXiTVjWIdUWRK8H7w5tNQhJiAWtA2c22bD
         nt/TQIpSedg9xo8Z/EyhwqTcjFTqL/hLAK6VgZbPTS2QVRbY6ELmF7dhzTltMHx4q6xh
         kGloeUjywUEZool6pRlfZ3bGQPgtkhZH4oyQj1vZNcoI1OKf7JYF3JQN/6iIb3RLkIaN
         fvcIhccEjDdOjf919FJNhhuJB/uzQmzCN4sn5GIHDPXyw9PqUJYeH2gjeuDPzdQOrio5
         AuaGhFBuh9Mkr9KjQ+yoWy/3mhhoJwdCPdhUWQSYo+hmEFNjCCQBwOCd1/cwRZ6F/hO6
         UNfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985433; x=1797590233;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D3yMC63OB8/ZbOQMC9omuTpAACPDJzr/G/X0OiQZy0k=;
        b=usMWB4HXjPw0iqpQ/FXVoWWBBYiu4/HgvusBURRyF2JdWqLYUwDUXolZkl0PuTMc/V
         LQYxd1t50f+cGaqeu77FxOvQRIsThNswlq8ld+2bNNtm11PBlBR7LFqbmoJvfzLzrANk
         SYh8CcFaZWZAuYKIzvlZmHWiJx/lUe0VkU8fjy74/kwAnsmcJDnlSQinmpX5C7X8LTnR
         tJKFnE5EEbsx/qnxqCGB4oOn+4z4Uddly+4KSf4uWaJ2K3l15UG3FrcKkg9yuO+Kz86I
         Z/Zu213snE29AQIDf1gc7q7qg6CHJJTS5kKmnX7SuJw237Lxj3DQGgxbramM4nWhzP0p
         NaSg==
X-Forwarded-Encrypted: i=1; AL+hErG+3wbQA0JezDDVULGBkkJeXpnFFfMTrb5q8ojptiJIUknZQiAOhE2Q4aY1dorAdmRQMHRTgMcigFBB@vger.kernel.org
X-Gm-Message-State: APuU4Z+dEYYbabigbG+03vXf9lessetDVTZS6Q8/NmUYXgYPnkI+4A/S
	ES/dRmPIZ3cydW7A4p/Y5LvqddPYP5P/xvkCuVZZoHcaPUJhJqnbBZShHwCD9sYkUZCAsRibGdP
	W98O2Jyk6Wp5Oz1oaZAsW9nPycB8kf7uSeMM8BZdMNA/dGBs2TcJ7jjl8EYrcpYVK
X-Gm-Gg: AZFdTZevKzLbu/E7avskDxlqRigTN0y9HAelwn1ll67u2Cvu5CmdMvarL5mOimBNsZe
	qtQrHsEt+WEWxclDZpJrpItlwmq2kIOGXgFRpr7HXOFnU83vSStWd8v0neLmVmUiI2Fw2enC0nI
	Y7t9R9BpSoaFXq5gtPEdfX16LmuHz5MyZIm8VqjwngKQIP7drHgMrCfLxJoSMbvk8EB2O14dz2D
	GPikj3SB4I02HNbip1pooR/381wLT4nGIAcw5VbxazjZBcuJyYNPc2B7ahhQwwe6f1iIbIq0TwW
	q8qclxqt714uk8LcIqsUpZ3hwAkpUobd8pgXaeg2R8QLhr/l1dzVtwuIDtomUhqV8mrtdNPSDhn
	6vSdYeak6gQ8U64wheYT9BfWM03QFTzBcLbQih3CUcM+MtRX7ELlhOCkgfG1r4OqyGMVBME8=
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr84533485a.4.1796985432728;
        Fri, 11 Dec 2026 02:37:12 -0800 (PST)
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr84530085a.4.1796985432302;
        Fri, 11 Dec 2026 02:37:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5ed2sm545135a12.3.2026.12.11.02.37.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:37:10 -0800 (PST)
Message-ID: <6e139a77-e003-4c69-a892-81af7700e513@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:37:07 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm8650-valve-deckard: enable iris
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261202-topic-sm8650-el2-iris-v1-0-18a504583922@linaro.org>
 <20261202-topic-sm8650-el2-iris-v1-2-18a504583922@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-topic-sm8650-el2-iris-v1-2-18a504583922@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX8y4QcTPe4+2D
 uv8RBMNcyeueHmAxUFA/TNkj9CWa/pj1c9jhtDnYW4UhdbudHJ1zcClAn8eXEn0GRqbBixdxlJ6
 +GZY6yEds+8GS4B0b9x81+VgrNxVhDQ=
X-Proofpoint-GUID: w-J6tHTmXTHv_sv-e7K2mNqyx1R0mQ3a
X-Proofpoint-ORIG-GUID: w-J6tHTmXTHv_sv-e7K2mNqyx1R0mQ3a
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd259 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=EIjyho8iyb3hdBnsbI0A:9 a=QEXdDO2ut3YA:10
 a=3Q3lADbaBCgA:10 a=dawVfQjAaf238kedN5IG:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX3epGGfuFqfm/
 7vTSv/f/5pBqKI2AYiOAvlkOuHi6u0hPzhXq0Xk5HQfDHx2Zl1gPOgGencN3VVPdGJ9zAI5oalC
 6icrcm9RCyyr+M+/XxWzCc/phnEKtZwLbBHegqKXnR8J4B7iEj+4e94QgoT0mT5om83BhSmQdOf
 xm6kFBrdYvF8VHlXlI8w/U3X+F5ZzJ0TxPFLy0rHWd0R5IWDL3dtESI9cgCDgM2IqVxEdh+vgZ7
 whl7mFp0SvQlEXVbOPfhBWL3X3TVxf1ccXHcz1NjlvsLR466X+v7qQl7Ako1UaUX31EcKk0CnMC
 /WrCyKW2W3K7jxHj7pg9P2fA0gTIZMQqkbX/5po+kG4D47VKMO8gR4HNUl/JJ/ASuvQIV3SjNVi
 4q9OatUdTIcOXkqObnHv5mUvIuo6T5+69zJGk7Hi4exsOiwa3LIHNSv5Fx1vPfxd3CodzxRkTUn
 JUl6z/3fJ4vETQStpcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

On 12/2/26 10:52 AM, Neil Armstrong wrote:
> Enable iris with the video firmware iommu to allow starting the
> firmware from EL2.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
