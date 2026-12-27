Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336557;
	b=Cra1YmdEBZz9GnbbvV/5KATSuOafPOQPoe+gvWEhHCxdLMd/dzxDJRrSwswAcariinyP
	 EWp8kLklOFqTx8ofcpupCnshTkuWF5DCwuGqbq8Im+CZ2F3yMZxrSQPtBfD/vXjGoMBJ8
	 o7pa7XGKVY+MSuNvqj6uBHsdfHgmyE89+UMldkWA7GR3EMKnXDxfPrOw01Wz3gi50MZH2
	 HxoXSP9Ds7eqXEQClzWqn9XDIkcke7651St+oj3pZWpGIq/PYmJ1evTENf5/VvXNFRkV1
	 AYuCl8FmWyzNoud8Ep/eHoLbyvRba1yN3JAknaXMBVhWkM0JK1wkSK1z842csCVdfig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
	b=W45IcgjPowCh4xDtNyFhdyj3XQlf+D3Zr03bGmEBhDQIr8y9XUphRQIATbyPj+vqlNbq
	 Cym7W/m4qGQ4yhEaHtlJ/rnVRxhGLJwL4gYUGT/NbjTH9Bm8ihAOkeqXsbjkSOWnmsLYT
	 eqVytinsXU0YMYjC51a1TOfOSJAy5dGyVDnqj8KMglyqjmsLs734AXmXT9FMrXcp1Ak7d
	 fohQ5NyqDsMjOyWQmj16n67BLO8+90U+ylDoVwrygDSObi+P/D0SjCzzWTSejLvRq+iM6
	 tbUloSZp8DlXtJw1Klovqh6IJwxO6o+gUJdDP7NEL5JlffEno4cIlZ37w05IaHkwhjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="f7/s1vmb";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmyV8kRA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13930606A31F
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 01:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13930606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f7/s1vmb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmyV8kRA
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0k7sp3873291
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 01:55:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ZGjKb+lqdHe/NxGWFIkW2HaH
	enNGTEIVmbtEIZBn/tk=; b=f7/s1vmboHJhTjGYgdU9BzQNFmmeGdJoTf9XVHho
	VwlEOWr6gHMgsLtSHOVks+pygrbCHpCXsokQ4TU7MMrkQmjufDIQVzkxzpxVUxnx
	N40VOHV/LOeIISU7iAN+oSpJxiWhs1Dd6hOC5o9kNA6Ex6Kzlnj4EzCFUD+r5hlk
	WkLA5zWJZ454yGovGtTZD0VywqvwJee2qe+rrpWGGWWwrauAy8tI8sNZNuXeIQYR
	QM67/nF8BAlvZcxGubvvIdFqkuuvAMzxeXzB0H3Ryx83Yw0iZ+w8GbRnfPPvRdXe
	YJbIdvXP360kDHLKtBI9ndvQk2T05Z5b0tJjobMN4x4czg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k69say-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 01:55:54 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9547fb7cacbso908752185a.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 17:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798336554; x=1798941354; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
        b=WmyV8kRAb8FCjfyY53BiwvPMTmgBigK9pAbPJgNMxdJP2IyQtr8iJN7beLglL3xOEI
         bbxNcRIxe7mtD4o4LLNuC/7IIyEzcxy8adiQFpXOiWGnXPXpERzje0cy3h0nbfOsAAii
         /pbFgkyFOXtp/Y2K+HSEgtDquxbmMUZKW/HDcm6xMkXyW2Im4+pXb+YhRDiD/lyV4Fc1
         OUn7HYG45ovnlSmwuVOAEG0t+sQGwDrOstYG5M3cxsaoxQy+w4vy6s3cFkMKPKZjES0g
         UOAgKuZ/OhZb+RPD5c3k9FmxnoaSbEg85GcPo+JnBFGZkHixhzC5+F/jwz8SLkCumlpZ
         l8ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798336554; x=1798941354;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
        b=jlSmtJI7JEJ8vk3EZQsn3hPbI8fN3tTv4sxNi9/7YPSsG2MhOKXOkhR4E7LUJaYJZU
         hmzWvNHIM8SmUeyqNSY0hQ0chF2GvDbFrgQb5TAdYQmRef8qW3dYWFQeIlPRhTVO6BJ0
         cYuzJD0u/10CsD8naGSRvBeB0smi45j5GVeCVtvf1nFVpHekGwMyZasua+r/5+6ILneL
         gmBMgif6ktvXbmHQMeflAKBI0F1u+buB0Ck8Eo2grBFyMKFe3URjpIaen2AqbvqCsRNt
         0VP+sve9QhJRrXIVS8COZOtjrNtMxHCtOKMP3G5jOmlYyvfd7RwZyGcilQlf5dvXD/3w
         D50w==
