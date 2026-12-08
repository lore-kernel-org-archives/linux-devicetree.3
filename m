Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728547;
	b=jP05h6GIPJitHefrkNvLMEBzyThb+X0efkxofMLLHBry5fmobgVGh3yZCAfOKZK1aAOw
	 GE6km7tu7GDnWziN6o1F9dnzw+zzxIjjUNjBrSyCci88fxqzcP006B2FgydtfXWeEmmpF
	 y4M8sf1H2sS0Pw0jKAugh120kHqVHKtdddcHKR2k6g6rh2Fk+OirsPGf5FImIlsg7w76X
	 O4XHzhZVvguNSq5GprwitI159Ow12fKfq3qhMZ8epIAZB0TQTytu2mLbC/j9AVcJlYnCK
	 wfkPd7skymI23QogIH+MKyj6K/bSPcjP78vMkeoS8cEwf9L2T2DyN4jKsgxnpPsTdCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Upyzph+nhNRNyHRT4FVibJMVe4WJW8NVZvzrSyXJqVM=;
	b=4cfHb4uxUlwrE+/v+L2lMptvFrYfGIxRLw+V0lVsDaqognIVKlbPEH55I/GctD+Y9v+2
	 EkbX3bwWMZabeFjGxEKAxkI/jVUTW4B6VXvGR9jq1cnVN8j0gnxp6nyP2nHA5tFup/NKE
	 MLkLLKoQVqZfAbZSGwZRGivsooCfIT014od6R+JSU+NRNYRP1Id9TcnTg6HvsKRDnYjOr
	 f1n6Gpr2OZZijmkpoJspda8pQ1/VoW+0YHICAsYlj3jH5+gKNNr5qJs/MAKqQAg0pZcGB
	 sQAshbq2mi2pbU040tS9MtpnHcF9KE0pvQp4s6s9H15dzZTw8+1qkepJHru9PwZqrzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YACD2spc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hpoGWuLf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D51606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YACD2spc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hpoGWuLf
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B887gI12873546
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 11:15:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Upyzph+nhNRNyHRT4FVibJMV
	e4WJW8NVZvzrSyXJqVM=; b=YACD2spcxPNErLAoun/dEeO8BezH4L06B73ujUcL
	CClFRB14C42NxlHUecdCzHA9hx5UJF9ebn8p0den3TzdJ04MKdWMNH8Rb6awHXW5
	j0rRqCBBNeVTTt6jKv52laqq/6kksuILZ2sfeC74ynFAVuXizD7Lq53PCPb5UUA4
	MMO2rNwQi8/aaRJLmUJjXCamjXMgFHK8LjwH5wCTuYqcOAJhVn0bXtMzssdge9YN
	EeyGWPhSGrSgrcd4dlN5m+9tEonxkrZ3tFBwvMv9cxVOTSFxZzgXzzjU1xIoEmMh
	KPJNIjf+MmJEUdP4yjOTzWTTZjTNToeujdKlCfhbWgk7Qw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8nc0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:15:45 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a759abf35so801321385a.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728545; x=1797333345; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Upyzph+nhNRNyHRT4FVibJMVe4WJW8NVZvzrSyXJqVM=;
        b=hpoGWuLf/Y4OmA6OyGZh0ZWBljvodzuKkHZMOg5/28yWLZbKXlcmAxKlUIle7iHuVN
         WSDqktaUe3bgtFlzmHskZylcQg5AIlartahcL6T+qfVtv55kNkl5TVGj/HCLYNU0r7uU
         evdci3sxfxjR1bCV/W3ukj8ZSWj3LfhRTvW6g0iyVHAAZF9twmvTjGlvEBtIVikUg4Qj
         EXTTrtOhlu6jisex5GE26kKw0YJbS+1QznjIRZwYL6o74n35XbRRzo/ak7pf9OHfoQc4
         94GQinDQ3NhyNgsDmnxhjc2UMvOIhIMydVvXN+NvUeJuNXJI9AI9iIow9K5HGlyIaDeX
         baxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728545; x=1797333345;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Upyzph+nhNRNyHRT4FVibJMVe4WJW8NVZvzrSyXJqVM=;
        b=hrnZf4AoudN/37hRpFGHsAXSC70ik0kjbvK/fi0FVmlskg70BmiaM2BMeJ1rhFstjV
         CZyy1Hcz9HFBJv6uVDe6UbzUSe30+uAmQsiFHgiO3P0SMprWQMqZcba0+uk8SA5IDJoW
         mdyuK8yb0SBFuP8prFA1bWsoXG9u2GyDjumTjmL89P5xEk2vPDtEhRxxDMNmcqQyIMKc
         lO1S9Scj5vKoLxYSW33BWQbjPSHxZupD11y37FeTinW5NrAJ61ZuSmfvEpK2MOqELP0u
         ReLP6v1/KOq9ei0V1o5XPZtVe98JysYVaig0N8EQ9J+zctzMfr377YEQj/qp3A3/HANj
         p/QQ==
