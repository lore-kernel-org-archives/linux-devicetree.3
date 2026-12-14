Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239348;
	b=w8W2CQAZVEI8Xsonj+ZDZ1uodTNvoIr1jK5iHXdzY7xTqU/BO5Us3KEQL8ScCqiYFX5a
	 nsuYh3bcN/tZsBmyk+QYcOemwRa8NRQjlcIKhDWmWoZkRO8d+6Rf2L2tUYw2CSTsiYxUu
	 QIkepI43DuQDYq30H00V/rymjYcFtlBtJ9P/LXROckgdZded3eeQW/MR5S5/7bmUxZcql
	 HDEUUL2rT5hgFzBASWramqDgWxZNKmOGo26lq39WAiEa30ALQQKRhHagq46zGR6gIwppl
	 g77CIEzHdzQC6p0VtZNIHi8k62rHLusi0e7B4X8AkEbziHHhdkIaC87geLKT0BEFXGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RxvGEyjPvtT1v/7lTD18xBA5IMpareHMW/K/b7Xu1l4=;
	b=kOH13bybYWY+zwX1eWCpessUlZVGNsbC5Acpj8WAJtIUu4vacoBsbSkLSO8//dplFYYs
	 NkV9Y8iH/bamsjtML5iiGY43M+a3HmkN9dypA1Ia8r72JIJ7m/ezjWCN/I+MlKeLXbV34
	 0/nyUGV/oClhOYPTGSTvC+An4E7dOMjMyHi34SB2r1y8QyAqGerV8+OrziLwdFAqGbjzo
	 /Mimeh3tHBlOxbIeR3C2eylgsnnI6F3kyRvxcNYn6PuVv8YA8/jWRKFJTbp17QCWOAd+H
	 Uf5VAoVOHWjyVKZ6XewW8dE6fn8/mbr66DiztkWvFkHvBM4ZW+xFBbxhDJsr28HcBSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhVCAmbN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XefGaIrz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE95606DEF1
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE95606DEF1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhVCAmbN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XefGaIrz
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8BdCO1569233
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:09:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RxvGEyjPvtT1v/7lTD18xBA5IMpareHMW/K/b7Xu1l4=; b=fhVCAmbNDxrH/mZw
	qHuKpKGTkn8+/cgYR4tMhaohTcbB6QzvZwWMbckbv1VPgwf7TOJ3oJO+JdM93bhg
	2Z8gd8TTZ45zmuQtSkePP+EXw+riCLP3Fus5wVfCzmel4KHal98yGvLEE8hVb7Zf
	AD6/mSKHnLBbzsnF7AICc0r2WKR6SaoDA95uD7Cjg0tKFkkUZ2YDhHLd8GvL5LLi
	Xkkc07OXEnE6EE5CwDL93tkaSEtvXYvECrAk1AcxWdYePXAk1EkbLbqRt+eCFy1Y
	Ykv0DyPNghFC08Sc/g2Yv9SmyWiCwlSbyZVsu2jppmI6AJzVikM0kO0YBoA52thR
	CngEww==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw07a9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:09:07 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f495a7a0f7so19520855ad.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797239346; x=1797844146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxvGEyjPvtT1v/7lTD18xBA5IMpareHMW/K/b7Xu1l4=;
        b=XefGaIrzSyKJKtN1hbo5OyyhuVww81lDK1zp9/VAmlcr9nuIP3xl2NNyaToCtv+8I3
         3nP1HIYFBZmDfzWEbSz3kMA8saELmJOVDfPYDqPluHpJajqSUOZ0qM4N2XZ270eDUukP
         5QaqatTF+GPRVcW8OLIHq/g9sIYHI1OYYyGTjpMiyqWo80L1tgSObhfq6hLkDZmW8VZP
         uiEIFQ1RSv0uTmwFB9KBkDExguD0QGmv5JM0buJB/xSbhIYm7VShnunsVNI97p7mYm6/
         BNo60edpeILSdsd6GUuGYjPROshkYzyo94tT9VpnyA4u1Lar7u0dMWDCTM0WAfrVDY1N
         /Tgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239346; x=1797844146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxvGEyjPvtT1v/7lTD18xBA5IMpareHMW/K/b7Xu1l4=;
        b=aXfp0V2RKpHOKoc2bEdH4vf75SOLiFpwQUWdX67u9P42ocHj4hV15fPGLoukb1jgKH
         0lqCtfif+zoidXCyqV4+hBh7GHQC7gk8fmxJszCWieqk6OuiiYh+N5gFZ2H1UfizlGHk
         gCslVq23SWQ2MwrOMPb89PX+d/+ndTm2B5Fm4Qwx8g8E8RMf45D2qmghrkVCwt/vhQs/
         I+mDy1xch7Wq0Zv1ocKpYNERO8Hhdf0wE/kn6EnI1LT87oLXsm8AtdaMrrQTV/pDllQ1
         MlqCoD/wD+irq/bTy4S5hSQXqm/Z+mY4ZUpjXL8idjaBE+OWKDIY+aN5YiBHMVumc4Sz
         zRiQ==