X-Forwarded-Encrypted: i=1; AL+hErEHR8RYL37bnKVpV6fEZNxgcybt3T3Hnr9lSm8s9vDvJ9LVQWDDyi01ObV0OIZ5f8W8tKXi+tgCeH2p@vger.kernel.org
X-Gm-Message-State: AB4q+uEqf/Xxf+cbhr8VQSjdhl/kQCXi8KqDww0sjuBf3fcvzP3yyew/
	GstZhoW9RiqJZ9qqr4GF2VmJcxHy2em8lCd56Eo19t4YEhmG69oeMsWX5REQCaNsof/SdTyVDG9
	U8kP1U94dvnbmEABDazWNknpqn56BqJg9EBWZyJjz4o5uZUTvo8rveVQgH04oSwe/
X-Gm-Gg: AZFdTZfCHfQYyZuJVdRbMtiiGYnon+jmnN47NoDxbVxiqC8/psd9WSpfl9XUWOr9+KZ
	qGwmdjH32L98sel6YhUHMWO58TIjSnyB0hOqE87TmN9GnaMynX/8njnU2KgDL7d6tQYpiSje8Ac
	7Z5gV0OskGccT/tlEierwbkeSCTKELJj/74O3m8znUbqUWlDJhdX4otL/gjNNZGdwHfaJZNQuld
	vxhR5RFzjDMF4dX/8OY9azX2hT/FNFlgPArCoNZDfQT8dln/zSpDfUqBcypILv4zhe0vUvUvpEx
	D96UvyFrqem7yV8Y7aDg7rD9PzpXm3cY6BvnX6fVLYdXuvbEi0YR1aoL9VHDMrnLPWqpQnK0TON
	GlNovUngfkNR0SwtB6qcruT+8IUmzcZS6UXAQ/XOENr6APW5mzK8oggpebBzxiDb+aR/aM6fJLC
	1smrcX4Af1cRRNNCDQfMfOJ2wqxziKe4OsOZrR4vJPcDdjwqcYqu43cNXhPOp6NKfZVipyM/iG
X-Received: by 2002:a05:620a:a404:20b0:949:6193:acc5 with SMTP id af79cd13be357-9562b93e360mr1959128585a.74.1798336554142;
        Sat, 26 Dec 2026 17:55:54 -0800 (PST)
X-Received: by 2002:a05:620a:a404:20b0:949:6193:acc5 with SMTP id af79cd13be357-9562b93e360mr1959126485a.74.1798336553618;
        Sat, 26 Dec 2026 17:55:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6842sm4395287e87.6.2026.12.26.17.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:55:52 -0800 (PST)
Date: Sun, 27 Dec 2026 03:55:49 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v4 4/6] arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
Message-ID: <zrqlip7em7ey7hv2kt77f2x2hvdcegmsv6whwwa4jcqbxsya2v@qq75llsanjlu>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
 <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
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
In-Reply-To: <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: PFknVZH3owgFAuwuMHFZr5t6puHByGtb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwNyBTYWx0ZWRfX5MgWOLI+c0Ey
 I/H7hKEeDh+8OrfEbDAOzs3mdthd8oiRp11UWp8UouE7apQ5CFsIMQmBL48cCD9gZLWfrJoAIhh
 5LQEeu3dfUOArMLt22d/oQndhfx6IZw=
X-Proofpoint-GUID: PFknVZH3owgFAuwuMHFZr5t6puHByGtb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwNyBTYWx0ZWRfX33J2l/An80YU
 kD7UEjUWR+G/szEU8pkOdrUFC0fzLuUXdrjkWPzEikHidbaUFfl4e4wc0CMkKSqE9ECljsI56U+
 mV65E7JAP+fZ8TpWoYZetiKeCFKAR+0uibAMRezXF56wh0eO+Qkai7kEC9DBk94GKmi6l9Y+hWT
 LjxrX0tk5+1j+Em7w9lrkybnNYLlCazkLHz1dJ5e2UyFIiLE6B8GBzDWMMMSbOe+j1Lczmaz3Nl
 uVBpZpmQs6eUzFIdky6S5JTsQskhez4Uy4blvbb8xK3Dm8RgbUs08MV0uql4Rcpta1RZ0ehjRQF
 HeICeOsoGEkZpSoMul5reAEkob5Hk0vE9P6DT02cR8gNdhrMIIw2VejX3c0s57d7A117ZdbOE2k
 sFzY0jBFn2HppnczGvYs3524r3+2Qr6teo69hi7c/uoWnAKy1qmqLqCphHVhn1bFi9QFk+4MGRk
 AuPQXRrIUa2/LeEJGIQ==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b30702a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=7xGhp1MdaaFubPLcB6IA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612270007

On Sat, Dec 19, 2026 at 01:13:00PM +0200, Dmitry Baryshkov wrote:
> The FSA4480 on the SM8150 HDK responds at 0x43 rather than 0x42. With
> the wrong address the mux driver fails to probe, the Type-C controller
> and the DisplayPort controller keep waiting for it and the display
> subsystem never binds.
> 
> Fixes: ba712fd55c7b ("arm64: dts: qcom: sm8150-hdk: enable DisplayPort and USB-C altmode")
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8150-hdk.dts | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

FWIW:

Cc: stable@vger.kernel.org

-- 
With best wishes
Dmitry