X-Forwarded-Encrypted: i=1; AL+hErGS8W1iWwsYAcsHralBgukcU6hdKVTYaMoB/mGefg31vFGXSoqrpDi5zTaGhSEPdy7JQpSnqWtX9An9@vger.kernel.org
X-Gm-Message-State: APuU4Z/QmvIS/KaNwU4q8+y9PEtOj7AcfJnAEKNfhwHoSnteaVNGMwMC
	PXOjYUs76al8XTPsuWI2HFrQslTdhwt+pV9X2j+h9oidWnckku1toj2GsjwI93UeCboGsyh5rzx
	RNL1EO6XBRdC1gEHQ6hCjJpDdj5R50FDqpVle/kOG6SN+y6XPDYs2NCNEdtq+h2fT
X-Gm-Gg: AZFdTZfGoATOBKgQ8avTUDcPeBODp+FnmmGa3QIRTGf5RKM8v1zW+PnjV2qNETIdJi0
	fJiiaVjGsb9Uxr1RR/Ab0YzuVicxYGrbj/TeGELTDhf8V/YQQau3FVLQE6oKnaIfKSDK/5Prh1R
	3D2EU5kY+MfYBtevDGyYBJvxLp5ci+a00intt5s5ohjEfNIU175Aczwuh7A7mNQFMaz2SI4vrkr
	HDoATusbbtVcrmE6Wv7dqbeCgfDT3io6cjOCARfSWxCxVUj/Hbe6TlRY163hhKuI1cKVE5Kj6g2
	65xw0MXGua5rDTw7qNd+aJSrKUUndHTSu1FKQaPb18NMzl3JoEZZkjTsxUV52zWDtMugW9W8vlA
	jESjowJWRu1KAMQ3ChHD+DssMTKYhJb/U0isrJZHPqTRr1WHzYB/6Mk0PgYyp
X-Received: by 2002:a05:620a:880e:b0:93f:5754:4eb6 with SMTP id af79cd13be357-94a82e196b7mr2007567285a.49.1796728544890;
        Tue, 08 Dec 2026 03:15:44 -0800 (PST)
X-Received: by 2002:a05:620a:880e:b0:93f:5754:4eb6 with SMTP id af79cd13be357-94a82e196b7mr2007565085a.49.1796728544294;
        Tue, 08 Dec 2026 03:15:44 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3adf7sm70813515e9.9.2026.12.08.03.15.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:15:43 -0800 (PST)
Date: Tue, 8 Dec 2026 13:15:41 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 07/10] arm64: dts: qcom: purwa: Add camss node
Message-ID: <mothktnjvw5f5f2cjtu53m2fg6adb6gn2mtedsvnrasmrmy3sb@e2tlhdj2fpwj>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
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
In-Reply-To: <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: SxF-VNd1ZVc4ysoWl1h99_8c-QdylEK1
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17e6e1 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=avuCgv1gdLDoIW46jtoA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX0tm9zgS5UpCb
 1sRyinespUfls6ElTBgj+USdpXWMZXDmsfPOl8Qpt5PJVef0H2ytkv62l9TvP9uWL9b2nPkAF13
 YTTtiM/TGAviYR28CEsjOgE6zuGpooI=
X-Proofpoint-GUID: SxF-VNd1ZVc4ysoWl1h99_8c-QdylEK1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX3c+K0xP7NuBe
 n75439Yqgz0+nF6qqCz9hfDpZF53DJYZYm3iyr0ZL2LVddvxgGg6xQlAvKGksNJ1KeAzxo+LsyT
 13u5sJ3g8qNlk0Rq7ZX7X/98DK20+k4uZa9rs7M3+bzWkWjcJrn3WE9TAbwCo5pgiHB+kAeXeCJ
 WWhCOxMcstmX4KBm593/kH0m2zGpEgDYy4/Vi6QZxE5pEfD8YzP5iWCxdSH93XaOa3ZgFXhWq6m
 mGVcTkMPyNdL0147rc/enccL0VPk/DXy9Q4wuVv+U/bgpBYNTFvRtEsJ8omw9lCDxLyp8Vvet0h
 Ol7j98uae1ZV3LJGeTJL0W/QZTD987yT7EUBFMMxOntIBcOx3z8+lwq4LCoZ4wPfo7R1PW0krv5
 4mHfFT0dtJC9fTMAiFAJca/ZgeaPm6hfcpa9m4vh5hBRG8hVheBcpPrzMAu/jJX+NF0z7vCXCPE
 ajDXc0+qWK1VavRYgTw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 18:23:57, Wenmeng Liu wrote:
> Add node for the X1P42100 camera subsystem.
> 
> The X1P42100 CAMSS is a cut-down variant of the X1E80100 (Hamoa)
> CAMSS. Compared to X1E80100 it has:
> - 2 x CSIPHY (CSIPHY0 and CSIPHY4) instead of 4
> - 1 x IFE instead of 2
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