X-Forwarded-Encrypted: i=1; AL+hErEddxUm3tBY/aMwbe8j5bwTj0Vqu7k/KaRaRrFLtrm/5ijltUrIkCGi7A5ITcCBaof+2QBJrgUAyTpk@vger.kernel.org
X-Gm-Message-State: AB4q+uFT+MvKav0VyKZxjQTF1WcHn+JjJCZdTMw07EpC1wgRZMUyMnww
	hmPY6oAm10lRHA1CScFgo+T8Cntr+br3ug8TB/8lEOxaEA5jcWdhZ82CIlfe0FexOW8ja9L3iBz
	IdB9JRp/IzycJnHQe2J2fGtT5gkn9M1CXc2HlJAoFAtAf5Sn6F9vhT9zIY0uh8ohC
X-Gm-Gg: AZFdTZfcUL5H64LbOuNWJY7KBPUrRTewE+PFCYobpwfpTrVi+NgkzOYd+XJMO231u52
	hYjfGmOtCcrmzkTCSptFEtROuUjPCnVsPLRnfyk3IwsB/9MNWW0P4leaax1VcScmJ8eKoWiCF4K
	o2oTu37UhL2vhhd+/zPVh5RBXxkhY/+dgTKDELUe1KL97CvkU0UsqApu5VnqzRPQJYl79IICdTv
	kzfq3dK0/mKuL1gtgy9OIyEElSmyChpJ0o2QDQNGagBWVBQTS/EtcWXBbu1dD1BGTjWJj3SH/Fh
	4rt2LOvMEYzrcidKRHky1IdPdGvSS9GbZEPuHhHHf+FTdkvJgXrejh+RDS0bKaX3B7pz38hzQII
	zvtz786Qcoe2V75GjR8wjyAUSkSHZA6xRnV/J7o77NhITRTjy8Th8mWbIvrRz1sHBHs/7cfX86p
	w8knmjA/e+EGwE8/0/tuXdUmPpj0WMTNTnxsC+bk22UpNkGE5aKx/FNmJ+88in8CQaVQ==
X-Received: by 2002:a17:903:32c9:b0:2f0:b599:8c98 with SMTP id d9443c01a7336-2f4a92dae09mr43055755ad.42.1797239346445;
        Mon, 14 Dec 2026 01:09:06 -0800 (PST)
X-Received: by 2002:a17:903:32c9:b0:2f0:b599:8c98 with SMTP id d9443c01a7336-2f4a92dae09mr43055565ad.42.1797239345971;
        Mon, 14 Dec 2026 01:09:05 -0800 (PST)
Received: from [10.79.117.95] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9d22fsm36586255ad.67.2026.12.14.01.09.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:09:05 -0800 (PST)
Message-ID: <5399f875-287a-4562-8cbb-6c1856315f27@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:39:01 +0530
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
Subject: Re: [PATCH v2] dt-bindings: interconnect: qcom,bwmon: document the
 Seca CPU BWMON
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261214-seca-bwmon-v2-1-ca0ee4ee690c@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261214-seca-bwmon-v2-1-ca0ee4ee690c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: XZqenJedoZZEFDCWUHnanDohAO-ZZ5A1
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fb233 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=7v0wRLa3ajwo43ibRJ0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: XZqenJedoZZEFDCWUHnanDohAO-ZZ5A1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX0wppgudZ8+oo
 EiQBP2ZmCYHkrVcw/vpYGKeD8PwddtAT/7Xr0/LeRxtJOOD9uI7PMh/P8uiO1GiA3C/QinCAX1G
 JQv+M5swyuou5b5LvYYTkeM81VMYl/fbwzX2muw3cds7dJ7hbJN2sH+Fe44buBnjsYzS1OriVos
 N0ueCmnJV1j5IvNLtQ9xSSZINvqTuxYCMBSv1aR37aoIbagD1jypEEih5t7KLoevqpQFyApuMUn
 QjGzoylUsyauNOeRdGcXgKU/YKHKhTibLsPIG5bxSPisiI1udsRceNernkDazTeAl5fYlL6R/0D
 +8O0mpywcPTAGbLIs8UjVyDhg1S+vjsMRX+DFNa6H8x1za9Rt+bsnSgXxXNxt/GNGSMTdjSdVJW
 JBhUVf2S0NFFE5c407kuJnO1y+etSMgHFsqnUCHmFyswbT8fP23x87UD1ewIzxAHq9//FVHf/+E
 rs4R37acX9dxZyu8qAA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX4mZ17d1CFpol
 YlPe2N7WllFQnDEnEZQbwxQcYpkUdy52mmsBa9KOfdIAedxgNauDZD7JMQ/g2Xql3iY29UzXkPS
 I51PDy7uaz1ymdUvqrpgJYWM/lxQvpM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140036

On 12/14/2026 2:37 PM, Bartosz Golaszewski wrote:
> Document the CPU bandwidth monitors on the Qualcomm Seca platform.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
> Changes in v2:
> - Put the new compatible in correct alphabetical order
> - Link to v1: https://patch.msgid.link/20261211-seca-bwmon-v1-1-e9e55c837148@oss.qualcomm.com
> ---
>  Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
> index 0f7f512fd66debeff999daae9ae20af571c24e5d..49edaedb5720bfea0364f1c5de90f00fea8e0727 100644
> --- a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
> +++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
> @@ -39,6 +39,7 @@ properties:
>                - qcom,sc7280-cpu-bwmon
>                - qcom,sc8280xp-cpu-bwmon
>                - qcom,sdm845-cpu-bwmon
> +              - qcom,seca-cpu-bwmon
>                - qcom,sm6115-cpu-bwmon
>                - qcom,sm6350-llcc-bwmon
>                - qcom,sm8250-cpu-bwmon
> 
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20261211-seca-bwmon-6b5584fc3065
> 
> Best regards,

Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
