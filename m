Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917070;
	b=1Z/wQSio3RLOKr6c75XYLCvif+B9QoHz35lCI87OOFE2RiZXtsLv1/iWi5UTXk1vYwQa
	 0ppSTKqui+AAFV+ib+nvuZZcMm9mphb27jVfDnAN4VkOm2e1gTR1MHh0E2Yt33HUtLNfC
	 qOZS/AgdGTLqIiOWLlRF5DvsxDH98TQzde0/OpKwvXbBJ2HAgfyhurdLbdsM4NSasnrdm
	 A84A1IOvNra/v3kNAynFYrCD2Ro9VfGbg8Bi6ui3OWvk2bwcE0yXIyMFBTcn6DpCUj7iz
	 gOgjlqV80fYSU9vKsgbYhvhVivo3e6vQdlJbaeCAEDoeoRDtCXtl+vFYxi0rRd7F0rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=;
	b=La8+yV63peEmIXHxzuyEphzexIdgLQqVFFeE7KPlP1QZS67UqtS3qRD/wcfuds2bpQeC
	 uFKOSq2fJso+vyZnzfSWQXSZh7PKZnrB4gsZCDm/OmE0uW4/dt8SRqO2CFo9c2xGCcS7j
	 CoFZ5/mOpFar6CDSfoj3oo9KNEJHpZF+bf5/kAQ+hyL3sOZAaJdh4ktVTapsZakrrbsQb
	 FYJL1d3NWJAO3otvQL8mS1/ur+s8JMYiSkcQYIaDTaRO8Wpx0ud/1r4C7rcdnN0SUEHca
	 iztExvEOWRpXII0yPArI216Ag6hDRsVbfjqgpqLTbHcMOTb0YEgctRVRPcP8eayZm0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nna25535;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8xGYq3G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A54E606A33B
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A54E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nna25535;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8xGYq3G
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUhdU2509833
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:37:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=; b=Nna25535+YHPYcTS
	94q04qYulOfCDbAFs+ayqQIij/LRg+MJAGbsf8mQKtP4ZsfvgIDNkt7QGBWDWtRF
	OQumEyKhOrDSieZehk+p6VXcERdtVEjjx5g1CA4z6Fqw6wSI8f03f4bv5T9wROwE
	mwoKirRYNAlEYCFJJHz8u1rQ1vfOb/debCRY6eL272NlrwuR2wWv5mSfgp0TetMf
	JnzD+VANXezrej+ZI4LGTd3jAWYHfGwKdDWnkiduCxgSJFk3MRf+CFZhxgAnkB8n
	NzEwqm1k0HhtO+HhT3QK1dlhE4WNWkwDyBdFLBImyF1lzWZLpTIw/wMBkzOIqbFn
	jK9nig==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1eghrx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:37:48 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2ca26a454so56245137.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796917068; x=1797521868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=;
        b=N8xGYq3GwqRF/Oq7TurSsRB/jumlNoi5ZquSSuQMuTNNMEMJh5UEUu4zgnzGiZgGwh
         d+2UHJ8qvvs8Q3uzy4OkCvF8zbBdhXDyBjNBGRMwEoOcGzFLFGOcjXMmYUITYLi5DKjF
         09EUqKc34xkUJ9HqdIXz1HmfNQ21/UemUA7x1c3VeM+6bgHC0sZx/Ss4Uua2Ejgit831
         BHlHmfxp08jdONXPaI8fywEcvTqH8JVhqWaOnXY/Zr/GeG1orUjg3U+kka3kWO/Bjpy/
         KXbnby6AWsgk2HBCEUc557rCD9loUNEX2BJzVEbRSEs04mnvOJqZExXi5nzlDa8YbxaA
         AhjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917068; x=1797521868;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=;
        b=nsoPVYKsX2S9oacrWlQMeOZXY35J7DjI0WrYvw0Jw8hmkqqah0jdmd+/+npnlgU+jU
         2lIxzXHk3wYEphWpP1mIIN8DffTUvrPJoySr3A4iij5NgmnAbBGfKpiyBLAVOgWQHFsk
         5ZEMysiAlXefmQCVdW3eTlOQsIufNYOYbaYkR42ldKYDgAPMzZB2qZqPLtJmerWvD6k9
         GMy9pH7F/t3cqVt7+vP4YMfxVDMbTPtOv/a7tirmlV8y6npy7Gl5crfxdT/8xauyihYs
         IX8GK9bl0wtZcM2tVHzFzSxZZSon43UogeacC5w6jVJ1UmBpR5kLYp0KZh3izbrBJVMA
         hYFQ==
X-Forwarded-Encrypted: i=1; AL+hErFUpdFqQM5AcBTRRhNuL2UTo0ZtNqRraNc74I3z+qyyKuZ7CwmEk1XM2avnjegv1PrIZsz5uIkfHEwI@vger.kernel.org
X-Gm-Message-State: AB4q+uHdpzK9Z7bKHhJfVPfGoQSjqykNGgb1RWVkvDtNBNm7nuRFr93S
	1agdcmKr9+fqRFQim9eF1vzkuYVFrV+3qhzhvNifS6StID5CzNlkxdpAgYOsr4E1TVw46r0DD40
	tKCY4+XfSb1D3neMvNEMVFhsCm0Rq175NLrbUbFuwhISak/R2858wKQchIMGfCuPB
X-Gm-Gg: AZFdTZfmMgtwcnndCIvIdqFaPmAZi+Zb54rsQ5s2YjoOypVyGFLOXj6UGl25vGXHca8
	AjD2Rr3uXq+odTHap43rdQKzoJdhcOLPCDjgXyUgjG7yFu1R9fTkVrar2waAq1MBiCSPbymcass
	H7GxC1YH0pIG+6n32eNv9+RPNdAlkxzyRxC2JUzJqEH7wn0zNxEE7FUWT4KXP/tdO0b0YkP1p7E
	T77RBZijNpQ6M1dX+RMJRUhZzCqL1QqRBUkfMM8j2FYc5pLiV9sH+nZWHuMVPtU68vSrn3l4OZO
	TbY4uuRlYhBElo1QFA0FEq+/E0r2p1XpdFmT4wPZKdm7LS0z8KpJHtiImBXb0rGgY0RZgmh/lO5
	t4kNAdlyI/QO/g0iFZzoeXJA0jAl4NdKGRRUAR91NW54Yo3aO89MoUliJswUTfBHCKJxpwD0=
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr3585025137.0.1796917068013;
        Thu, 10 Dec 2026 07:37:48 -0800 (PST)
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr3585011137.0.1796917067545;
        Thu, 10 Dec 2026 07:37:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798321bsm204011666b.2.2026.12.10.07.37.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:37:46 -0800 (PST)
Message-ID: <f7e3f923-1ae2-4976-a825-8e57960b072d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:37:44 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sdm845: DP output must have
 sound-dai-cells property
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1ac74c cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mEtLixGp2UKio7_-EUUA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfXxXP3smytEFhI
 QOcUZUXt5SNHxqcoDtRJfP12ovc+NbHQHqFbk/pqA7qKmTkOFZ1iKAYU3D1Wa29QFskh9FShHg2
 npTRuca+Oy2xvha/fBZm0lYhff7kCDo=
X-Proofpoint-ORIG-GUID: k2sjERBpRU0Kt21L_2JJ2nKEgPyL53qT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX5Su9g21Uk/BY
 mBDlypUqh1yEPGuVt/vGIHGmIuEi5gacPDFits+z3EM9eh4JQwvYl0mPfhZGDaXa0KSYCm/kLH2
 N0PaKmu+N1hG5R+xv4N0SSxByz+fLPz15OlpSCKCMhqysDFNW/nrR+fNg5p2k6lID3DZ0PyZYC1
 2H6uWgT2x4cyjnG8PM8UfTJP45PdkmJHBcuL6Kvn4Om+65MYb0gfaZubYc6bcLrMxBL/U6+xm0S
 ZiG8/quxVZP4pJwDi143MDce3ibIEEVJaXkkOz+diCXqNswJEI9Dv/ajJ3x/nWIWmOKgXavfeAB
 Pl+ffGF20zrdHYeHRF/qiX0OEPShoabTfMKJIsdzJ2ZQbNG66HrUym9U/aLJ1e2kSYzwkFG85A/
 EEykLZK7miNna9F3KWTWvqcOJ7daXLSxOrA41hsltN24gZjsK5PKxlFxo/rcKbP85dv3j3TwWVG
 SvEskQ9Q7aV6/DEz2mw==
X-Proofpoint-GUID: k2sjERBpRU0Kt21L_2JJ2nKEgPyL53qT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100062

On 12/9/26 10:40 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> As documentation says, every DP output (excluding eDP) has audio output,
> thus must have #sound-dai-cells property
> 
> Cc: stable@vger.kernel.org
> Fixes: eaac4e55a6f4 ("arm64: dts: qcom: sdm845: add displayport node")
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

The commit title would preferably state the imperative action and
not the reason

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
